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

## Download form release page

You get the compiled binary in the releases page [this](https://github.com/lxsh-S/zig-bf/releases/tag/v0.1).
What I suggest you still is downlad the example files in the reposity and use it like this

- First make the binary executable

```
chmod +x zig_bf
```

- Run with example files downloaded

```
./zig_bf hello.bf
# or
./zig_bf mandelbrot.bf #TRY THIS! way more cooler :)
```

## Limitations

Currently `zig-bf` lacks the ',', so you cannot use input in brainfuck programs! :(

# AI declaration

I havent used AI here, I had opencode open in `.config/nvim` directory to "vibecode my neovim config" idk why did it track in my project hacaktime!
