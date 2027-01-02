import { proof } from "../../schema/builders";

export default proof({
  label: "prf:qou-full-tower-uv-and-curved-incompleteness-of-sm27",
  of: "prop:qou-full-tower-uv-and-curved-incompleteness-of-sm27",
  title:
    "Proof of full-tower incompleteness of the $27$-term Physics Standard Model, the winding-$9$ inequality of the odd ladder, and algebraic exclusion of tree-level $\\bar\\theta_{\\mathrm{QCD}} \\neq 0$",
  uses: [
    "prop:qou-full-tower-uv-and-curved-incompleteness-of-sm27",
    "prop:qou-flat-d4-operator-exhaustion",
    "meqou-foundations:def:aether-parameter",
    "thm:two-stage-weinberg-chiral-threshold-rg",
    "meqou-geometry-and-mass:thm:nearest-neighbor-skew-cayley-su3",
  ],
  lean: {
    ref: "qou:QOU.StandardModel.StandardModelCompletenessAndObstructions.qou_full_tower_incompleteness_and_restrictions_package",
    validation: "leanok",
  },
  computation: {
    engine: "python+mpmath",
    script:
      "computations/standard_model/sm_molien_kaon34_d6order_probe.py",
    witness:
      "computations/standard_model/sm-molien-kaon34-d6order.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Proved at Stage T2 over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms) in `QOU/StandardModel/StandardModelCompletenessAndObstructions.lean` (`qou_full_tower_incompleteness_and_restrictions_package`).",
    },
  ],
});
