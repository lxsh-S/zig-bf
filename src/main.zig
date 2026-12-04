const std = @import("std");

const read = @import("read.zig");

const print = std.debug.print;

// check for openbrackets
fn checkBrackets(program: []const u8) !void {
    var depth: usize = 0;

    for (program) |c| {
        if (c == '[') {
            depth += 1;
        }

        if (c == ']') {
            if (depth == 0) {
                if (depth == 0) {
                    return error.UnmatchedClose;
                }
            }
            depth -= 1;
        }
    }
    if (depth != 0) {
        return error.UnmatchedOpen;
    }
}

// jump table
fn buildJumps(allocator: std.mem.Allocator, program: []const u8) ![]usize {
    const jumps = try allocator.alloc(usize, program.len);
    errdefer allocator.free(jumps);

    const stack = try allocator.alloc(usize, program.len);
    defer allocator.free(stack);

    var sp: usize = 0;
    for (program, 0..) |c, i| {
        if (c == '[') {
            stack[sp] = i;
            sp += 1;
        }

        if (c == ']') {
            sp -= 1;
            const open = stack[sp];
            jumps[open] = i;
            jumps[i] = open;
        }
    }

    return jumps;
}

pub fn main(init: std.process.Init) !void {
    print("Brainfuck interpreter in zig v.17!!!\n", .{});
    // an array of 30000 bytes
    // which is all 0
    var tape = std.mem.zeroes([30000]u8);

    // an index into the tape
    var pointer: usize = 0;

    // a BF program as a string
    // so "+" should repeat 65 times
    const program = try read.readFile(init, "src/test.bf");
    defer init.gpa.free(program);

    // check for open bracktes (give error)
    try checkBrackets(program);

    const jumps = try buildJumps(init.gpa, program);
    defer init.gpa.free(jumps);

    // program counter
    var pc: usize = 0;
    // const program = "+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++.";

    while (pc < program.len) : (pc += 1) {
        switch (program[pc]) {
            '+' => tape[pointer] +%= 1,
            '-' => tape[pointer] -%= 1,
            '>' => pointer += 1,
            '<' => pointer -= 1,
            '.' => print("{s}", .{tape[pointer .. pointer + 1]}),

            '[' => if (tape[pointer] == 0) {
                pc = jumps[pc];
            },
            ']' => if (tape[pointer] == 0) {
                pc = jumps[pc];
            },

            else => {},
        }
    }
}
