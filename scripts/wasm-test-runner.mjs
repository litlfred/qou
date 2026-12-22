#!/usr/bin/env node
// Runs one wasm32-wasip1 test binary under Node's WASI. Cargo calls it as a runner:
//   rustup target add wasm32-wasip1
//   CARGO_TARGET_WASM32_WASIP1_RUNNER="node --no-warnings $PWD/scripts/wasm-test-runner.mjs" \
//     cargo test --target wasm32-wasip1 -p qou-modular
import { readFile } from "node:fs/promises";
import { WASI } from "node:wasi";

const [file, ...args] = process.argv.slice(2);
if (!file) {
  console.error("usage: wasm-test-runner.mjs <file.wasm> [test args]");
  process.exit(2);
}
const wasi = new WASI({ version: "preview1", args: [file, ...args], env: {}, preopens: {}, returnOnExit: true });
const { instance } = await WebAssembly.instantiate(await readFile(file), wasi.getImportObject());
process.exit(wasi.start(instance));
