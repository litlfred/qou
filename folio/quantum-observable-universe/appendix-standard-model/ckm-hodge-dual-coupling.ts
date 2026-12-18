import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:ckm-hodge-dual-coupling",
  tracking: ["qou-jyhx"],
  title: "Hodge-dual coupling: the up-quark coupling is the Hodge dual of the down-quark coupling on Bring's curve",
  lean: {
    ref: "qou:QOU.StandardModel.CkmCyclicSelectionRuleTexture.HodgeDualSpurionBridge",
  },
  uses: [
    "thm:complex-skew-cayley-full-ckm-jarlskog",
    "prop:strand-charges-are-holomorphic-differentials",
    "prop:bring-harmonic-types",
  ],
  cites: [
    "farkas-kra1992",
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
      body: "Named premise, owner card 2026-12-18 18:36Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQMXcU61QyDe8vsAcKaoXoAKu), verbatim option \"Name both, keep attacking\" on \"State the CKM phase as two named premises: Hodge dual coupling, three-plus-one lines?\"; docs/coordination/owner-rulings.md. Lean: zero-instance class `HodgeDualSpurionBridge` in `QOU/StandardModel/CkmCyclicSelectionRuleTexture.lean`; consequences `hodge_dual_spurion_gives_phase_shape`, `real_spurions_no_cp`, and with `conj:ckm-three-plus-one-lines` `three_plus_one_and_hodge_dual_give_ckm_shape`; sub-case witness `complexSkewCayley_hodge_subcase_consistent_int`. Axioms: propext, Classical.choice, Quot.sound. Reduction (proved): `holomorphic_definite_cp_parity`, `cp_even_map_gives_no_cp` — a J-linear map of the H^1 multiplicity plane with definite parity under Bring's real structure is a scalar (no CP) or a multiple of J. Open: why the inter-sector map is CP-odd. Bean qou-jyhx; PR #15461.",
    },
  ],
});
