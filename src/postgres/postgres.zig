const std = @import("std");
const print = std.debug.print;
const c = @cImport({
    @cInclude("libpq-fe.h");
});

const c_db = struct {
    key: [32]i64,
    id: u32,
};

pub fn openPostgreSQL(key_input: [32]i64) !void {
    const db = c_db{
        .key = key_input,
        .id = 12345,
    };
    print("Starting Loging for ... ID: {}\n", .{db.id});

    const conninfo = "postgresql://postgres:postgres@localhost:5432/postgres";
    const conn = c.PQconnectdb(conninfo);
    defer c.PQfinish(conn);

    if (c.PQstatus(conn) != c.CONNECTION_OK) {
        print("Conecction Error: {s}\n", .{c.PQerrorMessage(conn)});
        return error.DbConnectionFailed;
    }
    print("yay it worked!\n\n", .{});

    const query = "SELECT generate_series(1, 5) AS skibidi, 'toilet' AS value;";
    if (c.PQsendQuery(conn, query) == 0) {
        print("Query error: {s}\n", .{c.PQerrorMessage(conn)});
        return error.QuerySendFailed;
    }

    if (c.PQsetSingleRowMode(conn) == 0) {
        return error.SingleRowModeFailed;
    }

    print("--- START ---\n", .{});

    while (true) {
        const res = c.PQgetResult(conn);
        if (res == null) break;
        defer c.PQclear(res);

        const status = c.PQresultStatus(res);

        if (status == c.PGRES_SINGLE_TUPLE) {
            const col_liczba = c.PQgetvalue(res, 0, 0);
            const col_tekst = c.PQgetvalue(res, 0, 1);

            print("got  -> number: {s} | text: {s}\n", .{ col_liczba, col_tekst });
        } else if (status == c.PGRES_TUPLES_OK) {
            print("--- fin () ---\n", .{});
        } else {
            print("Error: {s}\n", .{c.PQerrorMessage(conn)});
            return error.StreamingError;
        }
    }
}
