import { remark } from "../../schema/builders";

export default remark({
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Lean strengthened (agent:strengthen-2026-12-11): section TraceTruncation formalises the trace-truncation bound of the prose. blockTrace is the Ocneanu–Wenzl block form Σ_λ W_λ χ_λ; blockTrace_sub_active (any commutative ring) shows the truncation error is the tail over s \\ A; hecke_trace_truncation_bound (linearly ordered commutative ring) proves q^Δ·|error| ≤ β^ℓ·Σ_{λ∉A} a_λ dim λ; hecke_trace_truncation_bound_inv gives the C·q^(-Δ) form over an ordered field; norm_list_prod_le_pow and character_le_of_generator_norm derive the character bound |χ_λ| ≤ dim λ·β^ℓ from generator norms ≤ β. OPEN (hypotheses): the weight decay |W_λ|·q^Δ ≤ a_λ outside the active set, the generator norm bound β in the Hoefsmit representations, and the linear growth of Δ in n. Lean ref moved to hecke_trace_truncation_bound; the geometric model and hecke_convergence_bound are kept." },
    { kind: "note", date: "2026-12-07", body: "Reclassified from a proposition to a remark: its only support is a fit or a comparison with measured data, so it is not proved (owner card 2026-12-07, thread \"Write mass-theory narrative proofs\")." },
    { kind: "status", date: "2026-12-11", body: "Lean made symbolic (owner ruling 2026-12-11, verbatim option \"Symbolic + remark (Recommended)\"): the error model C·s^(k-3) is stated over any commutative ring, and hecke_convergence_bound now proves that for any C ≥ 0 and rate r > 1 the model error falls below any positive floor from some level on. The fitted C = 0.001, r = 4.0 and the H₃–H₅ errors moved to rem:hecke-convergence-bound-measured-comparison. Once symbolic the theorem is elementary (a geometric sequence with ratio below 1 tends to 0). The trace-truncation bound in the prose is not formalised." },
    { kind: "note", body: "Lean sibling: the ring part (predictedMAE, its recursion and the fraction-free form r^(k-3)·MAE = C) is over any commutative ring; only hecke_convergence_bound is archimedean over $\\mathbb{R}$ (AGENTS.md §7c)." },
  ],
  label: "rem:hecke-convergence-bound",
  title: "Hecke convergence bound: $\\mathrm{MAE}(H_k) \\leq C \\cdot r^{-(k-3)}$",
  lean: { ref: "qou:QOU.BraidKnot.hecke_trace_truncation_bound", validation: "not_checked" },
  uses: [],
  tags: ["convergence", "hecke-level", "plancherel", "mass-formula"],
});
