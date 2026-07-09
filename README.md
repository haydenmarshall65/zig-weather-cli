# Zig Weather CLI

This project is to test out Zig (currently version 0.16) and what its capabilities are by
creating a CLI that can get the weather.

# Building and Running

To build this project and use it as a CLI, run
```shell
zig build-exe src/main.zig
```

To run the CLI after that, run
```shell
./zig-out/bin/zig_weather_cli
````

# Plan

## Feature Sets

Feature sets are a collection of features that you can run. An example for this might be

```shell
cli forecast rain
```

The `forecast` is the Feature Set, because this includes the feature `rain`, as well as maybe other
types of forecasts, such as snow or thunderstorms.

### Spec

#### Members

##### allocator
The heap allocator to add to the allocated memory for the features slice.

##### features
A slice of all the features included in the CLI

#### Methods

##### pub fn init(alloc: std.mem.Allocator) !*FeatureSet
Takes in an `std.mem.Allocator` to allocate space for features. Calls `errdefer` if not enough
memory to allocate

##### deinit() void
Calls `allocator.free(features)` to free up memory

##### process() void
Process is run by the CLI, and determines, based on the cli arguments passed, which Feature to
call `process()` on. When it does so, it passes the remaining CLI arguments to the Feature.

##### help() void
This method displays information about itself, as well as calls each Feature's `help` method.

##### addFeature(feat: *const Feature) !void
This method accepts a Feature and adds it to the `features` slice. If not enough room in the
slice, it adds memory with `allocator` and then adds the feature to the slice. If not enough
memory, it throws an error and frees all the memory.

## Feature

A feature is a core function of the CLI. A feature will have a collection of Params and Options,
and processes based on what is actually passed into it.

A feature will look like the above mentioned `rain`, as in `cli forecast rain`.

### Spec

#### Members

##### name: []const u8
The name of the Feature, what the user is to enter.

##### description: []const u8
The help description of the Feature to display when the user asks for help.

##### params: []const Param
The slice of params that the Feature can take.

##### options: []const Option
The slice of options that the Feature can take.

##### allocator: std.mem.Allocator
The memory allocator to add memory for the slices of params and options.

#### Methods

##### init(name: []const u8, desc: []const u8, alloc: std.mem.Allocator) !Feature
Create a new Feature using the `name` and `desc` provided, with a desired heap allocator.
This also initializes a slice of 4 Params and 4 Options, and may throw an error while doing so.
If error occurs, it frees the memory of the two slices created and returns a new Feature.

##### deinit(feature: Feature) void
Frees up the memory used by the Feature

##### help(self: *const Feature) void
Prints out the name and description, plus any options or params

##### addParam(self: *const Feature, param: *Param) !void
Attempts to add a param to the param list, throws if unable to free up more memory

##### addOption(self: *const Feature, param: *Param) !void
Attempts to add an option to the param list, throws if unable to free up more memory.

##### process(self: *const Feature) void
Run the function of the Feature using the different Params and Options in the `params` and `options`
list. If an option/param is passed that doesn't match any existing params or options, print an
error to the console and exit.

## Param

A param is a parameter that can be passed to the CLI Feature, in the form of `--param value`.
A param can have a normal name and a shorthand. Only those params present in a Feature can
be processed. Anything outside that, and the Feature cannot run because it does not know
what the user is trying to do.

### Spec

#### Members

##### name: []const u8
The name of the param, expected to be something like `--param`

##### description: []const u8
The description of the param used in `help()`

##### value: []const u8
The value passed after the param

#### Methods

##### init(name: []const u8, desc: []const u8) Param
Create the Param with the given `name` and `desc`

##### help(self: *const Param) void
Print out to the console the name and description of the param.

## Option

An option is a CLI option passed to the Feature. These are boolean values, such as `--verbose`.
Only the options defined in the Feature can be used, and anything outside that cannot be run,
because the Feature does not know what the user is trying to do.

### Spec

#### Members

##### name: []const u8
The name of the option to pass

##### description: []const u8
The description of the option to print to the console

##### isPresent: bool
Represents whether the option was passed to the CLI

#### Methods

##### help(self: *const Option) void
Print out the name and description of the option to the console.
