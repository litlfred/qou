import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:row2-coulson-bent-and-bcs-alpha-preformation",
  lean: {
    ref: "qou:QOU.Chemistry.CoulsonBentRow2Hybridization.coulson_bent_and_bcs_kramers_package",
    validation: "leanok",
  },
  title:
    "Row-$2$ inner-$p$-core Coulson--Bent valence-simplex rehybridization, bar-odd skein-cube factorization, and cleared BCS Kramers pair-condensation laws",
  uses: ["meqou-foundations:def:aether-parameter", "def:borromean-baryon"],
  cites: [
    "bent1961",
    "kutzelnigg1984",
    "bardeen-cooper-schrieffer1957",
    "mayer1949",
    "nilsson1955",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/chemistry/row2_coulson_bent_probe.py",
    witness: "computations/chemistry/row2-coulson-bent.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  proofs: ["prf:row2-coulson-bent-and-bcs-alpha-preformation"],
  tags: [
    "molecular-geometry",
    "bents-rule",
    "kutzelnigg-orthogonalization",
    "vsepr",
    "bcs-pairing",
    "alpha-decay",
    "spin-orbit-doublets",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Machine-checked at Stage T2 over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `Module`/`ModuleCat`, `0` `[Field]`, `0` `field_simp`, `0` `classical`, `0` `ℝ`/`ℂ` imports) in `QOU/Chemistry/CoulsonBentRow2Hybridization.lean`: `kutzelnigg_row2_gate_dichotomy`, `coulson_bent_simplex_ratios`, `coulson_orbital_conservation_cleared`, `coulson_directionality_cleared_identities`, `skein_cube_eq_step_cube_mul_bar_factor`, `coulson_bent_s_reduction_increases_cos_theta`, `bcs_kramers_pair_condensation_laws`, `actinide_valence_doublet_omega_cancellation_and_ratio`, and bundled package `coulson_bent_and_bcs_kramers_package`. Certified at 85 decimal places (`q0Anchor = 'proton'`, `0` float64) in `computations/chemistry/row2-coulson-bent.witness.json` and `computations/nuclear/bcs-alpha-preformation.witness.json` for bean `qou-w5c7`.",
    },
  ],
});
