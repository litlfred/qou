import { proof } from "../../schema/builders";

export default proof({
  label: "prf:type-b-higgs-pole-split",
  of: "prop:type-b-higgs-pole-split",
  title:
    "Proof of the Type-B Hecke boundary pole expansion, $O(h^3)$ commutator suppression, five-partition character table, and canonical Markov trace identity",
  uses: [
    "prop:type-b-higgs-pole-split",
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:aether-parameter",
    "meqou-foundations:def:hecke-normal-form",
    "prop:neutron-proton-isospin-two-row-em-bridge",
  ],
  lean: {
    ref: "qou:QOU.Nuclear.TypeBHiggsPoleSplit.type_b_higgs_pole_split_package",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body:
        "Proved item-by-item over `[CommRing R]` in `QOU/Nuclear/TypeBHiggsPoleSplit.lean` (`0` `sorry`, standard axioms only): Item 1 via `poleD₁_eq_one_add_h_gen₀`, `poleD₁_quadratic_h`, `poleD₁_typeB_quadratic`, `poleD₁_four_braid_gen₁`, `poleD₁_comm_gen₂`, `gen₂_mul_gen₂Inv`, `gen₂Inv_mul_gen₂`, and `gen₁_gen₂_braid`; Item 2 via `borromeanCoreV3_sub_one_eq`, `poleSplitP₁_tw_expansion`, `poleSplitP₁_coords`, `poleSplitP₁_eq_h_cube_smul`, `poleSplitP₁_at_zero`, `ts1s2s0_sub_ts2s1s0_eq_commutator`, `cyclic_trace_kills_h3_term`, and `cyclic_trace_poleSplitP₁_eq_h_pow4`; Item 3 via `chi4_poleSplitP₁`, `chi1111_poleSplitP₁`, `chi31_poleSplitP₁`, `chi22_poleSplitP₁`, `chi211_poleSplitP₁`, `chi211_sub_chi31_poleSplitP₁`, `wt31_hecke_and_braid_laws`, `wt22_hecke_and_braid_laws`, `trProtonFlagUp_eq`, `trNeutronFlagUp_eq`, and `trNeutronFlagUp_sub_trProtonFlagUp`; Item 4 via `trM4_poleSplitP₁`, `trM4_poleSplitP₁_canonical_cleared`, and `proton_pin_typeB_counterterm_balance`.",
    },
  ],
});
