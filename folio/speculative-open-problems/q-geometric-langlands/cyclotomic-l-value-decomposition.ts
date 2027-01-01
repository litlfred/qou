import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cyclotomic-l-value-decomposition",
  title:
    "Cyclotomic depth-$n$ generators decompose into Dirichlet $L$-values: $\\beta(3) = \\pi^3/32$ as a corollary",
  lean: {
    ref: "qou:QOU.BraidKnot.CyclotomicLValueDecomposition.charPolylog_eq_zeta_add_gauss",
    validation: "not_checked",
  },
  computation: {
    engine: "mpmath",
    script: "computations/cl_n_l_value_decomposition.py",
    witness:
      "computations/cl-n-l-value-decomposition.witness.json",
    status: "verified",
  },
  cites: ["bloch2000", "zagier1986"],
  proofs: ["prf:cyclotomic-l-value-decomposition"],
  tracking: ["qou-u7cl"],
  tags: [
    "dirichlet-l-value",
    "catalan-beta",
    "gauss-sum",
    "hurwitz-lerch",
    "cyclotomic",
    "polylogarithm",
    "graded-mikusinski",
    "theorem-level",
    "analytic-number-theory-bridge",
  ],
  // The constructive proof of β(3)=π³/32 invokes Theorem A
  // (prop:jonquiere-cyclotomic-tate-rationality) only. The edge to the
  // dimension count (now conj:cyclotomic-dimension-synthesis-all-depths) was
  // cut 2026-11-21: the proof never uses it, and keeping it would make this
  // proposition downstream of a conjecture.
  uses: [
    "meqou-geometry-and-mass:prop:jonquiere-cyclotomic-bernoulli-rationality",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-19",
      body: "Proof: `prf:cyclotomic-l-value-decomposition`. Lean: `lean.ref` is `charPolylog_eq_zeta_add_gauss`, the inversion $(K-1)\\,\\mathrm{Li}_n(\\zeta_K^b) = (K^{1-n}-1)\\zeta(n) + \\sum_{\\chi \\neq 1} \\chi(b^{-1}) G(\\chi) L(\\chi^{-1}, n)$ for primitive $\\psi$, $n \\ge 2$, $b$ a unit. The same file proves the forward identity `sum_char_mul_charPolylog`, the parity split and both Clausen forms, and the finite Gauss-sum core `twisted_char_sum_eq_inv_mul_gaussSum`. The $\\beta(3) = \\pi^3/32$ corollary is the instance `lValueDecomposition_real` (from `DirichletL.beta3IsLChi4_3_holds`). The parity-restricted (Clausen) form of the inversion is `charPolylog_add_neg_eq_even` and `charPolylog_sub_neg_eq_odd`, with `charPolylog_add_neg_eq_re` identifying their left sides as $2\\,\\mathrm{Re}$ and $2i\\,\\mathrm{Im}$ of $\\mathrm{Li}_n(\\zeta_K^b)$.",
    },
    {
      kind: "note",
      date: "2026-08-07",
      body:
        "**§7c base-ring note (archimedean specialisation).** " +
        "The Lean module " +
        "`lean/QOU/BraidKnot/CyclotomicLValueDecomposition.lean` uses " +
        "`Real.pi`. These are real-analytic constructs with no " +
        "generic-`CommRing` counterpart, so the `ℝ` specialisation is " +
        "forced by the statement itself rather than chosen. The block " +
        "therefore sits on the archimedean side of the §7c wall by " +
        "construction.",
    },
  ],
});
