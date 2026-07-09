const std = @import("std");

pub const Option = struct {
    name: []const u8,
    description: []const u8,
    isPresent: bool,

    pub fn help(self: *Option) void {
        std.debug.print("{s}: {s}", .{ self.name, self.description });
    }
};
