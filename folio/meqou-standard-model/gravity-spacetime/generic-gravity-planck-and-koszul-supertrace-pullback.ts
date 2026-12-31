import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:generic-gravity-planck-and-koszul-supertrace-pullback",
  title:
    "Parametric $d$-dimensional cell entropy, exterior Koszul supertrace vanishing, colorless-Higgs vacuum obstruction, and Friedmann--sphaleron scaling laws",
  lean: {
    ref: "qou:QOU.Core.GenericGravityPlanckAndCosmologyPullback.generic_gravity_planck_and_koszul_supertrace_package",
    validation: "leanok",
  },
  computation: {
    engine: "python",
    status: "verified",
    script:
      "computations/standard_model/generic_gravity_planck_cc_pullback_probe.py",
    witness: [
      "computations/standard_model/generic-gravity-planck-cc-pullback.witness.json",
    ],
  },
  uses: [
    "meqou-geometry-and-mass:def:gravitational-constant",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: [
    "lee1986",
    "jacobson1995",
    "chamseddine-connes-1997",
    "hawking1975",
  ],
  proofs: ["prf:generic-gravity-planck-and-koszul-supertrace-pullback"],
  tags: [
    "gravity",
    "newton-constant",
    "koszul-duality",
    "cosmological-constant",
    "friedmann-equation",
    "sphaleron",
    "asymmetric-dark-matter",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Machine-checked over arbitrary commutative rings, additive commutative groups, and strict linearly ordered commutative rings in `QOU/Core/GenericGravityPlanckAndCosmologyPullback.lean` (`generic_gravity_planck_and_koszul_supertrace_package`; `0` `sorry`, `0` custom axioms, `0` `[Field]` binders, `0` `ℝ`/`ℂ`/`ℚ`, `0` global premise instances). Certified to 85 decimal places (`q0Anchor = 'proton'`, `selected = 'none'`, `fake_retirements = 0`, `0` float64) in `computations/standard_model/generic-gravity-planck-cc-pullback.witness.json`.",
    },
  ],
});
