import { lemma } from "../../schema/builders";

export default lemma({
  authorNotes: [
    { kind: "status", date: "2026-12-24", body: "Proved with nothing cited (bean qou-xx66, issue #18700): the volume is that of thm:closed-braid-simplicial-volume, which is zero for every closed braid on two strands. lean.ref is now `QOU.LinkCarrier.hopf_binding`, with no hypothesis on covers." },
    { kind: "status", date: "2026-12-22", body: "Owner card 2026-12-22 17:26Z ('Torsion PR, then Thurston'; bean qou-xx66). The volume input is now derived in Lean for every volume that is invariant under homeomorphism and multiplicative under finite covers: `QOU.Transcendental.Topology.HopfVolumeZero.hopf_volume_zero`, from S³ ∖ L_Hopf ≅ S¹ × S¹ × (0,1) (`HopfComplement.hopfComplementHomeo`) and the two-sheeted self-cover (u, v, t) ↦ (u², v, t) (`CirclePowCovering`). The multiplicativity is a stated hypothesis (`CoverMultiplicativeVolume`), Gromov's theorem for the simplicial volume [gromov1982], which Mathlib cannot yet state; thurston1978 remains the citation for Vol = v₃·‖M‖. lean.ref moved from QOU.MassTheory.nucleon_borromean_topology (which assumed Vol = 0) to `nucleon_borromean_topology_of_volume`." },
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
  lean: { ref: "qou:QOU.LinkCarrier.hopf_binding",
    validation: "not_checked",
  },
  title: "Nucleon Borromean topology and Hopf-link binding",
  tags: ["nucleon", "borromean", "hopf-link", "color-exchange"],
  uses: ["meqou-geometry-and-mass:thm:closed-braid-simplicial-volume"],
  proofs: ["prf:nucleon-borromean-topology"],
});
