# zig-bf

A small, simple brainfuck interpreter in zig.

## Build and Run

Compile the binary

```
zig build -Doptimize=ReleaseFast
```

Run it

```
./zig-out/bin/zig_bf [filename --ofc a branfuck program!]
```

Examples provided

```
./zig-out/bin/zig_bf examples/hello.bf

./zig-out/bin/zig_bf examples/mandelbrot.bf # TRY THIS FIRST!
```

## Limitations

Currently `zig-bf` lacks the ',', so you cannot use input in brainfuck programs! :(

# AI declaration

Because zig is still pre v1.0, there are breaking changes every new version that I cant keep track of, I have used opencode to debug some issues I faced!
