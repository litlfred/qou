import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-ladder-massive-kenyon-chain",
  lean: { ref: "qou:QOU.MassTheory.MTower.KenyonChainKron.colour_ladder_massive_kenyon_chain" },
  title: "The colour ladder is a massive one-dimensional Kenyon chain",
  uses: ["rem:colour-tower-ladder", "def:electrical-network", "prop:kron-reduction"],
  cites: ["kenyon2002", "boutillier-detiliere-raschel2017"],
  proofs: ["prf:colour-ladder-massive-kenyon-chain"],
  computation: {
    engine: "mpmath",
    script: "computations/probes/mtower/f3c_h3_massive_chain_probe.py",
    witness: "computations/probes/mtower/f3c-h3-massive-chain-probe.witness.json",
    status: "experimental",
  },
  tags: ["jones-wenzl", "electrical-network", "kenyon", "isoradial", "massive-laplacian", "hyperbolic-geometry"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-11-30",
      body:
        "Owner 2026-11-30 (relayed by the M_tower lead): \"put the massive chain result in the paper with lean\". Front F3c, H3 (epic qou-mfx2). Lean, sorry-free, standard axioms only: `QOU/MassTheory/MTower/MassiveKenyonChain.lean` and its §7c evaluation layer `MassiveKenyonChainReal.lean` (G1 `mass_sq`, `green_row_off`, `casoratian`, `green_row_diag`, `green_infinite_centre`, `green_infinite_tail`, `mass_sq_sinh`, `qIntBal_sinh`; G2 `qIntBal_Qform`, `one_sub_cos`, `one_add_cos`, `tan_sq_half`, `coupling_sq_eq_tan_sq`, `diag_eq_sin_sq`; rates `coupling_sq_rate`, `diag_rate`, `cos_rate`, `coupling_rate_bound`, `diag_rate_bound`; G3 `fan_kron_not_ladder`). Probes: `computations/probes/mtower/f3c_h3_massive_chain_probe.py` (Green function to 1.7e-69, angles to 5e-71 at q0), `f3c_hyperbolic_angles_probe.py` (PR #10533), `f3c_strip_kron_probe.py` (PR #10530, strip residual 0.646 at N = 12, numerical only). Open: a critical planar graph whose Kron reduction is this chain.",
    },
    {
      kind: "status",
      date: "2026-11-30",
      body:
        "Open flag as a work item: the critical (massless) isoradial planar graph whose Kron reduction gives the massive chain, bean qou-mx0b (parent qou-mfx2).",
    },
    {
      kind: "status",
      date: "2026-12-01",
      body:
        "Owner 2026-12-01 (card, relayed by the M_tower lead, verbatim \"A-E 1\"): replace the open sentence with the square-strip theorem, the no-ground theorem and the rhombic-strip exclusion; keep the lattice-class dependence open. Bean qou-mx0b, PR #10565. Lean, sorry-free, standard axioms only: `QOU/MassTheory/MTower/KenyonChainKron.lean` (item 5 `strip_dirichlet_eq_ladder`, `strip_angle_sum`; item 6 `lapM_row_sum`, `lapM_partial_row_sum`, `ladder_ne_lapM`, `colour_ladder_ne_lapM`; item 7 `flat_strip_gap`, `step_decrease_gap`, `step_limit_gap`, `one_add_tan_sq_step`) and its §7c evaluation layer `KenyonChainKronReal.lean` (item 5 `stripTan_mass`, `stripTan_pos`, `cos_sq_stripAngle`; item 7 `cos_sq_stepAngle`, `stepAngle_add_gt`, `turning_pos`, `stepAngle_lt`, `turning_tendsto`, `turning_limit_pos`; direct-rung face closure fails for 1 < q ≤ 3/2: `direct_rung_closure_fails_q`). The triangular-strip family is argued, not in Lean. Memo: `computations/probes/mtower/mx0b/result.md`.",
    },
    {
      kind: "status",
      date: "2026-12-01",
      body:
        "Item 8 (lattice class), bean qou-mx0b. The M_tower lead applied the recommended option (a) on the lattice-class card under the owner's standing 09:00Z ruling (verbatim \"try recommended swutces'\"): replace the open sentence with the theorem pair and state the class as a choice, naming minimal degree and mirror symmetry as possible criteria. Lean, sorry-free, standard axioms only (PR #10585): `QOU/MassTheory/MTower/TriangularStrip.lean` (`tri_dirichlet_eq_ladder`, `tri_matches_iff`, `tri_curve_square`, `tri_curve_mirror`) and `TriangularStripReal.lean` (`tri_angles_close`, `tri_curve_xy_lt_one`, `tri_curve_exists_unique`, `tri_family`, `square_angle_unique`). Memo: `computations/probes/mtower/mx0b/open_proofs_result.md`.",
    },
    {
      kind: "note",
      date: "2026-12-11",
      body:
        "Result-completeness drain (owner standing rule 2026-12-11, rules 3 and 4). The old lean.ref (`coupling_sq_eq_tan_sq`) covered one equation of item 2. New lean.ref `QOU.MassTheory.MTower.KenyonChainKron.colour_ladder_massive_kenyon_chain` (in `QOU/MassTheory/MTower/TriangularStrip.lean`) bundles items 1-8 as stated, for q > 1 in an ordered field: the existing G1/G2/rates/G3 (MassiveKenyonChain), K1/K2/K3/K4 (KenyonChainKron) and P1/P2 (TriangularStrip) declarations, plus, proved new in the bundle, the mass positivity, the Q-form of the pivot-normalised diagonal, the rate bounds over an ordered field, [n] > 0 for n >= 1, 1/(1+t^2) = 2/[2], the limiting shunt and the uniqueness of the positive root of the matching curve. Axioms: propext, Classical.choice, Quot.sound. The statement was restated to this algebraic form; the real evaluations (sinh, tanh, the hyperbolic right triangle, angle of parallelism, rhombus angles, turning angle, gd), the uniqueness of the decaying Green function on Z and the existence of the positive root (one-parameter family, lattice class as a choice) moved to rem:colour-ladder-massive-kenyon-chain-geometry.",
    },
    {
      kind: "note",
      date: "2026-12-11",
      body:
        "Reviewer follow-up: the last sentence of item 4 (with three or more rim vertices the reduction is not a path, so not the ladder) was not in Lean. Two conjuncts added to `colour_ladder_massive_kenyon_chain` (same lean.ref): for nonnegative conductances with positive hub conductances and positive inverse degree, the reduced coupling between any two rim vertices is positive (so three rim vertices form a triangle); and among any three distinct ladder sites some pair has ladder entry 0. Item 4 states both; the proof's Item 4 gives the triangle argument. Axioms: propext, Classical.choice, Quot.sound.",
    },
  ],
});
