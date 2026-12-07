import { lemma } from "../../schema/builders";

export default lemma({
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Lean differs from the statement: `QOU.MassTheory.nucleon_borromean_topology` proves only that $\\mathrm{Vol}_{\\mathrm{Hopf}} = 0$ makes the volume mass term vanish so the total mass is the Skein mass, with the Borromean configuration and $\\mathrm{Vol}(\\mathcal{L}_{\\mathrm{Hopf}}) = 0$ as hypotheses; the sibling `QOU.HadronicMass.nucleon_borromean_topology` is an existence statement (positive Borromean volume, Hopf volume 0, three quarks). Both docstrings describe the Borromean configuration as bound internally by Hopf links, which contradicts the unlink property of every two-component sublink of $6_2^3$; the formaliser should update the docstrings." },
    {
      kind: "note",
      date: "2026-11-24",
      body: "Formalisation guard: imports `QOU.HadronicMass`, where `skein_pnd_identity_false` is guarded by `2026-08-30-skein-mass-relation-is-false.lean`.",
      see: "docs/audits/2026-08-30-skein-mass-relation-is-false.lean",
    },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "lem:nucleon-borromean-topology",
  lean: { ref: "qou:QOU.MassTheory.nucleon_borromean_topology",
    validation: "not_checked",
  },
  title: "Nucleon Borromean topology and Hopf-link binding",
  tags: ["nucleon", "borromean", "hopf-link", "color-exchange"],
  uses: [],
  proofs: ["prf:nucleon-borromean-topology"],
});
