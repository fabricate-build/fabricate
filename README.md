# Fabricate

Fabricate is a minimal build system.
Instead of fully abstracting away toolchains, compiler flags, and dependency management, it is a thin layer over [Ninja](https://ninja-build.org/).
You write the build in Lua, and Fabricate turns it into a Ninja build file.
Built-in modules handle common toolchains, and you can write your own rules wherever you need more control.

Fabricate primarily caters to projects that call their compilers, assemblers, and linkers directly, such as kernels and firmware.
However, tries to be flexible enough to be useful for projects of any kind.

## Example

```lua
local c = require("lang_c")

local cc = c.get_gcc()
if cc == nil then
    error("gcc not found")
end

local srcs = sources(fab.project_dir:glob("src/*.c"))
local hello = cc:compile("hello", srcs, { "-O2", "-Wall" })

return {
    ["bin/hello"] = hello,
}
```

```sh
fabricate setup      # run fab.lua and write build/build.ninja
ninja -C build       # build
fabricate install    # copy the files from the returned table to the install prefix
```

## Installation

You need [Ninja](https://ninja-build.org/) 1.9 or later on your `PATH`.
To build Fabricate, you need a recent stable Rust toolchain, a C compiler, and on Linux, `pkg-config` and the OpenSSL development headers.

```sh
cargo install --git https://github.com/fabricate-build/fabricate
```

## Documentation

See the [documentation](https://fabricate-build.github.io/website/) for the quick start, concepts, and the full reference.

Fabricate is at version 0.4, and new versions can still change the Lua API.

## License

Fabricate is licensed under the [BSD 3-Clause License](LICENSE).
