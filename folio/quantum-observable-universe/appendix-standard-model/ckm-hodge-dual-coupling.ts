import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:ckm-hodge-dual-coupling",
  tracking: ["qou-jyhx"],
  title: "Hodge-dual coupling: the up/down flip on Bring's cohomology is orientation-odd",
  lean: {
    ref: "qou:QOU.StandardModel.CkmCyclicSelectionRuleTexture.OrientationOddFlipPremise",
  },
  uses: [
    "thm:complex-skew-cayley-full-ckm-jarlskog",
    "prop:strand-charges-are-holomorphic-differentials",
    "prop:bring-harmonic-types",
    "prop:hypercharge-sign-is-bring-orientation",
  ],
  cites: [
    "farkas-kra1992",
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
      date: "2026-12-18",
      body: "Restated on owner card 2026-12-18 19:52Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQMMAMXWU7SnAM2tjPhAnBeb6), verbatim option \"Orientation-odd flip premise\": the single remaining premise is that the up/down flip (the map from the down coupling to the up coupling) carries the orientation character on H^1, tied to prop:hypercharge-sign-is-bring-orientation; holomorphy and non-vanishing are kept as explicit fields because orientation-oddness alone allows the antiholomorphic map sigma J (`orientation_odd_not_holomorphic_example`). Lean: zero-instance class `OrientationOddFlipPremise`; `orientationOddFlip_iff_cpOddCouplingMap` (equivalent to the CP-odd form, hence to `HodgeDualSpurionBridge`), `orientation_odd_flip_gives_phase_shape`, `orientation_odd_exchanges_copies`, `plaquette_odd_under_orientation_flip`; sibling `weak_swap_is_orientation_paired`. Axioms within propext, Classical.choice, Quot.sound. Old wording retired to fsh-guts retired-blocks/appendix-standard-model/ckm-hodge-dual-coupling-cp-odd-2026-12-18. Bean qou-jyhx; PR #15461.",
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
