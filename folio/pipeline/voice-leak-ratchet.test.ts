import { describe, expect, test } from "bun:test";
import { compare, filterCountsByDirs, filterCountsByFiles, shrink, type Counts } from "./voice-leak-ratchet";

const base: Counts = { "a.md": { "L3:we": 2, "L2:fqn": 1 }, "b.md": { "L1:lean-word": 1 } };

describe("voice-leak-ratchet", () => {
  test("unchanged counts pass", () => {
    expect(compare(base, base).grown).toEqual([]);
  });
  test("a count above baseline fails", () => {
    const v = compare(base, { ...base, "a.md": { "L3:we": 3, "L2:fqn": 1 } });
    expect(v.grown).toEqual(["a.md  L3:we: 2 -> 3"]);
  });
  test("a new file with a leak fails", () => {
    expect(compare(base, { ...base, "c.md": { "L3:our": 1 } }).grown).toEqual(["c.md  L3:our: 0 -> 1"]);
  });
  test("a new sub-kind in a known file fails", () => {
    expect(compare(base, { ...base, "b.md": { "L1:lean-word": 1, "L2:decl-name": 1 } }).grown.length).toBe(1);
  });
  test("drained counts pass and are reported", () => {
    const v = compare(base, { "a.md": { "L3:we": 1 } });
    expect(v.grown).toEqual([]);
    expect(v.drained.length).toBe(3);
  });
  test("shrink never raises and never adds", () => {
    const s = shrink(base, { "a.md": { "L3:we": 5 }, "c.md": { "L3:our": 4 } });
    expect(s).toEqual({ "a.md": { "L3:we": 2 } });
  });
  test("L5 convention-c, z-c, and audit-meta sub-kinds fail against empty baseline", () => {
    const v = compare({}, { "d.md": { "L5:convention-c": 1, "L5:z-c": 2, "L5:audit-meta": 3 } });
    expect(v.grown).toEqual([
      "d.md  L5:convention-c: 0 -> 1",
      "d.md  L5:z-c: 0 -> 2",
      "d.md  L5:audit-meta: 0 -> 3",
    ]);
  });
  test("filterCountsByDirs and filterCountsByFiles scope multi-volume counts cleanly", () => {
    const multi: Counts = {
      "folio/meqou-foundations/ch/a.md": { "L5:audit-meta": 1 },
      "folio/meqou-standard-model/ch/b.md": { "L5:audit-meta": 2 },
    };
    expect(filterCountsByDirs(multi, ["folio/meqou-standard-model"])).toEqual({
      "folio/meqou-standard-model/ch/b.md": { "L5:audit-meta": 2 },
    });
    expect(filterCountsByFiles(multi, new Set(["folio/meqou-foundations/ch/a.md"]))).toEqual({
      "folio/meqou-foundations/ch/a.md": { "L5:audit-meta": 1 },
    });
  });
});
