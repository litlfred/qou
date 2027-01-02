import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:loop-value-at-a-level-is-rigid",
  title: "The loop value at level $k$ is a simple root, and its slope is the sum of the squared dimensions",
  lean: { ref: "qou:QOU.HeckeTemperleyLieb.TLLoopValueRigidity.boundary_derivative_eq_globalDim" },
  proofs: ["prf:loop-value-at-a-level-is-rigid"],
  uses: [],
  cites: ["etingof-nikshych-ostrik2002"],
  tags: ["temperley-lieb", "quantum-dimension", "rigidity", "root-of-unity"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-xlfx, group 2). Lean (HeckeTemperleyLieb/TLLoopValueRigidity.lean): boundary_derivative_eq_globalDim is the derivative as the sum of squares, loopValue_rigid the statement on power series. Lean has a commutative ring in place of the field, with a root of unity for which the differences needed are not zero divisors. The closed form with 2(k+2) is globalDim_mul_eq in TLFrobeniusPerronDimension.lean." },
  ],
});
