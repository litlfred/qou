import { lemma } from "../../schema/builders";

export default lemma({
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Premise fixed with the owner's approval (group B statement fixes): the former wording had the Borromean nucleon 'internally bound by Hopf links', which is inconsistent because every two-component sublink of 6_2^3 is an unlink. The pair binding is now a separate Hopf link (closure of sigma_1^2). The conclusion is unchanged. Lean differs: the docstrings of nucleon_borromean_topology still say the Borromean configuration is bound internally by Hopf links, and the theorem is an existence statement (positive Borromean volume, Hopf volume 0, three quarks) rather than the mass split; the formaliser should update the docstring and state the mass decomposition." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration nucleon_borromean_topology proves only that Vol_Hopf = 0 makes the volume mass term vanish so that the total mass is the skein mass; the Borromean 6_2^3 configuration of the nucleons and Vol(L_Hopf) = 0 enter as hypotheses." },
    {
      kind: "note",
      date: "2026-11-24",
      body: "Formalisation guard (`qou-x60n`, `qou-z9ws`): imports `QOU.HadronicMass`, where `skein_pnd_identity_false` is guarded by `2026-08-30-skein-mass-relation-is-false.lean`.",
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
