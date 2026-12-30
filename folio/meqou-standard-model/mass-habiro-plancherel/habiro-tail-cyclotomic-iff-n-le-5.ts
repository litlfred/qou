import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:habiro-tail-cyclotomic-iff-n-le-5",
  title:
    "For $2 \\leq n \\leq 9$ the Habiro tail $D(n)$ is a cyclotomic product exactly for $n \\leq 5$ (computer-assisted)",
  uses: [],
  cites: ["billeyswanson2023"],
  computation: {
    engine: "python",
    script: "computations/cyclotomic_boundary_q1_proof_checks.py",
    witness: "computations/cyclotomic-boundary-q1-expansion.witness.json",
    status: "verified",
  },
  lean: { ref: "qou:QOU.Mass.CyclotomicBoundaryCertified.habiro_tail_cyclotomic_iff_n_le_5" },
  tags: ["habiro-tail", "cyclotomic", "computer-assisted"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): original wording: \"The same dichotomy for every $n \\ge 10$ is [the cyclotomic boundary conjecture](#conj:cyclotomic-boundary-at-keystone).\" The conjecture refers back to this proposition." },
    {
      kind: "status",
      date: "2026-11-28",
      body: "Computer-assisted. Lean covers n <= 20 (`QOU.Mass.CyclotomicBoundaryCertified`), the 2-adic lemma (`QOU.Mass.InvolutionTwoAdic`) and both hook identities for every partition (`QOU.Mass.HookContentBeta`); the Jucys-Murphy class sums and closed forms for all n are checked as symbolic identities by `computations/cyclotomic_boundary_q1_proof_checks.py`. The class sums are not in Lean: Mathlib has Young diagrams but no standard-tableau counts, characters of S_n or Jucys-Murphy elements, so they need either that theory or a combinatorial up-down (differential poset) recursion for sums of f^λ times content power sums. An independent review found no gap. The statement as given (2 <= n <= 9) is fully in Lean as `habiro_tail_cyclotomic_iff_n_le_5`, which joins the derivation `tailPoly_spec` (q^m D(n) = P_n(q) from the hook-length definition) to the boundary `cyclotomic_boundary`; the class-sum chain above concerns the extension to all n.",
    },
  ],
});
