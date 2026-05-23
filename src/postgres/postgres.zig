const std = @import("std");
const print = std.debug.print;
const c = @cImport({
    @cInclude("libpq-fe.h");
});
/// This structure holds the necessary information to
/// establish a connection to a PostgreSQL database,
/// including the host, port, database name, user, and password.
///
/// Later on i plan to somehow make it reading from .env or something like that
///
/// Default values
/// ```zig
/// DbConfig = .{
///     .host = "localhost",
///     .port = 5432,
///     .dbname = "mydb",
///     .user = "admin",
///     .password = "admin01" }
///     ```
pub const DbConfig = struct {
    host: []const u8,
    port: u16,
    dbname: []const u8,
    user: []const u8,
    password: []const u8,
};

/// Connection to PostgreSQL
pub fn openPostgreSQL(allocator: std.mem.Allocator, config: DbConfig) !void {
    print("Starting Login for DB: {s} on host: {s}\n", .{ config.dbname, config.host });
    // checking if the config is valid
    const temp_conninfo = try std.fmt.allocPrint(
        allocator,
        "host={s} port={} dbname={s} user={s} password={s}",
        .{ config.host, config.port, config.dbname, config.user, config.password },
    );
    defer allocator.free(temp_conninfo);

    const conninfo = try allocator.dupeZ(u8, temp_conninfo);
    defer allocator.free(conninfo);

    const conn = c.PQconnectdb(conninfo);
    if (conn == null) {
        return error.DbAllocationFailed;
    }
    defer c.PQfinish(conn);

    if (c.PQstatus(conn) != c.CONNECTION_OK) {
        print("Connection Error: {s}\n", .{std.mem.span(c.PQerrorMessage(conn))});
        return error.DbConnectionFailed;
    }
    print("yay it worked!\n\n", .{});

    const query = "SELECT generate_series(1, 5) AS skibidi, 'toilet' AS value;";
    if (c.PQsendQuery(conn, query) == 0) {
        print("Query error: {s}\n", .{std.mem.span(c.PQerrorMessage(conn))});
        return error.QuerySendFailed;
    }

    if (c.PQsetSingleRowMode(conn) == 0) {
        return error.SingleRowModeFailed;
    }

    print("--- START ---\n", .{});

    while (true) {
        const res = c.PQgetResult(conn);
        if (res == null) break;
        // Makes sure that the memory is properly released
        defer c.PQclear(res);

        const status = c.PQresultStatus(res);

        if (status == c.PGRES_SINGLE_TUPLE) {
            const col_liczba = c.PQgetvalue(res, 0, 0);
            const col_tekst = c.PQgetvalue(res, 0, 1);

            print("got  -> number: {s} | text: {s}\n", .{
                std.mem.span(col_liczba),
                std.mem.span(col_tekst),
            });
        } else if (status == c.PGRES_TUPLES_OK) {
            print("--- fin () ---\n", .{});
        } else {
            print("Error during streaming: {s}\n", .{std.mem.span(c.PQerrorMessage(conn))});
            return error.StreamingError;
        }
    }
}
