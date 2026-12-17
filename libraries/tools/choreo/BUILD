alias(
    name = "choreo",
    actual = select({
        "@wpilib_toolchains//conditions:linux_x86_64": "@bazelrio_choreo_linux-x86_64-standalone//:choreo",
        "@wpilib_toolchains//conditions:osx": "@bazelrio_choreo_macos-x86_64-standalone//:choreo",
        "@wpilib_toolchains//conditions:windows_x86_64": "@bazelrio_choreo_windows-x86_64-standalone//:choreo.exe",
    }),
)
