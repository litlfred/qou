import { remark } from "../../schema/builders";

export default remark({
  label: "rem:neutron-stars-five-equations",
  title: "Neutron stars with five equations of state",
  interprets: "meqou-standard-model:chap:nuclear-interactions",
  uses: [],
  cites: ["fonseca2021-j0740", "miller2021-nicer", "abbott2018-gw170817", "abbott2019-gw170817-properties", "hinderer2008", "zimanyi-moszkowski1990", "walecka1974", "guichon1988"],
  tags: ["neutron-star", "equation-of-state", "tidal-deformability", "comparison"],
  computation: {
    engine: "python",
    script: "computations/nuclear/neutron_star_eos_tov_and_gw170817_probe.py",
    witness: ["computations/nuclear/neutron-star-eos-tov-and-gw170817.witness.json"],
    status: "verified",
  },
  authorNotes: [
    { kind: "note", date: "2027-01-02", body: "Replaces one sentence of the closing of the nuclear chapter (owner card 2027-01-02, \"Yes, keep the paragraph\"). Corrected: the sentence said that the exponential and the touching-bag arm clear all four benchmarks; in the witness the touching-bag arm has Lambda_1.4 = 602.9, above the bound 580, and the other three arms fail at least one. It also called the sequences unconditionally causal; the witness checks the speed of sound up to eight times the saturation density, and one arm is capped by hand. Lean: QOU.Nuclear.NeutronStarEOSTOVAndGW170817Bridge (general inequalities, not the sequences). Audit: docs/audits/2026-12-30-neutron-star-eos-tov-and-gw170817-audit.md." },
  ],
});
