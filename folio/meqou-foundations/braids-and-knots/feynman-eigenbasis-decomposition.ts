import { lemma } from "../../schema/builders";

export default lemma({
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-22",
      body: "Part 2, cited to Jimbo 1986 before, is now proved: over any field, for every $q \\neq 0$ that is not a root of unity, `QOU.SchurWeyl.QuantumGL.quantum_schur_weyl_duality_sl2` (`BraidKnotOctonion/QuantumSl2NotRootOfUnity.lean`) proves that the images of $U_q(\\mathfrak{sl}_2)$ and $H_n(q)$ on $V^{\\otimes n}$ are each other's commutants, that the nonzero $V_\\lambda$ are simple and pairwise non-isomorphic, and that $V_\\lambda = 0$ exactly when $\\lambda$ has more than two rows; in characteristic $0$, `mult_spin` (`BraidKnotOctonion/QuantumGLHighestWeight.lean`) gives the spin $(\\lambda_1 - \\lambda_2)/2$. `lean.ref` names one theorem for all three parts, `feynman_eigenbasis_decomposition`, stated for the operators $\\sigma_i, E, F, K$ of this lemma; `BraidKnotOctonion/SchurWeylLetterSwap.lean` proves that these are the operators of the duality after renaming $e_0 \\leftrightarrow e_1$. The statement now says that part 2 is over a field of characteristic $0$.",
    },
    {
      kind: "status",
      date: "2026-12-14",
      body: "Proved for every $n$ over any commutative ring (Lean `decomposition_proved_part`, built on `QOU.BraidsAndKnots.QuantumSchurWeylSl2`): the $R$-operator $\\check R$ on slots $i, i{+}1$ satisfies the quadratic, braid and far-commutation relations that present the Hecke algebra (`σop_quadratic`, `σop_braid`, `σop_comm`); every word in the $\\sigma_i$ commutes with $K$, $E$, $F$ acting through the coproduct $\\Delta K = K \\otimes K$, $\\Delta E = E \\otimes K + 1 \\otimes E$, $\\Delta F = F \\otimes 1 + K^{-1} \\otimes F$ (`σword_comm_Uq`), and linear combinations of words follow by linearity; each $\\sigma_i$ preserves every weight space $W_k$, of dimension $\\binom{n}{k}$; and there are $\\lfloor n/2 \\rfloor + 1$ two-row partitions of $n$. Cited (`provedIn` Jimbo 1986, tracking qou-4r7w): that for $q$ not a root of unity each image is the full centraliser of the other, and the resulting decomposition $V^{\\otimes n} \\cong \\bigoplus V_\\lambda \\otimes S_\\lambda$ with its irreducible summands.",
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
  lean: { ref: "qou:QOU.FeynmanEigenbasis.feynman_eigenbasis_decomposition", validation: "leanok" },
  title: "Eigenbasis decomposition for the Feynman amplitude",
  tags: ["schur-weyl", "eigenbasis", "feynman", "hecke", "decomposition"],
  uses: ["prop:knot-eigenbasis-complete", "prop:quantum-schur-weyl-duality"],
  cites: ["jimbo1986"],
  proofs: ["prf:feynman-eigenbasis-decomposition"],
});
