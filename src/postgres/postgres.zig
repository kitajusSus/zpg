const std = @import("std");
const print = std.debug.print;

const c_db = struct {
    key: [32]i64,
    id: u32,
};

pub fn openPostgreSQL(key_input: [32]i64) !void {
    const db = c_db{
        .key = key_input,
        .id = 12345,
    };
    print("Opening PostgreSQL connection...\n Got imported {}\n", .{@TypeOf(db.id)});
}
