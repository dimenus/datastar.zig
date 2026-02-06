# Datastar SDK Benchmarks

Cross-language SSE throughput benchmarks using [wrk](https://github.com/wg/wrk).

Each benchmark serves a ~100KB HTML payload both as plain HTML and as a Datastar SSE event stream,
allowing direct comparison of SDK overhead across languages.

## Prerequisites

- [wrk](https://github.com/wg/wrk) (`brew install wrk` on macOS)
- [Zig 0.16-dev](https://ziglang.org/download/) for the Zig benchmarks
- [Go 1.22+](https://go.dev/dl/) for the Go benchmark
- [.NET 9 SDK](https://dotnet.microsoft.com/download) for the C# benchmark

## Setup

```bash
git submodule update --init --recursive
```

## Running Benchmarks

All benchmarks use the same wrk command:

```bash
# Plain HTML baseline
wrk -t12 -c400 -d10s http://localhost:<port>/

# Datastar SSE
wrk -t12 -c400 -d10s http://localhost:<port>/sse
```

### Zig (port 8090)

```bash
cd bench
# Threads (default)
zig build -Doptimize=ReleaseFast
./zig-out/bin/bench

# Fibers
zig build -Doptimize=ReleaseFast -Denable_fibers=true
./zig-out/bin/bench
```

### Go (port 8093)

```bash
cd bench/datastar-go/cmd/bench
go run .
```

### C# (port 8091)

```bash
cd bench/datastar-dotnet/benchmarks/StarFederation.Datastar.WrkBench
dotnet run -c Release
```

## Results

See [bench/README.md](bench/README.md) for the latest numbers.
