load("@bazel_tools//tools/build_defs/repo:http.bzl", "http_archive")
load("@bazel_tools//tools/build_defs/repo:utils.bzl", "maybe")

cc_library_headers = """cc_library(
    name = "headers",
    hdrs = glob(["**"]),
    includes = ["."],
    visibility = ["//visibility:public"],
)

filegroup(
    name = "header_files",
    srcs = glob(["**"]),
    visibility = ["//visibility:public"],
)
"""

cc_library_sources = """filegroup(
     name = "sources",
     srcs = glob(["**"]),
     visibility = ["//visibility:public"],
 )
 """

def __setup_bzlmodrio_choreolib_cpp_dependencies(mctx):
    maybe(
        http_archive,
        "bazelrio_choreo_choreolib-cpp_headers",
        url = "https://frcmaven.wpi.edu/artifactory/sleipnirgroup-mvn-release/choreo/ChoreoLib-cpp/2027.0.0-alpha-3/ChoreoLib-cpp-2027.0.0-alpha-3-headers.zip",
        sha256 = "d4423c48f947b9a4a2b282768e4a64606b0d8d457dd589b88a3c30edf9b95995",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_choreo_choreolib-cpp_windowsx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/sleipnirgroup-mvn-release/choreo/ChoreoLib-cpp/2027.0.0-alpha-3/ChoreoLib-cpp-2027.0.0-alpha-3-windowsx86-64.zip",
        sha256 = "82dfe067156a97d2c11d3ed506ef4aaab302f8f45b8e5f2707795941477b211a",
        build_file = "@bzlmodrio-choreolib//private/cpp/ChoreoLib-cpp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_choreo_choreolib-cpp_linuxx86-64",
        url = "https://frcmaven.wpi.edu/artifactory/sleipnirgroup-mvn-release/choreo/ChoreoLib-cpp/2027.0.0-alpha-3/ChoreoLib-cpp-2027.0.0-alpha-3-linuxx86-64.zip",
        sha256 = "3e0635b5112a7c66b1e9b02f2ea98c42d9f5dbbce0aa0c5e30d6575fdeec29bc",
        build_file = "@bzlmodrio-choreolib//private/cpp/ChoreoLib-cpp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_choreo_choreolib-cpp_osxuniversal",
        url = "https://frcmaven.wpi.edu/artifactory/sleipnirgroup-mvn-release/choreo/ChoreoLib-cpp/2027.0.0-alpha-3/ChoreoLib-cpp-2027.0.0-alpha-3-osxuniversal.zip",
        sha256 = "9686823d78669389b336d040f895a652a6e090456194b314514bf1ee033c7475",
        build_file = "@bzlmodrio-choreolib//private/cpp/ChoreoLib-cpp:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libChoreoLib.dylib osx/universal/shared/libChoreoLib.dylib",
            "install_name_tool -change libdatalog.dylib @rpath/libdatalog.dylib osx/universal/shared/libChoreoLib.dylib",
            "install_name_tool -change libdrivers.dylib @rpath/libdrivers.dylib osx/universal/shared/libChoreoLib.dylib",
            "install_name_tool -change libfields.dylib @rpath/libfields.dylib osx/universal/shared/libChoreoLib.dylib",
            "install_name_tool -change libntcore.dylib @rpath/libntcore.dylib osx/universal/shared/libChoreoLib.dylib",
            "install_name_tool -change libtelemetry.dylib @rpath/libtelemetry.dylib osx/universal/shared/libChoreoLib.dylib",
            "install_name_tool -change libtunables.dylib @rpath/libtunables.dylib osx/universal/shared/libChoreoLib.dylib",
            "install_name_tool -change libwpiHal.dylib @rpath/libwpiHal.dylib osx/universal/shared/libChoreoLib.dylib",
            "install_name_tool -change libwpilibc.dylib @rpath/libwpilibc.dylib osx/universal/shared/libChoreoLib.dylib",
            "install_name_tool -change libwpimath.dylib @rpath/libwpimath.dylib osx/universal/shared/libChoreoLib.dylib",
            "install_name_tool -change libwpinet.dylib @rpath/libwpinet.dylib osx/universal/shared/libChoreoLib.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libChoreoLib.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_choreo_choreolib-cpp_linuxarm64",
        url = "https://frcmaven.wpi.edu/artifactory/sleipnirgroup-mvn-release/choreo/ChoreoLib-cpp/2027.0.0-alpha-3/ChoreoLib-cpp-2027.0.0-alpha-3-linuxarm64.zip",
        sha256 = "a3c0d20a7619e8ed2f0e3ae1e2dcfcb4c0dfd903d3929eb2912a5936b4652619",
        build_file = "@bzlmodrio-choreolib//private/cpp/ChoreoLib-cpp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_choreo_choreolib-cpp_linuxsystemcore",
        url = "https://frcmaven.wpi.edu/artifactory/sleipnirgroup-mvn-release/choreo/ChoreoLib-cpp/2027.0.0-alpha-3/ChoreoLib-cpp-2027.0.0-alpha-3-linuxsystemcore.zip",
        sha256 = "799c82a8e9f4cda453e323a718100b59a6ca687ca836bfbc845af1c85ef7d56f",
        build_file = "@bzlmodrio-choreolib//private/cpp/ChoreoLib-cpp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        name = "bazelrio_choreo_linux-x86_64-standalone",
        url = "https://github.com/SleipnirGroup/Choreo/releases/download/v2027.0.0-alpha-3/Choreo-v2027.0.0-alpha-3-Linux-x86_64-standalone.zip",
        sha256 = "de8fc9a7554823ae4825215c53d187aa4f52122c045b9a579181cc9e000a9d9b",
        build_file_content = """exports_files(["choreo", "choreo-cli", ])""",
    )
    maybe(
        http_archive,
        name = "bazelrio_choreo_macos-aarch64-standalone",
        url = "https://github.com/SleipnirGroup/Choreo/releases/download/v2027.0.0-alpha-3/Choreo-v2027.0.0-alpha-3-macOS-aarch64-standalone.zip",
        sha256 = "de571a99f9bbf740c38bdc4dc247bd51a7aac06b1f7073932ed89035184f3b5e",
        build_file_content = """exports_files(["choreo", "choreo-cli", ])""",
    )
    maybe(
        http_archive,
        name = "bazelrio_choreo_macos-x86_64-standalone",
        url = "https://github.com/SleipnirGroup/Choreo/releases/download/v2027.0.0-alpha-3/Choreo-v2027.0.0-alpha-3-macOS-x86_64-standalone.zip",
        sha256 = "b7c8be1a766b495fdb69981a17ad8be07f620dd9ccb6b621a50a01d56c6ff5f6",
        build_file_content = """exports_files(["choreo", "choreo-cli", ])""",
    )
    maybe(
        http_archive,
        name = "bazelrio_choreo_windows-aarch64-standalone",
        url = "https://github.com/SleipnirGroup/Choreo/releases/download/v2027.0.0-alpha-3/Choreo-v2027.0.0-alpha-3-Windows-aarch64-standalone.zip",
        sha256 = "27c316b5468978b13aa8313e4c8e34f2273d117a024823e42167687d13966d74",
        build_file_content = """exports_files(["choreo.exe", "choreo-cli.exe", ])""",
    )
    maybe(
        http_archive,
        name = "bazelrio_choreo_windows-x86_64-standalone",
        url = "https://github.com/SleipnirGroup/Choreo/releases/download/v2027.0.0-alpha-3/Choreo-v2027.0.0-alpha-3-Windows-x86_64-standalone.zip",
        sha256 = "ec62d9488ea6c45f861fefd01df7eb24b92d242d6cea5080bd2ecc43bcd7c0ce",
        build_file_content = """exports_files(["choreo.exe", "choreo-cli.exe", ])""",
    )

    return mctx.extension_metadata(
        reproducible = True,
    )

deps = module_extension(
    __setup_bzlmodrio_choreolib_cpp_dependencies,
)
