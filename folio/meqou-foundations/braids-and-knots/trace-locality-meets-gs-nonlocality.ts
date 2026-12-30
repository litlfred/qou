import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:trace-locality-meets-gs-non-locality",
  title: "Markov locality of single Hecke crossings",
  lean: {
    ref: "qou:QOU.SchurWeyl.MarkovLocality.markov_locality_every_item",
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
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.SchurWeyl.MarkovLocality.markov_locality_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21259." },
    { kind: "note", date: "2026-12-15", body: "Existence (bean qou-nhd1): the hypothesis that a Jones–Markov trace exists is discharged in Lean at field level for generic q by QOU.SchurWeyl.SeminormalRep.ocneanu_trace_markov_pm (lean/BraidKnotOctonion/OcneanuMarkovStabilisation.lean). For q ≠ 0, q and q² not roots of unity and every z, it gives a Markov trace family on H_n(q) (the Wenzl-built ocneanuMarkovTraceEveryZ) with tr(xσ_n) = z tr(x), tr(xσ_n⁻¹) = (z − (q − q⁻¹)) tr(x) and σ⁻¹ = σ − (q − q⁻¹) two-sided. Standard axioms. lean.ref is unchanged: the statement takes tr_M as given, which markov_locality_single_crossing matches exactly; ring-level existence stays with thm:markov-trace-ring-level." },
    { kind: "note", date: "2026-12-11", body: "Hypothesis stated (owner standing rule 2026-12-11, rule 2): tr_M is the Jones–Markov trace, whose Markov property is the positive clause. New Lean sibling trace-locality-meets-gs-nonlocality.lean proves σ⁻¹ = σ − (q − q⁻¹) from the quadratic relation (hecke_inv_eq) and the negative clause from the Markov property (markov_locality_single_crossing); axioms propext, Quot.sound. The class HasReconciliation, which assumed the conclusion, is no longer the ref." },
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
