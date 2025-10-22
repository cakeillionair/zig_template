const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});
    
    //const mod = b.addModule("mod", .{
    //    .root_source_file = b.path("src/mod.zig"),
    //    .target = target,
    //    .optimize = optimize,
    //});

    const exe = b.addExecutable(.{
        .name = "exe",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/main.zig"),
            .target = target,
            .optimize = optimize,
    //        .imports = &.{
    //            .{ .name = "mod", .module = mod },
    //        },
        }),
    });
    //exe.root_module.addCSourceFiles(.{
    //    .files = &.{
    //        "c/helo.c",
    //    },
    //});
    //exe.addIncludePath(b.path("c"));
    //exe.linkLibC();

    b.installArtifact(exe);
    
    const run_step = b.step("run", "run program");
    const run_cmd = b.addRunArtifact(exe);
    run_step.dependOn(&run_cmd.step);
    run_cmd.step.dependOn(b.getInstallStep());
    
    if (b.args) |args| {
        run_cmd.addArgs(args);
    }

    //const mod_tests = b.addTest(.{
    //    .root_module = mod,
    //});
    //const run_mod_tests = b.addRunArtifact(mod_tests);
    
    const exe_tests = b.addTest(.{
        .root_module = exe.root_module,
    });
    
    const run_exe_tests = b.addRunArtifact(exe_tests);
    const test_step = b.step("test", "run tests");
    //test_step.dependOn(&run_mod_tests.step);
    test_step.dependOn(&run_exe_tests.step);
}
