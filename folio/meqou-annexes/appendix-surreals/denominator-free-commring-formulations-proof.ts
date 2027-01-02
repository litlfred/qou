import { proof } from "../../schema/builders";

export default proof({
  label: "prf:denominator-free-commring-formulations",
  of: "thm:denominator-free-commring-formulations",
  title: "Proof of the denominator-free commutative-ring formulations",
  uses: ["thm:denominator-free-commring-formulations", "meqou-geometry-and-mass:thm:torsion-rescaling-24k-denominators", "meqou-geometry-and-mass:thm:abel-catalan-ballot-period-bridge", "meqou-geometry-and-mass:thm:all-orders-saddle-knot-cuts"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from reader prose during Tranche 12 voice drain (qou-6dtd): The Lean module proves each part over an arbitrary commutative ring without `sorry`: the Hurwitz ring and the integer lift, the Picard--Fuchs identities with uniqueness and the $\\mathbb{Z}$-obstruction, the Habiro stabilization and the seven coefficients, and the universal-input identities with their base change. The even cumulant values used in part 1 are the stored values of the [all-orders saddle theorem](#thm:all-orders-saddle-and-knot-cut-separation); the integer lift is proved for those values. $\\square$" },
  ],
});
