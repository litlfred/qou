import { remark } from "../../schema/builders";

export default remark({
  label: "rem:commring-constructivist-trust-boundary",
  title:
    "Kernel axiom ceiling, non-vacuity invariants, and the `[CommRing R]` constructivist transcription boundary",
  interprets: "def:quantum-observable-universe",
  uses: ["def:quantum-universe", "def:quantum-observable-universe", "prose:formalisation-coverage"],
  cites: ["maclane1971", "lawvere1973", "conway1976", "grothendieck1966", "ame2020", "pdg2024", "codata2022"],
  tags: [
    "lean-infrastructure",
    "trust-boundary",
    "commutative-ring",
    "constructivist-boundary",
    "lawvere-cut",
    "hurwitz-series",
    "appendix",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body:
        "Deliverable 3 of `qou-lanx` (Annex E Stage 4): documents the Lean 4 " +
        "kernel axiom ceiling (`{propext, Classical.choice, Quot.sound}`), the " +
        "four-detector vacuity and upward-import verification stack, and the " +
        "`[CommRing R]` constructivist transcription boundary realised in " +
        "`QOU.Core.DenominatorFreeCommRingFormulations`, `MathlibExt.DividedPowerHurwitzRing`, " +
        "and `QOU.Core.StagedSurrealLawvereCut`.",
    },
  ],
});
