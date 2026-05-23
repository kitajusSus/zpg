const std = @import("std");
const print = std.debug.print;
const pg = @import("postgres/postgres.zig");
const ui = @import("ui/ui.zig");

const c = @cImport({
    @cInclude("libpq-fe.h");
});

pub fn main() !void {
    print("Works", .{});
    try pg.openPostgreSQL([_]i64{ 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32 });
}
