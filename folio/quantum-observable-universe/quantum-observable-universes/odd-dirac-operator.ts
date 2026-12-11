import { definition } from "../../schema/builders";

export default definition({
  label: "def:odd-dirac-operator",
  title: "Odd Dirac operator of a pair",
  tags: ["dirac", "laplacian", "pre-transcription", "ring-level", "biproduct"],
  cites: ["connes1994"],
  lean: {
    ref: "qou:MathlibExt.OddDirac.oddDirac",
    validation: "leanok",
  },
  uses: ["def:rigid-monoidal-category"],
  defines: ["odd-dirac-operator", "odd-pair"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-10",
      body:
        "Owner ruling 2026-12-10 (\"fix categorical durac issues\"; rings at the categorical level; no natural pullback of G = Aut(τ) to A). Lean: MathlibExt/CategoryTheory/OddDirac.lean (Preadditive only, bicone passed explicitly, no choice), re-exported at stage T2 by QOU/PreTranscription/T2OddDirac.lean. The biproduct Dirac square of thm:pre-transcription-functor-boundary-spine item 3 is the same operator for HasBinaryBiproducts.",
    },
  ],
});
