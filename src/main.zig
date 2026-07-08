const std = @import("std");
const Io = std.Io;

const CLI = @import("CLI/command_line.zig");

pub fn main(init: std.process.Init) !void {
    // Prints to stderr, unbuffered, ignoring potential errors.
    std.debug.print("All your {s} are belong to us.\n", .{"codebase"});

    const allocator = std.heap.page_allocator;

    const cli: CLI.CommandLineInterface = try CLI.CommandLineInterface.init(init, allocator);

    cli.printArgs();
}
