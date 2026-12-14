import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind the conditional scorecard row `deuteron_counit_skein`
 * (owner, 2026-12-04 23:50Z: "Lean proven wire up").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:deuteron-counit-skein-binding",
  title: "Deuteron binding on the counit skein",
  lean: { ref: "qou:QOU.MassTheory.DeuteronConwaySkeinJet.DeuteronCounitSkeinBinding" },
  tags: ["nuclear-binding"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): Bar-even part equivalence remark relocated under qou-xu3c L5 drain." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): (Lean `connected_part_cube`) | (`zD_trefoil_jones`)" },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-w7yt: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
