import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hoefsmit-V21-cos-symmetrization",
  lean: {
    ref: "qou:QOU.BraidKnot.hoefsmit_V21_cos_symmetrization",
    validation: "not_checked",
  },
  title:
    "Hoefsmit seminormal matrices for $V_{(2,1)}$: Hecke quadratic, trace $q - q^{-1}$, determinant $-1$, and phase-inversion invariance of the symmetrised character",
  uses: ["prop:hecke-1d-irrep-closed-form-character"],
  proofs: ["prf:hoefsmit-V21-cos-symmetrization"],
  cites: [
    "hoefsmit1974",
    "wenzl1988",
    "jones1985",
  ],
  tags: [
    "hecke-algebra",
    "hoefsmit-seminormal",
    "2d-irrep",
    "markov-symmetrization",
    "cos-resummation",
    "V_(2,1)",
    "non-trivial-markov-machinery",
    "1ppb-roadmap",
  ],
  computation: {
    engine: "mpmath",
    // Verifies the Hoefsmit V_(2,1) closed forms (d1, d2, b^2 =
    // (h^2+3)/(h^2+4)), the Hecke + braid relations of the explicit
    // matrices, and the proton trace cross-validation. The
    // cos-symmetrized character remains conditional on
    // prop:q-beta-cos-resummation (former probe
    // probe_q_beta_operator_valued_N2.py was deleted).
    script: "computations/hoefsmit_b_squared_reconciliation.py",
    witness: "computations/hoefsmit-b-squared-reconciliation.witness.json",
    status: "experimental",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Fix round after independent review: item 3 now assumes 2 != 0 in R, which the definition of cos_alg as (zeta + zeta^{-1})/2 needs (the Lean identity holds over any field because Lean sets x/0 = 0, but cos_alg then means nothing). codata2022 moved to rem:hoefsmit-V21-cos-ansatz, the only block that cites it.",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rules 3 and 4): the statement is now the three items the Lean hoefsmit_V21_cos_symmetrization proves (Hecke quadratic for both matrices, trace and determinant of rho(sigma_1), zeta <-> zeta^{-1} invariance of the symmetrised character), with the new narrative proof prf:hoefsmit-V21-cos-symmetrization. The eigenphase ansatz, the boxed trace decomposition and the q_0 numerics moved to rem:hoefsmit-V21-cos-ansatz.",
    },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
    {
      kind: "status",
      body: "- **The Hoefsmit V_(2,1) matrices are explicit closed forms in $q$**:\n  $d_1 = q^3/(q^2+1), d_2 = -q^{-1}/(q^2+1), b^2 = d_1 d_2 + 1$.\n  These are *substrate-derivable* — no empirical inputs.\n- **The cos-symmetrized character is an ansatz** ([`rem:hoefsmit-V21-cos-ansatz`](#rem:hoefsmit-V21-cos-ansatz)), conditional on\n  [`prop:q-beta-cos-resummation`](#prop:q-beta-cos-resummation)'s\n  eigenphase identification.\n- **The full decomposition is verified bit-exact at 50 dps** via\n  [`probe_q_beta_three_irrep_closed_form.py`](../../computations/probe_q_beta_three_irrep_closed_form.py)\n  and\n  [`probe_q_beta_1d_irrep_universal.py`](../../computations/probe_q_beta_1d_irrep_universal.py).",
    },
  ],
});
