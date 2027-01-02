import { definition } from "../../schema/builders";

/**
 * Hypothesis behind the conditional scorecard row `deuteron_counit_skein`
 * (owner, 2026-12-04 23:50Z: "Lean proven wire up").
 * The Lean class states the choice; it has no instance.
 */
export default definition({
  label: "def:deuteron-counit-skein-binding",
  renamedFrom: ["conj:deuteron-counit-skein-binding"],
  title: "Deuteron binding on the counit skein",
  lean: { ref: "qou:QOU.MassTheory.DeuteronConwaySkeinJet.DeuteronCounitSkeinBinding" },
  tags: ["nuclear-binding"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Was def:deuteron-counit-skein-binding. Its hypothesis is a choice of the model, so under the one-rule ruling of 2027-01-01 it is a definition, and the accuracy row that rests on it is Selected (owner card tap 2027-01-02 09:27:09Z, \"Yes, all three, one PR\", card cmsg_01CLiYvjTLE97k3bqmy2GDQM6SeHCoTvEdeWyyCVCKvnGW). Old text in fsh-guts retired-blocks/one-rule-2027-01-02-observations. No number changed." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): Bar-even part equivalence remark relocated under qou-xu3c L5 drain." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): (Lean `connected_part_cube`) | (`zD_trefoil_jones`)" },
    { kind: "note", date: "2026-12-07", body: "Tracked by bean qou-w7yt." },
  ],
});
