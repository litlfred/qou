import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:nuclear-chamber-groebner-basis",
  title:
    "Physical cluster chamber, drip-line monomer reduction, and the Hoyle triple-alpha bottleneck",
  lean: {
    ref: "qou:QOU.MathlibInfra.nuclear_chamber_groebner_basis_full_statement",
    validation: "not_checked",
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
    { kind: "status", date: "2026-12-11", body: "Lean fill (bean qou-tduc): items 4 (G_phys is the minimal reduced Gröbner basis on C_phys, in the fiber form: one standard monomial per fiber, it is the strict cost minimum, leading monomials = non-minimal monomials, reducedness) and 5 (global confluence of the adjacent shell promotions for all C_s >= 1) are proved in ToricConicOpt/NuclearChamberReducedGB.lean and returned from conj:nuclear-chamber-graver-enumeration, which keeps only the Graver/circuit/universal-Gröbner/fan counts. lean.ref is now nuclear_chamber_groebner_basis_full_statement (items 1-5)." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): closing words of the scope sentence: \"are [the chamber enumeration conjecture](#conj:nuclear-chamber-graver-enumeration).\" The conjecture already links back to prop:nuclear-chamber-groebner-basis." },
    { kind: "status", date: "2026-12-11", body: "Standing rule 1: the Graver/circuit/universal-Gröbner/fan counts, the claim that the eleven rules are the minimal reduced Gröbner basis, and shell confluence move to conj:nuclear-chamber-graver-enumeration (bean qou-tduc). The 2026-11-29 caveat is resolved by the narrowing; lean.ref is main's bundle QOU.Nuclear.NuclearChamberGroebnerBasis.nuclear_chamber_groebner_basis (nuclear-chamber-groebner-basis.lean), which proves all remaining items (merge with main 2026-12-11; the drain branch's identical bundle was dropped)." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `gPhys_strict_cost_decrease_of_chamber` proves that each of the eleven binomials strictly decreases the cluster cost inside the physical chamber; the Graver, circuit, universal Gröbner and Gröbner-fan counts ($28$, $17$, $27$, $73$) and the reducedness of the eleven-element basis are not formalised by it." },
    {
      kind: "note",
      date: "2026-11-23",
      body: "Formalized in `folio/quantum-observable-universe/lean/QOU/MathlibInfra/NuclearChamberGS.lean` (`gPhys_in_kernel_A0`, `gPhys_strict_cost_decrease_of_chamber`, `he5_normal_form_eq_alpha_neutron`, `light_nuclide_normal_forms`, `hoyle_triple_alpha_bottleneck`, `mayerJensen_cumulative_magic`, `capacitated_shell_occupancy_or_hole_pos`) and `SymmetryReducedDualCertificate.lean` (`graver_test_set_certifies_global_ip_min`). Exhaustive 80-dps enumeration of the 28 unsigned Graver elements, 17 circuits, 27 universal Gröbner basis binomials, and 73 Gröbner fan chambers of `A_0`, together with the QOU `q_0` (bare and tower) vs AME2020 chamber coincidence check, is recorded in `computations/probes/lp_bootstrap_dual_gaps/chamber-gs-model-a-b.witness.json`.",
    },
  ],
});
