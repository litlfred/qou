import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:nuclear-chamber-groebner-basis",
  title:
    "Physical cluster chamber, drip-line monomer reduction, and the Hoyle triple-alpha bottleneck",
  lean: {
    ref: "qou:QOU.Nuclear.NuclearChamberGroebnerBasis.nuclear_chamber_groebner_basis",
    validation: "validated",
  },
  proofs: ["prf:nuclear-chamber-groebner-basis"],
  uses: [
    "prop:nuclear-groebner-reduction",
    "prop:confinement-lp",
    "def:lp-confined",
  ],
  cites: [
    "graver1975",
    "conti-traverso1991",
    "sturmfels-thomas1997",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/probes/lp_bootstrap_dual_gaps/chamber_gs_model_a_b_probe.py",
    witness:
      "computations/probes/lp_bootstrap_dual_gaps/chamber-gs-model-a-b.witness.json",
    status: "verified",
  },
  tags: [
    "nuclear-binding",
    "toric-ideal",
    "groebner-fan",
    "graver-basis",
    "drip-line",
    "hoyle-state",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Restated (owner card 2026-12-11, \"Apply all\"): the unproved parts of items 1-2 (the Graver / circuit / universal Gröbner / fan counts 28, 17, 27, 73, and the claim that the eleven binomials form the reduced Gröbner basis) moved to a computation remark in the body, backed by the exact enumeration witness. The proposition keeps the strict cost decrease of the eleven rules in the physical chamber (gPhys_strict_cost_decrease_of_chamber), the normal forms and the Hoyle / shell items; items renumbered 1-3.",
    },
    { kind: "status", date: "2026-12-11", body: "Standing rule 1: the Graver/circuit/universal-Gröbner/fan counts, the claim that the eleven rules are the minimal reduced Gröbner basis, and shell confluence move to conj:nuclear-chamber-graver-enumeration (bean qou-tduc). The 2026-11-29 caveat is resolved by the narrowing; lean.ref is main's bundle QOU.Nuclear.NuclearChamberGroebnerBasis.nuclear_chamber_groebner_basis (nuclear-chamber-groebner-basis.lean), which proves all remaining items (merge with main 2026-12-11; the drain branch's identical bundle was dropped)." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `gPhys_strict_cost_decrease_of_chamber` proves that each of the eleven binomials strictly decreases the cluster cost inside the physical chamber; the Graver, circuit, universal Gröbner and Gröbner-fan counts ($28$, $17$, $27$, $73$) and the reducedness of the eleven-element basis are not formalised by it." },
    {
      kind: "note",
      date: "2026-11-23",
      body: "Formalized in `folio/quantum-observable-universe/lean/QOU/MathlibInfra/NuclearChamberGS.lean` (`gPhys_in_kernel_A0`, `gPhys_strict_cost_decrease_of_chamber`, `he5_normal_form_eq_alpha_neutron`, `light_nuclide_normal_forms`, `hoyle_triple_alpha_bottleneck`, `mayerJensen_cumulative_magic`, `capacitated_shell_occupancy_or_hole_pos`) and `SymmetryReducedDualCertificate.lean` (`graver_test_set_certifies_global_ip_min`). Exhaustive 80-dps enumeration of the 28 unsigned Graver elements, 17 circuits, 27 universal Gröbner basis binomials, and 73 Gröbner fan chambers of `A_0`, together with the QOU `q_0` (bare and tower) vs AME2020 chamber coincidence check, is recorded in `computations/probes/lp_bootstrap_dual_gaps/chamber-gs-model-a-b.witness.json`.",
    },
  ],
});
