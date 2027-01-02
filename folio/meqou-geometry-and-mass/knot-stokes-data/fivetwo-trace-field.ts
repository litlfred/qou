import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fivetwo-trace-field",
  renamedFrom: ["meqou-annexes:prop:fivetwo-trace-field"],
  lean: {
    ref: "qou:FiveTwo.fiveTwo_trace_field",
    validation: "not_checked",
  },
  title:
    "The $5_2$ saddle cubic is irreducible over $\\mathbb{Q}$ with discriminant $-23$, a non-square",
  tags: [
    "five-two",
    "trace-field",
    "discriminant",
    "cubic-field",
    "bar-odd",
    "quadratic-resolvent",
  ],
  uses: ["prop:hyperbolic-knot-shape-fields"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-08-19",
      body:
        "**Proved sorry-free** — Lean `FiveTwo.disc_eq_neg_23` " +
        "(`FiveTwoSumRuleIntegrand.lean`). Stated over a generic " +
        "`CommRing R` with the three Vieta relations as hypotheses (§7c: no " +
        "ordering, no radical, no archimedean construct), discharged by " +
        "`rw [disc_eq_symm, e1, e2, e3]; norm_num`. The geometric reading in " +
        "the block body — that this is the invariant trace field of $5_2$, " +
        "with one real and one complex-conjugate pair of embeddings — is the " +
        "archimedean specialisation and is classical; it is not part of what " +
        "the Lean discharges.",
    },
    {
      kind: "caveat",
      date: "2026-12-08",
      body:
        "The proposition's Lean is `FiveTwo.fiveTwo_trace_field` " +
        "(`FiveTwoTraceFieldArithmetic.lean`): the discriminant identity, " +
        "irreducibility over $\\mathbb{Q}$ and the two non-squares. The field " +
        "theory built on them ($d_K = -23$, the $S_3$ Galois group, the unique " +
        "quadratic $\\mathbb{Q}(\\sqrt{-23})$, the trace-field identification) " +
        "is in `rem:fivetwo-trace-field-arithmetic`, cited and not formalised.",
    },
    {
      kind: "refined-framing",
      date: "2026-08-19",
      body:
        "The final section exists because the corpus carried the opposite " +
        "claim. `docs/audits/2026-07-18-5two-dilog-qsqrt7-bar-odd-action-home.md` " +
        "asserted that the $5_2$ invariant trace field is " +
        "$\\mathbb{Q}(\\sqrt{-7})$, reading it off $\\det(5_2) = 7$ — an " +
        "Alexander-polynomial datum. That premise was retracted 2026-08-11 " +
        "(bean `qou-ynff`, PR #5271); certification in " +
        "`computations/probes/qbeta_5two_trace_field_disc23_not_qsqrt7.py`, " +
        "correction recorded in " +
        "`docs/audits/2026-08-11-5two-trace-field-is-disc-minus-23.md`. The " +
        "distinction is stated in the block body rather than left implicit, " +
        "since both fields are genuinely attached to $5_2$ and only the layer " +
        "separates them.",
    },
  ],
});
