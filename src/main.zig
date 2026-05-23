const std = @import("std");
const print = std.debug.print;

const c = @cImport({
    @cInclude("libpq-fe.h");
});

pub fn main() !void {
    print("Works", .{});
}
