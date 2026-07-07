const std = @import("std");
const Io = std.Io;

const p = @import("person.zig");
const CLI = @import("CLI/command_line.zig");

pub fn main(init: std.process.Init) !void {
    // Prints to stderr, unbuffered, ignoring potential errors.
    std.debug.print("All your {s} are belong to us.\n", .{"codebase"});

    const cli: CLI.CommandLineInterface = CLI.CommandLineInterface.init(init);

    cli.printArgs();
}
