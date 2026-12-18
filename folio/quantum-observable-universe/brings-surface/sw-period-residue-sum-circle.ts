import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sw-period-residue-sum-circle",
  title: "The Seiberg–Witten residue sum on a circle",
  lean: { ref: "qou:QOU.Transcendental.Brings.SWResidue.circleIntegral_principal_parts" },
  uses: ["prop:sw-period-residue-sum"],
  cites: ["forster1981", "ahlfors1979"],
  tags: ["brings-surface", "seiberg-witten", "residue"],
  proofs: ["prf:sw-period-residue-sum-circle"],
  tracking: ["qou-w8z3"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Fill-lean wave (bean qou-w8z3): the circle case of prop:sw-period-residue-sum and its algebraic steps, proved in Lean. The residue identity is `circleIntegral_principal_parts` (QOU/Transcendental/BringsSurface/SWResidueCircle.lean, one archimedean step T3, from Mathlib's Cauchy integral on a disc). The general bounding cycle stays with the cited prop:sw-period-residue-sum.",
    },
  ],
});
