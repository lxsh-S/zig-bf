const std = @import("std");

pub fn readFile(init: std.process.Init, file: []const u8) ![]u8 {
    const io = init.io;

    const cwd = std.Io.Dir.cwd();

    const allocator = init.gpa;

    // read upto 10mb max
    const contents = try cwd.readFileAlloc(io, file, allocator, .limited(10 * 1024 * 1024));

    // std.debug.print("{s}\n", .{contents});

    return contents;
}
