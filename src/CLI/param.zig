const std = @import("std");

const Param = struct {
    name: []const u8,
    description: []const u8,

    pub fn help(self: *const Param) void {
        std.debug.print("  {s}: {s}\n", .{ self.name, self.description });
    }
};
