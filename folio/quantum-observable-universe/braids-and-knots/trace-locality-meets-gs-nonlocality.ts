import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:trace-locality-meets-gs-non-locality",
  tracking: ["qou-nhd1"],
  cites: ["jones1987"],
  provedIn: {
    cite: "jones1987",
    locator:
      "§5 (Ocneanu's trace on H_∞(q): the unique normalised trace with tr(xσ_n) = z·tr(x) for x ∈ H_n(q)); the σ_n⁻¹ identity with z_- = z − (q − q⁻¹) follows from the quadratic relation σ_n⁻¹ = σ_n − (q − q⁻¹)",
  },
  title: "Markov locality of single Hecke crossings",
  lean: {
    ref: "qou:QOU.Observations.TraceLocalityMeetsGsNonLocality.HasReconciliation",
    validation: "not_checked",
  },
  uses: [
    "thm:markov-trace-ring-level",
    "rem:non-commutative-probability-dictionary",
  ],
  tags: [
    "locality",
    "markov-property",
    "grobner-shirshov",
    "issue-649",
    "established",
  ],
  proofs: ["prf:trace-locality-meets-gs-non-locality"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Cited result (owner card 2026-12-11, verbatim option \"Cite + Lean bean (Recommended)\"): the result is proved in jones1987 (see provedIn), and this paper does not re-prove it in Lean. The lean.ref `QOU.Observations.TraceLocalityMeetsGsNonLocality.HasReconciliation` is a class carrying a trace, a parameter and a generator family as data; it is a wrapper and states neither identity. Formalising the cited theorem in Lean is bean qou-nhd1." },
    { kind: "caveat", date: "2026-11-29", body: "The lean.ref names the class HasReconciliation, which carries a Markov trace, a parameter and a generator family as data; no declaration states or proves the identities $\\mathrm{tr}_{M,n+1}(x\\sigma_n^{\\pm 1}) = z_{\\pm}\\,\\mathrm{tr}_{M,n}(x)$ for $H_n(q)$, so the proposition is not formalised." },
    {
      kind: "refined-framing",
      date: "2026-11-15",
      body:
        "Part (3), the product factorisation of the Markov trace over the Gröbner–Shirshov normal form, was removed from the statement on owner ruling (2026-11-15) and moved to `rem:trace-locality-product-factorisation-check`. Its proof left the vertex volumes undefined and relied on multiplicativity of the trace, which does not hold; what survives is a finite check of the Wedderburn block weights for n ≤ 5. The Lean class `HasReconciliation` still carries a `productFactorisation` field, so it now assumes more than this statement says; that is for the Lean-foundations work to rescope.",
    },
    {
      kind: "refined-framing",
      date: "2026-11-15",
      body:
        "Part (2), Gröbner–Shirshov non-locality, had no precise statement and was moved to `rem:trace-locality-gs-non-locality` on owner ruling (2026-11-15). The statement now carries Markov locality only. The Lean class `HasReconciliation` still names the reconciliation; that is for the Lean-foundations work to rescope.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): The contrast with the Gröbner–Shirshov reduction to normal form is described in [rem:trace-locality-gs-non-locality](#rem:trace-locality-gs-non-locality)." },
  ],
});
