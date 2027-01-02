import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sm-three-generations-complete",
  title: "Three generations from the axioms",
  tags: ["sector", "force", "completeness", "generations", "anomalies"],
  proofs: ["prf:sm-three-generations-complete"],
  lean: {
    ref: "qou:QOU.StandardModel.Axioms.three_generations_complete",
    validation: "leanok",
  },
  uses: [
    "def:standard-model",
    "prop:sm-charge",
    "prop:sm-anomalies",
    "meqou-foundations:def:strand-degree",
    "meqou-foundations:def:strand-sector",
    "meqou-foundations:def:strand-force",
    "meqou-foundations:def:independent-strands",
    "meqou-foundations:def:elementary-strand",
    "meqou-foundations:prop:two-eigenvalue-strand",
    "meqou-foundations:prop:sector-independence",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Proved at Stage T2 over arbitrary `[CommRing R]` in `QOU/StandardModel/StandardModelComplete.lean` (`QOU.StandardModel.Axioms.three_generations_complete`, alongside `Axioms.two_eigenvalues_duality_and_scale`, `HasTwoEigenvalues.exterior_inSector`, `dual_phase`, `linePower_phase`, and `exactPairingOfIso`), using both the two-eigenvalue clause of S0 and the three-generation clause S2 of `QOU.StandardModel.Axioms`. Bean qou-sm3f.",
    },
  ],
});
