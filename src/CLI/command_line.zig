const std = @import("std");

pub const CommandLineInterface = struct {
    args: []const []const u8,

    pub fn init(initArgs: std.process.Init) !CommandLineInterface {
        const min = initArgs.minimal;

        const alloc = initArgs.arena.allocator();

        const args: []const []const u8 = try min.args.toSlice(alloc);
        return CommandLineInterface{ .args = args };
    }

    pub fn printArgs(self: *const CommandLineInterface) void {
        for (self.args, 0..) |arg, i| {
            std.debug.print("arg [{d}]: {s}", .{ i, arg });
        }
    }
};
