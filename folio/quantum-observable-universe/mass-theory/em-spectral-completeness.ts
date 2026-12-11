import { theorem } from "../../schema/builders";

export default theorem({
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Result-completeness drain (owner standing rule 2026-12-11, rules 2 and 3): the freeness of $E$ on $\\{\\mathrm{id}, c_{A,A}\\}$ and the Hecke relation are now stated as the hypothesis (they were asserted as conclusions without proof); the identification $V_- \\cong \\mathbf{1}$ and the integer-power normalisation sentence moved to `rem:em-spectral-singlet-unit-object`. `lean.ref` moved from the $2 \\times 2$ diagonal-matrix model (which proved item 1 only, for a diagonal $c$) to `em_spectral_completeness_two_strand` in the sibling `em-spectral-completeness.lean`, which proves items 1-4 from the hypothesis over any integral domain; it supersedes the 2026-11-29 caveat." },
    { kind: "caveat", date: "2026-12-11", body: "The Lean declaration `em_spectral_completeness_hecke` proves, over any commutative ring $R$ with $q$ a unit and for any $R$-algebra element $\\sigma$ with $\\sigma^2 = (q - q^{-1})\\sigma + 1$: the cleared relations $U^2 = [2]_q U$, $\\sigma U = -q^{-1} U$, $\\sigma(\\sigma + q^{-1}) = q(\\sigma + q^{-1})$, $U(\\sigma + q^{-1}) = 0$, $U + (\\sigma + q^{-1}) = [2]_q$ and $[3]_q + 1 = [2]_q^2$; given $[2]_q$ a unit, the orthogonal idempotents $e_\\pm$ summing to $1$ with $[2]_q e_- = U$, $[2]_q e_+ = \\sigma + q^{-1}$ and $\\sigma = q e_+ - q^{-1} e_-$; and, as a non-vacuity witness, a $2 \\times 2$ matrix model with both idempotents non-zero. The uniqueness of the idempotents, the freeness of $\\mathrm{End}_{\\mathbf{C}}(A \\otimes A)$, the identification $V_- \\cong \\mathbf{1}$ and the values $\\mathrm{tr}_q(e_+) = [3]_q$, $\\mathrm{tr}_q(e_-) = 1$ are not formalised (`HeckeTwoStrand.trace_completeness` takes them as hypotheses)." },
  ],
  label: "thm:em-spectral-completeness",
  title:
    "Two-strand spectral completeness over a commutative ring $R$",
  lean: {
    ref: "qou:QOU.Archimedean.em_spectral_completeness_hecke",
    validation: "not_checked",
  },
  uses: ["prop:wedderburn-trace-identity", "prop:braiding-eigenvalue-extraction"],
  computation: {
    engine: "python",
    script: "computations/rt_c23_singlet_sign_core.py",
    witness: "computations/rt-c23-singlet-sign-core.witness.json",
    status: "verified",
  },
  tags: [
    "spectral-completeness",
    "wedderburn",
    "central-idempotent",
    "frobenius",
    "commutative-ring",
    "two-strand",
    "gauge-channel",
    "uniqueness",
  ],
});
