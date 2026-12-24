import { proposition } from "../../schema/builders";

/**
 * LP stability criterion for atoms.
 */
export default proposition({
  label: "prop:atomic-lp-stability",
  proofs: ["prf:atomic-lp-stability"],
  lean: { ref: "qou:QOU.ParticleInteractions.atomic_lp_stability_solvable", validation: "not_checked" },
  title: "LP stability of the atomic braid",
  uses: ["def:atomic-braid", "def:borromean-baryon", "prop:markov-stabilisation-needs-a-fresh-generator"],
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "Owner card 2026-12-11, verbatim \"Extend the Dec 7 rule to all\": the cited Lean is restated symbolic in q (and in the masses); its q0-window, decimal-q0 and measured-mass enclosures are retired to fsh-guts (retired-lean/q0-windows-2026-12-11). The evaluation at q_0 stays in prose (Evaluation at q0), with no Lean." },
    {
      kind: "caveat",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`, `qou-z9ws`): `2026-08-30-context-classes-hand-adjudicated.lean` inhabits `AtomicLPStabilityContext` on `Unit` with `bareVolume := 0` and `dressedVolume := 1`.",
      see: "docs/audits/2026-08-30-context-classes-hand-adjudicated.lean",
    },
    {
      kind: "note",
      date: "2026-08-08",
      body:
        "**§7c base-ring note.** " +
        "`lean/QOU/Confinement/atomic_lp_stability.lean` states its one " +
        "sorry-free lemma, `annihilation_ratios_distinct`, for every real " +
        "`q > 1.1`: `bareAnnihilationRatio : ℝ := 0.537` against " +
        "`dressedAnnihilationRatio q := q ^ (-10 : ℤ)`. No `q₀` literal enters " +
        "the Lean; the evaluation at the proton pin stays in the block's prose. " +
        "The `ℝ` is forced by the ordering hypothesis `1.1 < q`. (Updated " +
        "2026-12-19, bean `qou-q2xx`: this note used to describe the retired " +
        "decimal-literal version at the CODATA-2018 muon pin.)",
    },
  ],
});
