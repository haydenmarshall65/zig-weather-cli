const std = @import("std");

pub const CommandLineInterface = struct {
    args: []const []const u8,

    pub fn init(initArgs: std.process.Init, allocator: std.mem.Allocator) !CommandLineInterface {
        const min = initArgs.minimal;

        const args: []const []const u8 = try min.args.toSlice(allocator);
        return CommandLineInterface{ .args = args };
    }

    pub fn printArgs(self: *const CommandLineInterface) void {
        for (self.args, 0..) |arg, i| {
            std.debug.print("arg [{d}]: {s}", .{ i, arg });
        }
    }
};
