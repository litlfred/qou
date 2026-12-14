import { lemma } from "../../schema/builders";

export default lemma({
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-14",
      body: "The decomposition of $V^{\\otimes n}$ (quantum Schur–Weyl duality for $U_q(\\mathfrak{sl}_2)$ and $H_n(q)$) is cited (`provedIn`) to Jimbo (1986); the locator names the result, not a theorem number, because no number could be verified (Jimbo's paper is cited as a whole for this duality in arXiv:1008.3739 §4.2 and arXiv:hep-th/9310078 §1). The count of summands, $\\#\\{\\lambda \\vdash n : \\ell(\\lambda) \\le 2\\} = \\lfloor n/2 \\rfloor + 1$ with spins $2j = n - 2\\lambda_2$, is proved for every $n$ in the Lean sibling (`card_twoRowPartitions`, `twice_spin`, `spin_surjective`). The $U_q(\\mathfrak{sl}_2)$-module, the Hecke action and the isomorphism are not formalised.",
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
  lean: { ref: "qou:QOU.FeynmanEigenbasis.card_twoRowPartitions",
    validation: "not_checked",
  },
  title: "Eigenbasis decomposition for the Feynman amplitude",
  tags: ["schur-weyl", "eigenbasis", "feynman", "hecke", "decomposition"],
  uses: ["prop:knot-eigenbasis-complete"],
  cites: ["jimbo1986"],
  provedIn: {
    cite: "jimbo1986",
    locator:
      "the paper's q-analogue of Schur–Weyl reciprocity (no theorem number verified): the R-operator gives an action of H_n(q) on V^{⊗n} commuting with U_q(gl(N+1)), each image the full centraliser of the other for q not a root of unity; specialised to N + 1 = 2 (dim V = 2), so the summands are indexed by λ ⊢ n with ℓ(λ) ≤ 2. Cited for the decomposition only; the count ⌊n/2⌋ + 1 is proved in the Lean sibling.",
  },
  tracking: ["qou-4r7w"],
  proofs: ["prf:feynman-eigenbasis-decomposition"],
});
