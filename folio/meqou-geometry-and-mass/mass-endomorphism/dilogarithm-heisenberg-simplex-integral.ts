import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:dilogarithm-heisenberg-simplex-integral",
  title: "The dilogarithm as a Heisenberg multiplicative integral over a simplex",
  lean: {
    ref: "qou:QOU.LiftingDescent.HeisenbergIteratedIntegral.prod_steps",
    validation: "not_checked",
  },
  provedIn: { cite: "hain1994" },
  cites: ["hain1994", "kim2005-motivic-siegel", "yekutieli2015"],
  uses: [
    "meqou-foundations:prop:crossed-module-inertia-central",
    "meqou-foundations:prop:thrice-punctured-exceptional-divisor",
    "def:mass-identity",
  ],
  proofs: ["prf:dilogarithm-heisenberg-simplex-integral"],
  tags: ["dilogarithm", "heisenberg-group", "multiplicative-integral", "nonabelian-stokes", "kz-connection"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Cited proposition (case (c), provedIn hain1994), added on the owner's card of 2026-12-31 (\"A Replace it\"). It replaces conj:topological-mass-dilogarithm, which is in the Recycle Bin at fsh-guts/retired-blocks/mass-endomorphism/2026-12-31-dilogarithm-heisenberg/. The lean.ref names the group-theoretic core, `HeisenbergIteratedIntegral.prod_steps` (with `hmul_comm_central`), proved over any commutative ring with no `sorry`. The analytic part (Riemann sums to integrals, Fubini, Yekutieli's two-dimensional Stokes theorem on the cut-off simplex, and the limit to a tangential base point) is cited, not formalised; its Lean formalisation is tracked by bean qou-8p6w. Bean qou-3mzf (the multiplicative integral of the instanton pair over E_i in the Briggs--Klein chart) belonged to the retired conjecture and is not a gap of this proposition. Audit: docs/audits/2026-12-31-dilogarithm-heisenberg-simplex.md.",
    },
  ],
});
