const Option = struct {
    name: []const u8,
    description: []const u8,

    pub fn help(self: *Option) void {
        _ = self;
    }
};
