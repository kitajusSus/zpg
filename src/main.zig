const std = @import("std");
const print = std.debug.print;
const pg = @import("postgres/postgres.zig");

pub fn main() !void {
    print("zpg ===\n", .{});
    const test_key = [_]i64{
        1,  2,  3,  4,  5,  6,  7,  8,  9,  10,
        11, 12, 13, 14, 15, 16, 17, 18, 19, 20,
        21, 22, 23, 24, 25, 26, 27, 28, 29, 30,
        31, 32,
    };

    try pg.openPostgreSQL(test_key);

    print("\n skibdi", .{});
}
