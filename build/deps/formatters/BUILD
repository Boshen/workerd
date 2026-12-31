load("@bazel_skylib//rules:native_binary.bzl", "native_binary")
load("@platforms//host:constraints.bzl", "HOST_CONSTRAINTS")
load(":tools.bzl", "formatter_tools")

config_setting(
    name = "linux_amd64",
    constraint_values = [
        "@platforms//os:linux",
        "@platforms//cpu:x86_64",
    ],
)

config_setting(
    name = "linux_arm64",
    constraint_values = [
        "@platforms//os:linux",
        "@platforms//cpu:arm64",
    ],
)

config_setting(
    name = "darwin_amd64",
    constraint_values = [
        "@platforms//os:macos",
        "@platforms//cpu:x86_64",
    ],
)

config_setting(
    name = "darwin_arm64",
    constraint_values = [
        "@platforms//os:macos",
        "@platforms//cpu:arm64",
    ],
)

config_setting(
    name = "windows_amd64",
    constraint_values = [
        "@platforms//os:windows",
        "@platforms//cpu:x86_64",
    ],
)

native_binary(
    name = "clang-format@rule",
    src = select({
        ":linux_amd64": "@clang-format-linux-amd64//file:file",
        ":linux_arm64": "@clang-format-linux-arm64//file:file",
        ":darwin_arm64": "@clang-format-darwin-arm64//file:file",
        "//conditions:default": "@clang-format-linux-amd64//file:file",
    }),
    out = "clang-format",
    tags = ["manual"],
    visibility = ["//visibility:public"],
)

native_binary(
    name = "oxfmt@rule",
    src = select({
        ":linux_amd64": "@oxfmt-linux-amd64//:file",
        ":linux_arm64": "@oxfmt-linux-arm64//:file",
        ":darwin_amd64": "@oxfmt-darwin-amd64//:file",
        ":darwin_arm64": "@oxfmt-darwin-arm64//:file",
        ":windows_amd64": "@oxfmt-windows-amd64//:file",
        "//conditions:default": "@oxfmt-linux-amd64//:file",
    }),
    out = "oxfmt",
    tags = ["manual"],
    visibility = ["//visibility:public"],
)

native_binary(
    name = "ruff@rule",
    src = select({
        ":linux_amd64": "@ruff-linux-amd64//:file",
        ":linux_arm64": "@ruff-linux-arm64//:file",
        ":darwin_arm64": "@ruff-darwin-arm64//:file",
        "//conditions:default": "@ruff-linux-amd64//:file",
    }),
    out = "ruff",
    tags = ["manual"],
    visibility = ["//visibility:public"],
)

native_binary(
    name = "buildifier@rule",
    src = select({
        ":linux_amd64": "@buildifier-linux-amd64//file:file",
        ":linux_arm64": "@buildifier-linux-arm64//file:file",
        ":darwin_amd64": "@buildifier-darwin-amd64//file:file",
        ":darwin_arm64": "@buildifier-darwin-arm64//file:file",
        ":windows_amd64": "@buildifier-windows-amd64//file:file",
        "//conditions:default": "@buildifier-linux-amd64//file:file",
    }),
    out = "buildifier",
    tags = ["manual"],
    visibility = ["//visibility:public"],
)

native_binary(
    name = "rustfmt@rule",
    src = select({
        ":linux_amd64": "@rustfmt-standalone-linux-amd64//:rustfmt",
        ":linux_arm64": "@rustfmt-standalone-linux-arm64//:rustfmt",
        ":darwin_arm64": "@rustfmt-standalone-darwin-arm64//:rustfmt",
        "//conditions:default": "@rustfmt-standalone-linux-amd64//:rustfmt",
    }),
    out = "rustfmt",
    tags = ["manual"],
    visibility = ["//visibility:public"],
)

formatter_tools(
    name = "tools",
    tags = ["manual"],
    target_compatible_with = HOST_CONSTRAINTS,
    tools = {
        ":buildifier@rule": "buildifier",
        ":clang-format@rule": "clang-format",
        ":oxfmt@rule": "oxfmt",
        ":ruff@rule": "ruff",
        ":rustfmt@rule": "rustfmt",
    },
    visibility = ["//visibility:public"],
)
