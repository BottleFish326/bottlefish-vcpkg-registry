include(vcpkg_common_functions)
include(vcpkg_cmake)

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO BottleFish326/bottlefish-templates
    REF 1.0.1
    SHA512 0
    HEAD_REF main
)

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        -DCMAKE_BUILD_TYPE=Release
        -DCMAKE_C_COMPILER=clang
        -DCMAKE_CXX_COMPILER=clang++
        
        -DVCPKG_TARGET_TRIPLET=x64-linux-clang-rel
        -DVCPKG_HOST_TRIPLET=x64-linux-clang-rel
        
        -DVCPKG_CHAINLOAD_TOOLCHAIN_FILE=${VCPKG_ROOT}/registries/ryon.ren/toolchains/clang-toolchain.cmake
        -DVCPKG_OVERLAY_TRIPLETS=${VCPKG_ROOT}/registries/ryon.ren/triplets
)

vcpkg_cmake_build()
vcpkg_cmake_install()

vcpkg_fixup_cmake_targets(CONFIG_PATH "lib/cmake/${PORT}")

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include")
file(INSTALL "${CMAKE_CURRENT_LIST_DIR}/usage" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")
vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")