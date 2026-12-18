import { proof } from "../../schema/builders";

export default proof({
  label: "prf:shaped-tetrahedra-qsc-and-nonabelian-stokes",
  of: "thm:shaped-tetrahedra-qsc-and-nonabelian-stokes",
  title:
    "Basepoint-conjugated facet cancellation on $\\Delta^3$, polynomial coordinate commutators in $U_3(R)$ and $U_4(R)$, quadratic square-zero elimination, and cusp unit cancellation",
  uses: ["thm:shaped-tetrahedra-qsc-and-nonabelian-stokes"],
  lean: {
    ref: "qou:QOU.BraidsAndKnots.ShapedTetrahedraScAndNonAbelianStokes.shaped_tetrahedra_qsc_and_nonabelian_stokes",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Machine-checked clause-by-clause in `QOU/BraidsAndKnots/ShapedTetrahedraScAndNonAbelianStokes.lean` (`0` `sorry`, `0` custom axioms, `0` `[Field]`, `0` `Matrix`, `0` `ℝ`/`ℂ`, `0` `classical`).",
    },
  ],
});
