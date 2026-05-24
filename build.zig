const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const exe_mod = b.createModule(.{
        .root_source_file = b.path("src/main.zig"),
        .target = target,
        .optimize = optimize,
        .link_libc = true, // nie wiem po co to ale działa
    });

    const vaxis = b.dependency("vaxis", .{
        .target = target,
        .optimize = optimize,
    });
    exe_mod.addImport("vaxis", vaxis.module("vaxis"));

    exe_mod.addIncludePath(.{ .cwd_relative = "/usr/include/postgresql" });
    exe_mod.linkSystemLibrary("pq", .{});

    const exe = b.addExecutable(.{
        .name = "zpg",
        .root_module = exe_mod,
        .use_llvm = true,
        .use_lld = true,
    });

    b.installArtifact(exe);

    const run_cmd = b.addRunArtifact(exe);
    run_cmd.step.dependOn(b.getInstallStep());

    if (b.args) |args| {
        run_cmd.addArgs(args);
    }

    const run_step = b.step("run", "start: zpg");
    run_step.dependOn(&run_cmd.step);
}
