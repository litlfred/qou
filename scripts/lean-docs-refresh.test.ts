import { describe, expect, test } from "bun:test";
import { cheapestFirst, currentModules, declaresSomething, importsOf, withShimsFollowed } from "./lean-docs-refresh.ts";

describe("lean-docs-refresh", () => {
  test("importsOf reads plain, public and meta imports", () => {
    expect(importsOf("import A.B\npublic import C\npublic meta import all D.E\n-- import no\n/-- import prose -/\n")).toEqual(["A.B", "C", "D.E"]);
  });

  test("declaresSomething tells a module from an import shim", () => {
    expect(declaresSomething("import A\n/-! the theorem moved to A -/\n")).toBe(false);
    expect(declaresSomething("import A\n@[simp] private theorem x : True := trivial\n")).toBe(true);
    expect(declaresSomething("noncomputable def y := 1\n")).toBe(true);
  });

  test("withShimsFollowed replaces an import shim by what it imports", () => {
    const src: Record<string, string> = { old: "import moved\n", moved: "theorem x : True := trivial\n", kept: "def y := 1\n" };
    expect(withShimsFollowed(["old", "kept", "gone"], (m) => src[m])).toEqual(["kept", "moved"]);
  });

  test("cheapestFirst takes the target needing the fewest uncompiled modules, counting those already queued", () => {
    const graph: Record<string, string[]> = { ready: ["Mathlib.X"], small: ["a"], a: [], big: ["b", "c", "d"], b: [], c: [], d: [], rides: ["b", "c", "d", "big"], loop: ["loop"] };
    const order = cheapestFirst(["rides", "big", "small", "ready", "loop"], (m) => graph[m], new Set(["ready"]));
    expect(order).toEqual(["ready", "loop", "small", "big", "rides"]);
  });

  test("currentModules keeps what Lake replays and drops what is out of date", () => {
    const log = ["✔ [1/5] Replayed QOU.A", "⚠ [2/5] Replayed QOU.B", "warning: QOU/B.lean:1:1: x", "✔ [3/5] Ran QOU.C", "✔ [4/5] Built QOU.D (1.2s)", "✖ [5/5] Building QOU.E", "error: target is out-of-date and needs to be rebuilt"].join("\n");
    expect([...currentModules(log)].sort()).toEqual(["QOU.A", "QOU.B", "QOU.D"]);
  });
});
