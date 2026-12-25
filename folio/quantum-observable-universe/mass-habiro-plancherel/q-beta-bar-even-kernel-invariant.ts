import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-beta-bar-even-kernel-invariant",
  title:
    "Bar-evenness of the $\\alpha_{\\mathrm{EM}}$ kernel and failure of bar-evenness for the N=2 factor of the $\\mathfrak{Q}_\\beta$ ladder",
  lean: {
    ref: "qou:QOU.MassTheory.Backing.QBetaBarEvenKernelInvariant.q_beta_bar_even_kernel_invariant",
    validation: "not_checked",
  },
  uses: [
    "prop:q-beta-c-2-eq-neg-one-structural",
    "conj:q-beta-c-k-recursion-from-habiro-q-difference",
  ],
  cites: ["jones1987", "wenzl1988", "habiro2004"],
  computation: {
    engine: "sympy",
    script:
      "computations/qbeta/qbeta_bar_even_kernel_invariant_probe.py",
    witness:
      "computations/qbeta/qbeta-bar-even-kernel-invariant-probe.witness.json",
    status: "verified",
  },
  tags: [
    "q-beta",
    "precision-ladder",
    "structural",
    "bar-involution",
    "kernel-invariant",
    "no-fit",
    "formalize-first",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Item 3 now carries its remainder in closed form. Lean: the fourth conjunct of the referenced theorem, and `hbar_pow_four_jet` in `QOU/Core/ExactJetRemainders.lean`, over a commutative ring and cleared of denominators." },
    { kind: "caveat", date: "2026-11-29", body: "Items 1--3 are formalised in Backing/QBetaBarEvenKernelInvariant.lean (q_beta_bar_even_kernel_invariant), over a field with $q \\neq 0$; item 3 with explicit remainders regular at $t = 0$. The former statement asserted that a clean integer-$u$ ladder exists if and only if $R$ is bar-even, with bar-evenness read as evenness in $t = q - 1$; that equivalence is unproved and the two readings of bar-evenness differ." },
    {
      kind: "status",
      body:
        "**Theorem (this proposition).** Sorry-free Lean proof " +
        "(`q-beta-bar-even-kernel-invariant.lean`) — one-line `ring` identity " +
        "over `CommRing R` plus a symbolic substitution check on the N=2 " +
        "factor. **Compute (sympy):** verified in " +
        "`qbeta_bar_even_kernel_invariant_probe.py` (witness " +
        "`qbeta-bar-even-kernel-invariant-probe.witness.json`), assertion " +
        "`bar_even_invariant_holds_for_N2_factor` (passing).",
    },
  ],
});
