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
                var depth: usize = 1;
                while (depth > 0) {
                    pc += 1;
                    if (program[pc] == '[') {
                        depth += 1;
                    }

                    if (program[pc] == ']') {
                        depth -= 1;
                    }
                }
            },

            ']' => if (tape[pointer] != 0) {
                var depth: usize = 1;

                while (depth > 0) {
                    pc -= 1;

                    if (program[pc] == ']') {
                        depth += 1;
                    }

                    if (program[pc] == '[') {
                        depth -= 1;
                    }
                }
            },

            else => {},
        }
    }
}
