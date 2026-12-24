/**
 * Guard for `paper-commentary-audit.ts`. Positives are the verbatim passages
 * found in chapters 1-2 on 2026-10-11; negatives are the forms the audit must
 * leave alone (a Lean declaration named in a link, mathematics, the one brief
 * status remark an open conjecture is allowed).
 */
import { describe, expect, it } from "bun:test";
import { scanCommentary } from "./paper-commentary-audit";

const crit = (src: string, ctx = {}) =>
  scanCommentary(src, ctx).filter((h) => !h.advisory).map((h) => h.criterion);

describe("positives (found in chapters 1-2)", () => {
  it("formalisation bookkeeping", () => {
    expect(crit("(`QOU.X.assoc_pentagon`, sorry-free).")).toContain("commentary-formal-status");
    expect(crit("The implication above is established in narrative here and is not formalised.")).toContain("commentary-formal-status");
    expect(crit("pending shuffle-Hopf infrastructure absent from Mathlib")).toContain("commentary-formal-status");
  });
  it("corpus history and superseded internal prototypes", () => {
    expect(crit("This axiom is what earlier drafts asserted, less directly.")).toContain("commentary-corpus-history");
    expect(crit("an earlier formulation derived \"which subgroup\"")).toContain("commentary-corpus-history");
    expect(crit("Earlier statements of this definition wrote $\\epsilon$ as …")).toContain("commentary-corpus-history");
    expect(
      crit("improving on an earlier one-dimensional chain that under-predicted heavy binding by 69%"),
    ).toContain("commentary-corpus-history");
    expect(crit("The older muon relation is kept as an alternative.")).toContain("commentary-corpus-history");
    expect(crit("replacing an earlier two-parameter ansatz with a single trace")).toContain(
      "commentary-corpus-history",
    );
  });
  it("repository furniture", () => {
    expect(crit("Both rows are proved in\n`lean/QOU/BraidsAndKnots/Foo.lean`")).toContain("commentary-repo-ref");
    expect(crit("tracked in bean `qou-ab12`")).toContain("commentary-repo-ref");
    expect(crit("see docs/audits/2026-01-01-x.md")).toContain("commentary-repo-ref");
  });
  it("provenance and agent speech", () => {
    expect(crit("measured on 2026-08-30 at 70 dps")).toContain("commentary-provenance");
    expect(crit("an agent found that this session")).toContain("commentary-agent");
  });
});

describe("negatives", () => {
  it("a retraction map is mathematics, not corpus history (#14449)", () => {
    expect(crit("with ascent $\\ell_n$ and retraction $r_n \\colon A_{n+1} \\to A_n$")).not.toContain("commentary-corpus-history");
    expect(crit("ascent preserves units and retraction preserves counits")).not.toContain("commentary-corpus-history");
    expect(crit("A retraction always splits off its section.")).not.toContain("commentary-corpus-history");
    expect(crit("This claim needed a retraction.")).toContain("commentary-corpus-history");
    expect(crit("the retraction of the claim followed")).toContain("commentary-corpus-history");
  });

  it("a linked Lean declaration name is not a repo ref", () => {
    expect(crit("[`QOU.X.thm`](../lean/QOU/X/Thm.lean) proves the biconditional.")).toEqual([]);
  });
  it("mathematics in math mode and fences is ignored", () => {
    expect(crit("$\\text{sorry-free}$\n```tex\nearlier version\n```")).toEqual([]);
  });
  it("plain mathematics and cited external literature failures", () => {
    expect(crit("The pair $(\\mathrm{ev}, \\mathrm{coev})$ exhibits $A$ as its own dual.")).toEqual([]);
    expect(
      crit("unlike Thomson's earlier vortex-atom model \\cite{thomson1867vortexatoms}, which was abandoned by 1900"),
    ).toEqual([]);
    expect(crit("in an earlier model of Faddeev and Niemi \\cite{faddeevniemi1997}")).toEqual([]);
  });
});

describe("open-conjecture brief-status exception", () => {
  const brief = "The analytic relation at $q \\neq 1$ remains open.";
  it("passes silently in a conjecture block", () => {
    expect(scanCommentary(brief, { kind: "conjecture" })).toEqual([]);
  });
  it("is advisory, not failing, outside a conjecture", () => {
    const hits = scanCommentary(brief, { kind: "remark" });
    expect(hits.length).toBe(1);
    expect(hits[0]!.advisory).toBe(true);
  });
  it("fails when the status remark is not brief", () => {
    const long = Array(4).fill("This step remains open.").join(" ");
    expect(crit(long, { kind: "conjecture" })).toContain("commentary-open-status");
  });
});

describe("fenced front-matter meta chapters", () => {
  const { mkdtempSync, mkdirSync, rmSync, writeFileSync } = require("node:fs");
  const { join } = require("node:path");
  const { FENCED_CHAPTERS, walk } = require("./paper-commentary-audit");
  it("exempts authors-note from directory and file walks", () => {
    expect(FENCED_CHAPTERS.has("authors-note")).toBe(true);
    const tmp = mkdtempSync(join(process.cwd(), "folio/.tmp-commentary-test-"));
    try {
      mkdirSync(join(tmp, "authors-note"), { recursive: true });
      mkdirSync(join(tmp, "ch1"), { recursive: true });
      writeFileSync(join(tmp, "authors-note/note.md"), "See `computations/foo.py`.\n");
      writeFileSync(join(tmp, "ch1/block.md"), "Clean mathematical statement.\n");
      const out: string[] = [];
      walk(tmp, out);
      expect(out).toEqual([join(tmp, "ch1/block.md")]);
      const directOut: string[] = [];
      walk(join(tmp, "authors-note/note.md"), directOut);
      expect(directOut).toEqual([]);
    } finally {
      rmSync(tmp, { recursive: true, force: true });
    }
  });
});

describe("derivation-status wording (qou-ss52)", () => {
  const status = (src: string, ctx = {}) =>
    scanCommentary(src, ctx).filter((h) => h.criterion === "commentary-derivation-status");

  it("reports progress wording as advisory", () => {
    for (const src of [
      "The muon-ratio pin is **on hold** pending rederivation of the period factor.",
      "values withdrawn pending a re-derivation of $q^{*}$",
      "The coefficient in the coupling remains a near-match fit.",
      "Together with the recursion, this closes the categorical-chain derivation at every order.",
      "This closes the gap.",
      "Such a bound would prove the statement.",
      "a secondary diagnostic at production level",
    ]) {
      const hits = status(src, { kind: "remark" });
      expect(hits.length).toBeGreaterThan(0);
      expect(hits.every((h) => h.advisory)).toBe(true);
    }
  });
  it("is silent in a conjecture context", () => {
    expect(status("This closes the gap.", { kind: "conjecture" })).toEqual([]);
  });
  it("fails a proof deferred via sorry, also in a conjecture", () => {
    const hits = status("The last step is deferred via sorry.", { kind: "conjecture" });
    expect(hits.length).toBe(1);
    expect(hits[0]!.advisory).toBeUndefined();
  });
  it("accepts the agreed predicate for an unproved statement (owner, 2026-12-20)", () => {
    expect(status("Whether it is a binding channel is pending.", { kind: "remark" })).toEqual([]);
  });
  it("leaves mathematics and algorithm wording alone", () => {
    expect(status("the partial trace, which closes only the last strand $V$")).toEqual([]);
    expect(status("which closes to the negative Hopf link")).toEqual([]);
    expect(status("When a pending term collides with a stable term, the stable and pending pools merge.")).toEqual([]);
  });
});
