import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "The statement now says what `exists_in_hecke` proves (result-completeness standing rule 2): the underlying element is the Borromean word, whose normal-form coordinates are well defined in every algebra satisfying the Hecke and braid relations, and the strand weights label the strands without changing the word. The proof no longer speaks of a product of typed crossings, which neither the definition nor the Lean contains." },
    { kind: "note", date: "2026-12-07", body: "Lean now backs the well-definedness claim: `QOU.CategoricalProton.exists_in_hecke` (via `QOU.BorromeanNF.borromean_word_well_defined`) gives one normal-form coordinate vector of $H_3(q)$ that evaluates to $(\\sigma_1\\sigma_2^{-1})^3$ in every algebra satisfying the Hecke and braid relations. The colour labels do not change the braid word. LP-stability stays unformalised, as the statement says. The older caveats about the zero witness refer to the previous target `CategoricalProton.exists`, which is kept." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration CategoricalProton.exists proves only that the structure CategoricalProton is inhabited, by the zero witness; existence of $\\mathcal{B}_3(\\mathfrak{u},\\mathfrak{u},\\mathfrak{d})$ in $H_3(q)$ and its Frobenius stability are not formalised." },
    {
      kind: "caveat",
      date: "2026-08-08",
      body:
        "**Lean sibling proves a degenerate witness.** " +
        "`QOU.CategoricalProton.exists` is `Nonempty CategoricalProton`, " +
        "discharged by `skein_uu = skein_ud = 0` — a zero-mass proton. The " +
        "statement above asserts membership in $H_3(q)$ and Frobenius " +
        "stability $G x[\\gamma] \\ge 0$; `CategoricalProton` carries two " +
        "reals and two defaulted fields and no properties, so neither claim " +
        "is *statable* against the type. A sharper witness is therefore not " +
        "the repair — the structure must carry its defining properties first, " +
        "which is blocked on the Hecke NF reduction infrastructure. Class A + " +
        "narrative audit: " +
        "`docs/audits/2026-08-08-narrative-lean-equivalence-nonempty-kernels.md`.",
      see: "docs/audits/2026-08-08-narrative-lean-equivalence-nonempty-kernels.md",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): A separate proposition establishes [uniqueness of the categorical proton](#prop:categorical-proton-unique) up to braid isotopy." },
  ],
  label: "prop:categorical-proton-exists",
  title: "Existence of the categorical proton",
  lean: { ref: "qou:QOU.CategoricalProton.exists_in_hecke",
    validation: "not_checked",
  },
  uses: ["def:categorical-proton"],
  proofs: ["prf:categorical-proton-exists"],
  tags: ["existence", "proton", "baryon"],
});
