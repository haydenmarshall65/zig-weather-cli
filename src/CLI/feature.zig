const std = @import("std");
const Option = @import("option.zig").Option;
const Param = @import("param.zig").Param;

const Feature = struct {
    name: []const u8,
    description: []const u8,

    allocator: std.mem.Allocator,

    options: []const Option,
    params: []const Param,

    fn init(name: []const u8, desc: []const u8, alloc: std.mem.Allocator) !Feature {
        const paramList: []const Param = try alloc.alloc(Param, 4);
        const optionList: []const Option = try alloc.alloc(Option, 4);

        errdefer alloc.free(paramList);
        errdefer alloc.free(optionList);

        const feat = .{ .allocator = alloc, .name = name, .description = desc, .params = paramList, .options = optionList };

        return feat;
    }

    fn deinit(feature: Feature) void {
        feature.allocator.free(feature.params);
        feature.allocator.free(feature.options);
    }

    pub fn help(self: *const Feature) void {
        std.debug.print("Usage: {s} [options] [params]\n", .{self.name});
        std.debug.print("Description: {s}\n", .{self.description});

        for (self.options) |opt| {
            opt.help();
        }

        for (self.params) |param| {
            param.help();
        }
    }

    // todo finish this
    pub fn addParam(self: *const Feature, param: *Param) void {
        _ = self;
        _ = param;
    }
};
