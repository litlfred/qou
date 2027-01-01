import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:chiral-quark-b3-slots-and-jarlskog-cp",
  lean: {
    ref: "qou:QOU.EightfoldWay.bring_zeta5_ring_and_357_plaquette_nonzero_jarlskog",
    validation: "leanok",
  },
  title:
    "Non-commuting three-strand chiral quark half-slots on $V_{(2,1)}$, odd-winding commutator positivity breaking the shared-word determinant-square lock, orthogonal Jarlskog vanishing, and Bring $R[\\zeta_5]$ plaquette holonomy",
  uses: [
    "meqou-geometry-and-mass:thm:bring-zeta5-ring-and-skew-plaquette-invariant", "meqou-foundations:def:aether-parameter",
    "thm:garside-amphichirality-and-strong-cp-vanishing",
    "thm:bring-genus-adams-cabling-three-generations",
  ],
  cites: ["garside1969", "cabibbo1963", "kobayashi-maskawa1973", "jarlskog1985", "edge1978", "braden-disney-hogg-2022"],
  computation: {
    engine: "mpmath",
    script:
      "computations/eightfold_way/sm_wall3_chiral_b3_jarlskog_probe.py",
    witness:
      "computations/eightfold_way/sm-wall3-chiral-b3-jarlskog.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  proofs: ["prf:chiral-quark-b3-slots-and-jarlskog-cp"],
  tags: [
    "eightfold-way",
    "ckm-matrix",
    "jarlskog-invariant",
    "cp-violation",
    "brings-surface",
    "garside",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-17",
      body: "Machine-checked over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `[Field]`, `0` `Matrix`, `0` `classical`, `0` `ℝ`/`ℂ` imports) in `QOU/EightfoldWay/ChiralQuarkB3SlotNoncommutativityAndJarlskogCp.lean`: `specht21_hecke_quadratic_and_braid_garside`, `specht21_fundamental_commutator_nonzero`, `specht21_odd_winding_powers_and_commutator`, `specht21_odd_winding_positivity_and_local_patch_monotonicity`, `specht21_odd_winding_det_strictly_increasing_357`, `distinct_b3_slots_break_shared_word_det_square_lock`, `real_ckm_and_real_symmetric_commutator_zero_jarlskog`, `hermitian_commutator_det_and_coboundary_rephasing_invariance`, `bring_zeta5_ring_and_357_plaquette_nonzero_jarlskog`, and `bring_pentagon_gauss_phase_nonzero_jarlskog`, with zero-instance premise carrier `ChiralB3BringCkmDerivationPremise`. Certified at 85 decimal places (`q0Anchor = 'proton'`, `0` float64, `0` fitted parameters) in `computations/eightfold_way/sm-wall3-chiral-b3-jarlskog.witness.json` (audit: `docs/audits/2026-12-17-sm-wall3-chiral-b3-slots-jarlskog-cp.md`).",
    },
  ],
});
