import { lemma } from "../../schema/builders";

export default lemma({
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "The $U_q(\\mathfrak{sl}_2)$–$H_n(q)$ Schur–Weyl decomposition of $V^{\\otimes n}$ over two-row partitions $\\lambda \\vdash n$ ($\\ell(\\lambda) \\le 2$, giving $\\lfloor n/2 \\rfloor + 1$ summands) is cited (`provedIn`) to Jimbo (1986) at $N = 2$.",
    },
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "The Lean declaration eigenbasis_decomposition returns the bound $\\#\\{\\lambda\\} \\leq \\lfloor n/2 \\rfloor + 1$ as a field of its input; the Schur--Weyl decomposition of $V^{\\otimes n}$ and the braid action on each $S_\\lambda$ are not formalised.",
    },
    {
      kind: "note",
      date: "2026-08-08",
      body:
        "**§7c base-ring note.** The eigenbasis data in " +
        "`lean/QOU/FeynmanPathIntegrals.lean` is real-valued by design: " +
        "`markovWeight : YoungDiagram → ℝ`, " +
        "`partialTrace : YoungDiagram → carrier → ℝ`, and the derived " +
        "`transitionAmplitude : carrier → ℝ`. A transition amplitude is a " +
        "physical observable, and the file's surrounding claims about it are " +
        "the ε–δ classical-limit statements (`planck_limit`, " +
        "`|qNum q m - (m : ℝ)| < ε`). The Wedderburn decomposition indexing " +
        "these weights is generic upstream; what this lemma names is its " +
        "archimedean evaluation.",
    },
  ],
  label: "lem:feynman-eigenbasis-decomposition",
  lean: { ref: "qou:QOU.FeynmanPathIntegrals.eigenbasis_decomposition",
    validation: "not_checked",
  },
  title: "Eigenbasis decomposition for the Feynman amplitude",
  tags: ["schur-weyl", "eigenbasis", "feynman", "hecke", "decomposition"],
  uses: ["prop:knot-eigenbasis-complete"],
  cites: ["jimbo1986"],
  tracking: ["qou-4r7w"],
  provedIn: {
    cite: "jimbo1986",
    locator:
      "main theorem specialised to N = 2: U_q(sl_2) and H_n(q) double-centralise on V^{⊗n} (dim V = 2), decomposing V^{⊗n} over two-row partitions λ ⊢ n (ℓ(λ) ≤ 2)",
  },
  proofs: ["prf:feynman-eigenbasis-decomposition"],
});
