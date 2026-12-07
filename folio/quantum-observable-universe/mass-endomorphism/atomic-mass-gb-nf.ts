import { definition } from "../../schema/builders";

export default definition({
  label: "def:atomic-mass-gb-nf",
  title: "Categorical density $\\rho_K$: atomic mass as Markov trace of the Gröbner–Shirshov normal form",
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Reclassified from proposition to definition (owner approved, group B pass 2): rho_K had no definition independent of the mass, so the relation defines it. The Lean def atomicMassGBNF is the mass expression M_GS(K; rho) for a given rho, which matches this block; the lean.ref name was reported missing in QA and should be checked by the formaliser." },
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
