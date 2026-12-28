import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:electrical-star-triangle-type-b",
  title: "The star–triangle move of type B",
  lean: { ref: "qou:MathlibExt.Electrical.TypeB.typeB_move",
    validation: "not_checked",
  },
  uses: ["prop:electrical-braid-relation", "prop:electrical-lie-algebra-finite-type"],
  cites: ["lam-pylyavskyy2015"],
  proofs: ["prf:electrical-star-triangle-type-b"],
  tags: ["electrical-network", "braid-relation", "type-b", "star-triangle", "lam-pylyavskyy"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "New block for a MathlibExt Lean module with no block (bean qou-9ckr, epic qou-qm2d). Module: lean/MathlibExt/Electrical/ElectricalBraidTypeB.lean, no sorry and no axiom. The identity is MathlibExt.Electrical.TypeB.typeB_move (relations: the Prop structure SquareZeroPair; π₁, π₂ are piOne, piTwo; the inverses are passed as i₁, i₂ with π₁ i₁ = 1, π₂ i₂ = 1). The type-B₂ pair of the closing paragraph is TypeB.gl2_relations. Consumer: QOU.Transcendental.Electrical.ElectricalExpTypeB (χ the exponential)." },
  ],
});
