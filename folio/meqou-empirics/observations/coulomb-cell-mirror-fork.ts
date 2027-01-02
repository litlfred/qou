import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:coulomb-cell-mirror-fork",
  title: "The Coulomb cell is $q^2$ or $1$, by one rule about crossings",
  lean: { ref: "qou:QOU.Nuclear.CoulombCellMirrorInvariance.cell_fork" },
  uses: ["def:coulomb-cell-fibre-steps"],
  proofs: ["prf:coulomb-cell-mirror-fork"],
  tags: ["coulomb", "nuclear-radius", "braids", "model-choice"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Bean qou-fcct. Lean, sorry-free, over any commutative ring. This cuts the choice behind c = q^2 to one rule; it does not change the value, which the owner fixed on 2026-12-04. The count two was already forced by one vertex (`CoulombCellGammaGammaVertex.vertex_length`)." },
  ],
});
