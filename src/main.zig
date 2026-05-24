const std = @import("std");
const print = std.debug.print;
const pg = @import("postgres/postgres.zig");
const db = @import("postgres/db/database_config.zig");

pub fn main() !void {
    print("zpg ===\n", .{});
    var gpa = std.heap.DebugAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    print("Using allocator: {}\n", .{allocator});
    const db_config = db.DbConfig{
        .host = "localhost",
        .port = 5432,
        .dbname = "postgres",
        .user = "admin",
        .password = "admin01",
    };

    try pg.openPostgreSQL(allocator, db_config);

    print("Using allocator: {}\n", .{allocator});
}
