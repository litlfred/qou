import { definition } from "../../schema/builders";

export default definition({
  label: "def:atomic-mass-gb-nf",
  title: "Categorical density $\\rho_K$: atomic mass as Markov trace of the Gröbner–Shirshov normal form",
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-07",
      body: "The `lean.ref` resolves: `QOU.BraidKnot.GBNFAlgebra.atomicMassGBNF` is defined in the sibling `atomic-mass-gb-nf.lean` and is the mass expression $M_{\\mathrm{GS}}(K; \\rho)$ of this definition. The uniqueness clause is `categoricalDensity_existsUnique` there: for $m_e > 0$, $\\mathfrak{m}(K) > 0$ and $\\mathrm{tr}_M(\\mathrm{NF}_{\\mathrm{GS}}(\\mathcal{B}_K)) \\neq 0$ there is exactly one $\\rho > 0$ with $M_{\\mathrm{GS}}(K; \\rho) = \\mathfrak{m}(K)$.",
    },
  ],
  uses: [
    "prop:alpha-shift-torus-knot",
    "meqou-geometry-and-mass:prop:categorical-mass-markov",
    "unital-groebner-bases:cor:pbw",
  ],
  cites: ["kassel1995", "jones1987"],
  tags: [
    "mass",
    "atomic-mass",
    "markov-trace",
    "groebner-shirshov",
    "normal-form",
    "hecke-algebra",
    "categorical-density",
  ],
  lean: {
    ref: "qou:QOU.BraidKnot.GBNFAlgebra.atomicMassGBNF",
    validation: "not_checked",
  },
  computation: {
    engine: "python+mpmath",
    script: "computations/canonical_mass_table_extended.py",
    witness: [
      "computations/canonical-mass-table-extended.witness.json",
    ],
    status: "experimental",
  },
});
