import { describe, expect, test } from "bun:test";
import { mkdtempSync, mkdirSync, rmSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { scanNarrativeBlock } from "./negative-voice-audience-audit";
import { resolveBlockSubjectAudience } from "../schema/subject-audiences";

function withTmp(fn: (dir: string) => void) {
  const d = mkdtempSync(join(tmpdir(), "qou-nvqa-"));
  try {
    fn(d);
  } finally {
    rmSync(d, { recursive: true, force: true });
  }
}

describe("negative-voice-audience-audit", () => {
  test("resolves QOU chapters and sibling papers to their subject-matter audiences", () => {
    expect(
      resolveBlockSubjectAudience("folio/quantum-observable-universe/braids-and-knots/hecke-algebra.md"),
    ).toEqual(["mathematician"]);
    expect(
      resolveBlockSubjectAudience("folio/quantum-observable-universe/observations/lepton-comparison.md"),
    ).toEqual(["physicist"]);
    expect(resolveBlockSubjectAudience("folio/visualizer/overview/viz-intro.md")).toEqual([
      "scientific-visualization-user",
    ]);
    expect(
      resolveBlockSubjectAudience(
        "folio/quantum-observable-universe/appendix-mass-binding-algorithms/alg-contract.md",
      ),
    ).toEqual(["software-engineer"]);
  });

  test("catches agent-to-author, agent-to-editor, and agent-to-coder discussions and audit-update warnings", () => {
    withTmp((dir) => {
      const md = join(dir, "leak.md");
      const ts = join(dir, "leak.ts");
      writeFileSync(ts, `export default remark({ label: "rem:leak", title: "Clean title" });\n`);
      writeFileSync(
        md,
        [
          "Per owner ruling, the trace normalization is fixed; in the backup model the ruled electron differs.",
          "This block was moved out of chapter 4 during the editorial pass; earlier drafts argued the opposite.",
          "The producer script avoids float64 in the test suite; see `computations/foo.witness.json`.",
          "The residual was updated after the audit and reconciled against the witness.",
        ].join("\n"),
      );
      const hits = scanNarrativeBlock(md, { audienceOverride: ["physicist"] });
      expect(hits.some((h) => h.sub === "agent-to-author" && h.result === "fail")).toBe(true);
      expect(hits.some((h) => h.sub === "agent-to-editor" && h.result === "fail")).toBe(true);
      expect(hits.some((h) => h.sub === "agent-to-coder" && h.result === "fail")).toBe(true);
      expect(hits.some((h) => h.criterion === "voice-agent-audit-update" && h.result === "warn")).toBe(true);

      // Ordinary mathematical "ruled out" and cited external historical models must NOT false-positive.
      writeFileSync(md, "A three-dimensional self-dual representation is ruled out by Frobenius--Schur parity.\n");
      expect(scanNarrativeBlock(md, { audienceOverride: ["mathematician"] })).toEqual([]);

      writeFileSync(
        md,
        "Unlike Thomson's earlier vortex-atom model \\cite{thomson1867vortexatoms}, closed braids act over $\\mathbb{Q}(q)$.\n",
      );
      expect(scanNarrativeBlock(md, { audienceOverride: ["physicist"] })).toEqual([]);

      // Self-referential older/superseded failures of the current paper MUST fail.
      writeFileSync(
        md,
        "Three-dimensional routing binds helium-4, improving on an earlier one-dimensional chain that under-predicted heavy binding by 69%.\n",
      );
      expect(
        scanNarrativeBlock(md, { audienceOverride: ["physicist"] }).some(
          (h) => h.sub === "agent-to-editor" && h.result === "fail",
        ),
      ).toBe(true);
    });
  });

  test("enforces subject-matter audience register for physicist, mathematician, and digital-health-technician", () => {
    withTmp((dir) => {
      const md = join(dir, "reg.md");
      const ts = join(dir, "reg.ts");
      writeFileSync(ts, `export default prose({ label: "ops-reg" });\n`);
      writeFileSync(
        md,
        "Before cold-chain dispatch, you must verify the batch lot number in the immunization registry.\n",
      );
      // Passes for digital-health-technician, fails second-person imperative for mathematician
      expect(scanNarrativeBlock(md, { audienceOverride: ["digital-health-technician"] })).toEqual([]);
      expect(
        scanNarrativeBlock(md, { audienceOverride: ["mathematician"] }).some(
          (h) => h.criterion === "voice-subject-audience",
        ),
      ).toBe(true);

      // Uncited empirical paper reference fails until cited
      writeFileSync(
        md,
        "Measured $B({}^2\\mathrm{H}) = {{ qou.library.wang-ame2020.empirical.deuteron-binding }}$ MeV.\n",
      );
      expect(
        scanNarrativeBlock(md, { audienceOverride: ["physicist"] }).some(
          (h) => h.criterion === "empirical-reference-consistent",
        ),
      ).toBe(true);
      writeFileSync(
        md,
        "Measured $B({}^2\\mathrm{H}) = {{ qou.library.wang-ame2020.empirical.deuteron-binding }}$ MeV \\cite{wang-ame2020}.\n",
      );
      expect(scanNarrativeBlock(md, { audienceOverride: ["physicist"] })).toEqual([]);
    });
  });

  test("permits scholarly critical-edition 'The editor checked' apparatus inside errata while still blocking assistant/coder leaks", () => {
    withTmp((dir) => {
      const errataDir = join(dir, "errata");
      mkdirSync(errataDir, { recursive: true });
      const errataMd = join(errataDir, "errata-list.md");
      writeFileSync(errataMd, "E3.6. The editor checked the remaining lines.\n");
      expect(scanNarrativeBlock(errataMd, { audienceOverride: ["mathematician"] })).toEqual([]);

      writeFileSync(errataMd, "E3.6. The assistant checked the remaining lines.\n");
      expect(
        scanNarrativeBlock(errataMd, { audienceOverride: ["mathematician"] }).some(
          (h) => h.sub === "non-author-voice",
        ),
      ).toBe(true);

      const blockMd = join(dir, "sl2-coordinates.md");
      writeFileSync(blockMd, "> **Erratum E6.30.** The editor checked that the omitted term vanishes.\n");
      expect(scanNarrativeBlock(blockMd, { audienceOverride: ["mathematician"] })).toEqual([]);

      writeFileSync(blockMd, "The editor checked that the omitted term vanishes.\n");
      expect(
        scanNarrativeBlock(blockMd, { audienceOverride: ["mathematician"] }).some(
          (h) => h.sub === "non-author-voice",
        ),
      ).toBe(true);
    });
  });
});
