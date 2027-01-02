import { describe, expect, test } from "bun:test";
import { added } from "./voice-leak-diff";
import type { LeakHit } from "./voice-leak-audit";

const hit = (cls: LeakHit["cls"], sub: string, text: string, advisory = false): LeakHit =>
  ({ cls, criterion: "x", sub, line: 1, text, advisory }) as LeakHit;

describe("voice-leak diff", () => {
  test("a new block's hits are all new", () => {
    expect(added([], [hit("L1", "lean-word", "Lean")])).toHaveLength(1);
  });
  test("a hit that was there, or was replaced by one of its kind, is not new", () => {
    const base = [hit("L3", "we", "we")];
    expect(added(base, [hit("L3", "we", "We")])).toHaveLength(0);
  });
  test("reports the added name, not the old one", () => {
    const old = hit("L2", "decl-name", "old_name");
    expect(added([old], [hit("L2", "decl-name", "new_name"), old]).map((h) => h.text)).toEqual(["new_name"]);
  });
  test("reading-order and advisory hits are ignored", () => {
    expect(added([], [hit("L4", "forward-link", "x"), hit("L1", "formalise", "x", true)])).toHaveLength(0);
  });
  test("newly added L5:audit-meta hits are reported", () => {
    expect(added([], [hit("L5", "audit-meta", "ledger")])).toHaveLength(1);
  });
});
