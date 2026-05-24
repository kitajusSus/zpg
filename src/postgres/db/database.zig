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

pub const Cell = struct {
    bytes: []const u8,
    // is_null: bool, albo typ: enum { string, int, boolean }
};

pub const Row = struct {
    cells: []Cell,
};

pub const TableData = struct {
    columns: [][]const u8,
    rows: []Row,
};
