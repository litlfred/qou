/**
 * Guard for `voice-leak-audit.ts`. Positives are verbatim passages from the
 * 2026-11-20 measurement samples; negatives are the false positives that
 * sample found (now exempt or advisory) and forms the audit must leave alone.
 */
import { describe, expect, it } from "bun:test";
import { classifyCode, scanText } from "./voice-leak-audit";

const failing = (src: string, opts = {}) =>
  scanText(src, opts).filter((h) => !h.advisory).map((h) => `${h.cls}:${h.sub}`);

describe("L1 lean-prose", () => {
  it("talk about the formalisation fails", () => {
    expect(failing("Two consequences are proved unconditionally in the Lean formalization.")).toContain("L1:lean-word");
    expect(failing("## Lean structure")).toContain("L1:lean-heading");
    expect(failing("The arithmetic of items 1--4 is machine-checked.")).toContain("L1:proof-assistant");
    expect(failing("absent from the Mathlib API")).toContain("L1:mathlib");
  });
  it("'formalised' / 'formalization' stay advisory only", () => {
    for (const src of ["The bound is formalised.", "prior to full chiral loop formalization", "the shadow formalize-first gate"]) {
      const h = scanText(src);
      expect(h.map((x) => x.sub)).toEqual(["formalise"]);
      expect(h[0]!.advisory).toBe(true);
    }
  });
  it("active 'formalises <object>' is ordinary English (2026-12-14 jargon audit, owner default 3)", () => {
    for (const src of [
      'This formalises "faster-than-viscous growth".',
      "The LP dual formalises the repulsion-minimisation principle as a linear program.",
      "Formalising adjacency between successive aeons, the functor",
      "A single ambient ring is necessary to formalize this relation algebraically.",
      "This section formalizes that pattern.",
    ]) expect(scanText(src)).toEqual([]);
    expect(failing("The bound is formalised in Lean.")).toContain("L1:lean-word");
  });
  it("lowercase 'lean' and math are ignored", () => {
    expect(failing("a lean argument; $\\mathrm{Lean}$")).toEqual([]);
  });
});

describe("L2 lean-ident (backticked spans the platform strips)", () => {
  it("classifies the sample's forms", () => {
    expect(classifyCode("QOU.QBeta.lam_le_one_of_pow_bounded")).toBe("fqn");
    expect(classifyCode("SU2EmergenceRankForced.lean")).toBe("lean-file");
    expect(classifyCode("def:quantum-universe")).toBe("block-id");
    expect(classifyCode("dimQK0_eq_evDimQ_chernCharacter")).toBe("decl-name");
    expect(classifyCode("su2Character_one")).toBe("decl-name");
    expect(classifyCode("HochschildZero R A")).toBe("typeclass");
    expect(classifyCode("CommRing")).toBe("typeclass");
    expect(classifyCode("[Add H]")).toBe("typeclass");
    expect(classifyCode("binding_canonical.py")).toBe("repo-file");
  });
  it("leaves TeX, single words and numbers alone", () => {
    for (const s of ["\\sigma_i", "q", "x", "3,558", "sigma", "R-I"]) expect(classifyCode(s)).toBeNull();
  });
  it("a fenced block is not prose", () => {
    expect(failing("```lean\ntheorem foo_bar : True := trivial\n```")).toEqual([]);
  });
});

describe("L3 person", () => {
  it("first and second person fail", () => {
    expect(failing("We define the operational entropy as:")).toContain("L3:we");
    expect(failing("It remains conjectural that our specific GS order matches.")).toContain("L3:our");
    expect(failing("for the reader who prefers geometry")).toContain("L3:the reader");
  });
  it("Roman numerals and 'US' are not pronouns", () => {
    expect(failing("Regime I and Type I; Part I; the US convention")).toEqual([]);
  });
  it("the CKM index us is not a pronoun, even in display math that spans lines (owner default 3, 2026-12-14)", () => {
    expect(failing("N_{ud}^2 + N_{us}^2 + N_{ub}^2 = D^2, \\qquad V_{us,\\mathrm{num}}^2(q)")).toEqual([]);
    expect(failing("the ratio V_us and |V_{ us }|")).toEqual([]);
    expect(failing("which gives us the bound")).toContain("L3:us");
  });
  it("person inside a quotation is the quoted author's, not the paper's", () => {
    expect(failing('Heisenberg wrote that "what we observe is not nature in itself".')).toEqual([]);
    expect(failing('> “We may assume the existence of an ether.”')).toEqual([]);
    expect(failing('Wigner, a "wonderful gift", which we keep.')).toContain("L3:we");
  });
  it("agentic / lecturer second-person imperatives fail (owner ruling 2026-12-17, #15407)", () => {
    expect(failing("Notice what has *not* happened yet: nothing has been counted.")).toContain("L3:notice what has not happened");
    expect(failing("Notice how the off-diagonal terms cancel.")).toContain("L3:notice how");
    expect(failing("Pause and check the characteristic polynomial.")).toContain("L3:pause and");
  });
});

describe("L4 premature q", () => {
  it("q tokens fail when premature", () => {
    expect(failing("its rigid trace is $\\mathrm{SU}_q(2)$", { premature: true })).toContain("L4:premature-su_q");
    expect(failing("$\\dim_q [V_n] = [n+1]_q$", { premature: true })).toContain("L4:premature-q-integer");
  });
  it("the scanner option still marks them advisory, and is silent where q is introduced", () => {
    expect(failing("$[2]_q$", { premature: true, prematureAdvisory: true })).toEqual([]);
    expect(failing("$[2]_q$")).toEqual([]);
  });
  it("TeX macros containing q are not the symbol q", () => {
    expect(failing("$a \\quad b \\equiv c$", { premature: true })).toEqual([]);
  });
});

describe("owner rulings 2a/3a/1b (exemption sets)", () => {
  const { CODE_BY_DESIGN, REFERENCE_TABLES } = require("./voice-leak-audit");
  it("names the code-by-design and reference chapters", () => {
    expect(CODE_BY_DESIGN.has("appendix-mass-binding-algorithms")).toBe(true);
    expect(CODE_BY_DESIGN.has("appendix-formalisation-notes")).toBe(true);
    for (const c of ["glossary", "notation", "index-of-definitions"]) expect(REFERENCE_TABLES.has(c)).toBe(true);
    expect(require("./voice-leak-audit").REFERENCE_TABLE_BLOCKS.has("introduction/accuracy-dashboard")).toBe(true);
  });
});

describe("owner default 3, 2026-12-14 (an index table's Lean column)", () => {
  const { isLeanColumnHeader } = require("./voice-leak-audit");
  it("exempts the header row only, not a row or a sentence that says Lean", () => {
    expect(isLeanColumnHeader("| Label | Title | Chapter | Lean |", "|-------|-------|---------|------|")).toBe(true);
    expect(isLeanColumnHeader("| Definition | Title | Chapter | Lean |", "|---|:--|---|---|")).toBe(true);
    expect(isLeanColumnHeader("| Label | Title | Chapter | Lean |", "| [def:x](#def:x) | X | ch | yes |")).toBe(false);
    expect(isLeanColumnHeader("| def:x | proved in Lean |", "|---|---|")).toBe(false);
    expect(isLeanColumnHeader("The Lean column lists the declarations.", "")).toBe(false);
  });
});

describe("owner ruling 2026-11-20 (every chapter is strict)", () => {
  const { mkdtempSync, mkdirSync, rmSync, writeFileSync } = require("node:fs");
  const { join, relative } = require("node:path");
  const { audit, discoverPaperDirs } = require("./voice-leak-audit");
  it("no L4 hit in any chapter is advisory (live corpus + multi-chapter fixture)", async () => {
    const dirs = discoverPaperDirs();
    expect(dirs.length).toBeGreaterThanOrEqual(5);
    const { reports } = await audit(dirs[0]!, new Set(["L4"]));
    const advisory = reports.flatMap((r: any) => r.hits).filter((h: any) => h.advisory);
    expect(advisory).toEqual([]);
    const chapters = new Set(reports.map((r: any) => r.chapter));
    expect(chapters.has("introduction")).toBe(false);

    // Synthetic 3-chapter fixture so draining the live corpus to <=1 (or 0) chapters never makes this check vacuous.
    const tmp = mkdtempSync(join(process.cwd(), "folio/.tmp-l4-test-"));
    try {
      for (const ch of ["introduction", "ch-early", "ch-late"]) mkdirSync(join(tmp, ch), { recursive: true });
      const base = tmp.split("/").pop()!;
      writeFileSync(join(tmp, `${base}.ts`), `export default { chapters: [{ dir: "introduction" }, { dir: "ch-early" }, { dir: "ch-late" }] };\n`);
      writeFileSync(join(tmp, "introduction/introduction.ts"), `export default { sections: [{ label: "sec:intro", blocks: ["b0"] }] };\n`);
      writeFileSync(join(tmp, "introduction/b0.ts"), `export default { label: "prose:b0" };\n`);
      writeFileSync(join(tmp, "introduction/b0.md"), `Preview of $q$ and [later](#thm:b3).\n`);
      writeFileSync(join(tmp, "ch-early/ch-early.ts"), `export default { sections: [{ label: "sec:pre", blocks: ["b1"] }, { label: "sec:aether-parameter", blocks: ["b2"] }] };\n`);
      writeFileSync(join(tmp, "ch-early/b1.ts"), `export default { label: "def:b1" };\n`);
      writeFileSync(join(tmp, "ch-early/b1.md"), `Premature $q$ before introduction section.\n`);
      writeFileSync(join(tmp, "ch-early/b2.ts"), `export default { label: "def:b2" };\n`);
      writeFileSync(join(tmp, "ch-early/b2.md"), `Forward [later](#thm:b3).\n`);
      writeFileSync(join(tmp, "ch-late/ch-late.ts"), `export default { sections: [{ label: "sec:late", blocks: ["b3", "b4"] }] };\n`);
      writeFileSync(join(tmp, "ch-late/b3.ts"), `export default { label: "thm:b3" };\n`);
      writeFileSync(join(tmp, "ch-late/b3.md"), `Forward [same-sec](#thm:b4).\n`);
      writeFileSync(join(tmp, "ch-late/b4.ts"), `export default { label: "thm:b4" };\n`);
      writeFileSync(join(tmp, "ch-late/b4.md"), `Clean block.\n`);
      const syn = await audit(relative(process.cwd(), tmp), new Set(["L4"]));
      expect(syn.reports.flatMap((r: any) => r.hits).filter((h: any) => h.advisory)).toEqual([]);
      const synChapters = new Set(syn.reports.map((r: any) => r.chapter));
      expect(synChapters.has("introduction")).toBe(false);
      expect(synChapters.size).toBe(2);
    } finally {
      rmSync(tmp, { recursive: true, force: true });
    }
  }, 30_000);
});

describe("owner ruling 2026-11-21 (conditional banners may point ahead)", () => {
  const { bannerLines } = require("./voice-leak-audit");
  it("finds single- and multi-line banners, not ordinary prose", () => {
    expect([...bannerLines("**Proposition (conditional on [X](#conj:x)).**\nbody [Y](#prop:y)")]).toEqual([0]);
    expect([...bannerLines("**Proposition (conditional on\n[X](#conj:x)).**\nbody")]).toEqual([0, 1]);
    expect([...bannerLines("**Conditional on [X](#conj:x).**\nbody [Y](#prop:y)")]).toEqual([0]);
    expect([...bannerLines("**Within a QOU with $2 \\mid \\chi(A)$; conditional on [X](#conj:x).**\nbody")]).toEqual([0]);
    expect([...bannerLines("this is conditional on [X](#conj:x).")]).toEqual([]);
  });
});

describe("owner ruling 2026-11-21 (dim_q is defined in Chapter 1)", () => {
  it("\\dim_q is not a premature q token, other q tokens still are", () => {
    expect(failing("a quantum dimension $\\dim_q(\\lambda)$", { premature: true })).toEqual([]);
    expect(failing("$\\dim_q(\\lambda) = [2]_q$", { premature: true })).toContain("L4:premature-q-integer");
  });
});

describe("owner ruling 2026-11-24 (L5 excised Convention C and z_C)", () => {
  const { FENCED_CHAPTERS, CODE_BY_DESIGN } = require("./voice-leak-audit");
  it("flags Convention C / convention C / C-convention and z_C variants", () => {
    expect(failing("Contrast with Convention C.")).toContain("L5:convention-c");
    expect(failing("Under the excised convention C, the weight vanishes.")).toContain("L5:convention-c");
    expect(failing("In the convention-$C$ normalisation:")).toContain("L5:convention-c");
    expect(failing("The $C$-convention value differs.")).toContain("L5:convention-c");
    expect(failing("where $z_C = q^{1/2}/(q+1)$ and $z_C^2$")).toContain("L5:z-c");
    expect(failing("evaluated at $z_{C}$ or $z_{\\mathrm{C}}$")).toContain("L5:z-c");
  });
  it("leaves lowercase $z_c$ (branch point / crossing modulus), Compton symbols, and ordinary English alone", () => {
    expect(failing("around the branch point $z_c$ and crossing modulus $z_{c}$")).toEqual([]);
    expect(failing("Compton time $t_C$, wavelength $\\lambda_{C,e}$, and center $z_{\\mathrm{CM}}$")).toEqual([]);
    expect(failing("Conventionally, $C > 0$; by convention, $C$ denotes a constant.")).toEqual([]);
  });
  it("exempts authors-note and code-by-design chapters", () => {
    expect(FENCED_CHAPTERS.has("authors-note")).toBe(true);
    expect(CODE_BY_DESIGN.has("appendix-mass-binding-algorithms")).toBe(true);
  });
});

describe("owner ruling 2026-12-17 (L5 expanded internal project jargon, act_X, and Cal_e/Cal_q/Cal_pi)", () => {
  it("flags Convention A/B/D, z_D, \\tau_D, CAL-1..4, prefix \\triangleright_X, whiskering, scope (a)/(b), Stage T0..T5, and anti-fit", () => {
    expect(failing("Evaluated under Convention-D and convention $A$.")).toContain("L5:convention-label");
    expect(failing("The $D$-convention parameter.")).toContain("L5:convention-label");
    expect(failing("At $z_D = q^3/(q^2+1)$ and $z_{\\mathrm{D}}$:")).toContain("L5:z-convention");
    expect(failing("The trace $\\tau_D$ and $\\tau_{A}$ agree.")).toContain("L5:z-convention");
    expect(failing("Fixed by CAL-1, CAL-2, and CAL-3 (no CAL-4).")).toContain("L5:cal-tag");
    expect(failing("With $\\mathrm{CAL\\text{-}2}$ and the no-fourth-CAL rule:")).toContain("L5:cal-tag");
    expect(failing("The prefix action $\\triangleright_X \\colon A \\otimes X \\to X$.")).toContain("L5:prefix-triangle");
    expect(failing("Retracts whiskering along $Y$; whiskered facet cancellation.")).toContain("L5:whisker-prose");
    expect(failing("Excluded under scope (b) and, scope a, the reduction holds.")).toContain("L5:scope-ab");
    expect(failing("Proved at Stage T2 and stage $T_0$.")).toContain("L5:stage-tag");
    expect(failing("Subject to the anti-fit and anti-laundering discipline.")).toContain("L5:anti-fit");
  });
  it("preserves Cal_e/Cal_q/Cal_pi, act_X, binary infix triangles, Bernoulli B_1, Balmer z_B, and link targets", () => {
    expect(failing("Pinned by $(\\mathrm{Cal}_e, \\mathrm{Cal}_q, \\mathrm{Cal}_\\pi)$ with $\\mathfrak{E}_0^{(\\mathrm{cal})}$.")).toEqual([]);
    expect(failing("The action $\\mathrm{act}_X \\colon A \\otimes X \\to X$, $h \\triangleright a$, $a \\triangleleft b$, and $I \\triangleleft R$.")).toEqual([]);
    expect(failing("In this convention $B_1 = -\\tfrac12$, and $\\delta z_{\\mathrm{H}}/\\delta z_{\\mathrm{B}} = -0.7038$.")).toEqual([]);
    expect(failing("See [the Hecke twist trace](#rem:convention-d-is-hecke-twist) and [two-row parity](#prop:qbeta-convention-d-bar-parity).")).toEqual([]);
    expect(failing("Bring surface realization $\\tau_{\\mathcal{B}}$ and thermal stage $T > T_c$.")).toEqual([]);
  });
});

describe("owner ruling 2026-12-01 (an opening introduction may point ahead)", () => {
  const { mkdtempSync, mkdirSync, rmSync, writeFileSync } = require("node:fs");
  const { join, relative } = require("node:path");
  const { audit } = require("./voice-leak-audit");
  it("exempts an introduction only when it opens its section", async () => {
    const tmp = mkdtempSync(join(process.cwd(), "folio/.tmp-intro-test-"));
    try {
      mkdirSync(join(tmp, "ch"), { recursive: true });
      const base = tmp.split("/").pop()!;
      writeFileSync(join(tmp, `${base}.ts`), `export default { chapters: [{ dir: "ch" }] };\n`);
      writeFileSync(join(tmp, "ch/ch.ts"),
        `export default { sections: [{ label: "sec:a", blocks: ["i0", "b1", "i2", "t3"] }] };\n`);
      writeFileSync(join(tmp, "ch/i0.ts"), `export default { label: "prose:i0", meta: { position: "opening" } };\n`);
      writeFileSync(join(tmp, "ch/i0.md"), `This section reaches [the theorem](#thm:t3).\n`);
      writeFileSync(join(tmp, "ch/b1.ts"), `export default { label: "prose:b1" };\n`);
      writeFileSync(join(tmp, "ch/b1.md"), `Forward [the theorem](#thm:t3).\n`);
      writeFileSync(join(tmp, "ch/i2.ts"), `export default { label: "prose:i2", meta: { position: "opening" } };\n`);
      writeFileSync(join(tmp, "ch/i2.md"), `Not first, so still flagged: [the theorem](#thm:t3).\n`);
      writeFileSync(join(tmp, "ch/t3.ts"), `export default { label: "thm:t3" };\n`);
      writeFileSync(join(tmp, "ch/t3.md"), `Clean.\n`);
      const syn = await audit(relative(process.cwd(), tmp), new Set(["L4"]));
      const flagged = new Set(syn.reports.map((r: any) => r.file.split("/").pop()));
      expect(flagged.has("i0.md")).toBe(false);
      expect(flagged.has("b1.md")).toBe(true);
      expect(flagged.has("i2.md")).toBe(true);
    } finally {
      rmSync(tmp, { recursive: true, force: true });
    }
  });
});

describe("owner default 2/3, 2026-12-14 (companion remark, data tables, intros by name)", () => {
  const { mkdtempSync, mkdirSync, rmSync, writeFileSync } = require("node:fs");
  const { join, relative } = require("node:path");
  const { audit } = require("./voice-leak-audit");
  it("exempts only the link to the block right after a statement and its proof", async () => {
    const tmp = mkdtempSync(join(process.cwd(), "folio/.tmp-companion-test-"));
    try {
      mkdirSync(join(tmp, "ch"), { recursive: true });
      const base = tmp.split("/").pop()!;
      const w = (n: string, ts: string, md: string) => {
        writeFileSync(join(tmp, `ch/${n}.ts`), `export default ${ts};\n`);
        writeFileSync(join(tmp, `ch/${n}.md`), md + "\n");
      };
      writeFileSync(join(tmp, `${base}.ts`), `export default { chapters: [{ dir: "ch" }] };\n`);
      writeFileSync(join(tmp, "ch/ch.ts"), `export default { sections: [
        { label: "sec:z", blocks: ["pre"] },
        { label: "sec:a", blocks: ["a-intro", "p", "p-proof", "r", "q", "s"] },
        { label: "sec:b", blocks: ["cat", "cat-t1", "cat-t2", "c", "e", "late-intro", "t"] }] };\n`);
      w("pre", `{ label: "prose:pre" }`, "Plain.");
      w("a-intro", `{ label: "prose:a-intro" }`, "This section reaches [the theorem](#thm:t) and [s](#prop:s).");
      w("p", `{ label: "prop:p" }`, "See [the remark](#rem:r); not [q](#prop:q).");
      w("p-proof", `{ label: "prf:p" }`, "As [the remark](#rem:r) explains.");
      w("r", `{ label: "rem:r" }`, "Remark.");
      w("q", `{ label: "prop:q" }`, "Next is [s](#prop:s), a statement, not a companion.");
      w("s", `{ label: "prop:s" }`, "Its remark is in [the next section](#rem:c).");
      w("cat", `{ label: "rem:cat" }`, "Rows in [t1](#tbl:cat-t1-data), [t2](#tbl:cat-t2-data); then [c](#rem:c).");
      w("cat-t1", `{ label: "tbl:cat-t1-data", uses: ["rem:cat"] }`, "| a |");
      w("cat-t2", `{ label: "tbl:cat-t2-data", uses: ["rem:cat"] }`, "| b |");
      w("c", `{ label: "rem:c" }`, "Clean.");
      w("e", `{ label: "rem:e" }`, "Clean.");
      w("late-intro", `{ label: "prose:late-intro" }`, "Not first in its section: [t](#thm:t).");
      w("t", `{ label: "thm:t" }`, "Clean.");
      const syn = await audit(relative(process.cwd(), tmp), new Set(["L4"]));
      const hits = syn.reports.flatMap((r: any) => r.hits.map((h: any) => `${r.file.split("/").pop()}->${h.text}`)).sort();
      expect(hits).toEqual([
        "cat.md->rem:c", "late-intro.md->thm:t", "p.md->prop:q", "q.md->prop:s", "s.md->rem:c",
      ]);
    } finally {
      rmSync(tmp, { recursive: true, force: true });
    }
  });
});

describe("owner card 2026-12-14 23:42Z (checker fixes for subsection intros)", () => {
  const { mkdtempSync, mkdirSync, rmSync, writeFileSync } = require("node:fs");
  const { join, relative } = require("node:path");
  const { audit } = require("./voice-leak-audit");
  const run = async (manifest: string, blocks: [string, string, string][]) => {
    const tmp = mkdtempSync(join(process.cwd(), "folio/.tmp-ssec-test-"));
    try {
      mkdirSync(join(tmp, "ch"), { recursive: true });
      const base = tmp.split("/").pop()!;
      writeFileSync(join(tmp, `${base}.ts`), `export default { chapters: [{ dir: "ch" }] };\n`);
      writeFileSync(join(tmp, "ch/ch.ts"), `export default ${manifest};\n`);
      for (const [n, ts, md] of blocks) {
        writeFileSync(join(tmp, `ch/${n}.ts`), `export default ${ts};\n`);
        writeFileSync(join(tmp, `ch/${n}.md`), md + "\n");
      }
      const syn = await audit(relative(process.cwd(), tmp), new Set(["L4"]));
      return syn.reports.flatMap((r: any) => r.hits.map((h: any) => `${r.file.split("/").pop()}->${h.text}`)).sort();
    } finally {
      rmSync(tmp, { recursive: true, force: true });
    }
  };
  it("1. an ssec opening intro may point ahead within its subsection only", async () => {
    expect(await run(`{ sections: [
        { label: "ssec:a", blocks: ["a0", "a1"] },
        { label: "ssec:b", blocks: ["b-intro", "b1", "b2-intro", "b3"] },
        { label: "ssec:c", blocks: ["c1"] }] }`, [
      ["a0", `{ label: "rem:a0" }`, "Clean."],
      ["a1", `{ label: "rem:a1" }`, "Clean."],
      ["b-intro", `{ label: "ssec:b", meta: { position: "opening" } }`, "Builds [b3](#conj:b3); then [c1](#thm:c1)."],
      ["b1", `{ label: "rem:b1" }`, "Not an intro: [b3](#conj:b3)."],
      ["b2-intro", `{ label: "prose:b2" }`, "Second intro mid-subsection: [b3](#conj:b3)."],
      ["b3", `{ label: "conj:b3" }`, "Clean."],
      ["c1", `{ label: "thm:c1" }`, "Clean."],
    ])).toEqual(["b-intro.md->thm:c1", "b1.md->conj:b3", "b2-intro.md->conj:b3"]);
  });
  it("2. a section intro after the chapter's opening intro opens its section; others do not", async () => {
    expect(await run(`{ sections: [
        { label: "sec:net", blocks: ["ch-intro", "regimes-intro", "net-intro", "other-intro", "t"] }] }`, [
      ["ch-intro", `{ label: "sec:ch-intro", meta: { position: "opening" } }`, "Clean."],
      ["regimes-intro", `{ label: "sec:regimes" }`, "Not named after the section: [t](#thm:t)."],
      ["net-intro", `{ label: "sec:net-preamble" }`, "This section reaches [t](#thm:t)."],
      ["other-intro", `{ label: "sec:other" }`, "Not named after it either: [t](#thm:t)."],
      ["t", `{ label: "thm:t" }`, "Clean."],
    ])).toEqual(["other-intro.md->thm:t", "regimes-intro.md->thm:t"]);
    // named after its section, but a non-intro block comes first: mid-section, still flagged
    expect(await run(`{ sections: [
        { label: "sec:net", blocks: ["ch-intro", "x", "net-intro", "t"] }] }`, [
      ["ch-intro", `{ label: "sec:ch-intro", meta: { position: "opening" } }`, "Clean."],
      ["x", `{ label: "rem:x" }`, "Clean."],
      ["net-intro", `{ label: "sec:net-preamble" }`, "Mid-section: [t](#thm:t)."],
      ["t", `{ label: "thm:t" }`, "Clean."],
    ])).toEqual(["net-intro.md->thm:t"]);
  });
  it("3. a figure and its own simulator may link each other; other displays may not", async () => {
    expect(await run(`{ sections: [
        { label: "sec:a", blocks: ["net-depth2-figure", "net-sim", "other-figure", "netx-sim"] }] }`, [
      ["net-depth2-figure", `{ label: "fig:net-depth2" }`, "Try [the simulator](#sim:net); not [other](#fig:other)."],
      ["net-sim", `{ label: "sim:net" }`, "Clean."],
      ["other-figure", `{ label: "fig:other" }`, "Not a sibling: [netx](#sim:netx)."],
      ["netx-sim", `{ label: "sim:netx" }`, "Clean."],
    ])).toEqual(["net-depth2-figure.md->fig:other", "other-figure.md->sim:netx"]);
  });
});

describe("2026-12-31 (5-volume discovery + L5:audit-meta internal audit/meta-drafting prose)", () => {
  const { mkdtempSync, mkdirSync, rmSync, writeFileSync } = require("node:fs");
  const { join, relative } = require("node:path");
  const { audit, discoverPaperDirs, DEFAULT_PAPER_DIRS } = require("./voice-leak-audit");

  it("discovers all 5 split meqou-* volumes in canonical reading order", () => {
    expect(discoverPaperDirs()).toEqual([...DEFAULT_PAPER_DIRS]);
  });

  it("flags internal audit, workflow, and meta-drafting prose under L5:audit-meta", () => {
    const samples = [
      "This PrimEx-II audit confirms the scaling.",
      "The six unwanted terms are classified below.",
      "A consolidated ledger records every open status.",
      "Under transparent accounting the residual stays open.",
      "An honest obstruction blocks tree-level closure.",
      "The honest gap persists at two loops.",
      "Landed in Wave 8 and Mission 11.",
      "Completed in Pillar 4B, Pillar T13, Target 3, and Cluster 2.",
      "Evaluated on Arm A and Arm 6 with no arm selected.",
      "See PR #21859 and bean qou-afb4 for details.",
      "Zero fake retirements are permitted.",
      "Higher-order chiral mixing is quarantined explicitly.",
      "Protected by the draining ratchet and strangler guard.",
      "Recorded on the accuracy scorecard from a fresh worktree.",
    ];
    for (const s of samples) {
      expect(failing(s)).toContain("L5:audit-meta");
    }
  });

  it("preserves legitimate physics/math vocabulary, link targets, quotes, and math spans", () => {
    const clean = [
      "The spectral gap remains strictly positive across every sector.",
      "A cohomological obstruction lies in $H^2(A, A)$.",
      "This conjecture is stated in the formal mathematical register.",
      "A Brownian ratchet, thermal ratchet, or molecular ratchet requires broken symmetry.",
      "The spiral arm and lever arm enter the cluster expansion around Abell 2744 cluster.",
      "The charge lives on the fibre ([what a lepton word carries](#meqou-annexes:rem:lepton-word-gauge-ledger)).",
      "Quoting the remark: \"an honest gap in the earlier audit\" is quoted speech.",
    ];
    for (const s of clean) {
      expect(failing(s)).toEqual([]);
    }
  });

  it("honors FENCED_CHAPTERS, CODE_BY_DESIGN, and onlyFiles scoping", async () => {
    const tmp = mkdtempSync(join(process.cwd(), "folio/.tmp-l5-audit-meta-"));
    try {
      for (const ch of ["authors-note", "appendix-mass-binding-algorithms", "ch-body"]) {
        mkdirSync(join(tmp, ch), { recursive: true });
      }
      const base = tmp.split("/").pop()!;
      writeFileSync(
        join(tmp, `${base}.ts`),
        `export default { chapters: [{ dir: "authors-note" }, { dir: "appendix-mass-binding-algorithms" }, { dir: "ch-body" }] };\n`,
      );
      writeFileSync(join(tmp, "authors-note/authors-note.ts"), `export default { sections: [{ label: "sec:an", blocks: ["an"] }] };\n`);
      writeFileSync(join(tmp, "authors-note/an.ts"), `export default { label: "prose:an" };\n`);
      writeFileSync(join(tmp, "authors-note/an.md"), `Scorecard and audit ledger in authors-note.\n`);

      writeFileSync(join(tmp, "appendix-mass-binding-algorithms/appendix-mass-binding-algorithms.ts"), `export default { sections: [{ label: "sec:app", blocks: ["ap"] }] };\n`);
      writeFileSync(join(tmp, "appendix-mass-binding-algorithms/ap.ts"), `export default { label: "prose:ap" };\n`);
      writeFileSync(join(tmp, "appendix-mass-binding-algorithms/ap.md"), `Audit ledger in code-by-design appendix.\n`);

      writeFileSync(join(tmp, "ch-body/ch-body.ts"), `export default { sections: [{ label: "sec:body", blocks: ["b1", "b2"] }] };\n`);
      writeFileSync(join(tmp, "ch-body/b1.ts"), `export default { label: "rem:b1" };\n`);
      writeFileSync(join(tmp, "ch-body/b1.md"), `This ledger notes an honest obstruction.\n`);
      writeFileSync(join(tmp, "ch-body/b2.ts"), `export default { label: "rem:b2" };\n`);
      writeFileSync(join(tmp, "ch-body/b2.md"), `Clean mathematical statement with spectral gap.\n`);

      const relDir = relative(process.cwd(), tmp);
      const full = await audit(relDir, new Set(["L5"]));
      expect(full.reports.map((r: any) => r.file)).toEqual([`${relDir}/ch-body/b1.md`]);
      expect(full.reports[0]!.hits.map((h: any) => `${h.cls}:${h.sub}`)).toEqual(["L5:audit-meta", "L5:audit-meta"]);

      const scoped = await audit(relDir, new Set(["L5"]), new Set([`${relDir}/ch-body/b2.md`]));
      expect(scoped.scanned).toBe(1);
      expect(scoped.reports).toEqual([]);
    } finally {
      rmSync(tmp, { recursive: true, force: true });
    }
  });
});
