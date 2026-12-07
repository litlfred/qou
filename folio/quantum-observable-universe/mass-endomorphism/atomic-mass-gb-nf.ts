import { definition } from "../../schema/builders";

export default definition({
  label: "def:atomic-mass-gb-nf",
  title: "Categorical density $\\rho_K$: atomic mass as Markov trace of the Gröbner–Shirshov normal form",
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body: "The Lean def `atomicMassGBNF` is the mass expression M_GS(K; ρ) for a given ρ, which matches this definition. QA reports the `lean.ref` name as missing; the formaliser should check it.",
    },
  ],
  uses: [
    "prop:alpha-shift-torus-knot",
    "prop:categorical-mass-markov",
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
