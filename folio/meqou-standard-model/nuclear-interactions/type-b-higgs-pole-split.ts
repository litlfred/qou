import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:type-b-higgs-pole-split",
  lean: {
    ref: "qou:QOU.Nuclear.TypeBHiggsPoleSplit.type_b_higgs_pole_split_package",
    validation: "leanok",
  },
  title:
    "Type-B Hecke boundary pole expansion in $H_4(q)$, $O(h^3)$ commutator suppression, five-partition character table, and canonical Markov trace identity",
  uses: [
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:aether-parameter",
    "meqou-foundations:def:hecke-normal-form",
    "prop:neutron-proton-isospin-two-row-em-bridge",
  ],
  cites: ["hoefsmit1974", "wenzl1988", "cherednik1991"],
  computation: {
    engine: "mpmath",
    script: "computations/probes/type_b_higgs_pole_split_probe.py",
    witness:
      "computations/probes/type-b-higgs-pole-split-probe.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  proofs: ["prf:type-b-higgs-pole-split"],
  tags: [
    "hecke-algebra",
    "type-b-hecke",
    "jucys-murphy",
    "isospin",
    "markov-trace",
    "wedderburn",
    "muon-mass",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body:
        "Proved over arbitrary `[CommRing R]` (`0` `sorry`, `0` custom axioms, `0` `ℝ`, `0` `[Field]`, `outside boundary: 0`) in `QOU/Nuclear/TypeBHiggsPoleSplit.lean` (`poleD₁_eq_one_add_h_gen₀`, `poleD₁_quadratic_h`, `poleD₁_typeB_quadratic`, `poleD₁_four_braid_gen₁`, `poleD₁_comm_gen₂`, `borromeanCoreV3_sub_one_eq`, `poleSplitP₁_tw_expansion`, `poleSplitP₁_coords`, `poleSplitP₁_eq_h_cube_smul`, `poleSplitP₁_at_zero`, `ts1s2s0_sub_ts2s1s0_eq_commutator`, `cyclic_trace_kills_h3_term`, `cyclic_trace_poleSplitP₁_eq_h_pow4`, `chi4_poleSplitP₁`, `chi1111_poleSplitP₁`, `chi31_poleSplitP₁`, `chi22_poleSplitP₁`, `chi211_poleSplitP₁`, `chi211_sub_chi31_poleSplitP₁`, `trProtonFlagUp_eq`, `trNeutronFlagUp_eq`, `trNeutronFlagUp_sub_trProtonFlagUp`, `trM4_poleSplitP₁`, `trM4_poleSplitP₁_canonical_cleared`, `proton_pin_typeB_counterterm_balance`, and bundled package `type_b_higgs_pole_split_package`), with `[CommRing R]` unit-hypothesis Hoefsmit seminormal trace cross-checks (`chi31R_active_words_eq_seminormal`, `chi22R_active_words_eq_seminormal`, `chi211R_active_words_eq_seminormal`). Certified at 85 decimal places (`q0Anchor = 'proton'`, `0` float64) in `computations/probes/type-b-higgs-pole-split-probe.witness.json` across beans `qou-v3oz`, `qou-694w`, and `qou-sd9s`.",
    },
  ],
});
