const std = @import("std");

pub fn main() !void {
    std.debug.print("helo\n", .{});
}

test "works" {
    try std.testing.expect(1 + 1 == 2);
}

test "fails" {
    try std.testing.expect(1 != 2);
}
