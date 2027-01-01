import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:ckm-hodge-dual-coupling",
  tracking: ["qou-jyhx", "qou-cfkj"],
  title: "Hodge-dual coupling: the up/down flip carries the vacuum algebra onto its orientation reversal",
  lean: {
    ref: "qou:QOU.StandardModel.CkmMirrorNullLine.VacuumOrientationReversalPremise",
  },
  uses: [
    "meqou-geometry-and-mass:thm:two-sector-skew-cayley-quartet-max",
    "meqou-geometry-and-mass:prop:bring-hodge-splitting-s5",
    "meqou-geometry-and-mass:prop:bring-harmonic-types",
    "meqou-geometry-and-mass:prop:levi-grading-sign-is-bring-orientation",
    "meqou-foundations:prop:transcription-fibre-rank-two",
    "meqou-geometry-and-mass:prop:bring-h1-multiplicity-plane",
  ],
  cites: [
    "farkas-kra1992",
    "braden-disney-hogg-2022",
    "chen-fallbacher-mahanthappa-ratz-trautner2014",
    "fritzsch-xing2000",
    "grimus-joshipura-lavoura-tanimoto2004",
  ],
  tags: [
    "appendix",
    "standard-model",
    "ckm",
    "cp-violation",
    "conditional",
    "flavor",
    "brings-surface",
    "hodge",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-29",
      body: "Holomorphy clause dropped on owner card 2026-12-29 08:10:20Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM1DeGFxJkBwbmjtTYiHXUGA), verbatim option \"Lean + audit PR, drop clause\". The (1,1) entry of X^T E_s X is (1 - s) X11 X21, so for s != 1 the orientation reversal alone gives X11 = 0 and the same phase shape. Lean `QOU/StandardModel/CkmMirrorNullLine.lean`: zero-instance class `VacuumOrientationReversalPremise`, `vacuum_orientation_reversal_gives_phase_shape`, `vacuumMirrorCoupling_gives_orientationReversal` (old premise implies new), `orientationReversal_witness_nonholomorphic` (strictly weaker), `cup_null_iff` (null lines are the two axes). Old wording retired to fsh-guts retired-blocks/appendix-standard-model/ckm-hodge-dual-coupling-holomorphic-clause-2026-12-29 (93ae15ce03). Audit docs/audits/2026-12-29-ckm-premise-no-holomorphy.md. Bean qou-jyhx stays open: why the up coupling is cup-null.",
    },
    {
      kind: "status",
      date: "2026-12-22",
      body: "Restated on owner card 2026-12-22 (card cmsg_01H9cBvdoT3vcjHkS7QAyTqgDKFAs5q1Wfaso7UBZtYdgS), verbatim option \"Draft PR: both results\": bridge 2 is proved (prop:ckm-fibre-is-h1-multiplicity-plane, Lean `QOU/StandardModel/BringMultiplicityPlane.lean`), so the weighted-cup identification is no longer an interpretation step; bridge 1 is reworded as X = rJ, with the no-go for isometry images in rem:ckm-bridge-one-no-go. The premise itself is unchanged. Old wording retired to fsh-guts retired-blocks/appendix-standard-model/ckm-hodge-dual-coupling-interpretation-step-2026-12-22 (79f7a1b0208). Beans qou-89sw, qou-cfkj; open part qou-jyhx.",
    },
    {
      kind: "status",
      date: "2026-12-19",
      body: "Bridge 2 restated on owner card 2026-12-19 01:38Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQMCsFnnbtg5QoqNepd5Zjk8A), verbatim option \"Lean PR + restate bridge 2\": the interpretation step is now that the transcribed cup is Bring's intersection form with the sigma-even line weighted by s = q^-1 (2 E_s = E_1 P_s, P_s = (1+s) + (s-1) sigma). Lean `QOU/StandardModel/CkmVacuumMirrorDeck.lean`: `deformed_cup_not_congruent_to_intersection` ((1-s)^2 (det X)^2 = 0, so the intersection form is the cup only at q = 1), `hodgeJ_preserves_intersection`, `reflection_reverses_intersection`, `two_vacuumE_eq_cup_weight`, `hodgeJ_conj_weight`; mirror = deck: `transpose_vacuumE_eq` (E_s^T = -s E_{s^-1}), `mirror_iff_deck`, `hodgeJ_pulls_to_deck`, `vacuumMirrorCoupling_is_deck`, `deck_blind_to_orientation`. Axioms within propext, Classical.choice, Quot.sound. Old wording retired to fsh-guts retired-blocks/appendix-standard-model/ckm-hodge-dual-coupling-vacuum-ring-2026-12-19 (c63ee7fd21). Bean qou-89sw.",
    },
    {
      kind: "status",
      date: "2026-12-18",
      body: "Restated on owner card 2026-12-18 20:56:57Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQMPNPUr9rhiJxgipmn4ugEPF), verbatim option \"Restate over the vacuum ring\": the premise is that the down-to-up coupling is a holomorphic map of the rank-two fibre tau(V) carrying the vacuum algebra Vac(V) (owner naming ruling 2026-12-18 19:15Z) onto its orientation reversal, X^T E_s X = mu E_s^T, for q != ±1. Lean: zero-instance class `VacuumMirrorCouplingPremise`; `vacuumMirrorCoupling_gives_orientationOddFlip` (implies the 19:52Z premise `OrientationOddFlipPremise`, via `holomorphic_vacuum_morphism_dichotomy`), converse `orientationOddFlip_gives_vacuumMirrorCoupling`, `vacuum_mirror_coupling_gives_phase_shape`, witness `vacuumMirrorCouplingPremise_consistent_int`. The real structure sigma is an explicit field; identifying tau(V) with the H^1 multiplicity plane is a stated interpretation step (bridge 2, bean qou-89sw); the map from Bring isometries to maps of tau(V) is bridge 1 (bean qou-cfkj). Old wording retired to fsh-guts retired-blocks/appendix-standard-model/ckm-hodge-dual-coupling-orientation-odd-2026-12-18 (2c0010fa45). Same day: kappa = sign(J_CKM)*sign(Y) is C-invariant; value open (it depends on the coupling magnitudes; correction from siblings S4/S7, PR #15493, ledger fix PR #15627).",
    },
    {
      kind: "status",
      date: "2026-12-18",
      body: "Restated on owner card 2026-12-18 19:52Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQMMAMXWU7SnAM2tjPhAnBeb6), verbatim option \"Orientation-odd flip premise\": the single remaining premise is that the up/down flip (the map from the down coupling to the up coupling) carries the orientation character on H^1, tied to meqou-geometry-and-mass:prop:levi-grading-sign-is-bring-orientation; holomorphy and non-vanishing are kept as explicit fields because orientation-oddness alone allows the antiholomorphic map sigma J (`orientation_odd_not_holomorphic_example`). Lean: zero-instance class `OrientationOddFlipPremise`; `orientationOddFlip_iff_cpOddCouplingMap` (equivalent to the CP-odd form, hence to `HodgeDualSpurionBridge`), `orientation_odd_flip_gives_phase_shape`, `orientation_odd_exchanges_copies`, `plaquette_odd_under_orientation_flip`; sibling `weak_swap_is_orientation_paired`. Axioms within propext, Classical.choice, Quot.sound. Old wording retired to fsh-guts retired-blocks/appendix-standard-model/ckm-hodge-dual-coupling-cp-odd-2026-12-18. Bean qou-jyhx; PR #15461.",
    },
    {
      kind: "status",
      date: "2026-12-18",
      body: "Restated on owner card 2026-12-18 19:31Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQMLqTFhQ8GaBC1Yv5ig1Pujk), verbatim option \"Restate as CP-odd map\": the down-to-up coupling map is S5-equivariant, holomorphic, CP-odd and non-zero. Lean: zero-instance class `CpOddHolomorphicCouplingMap`; `cpOddCouplingMap_iff_hodgeDualSpurionBridge` proves it equivalent to the former Hodge-dual form `HodgeDualSpurionBridge` (via `holomorphic_definite_cp_parity`, `PlaneEndo.hodgeJ_sq_and_reflection_anticomm`; the CP-even alternative gives no CP, `cp_even_map_gives_no_cp`); `cp_odd_coupling_map_gives_phase_shape`; witness `cpOddHolomorphicCouplingMap_consistent_int`. Axioms: propext, Classical.choice, Quot.sound. Old wording retired to fsh-guts retired-blocks/appendix-standard-model/ckm-hodge-dual-coupling-2026-12-18. Why CP-odd (proved limit): `reflection_sq`, `cp_parity_iff_conj`, `sigma_invariant_holomorphic_is_scalar` — invariance under all holomorphic and antiholomorphic automorphisms forces CP-even; a non-zero CP-odd map carries the orientation character. Open: an orientation-odd framework datum that makes the map CP-odd. Bean qou-jyhx; PR #15461.",
    },
    {
      kind: "status",
      date: "2026-12-18",
      body: "Named premise, owner card 2026-12-18 18:36Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQMXcU61QyDe8vsAcKaoXoAKu), verbatim option \"Name both, keep attacking\" on \"State the CKM phase as two named premises: Hodge dual coupling, three-plus-one lines?\"; docs/coordination/owner-rulings.md. Lean: zero-instance class `HodgeDualSpurionBridge` in `QOU/StandardModel/CkmCyclicSelectionRuleTexture.lean`; consequences `hodge_dual_spurion_gives_phase_shape`, `real_spurions_no_cp`, and with `conj:ckm-three-plus-one-lines` `three_plus_one_and_hodge_dual_give_ckm_shape`; sub-case witness `complexSkewCayley_hodge_subcase_consistent_int`. Axioms: propext, Classical.choice, Quot.sound. Reduction (proved): `holomorphic_definite_cp_parity`, `cp_even_map_gives_no_cp` — a J-linear map of the H^1 multiplicity plane with definite parity under Bring's real structure is a scalar (no CP) or a multiple of J. Open: why the inter-sector map is CP-odd. Bean qou-jyhx; PR #15461.",
    },
  ],
});
