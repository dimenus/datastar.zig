const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const enable_fibers = b.option(bool, "enable_fibers", "Use kqueue fibers for SSE concurrency") orelse true;
    const options = b.addOptions();
    options.addOption(bool, "enable_fibers", enable_fibers);

    const pubsub = b.dependency("pubsub", .{
        .target = target,
        .optimize = optimize,
    });

    const datastar_module = b.addModule("datastar", .{
        .root_source_file = b.path("../src/datastar.zig"),
        .target = target,
    });
    datastar_module.addImport("pubsub", pubsub.module("pubsub"));
    datastar_module.addOptions("options", options);

    const exe = b.addExecutable(.{
        .name = "bench",
        .root_module = b.createModule(.{
            .root_source_file = b.path("bench.zig"),
            .target = target,
            .optimize = optimize,
            .imports = &.{
                .{ .name = "datastar", .module = datastar_module },
            },
        }),
    });
    b.installArtifact(exe);

    const run_step = b.step("run", "Run the app");
    const run_cmd = b.addRunArtifact(exe);
    run_step.dependOn(&run_cmd.step);
    run_cmd.step.dependOn(b.getInstallStep());

    if (b.args) |args| {
        run_cmd.addArgs(args);
    }
}
