import { lemma } from "../../schema/builders";

export default lemma({
  authorNotes: [
    { kind: "status", date: "2026-12-08", body: "The input $\\mathrm{Vol}(\\mathcal{L}_{\\mathrm{Hopf}}) = 0$ is Thurston's (the Hopf-link complement is Seifert-fibred), cited by `provedIn`; the remaining step is the arithmetic the Lean checks." },
    { kind: "note", date: "2026-12-07", body: "Lean `QOU.MassTheory.nucleon_borromean_topology` proves the conclusion: from $\\mathrm{Vol}(\\mathcal{L}_{\\mathrm{Hopf}}) = 0$ (taken as the cited torus-link input) and the decomposition $\\mathfrak{m} = c \\cdot \\mathrm{Vol} + \\mathfrak{m}_{\\mathrm{Skein}}$, the volume term of the Hopf binding vanishes and its mass is the Skein term. Its docstring and that of the sibling existence statement `QOU.HadronicMass.nucleon_borromean_topology` describe the binding as a separate two-component Hopf link, since every two-component sublink of $6_2^3$ is an unlink." },
    {
      kind: "note",
      date: "2026-11-24",
      body: "Formalisation guard: imports `QOU.Transcendental.MassTheory.HadronicMassData.SkeinPndIdentityFalse`, whose exact criterion `skein_pnd_identity_iff_quartic` (symbolic in $q$ since 2026-12-11) is guarded by `2026-08-30-skein-mass-relation-is-false.lean`.",
      see: "docs/audits/2026-08-30-skein-mass-relation-is-false.lean",
    },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "lem:nucleon-borromean-topology",
  tracking: ["qou-xx66"],
  provedIn: { cite: "thurston1978", locator: "Ch. 6: the Gromov norm, hence the hyperbolic volume, of a Seifert-fibred link complement such as the Hopf link's is 0" },
  cites: ["thurston1978"],
  lean: { ref: "qou:QOU.MassTheory.nucleon_borromean_topology",
    validation: "not_checked",
  },
  title: "Nucleon Borromean topology and Hopf-link binding",
  tags: ["nucleon", "borromean", "hopf-link", "color-exchange"],
  uses: [],
  proofs: ["prf:nucleon-borromean-topology"],
});
