import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:surface-symmetry-skin-and-alpha-quartet",
  lean: {
    ref: "qou:QOU.Nuclear.SurfaceSymmetrySkinAndAlphaQuartet.surface_symmetry_skin_and_alpha_quartet_package",
    validation: "leanok",
  },
  title:
    "Two-channel symmetry-skin isobaric steps, self-interaction-free Fock--Slater and neutron-skin balance, Strutinsky $k \\in \\{1, 2\\}$ polynomial orthogonality, and four-body $K_4$ quartet peel laws",
  uses: ["def:aether-parameter", "def:borromean-baryon"],
  cites: [
    "wigner1937",
    "myers-swiatecki1969",
    "danielewicz2003",
    "nolen-schiffer1969",
    "strutinsky1967",
    "bardeen-cooper-schrieffer1957",
    "mayer1949",
    "guttinger1932",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/nuclear/surface_symmetry_skin_and_alpha_quartet_probe.py",
    witness:
      "computations/nuclear/surface-symmetry-skin-and-alpha-quartet.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  proofs: ["prf:surface-symmetry-skin-and-alpha-quartet"],
  tags: [
    "nuclear-physics",
    "symmetry-energy",
    "neutron-skin",
    "coulomb-exchange",
    "strutinsky",
    "alpha-decay",
    "beta-decay",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Machine-checked at Stage T2 over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `[Field]`, `0` `classical`, `0` `ℝ`/`ℂ` imports) in `QOU/Nuclear/SurfaceSymmetrySkinAndAlphaQuartet.lean`: `isobaric_kinetic_vs_wigner_casimir_steps`, `alpha_peel_isospin_invariance_and_skin_softening`, `fock_slater_self_interaction_zero_and_pos`, `neutron_skin_proton_radius_balance`, `strutinsky_two_harmonic_orthogonality_and_spherical_limit`, `hellmann_feynman_stationary_midpoint_cancellation`, `surface_k4_quartet_closure_bounds_and_peel_dichotomy`, and bundled package `surface_symmetry_skin_and_alpha_quartet_package`. Certified at 85 decimal places (`0` float64, `fitted_parameters = 0`, `selected = 'none'`) in `computations/nuclear/surface-symmetry-skin-and-alpha-quartet.witness.json`.",
    },
  ],
});
