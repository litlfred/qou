import { describe, expect, it } from "bun:test";
import {
  classifySectionHeader,
  compareWithBaseline,
  EXCLUDED_CHAPTERS,
  FRANCO_RUSSIAN_MATH_SCOPE,
  hasDeicticWithoutBacklink,
  isSectionInScope,
  shrinkBaseline,
  type BaselineCounts,
  type FullAuditReport,
} from "./ega-sga-remarks-audit";

describe("Franco-Russian bilingual section-header classification", () => {
  it("accepts authentic Russian Cyrillic Задачи headers across locales", () => {
    expect(classifySectionHeader("Задачи: the structures of a quantum universe on SU(2)", "sec:qu-zadachi")).toEqual({
      terminalKind: "zadachi",
    });
    expect(
      classifySectionHeader("Задачи: Worked Problems on Elliptic Color Fibrations", "ssec:brings-zadachi-1"),
    ).toEqual({ terminalKind: "zadachi" });
    expect(classifySectionHeader("Задачи: مسائل محلولة")).toEqual({ terminalKind: "zadachi" });
    expect(classifySectionHeader("Задачи: Проработанные задачи")).toEqual({ terminalKind: "zadachi" });
    expect(classifySectionHeader("Задачи: 演算习题")).toEqual({ terminalKind: "zadachi" });
  });

  it("rejects a subtitle that only translates the tag (owner, 2026-12-14)", () => {
    expect(classifySectionHeader("Задачи: Worked Problems", "sec:qu-zadachi").violation?.criterion).toBe("generic-bilingual-subtitle");
    expect(classifySectionHeader("Notes et remarques: Notes and Remarks").violation?.criterion).toBe("generic-bilingual-subtitle");
    expect(classifySectionHeader("Задачи: Worked Problems on Elliptic Color Fibrations").violation).toBeUndefined();
  });

  it("rejects Latin transliteration Zadachi", () => {
    const res = classifySectionHeader("Zadachi: Worked Problems", "sec:qu-zadachi");
    expect(res.terminalKind).toBe("zadachi");
    expect(res.violation?.criterion).toBe("latin-zadachi-header");
  });

  it("accepts authentic French Notes et remarques and accented Compléments sur headers", () => {
    expect(classifySectionHeader("Notes et remarques: motivation for the axioms and Tannaka–Krein duality", "sec:qu-complements")).toEqual({
      terminalKind: "complements",
    });
    expect(
      classifySectionHeader(
        "Compléments sur la surface de Bring: Complements on Bring's Surface",
        "ssec:brings-complements-1",
      ),
    ).toEqual({ terminalKind: "complements" });
    expect(
      classifySectionHeader(
        "Compléments sur l'algèbre d'Iwahori–Hecke: Дополнения об алгебре Ивахори–Гекке",
      ),
    ).toEqual({ terminalKind: "complements" });
  });

  it("rejects unaccented Complements sur and missing locale subtitles", () => {
    const unacc = classifySectionHeader(
      "Complements sur la surface de Bring: Complements on Bring's Surface",
    );
    expect(unacc.violation?.criterion).toBe("unaccented-complements-header");

    const bare = classifySectionHeader("Задачи", "sec:qu-zadachi");
    expect(bare.violation?.criterion).toBe("malformed-bilingual-header");

    const bareNotes = classifySectionHeader("Notes et remarques");
    expect(bareNotes.violation?.criterion).toBe("malformed-bilingual-header");
  });
});

describe("Pure-mathematics vs physics scope boundaries", () => {
  it("includes all 10 full pure-math chapters/annexes and 3 pure-math slices", () => {
    expect(Object.keys(FRANCO_RUSSIAN_MATH_SCOPE)).toHaveLength(13);
    expect(isSectionInScope("quantum-universes", "sec:quantum-universe")).toBe(true);
    expect(isSectionInScope("appendix-surreals", "sec:conway-normal-form")).toBe(true);

    // Ch 8: §§8.1–8.6 in-scope, §§8.7–8.12 excluded
    expect(isSectionInScope("knots-particles-confinement", "sec:hadron-algebra")).toBe(true);
    expect(isSectionInScope("knots-particles-confinement", "sec:magic-shells")).toBe(false);

    // Ch 12: algebraic sections in-scope, physical face & open problems excluded
    expect(isSectionInScope("mass-theory", "sec:transfer-matrix-mass")).toBe(true);
    expect(isSectionInScope("mass-theory", "sec:mass-physical-face")).toBe(false);
    expect(isSectionInScope("mass-theory", "sec:mass-open-problems")).toBe(false);

    // Ch 21: complexity/bandwidth sections in-scope, cosmology/stat-mech excluded
    expect(isSectionInScope("information-theory", "sec:skein-trace-bandwidth-rigidity")).toBe(true);
    expect(isSectionInScope("information-theory", "sec:speed-of-light")).toBe(false);
    expect(isSectionInScope("information-theory", "sec:stat-mech")).toBe(false);
  });

  it("strictly excludes all 9 physics/chemistry chapters and Ch 9", () => {
    for (const phys of [
      "eightfold-way",
      "nuclear-interactions",
      "gravity-spacetime",
      "predicted-spectra",
      "observations",
      "molecular-construction",
      "organic-chemistry",
      "fluid-dynamics",
      "stochastic-mechanics",
      "measurement-observation",
    ]) {
      expect(EXCLUDED_CHAPTERS.has(phys)).toBe(true);
      expect(isSectionInScope(phys, "sec:any")).toBe(false);
    }
  });
});

describe("Deictic sentence-1 opener check", () => {
  it("flags unanchored deictics and passes explicit markdown back-links", () => {
    expect(hasDeicticWithoutBacklink("In the theorem above, the trace vanishes.").bad).toBe(true);
    expect(hasDeicticWithoutBacklink("Here $q$ denotes a generic unit in $R$.").bad).toBe(true);
    expect(
      hasDeicticWithoutBacklink(
        "In [Jones–Markov trace](#thm:jones-markov-trace) above, the trace vanishes.",
      ).bad,
    ).toBe(false);
    expect(
      hasDeicticWithoutBacklink(
        "Over $\\mathbb{Z}[q, q^{-1}]$, the discriminant factors into cyclotomic polynomials.",
      ).bad,
    ).toBe(false);
  });
});

describe("Baseline draining ratchet", () => {
  it("flags newly added mid-spine sinks and shrinks cleanly on migration", () => {
    const base: BaselineCounts = {
      schema: "ega-sga-remarks-baseline/v1",
      note: "test",
      chapters: {
        "quantum-universes": { midSpineSinkEx: 4, midSpineSinkRem: 15 },
      },
    };
    const fakeReport = (ex: number, rem: number): FullAuditReport => ({
      paperDir: "folio/quantum-observable-universe",
      chapters: [
        {
          chapter: "quantum-universes",
          scopeNote: "Ch 1",
          totalBlocks: 74,
          inScopeBlocks: 74,
          totalEx: 5,
          spineCoupledEx: 1,
          movableSinkEx: 4,
          midSpineSinkEx: ex,
          inZadachiEx: 4 - ex,
          totalRem: 16,
          spineCoupledRem: 1,
          zadachiCoupledRem: 0,
          movableSinkRem: 15,
          midSpineSinkRem: rem,
          inComplementsRem: 15 - rem,
          midSpineSinkExSlugs: [],
          midSpineSinkRemSlugs: [],
        },
      ],
      violations: [],
      totals: {
        inScopeChapters: 1,
        movableSinkEx: 4,
        midSpineSinkEx: ex,
        inZadachiEx: 4 - ex,
        movableSinkRem: 15,
        midSpineSinkRem: rem,
        inComplementsRem: 15 - rem,
        hardViolations: 0,
      },
    });

    expect(compareWithBaseline(base, fakeReport(4, 16)).grown).toHaveLength(1);
    expect(compareWithBaseline(base, fakeReport(0, 0)).drained).toHaveLength(2);
    expect(shrinkBaseline(base, fakeReport(0, 0)).chapters).toEqual({});
  });
});

describe("Live repository audit integrity", () => {
  it("reports zero hard violations across all 13 pure-math chapters/slices", async () => {
    const { runAudit } = await import("./ega-sga-remarks-audit");
    const report = await runAudit();
    expect(report.chapters).toHaveLength(13);
    expect(report.violations).toEqual([]);
  });
});
