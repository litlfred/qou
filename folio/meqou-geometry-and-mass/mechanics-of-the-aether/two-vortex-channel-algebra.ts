import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:two-vortex-channel-algebra",
  title: "Channel algebra of the two-vortex interaction",
  tags: ["vortex", "channel", "hecke", "spectral", "hopf"],
  lean: { ref: "qou:QOU.FluidDynamics.TwoVortexChannelAlgebra.channel_algebra",
    validation: "leanok",
  },
  uses: [
    "meqou-foundations:prop:r-matrix-braiding-structure",
  ],
  examples: ["meqou-standard-model:rem:two-vortex-scattering-channels"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-29", body: "The Lean `channel_algebra` derives idempotency, the spectral square and the Hecke relation from the four stated axioms in a commutative ring. Two sentences that claimed more were removed: that this proves the abstract channel data forces the Skein relation without a topological presentation, and that the model places the elements in the commutant of the generator in $H_2(q)$ (that algebra is commutative, so the commutant is all of it). RT-3 rank 3, owner card 2026-12-29; bean qou-da6d." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): *Lean sibling: generic commutative ring, no archimedean input; library module `QOU.FluidDynamics.TwoVortexChannelAlgebra`.* The theorem `channel_algebra` unites these derivations. The parallel identity $(-q^{-1})/q = -(q^2)^{-1}$ — defining the per-crossing eigenvalue ratio over any field without channel data — resides in the standalone lemma `eigenvalue_ratio`." },
    {
      kind: "note",
      date: "2026-07-05",
      body:
        "Detangler forward-ref resolution (foxn, audit " +
        "`docs/audits/2026-07-05-detangler-watcher-swarm2.md`). The Hopf-channel " +
        "reference `def:van-der-waals-hopf-channel` (information-theory, a later " +
        "chapter) was removed from `uses[]`: this proposition is proved " +
        "*abstractly* over a generic commutative ring $R$ from the self-contained " +
        "axioms (1)-(4), so the reader is not asked to rely on the Hopf-channel " +
        "definition to follow the argument — it names the *intended model* only. " +
        "The motivational pointer is retained as the prose cross-reference " +
        "`[Hopf channel](#def:van-der-waals-hopf-channel)`, so discoverability is " +
        "preserved; only the spurious logical-dependency edge (which the " +
        "forward-ref classifier scored as `L-dependency`) is dropped. The " +
        "van-der-Waals/Hopf definition genuinely belongs in its information-theory " +
        "home chapter (subject-matched), and the true logical flow runs the other " +
        "way: that definition consumes this channel algebra, not vice versa.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): $e_\\pm$ represents the Wedderburn pair of the [Hopf channel](#def:van-der-waals-hopf-channel) and" },
  ],
});
