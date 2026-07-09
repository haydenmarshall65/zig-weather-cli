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
        std.debug.print("Usage: {s} ", .{self.name});
        if (self.params.len > 0) {
            std.debug.print(" [params]");
        }
        if (self.options.len > 0) {
            std.debug.print(" [options]");
        }
        std.debug.print("\nDescription: {s}\n", .{self.description});

        std.debug.print("\n\n");

        std.debug.print("Options: \n");
        for (self.options) |opt| {
            opt.help();
        }

        std.debug.print("\n\n");

        std.debug.print("Params: \n");
        for (self.params) |param| {
            param.help();
        }
    }

    // todo finish these
    pub fn addParam(self: *const Feature, param: *Param) !void {
        _ = param;

        errdefer self.deinit();
    }

    pub fn addOption(self: *const Feature, opt: *Option) !void {
        _ = self;
        _ = opt;
    }

    pub fn process(self: *const Feature) void {
        _ = self;
    }
};
