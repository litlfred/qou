import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fujita-miyazawa-3n-bbn-qvalues",
  renamedFrom: ["meqou-standard-model:prop:fujita-miyazawa-3n-bbn-qvalues"],
  lean: {
    ref: "qou:QOU.Nuclear.FujitaMiyazawaThreeBodyAndBbnQValues.fujita_miyazawa_three_body_and_bbn_qvalues_package",
    validation: "leanok",
  },
  title:
    "Simplicial three-clique Tjon-line scaling, cleared Fujita--Miyazawa $\\Delta(1232)$ two-pion-exchange propagator positivity and equilateral $S$-wave quartet trace, Ikeda $N_\\alpha$ cluster additivity, and primordial nucleosynthesis mirror-branch $Q$-value identities",
  uses: [
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:aether-parameter",
    "meqou-standard-model:prop:kashiwara-crystal-a3-d3-and-watson-fcc-coulomb",
    "prop:deuteron-and-hall-post-three-body",
  ],
  cites: [
    "fujita-miyazawa1957",
    "hall-post1967",
    "machleidt-holinde-elster1987",
    "ericson-weise1988",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/nuclear/fujita_miyazawa_3n_and_bbn_qvalues_probe.py",
    witness: "computations/nuclear/fujita-miyazawa-3n-and-bbn-qvalues.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  proofs: ["prf:fujita-miyazawa-3n-bbn-qvalues"],
  tags: [
    "fujita-miyazawa",
    "three-nucleon-force",
    "tjon-line",
    "alpha-cluster",
    "charge-symmetry-breaking",
    "big-bang-nucleosynthesis",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Machine-checked at Stage T2 over arbitrary `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `ModuleCat`, `0` `[Field]`, `0` `field_simp`, `0` `classical`, `0` `ℝ`/`ℂ` imports) in `QOU/Nuclear/FujitaMiyazawaThreeBodyAndBbnQValues.lean`: `sixTriples_two_three_four_and_tjon_ratio`, `tjon_line_three_body_shift_ratios`, `ikeda_complete_vs_internal_alpha_triples`, `ikeda_three_alpha_and_four_alpha_additivity`, `ikeda_halo_capture_cancels_internal_three_body`, `delta_nucleon_q_gap_laurent_identity`, `delta_nucleon_propagator_denom_strict_pos`, `fm_crossed_delta_projector_cancellation`, `fm_swave_quartet_trace_and_equilateral_pos`, `fm_tensor_correlated_k3_k4_identities`, `bbn_dd_mirror_branch_csb_and_convention_identities`, `bbn_twelve_reactions_mirror_and_cycle_identities`, zero-instance hypothesis class `FujitaMiyazawaSimplicialThreeBodyClass`, and bundled package `fujita_miyazawa_three_body_and_bbn_qvalues_package`. Certified at 85 decimal places (`q0Anchor = 'proton'`, `0` float64, `selected = 'none'`) in `computations/nuclear/fujita-miyazawa-3n-and-bbn-qvalues.witness.json` for bean `qou-w7a1`.",
    },
  ],
});
