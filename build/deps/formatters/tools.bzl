"""Rule that collects host formatter binaries and writes a JSON manifest."""

def _formatter_tools_impl(ctx):
    tools = {}
    files = []
    for target, name in ctx.attr.tools.items():
        info = target[DefaultInfo]
        exe = info.files_to_run.executable
        if exe == None:
            target_files = info.files.to_list()
            if len(target_files) != 1:
                fail("Tool %r (%s) must provide a single executable file" % (name, target.label))
            exe = target_files[0]
        tools[name] = exe.path
        files.append(exe)

    manifest = ctx.outputs.manifest
    ctx.actions.write(
        output = manifest,
        content = json.encode_indent(
            {
                "manifest": manifest.path,
                "tools": tools,
            },
            indent = "  ",
        ) + "\n",
    )
    all_files = [manifest] + files
    return [DefaultInfo(
        files = depset(all_files),
        runfiles = ctx.runfiles(files = all_files),
    )]

formatter_tools = rule(
    implementation = _formatter_tools_impl,
    attrs = {
        "tools": attr.label_keyed_string_dict(
            allow_files = True,
            doc = "Mapping from tool target to its logical name in format.py.",
            mandatory = True,
        ),
    },
    outputs = {"manifest": "%{name}.json"},
)
