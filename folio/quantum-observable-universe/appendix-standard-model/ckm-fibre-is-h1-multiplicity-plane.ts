import { proposition } from "../../schema/builders";

/**
 * Bridge 2 of conj:ckm-hodge-dual-coupling, proved: the rank-two fibre with its rotation
 * is the S5-multiplicity plane of H^1(Bring), and the reflection c* transports to it.
 */
export default proposition({
  label: "prop:ckm-fibre-is-h1-multiplicity-plane",
  title: "The rank-two fibre is the multiplicity plane of Bring's first cohomology",
  uses: [
    "prop:bring-harmonic-types",
    "prop:transcription-fibre-rank-two",
    "prop:hypercharge-sign-is-bring-orientation",
  ],
  cites: ["riera-rodriguez-1992", "farkas-kra1992"],
  lean: {
    ref: "qou:QOU.StandardModel.BringMultiplicityPlane.reflection_intertwiner",
  },
  tags: ["appendix", "standard-model", "ckm", "brings-surface", "hodge"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Former wording: **Formalisation.** The plane algebra is checked over any commutative ring, with no fractions, in `QOU.StandardModel.BringMultiplicityPlane`: item 1 is `reflection_normal_form`, item 2 is `hodgeJ_centraliser`, the intertwiner $Q$ of item 3 is `reflection_intertwiner`, and the opposite case is `hodgeJ_intertwines_opposite`. The weighted cup of item 4 is `two_vacuumE_eq_cup_weight` in `QOU.StandardModel.CkmVacuumMirrorDeck`. The character" },
    {
      kind: "status",
      date: "2026-12-22",
      body: "Proved on owner card 2026-12-22 (card cmsg_01H9cBvdoT3vcjHkS7QAyTqgDKFAs5q1Wfaso7UBZtYdgS), verbatim option \"Draft PR: both results\": bridge 2 of conj:ckm-hodge-dual-coupling becomes a proposition. Lean `QOU/StandardModel/BringMultiplicityPlane.lean`, ring-first, sorry-free: `reflection_normal_form`, `hodgeJ_centraliser`, `reflection_intertwiner`, `hodgeJ_intertwines_opposite`; weighted cup `two_vacuumE_eq_cup_weight` in `CkmVacuumMirrorDeck.lean`. The character of H^1 and the commuting of c with S5 are cited inputs (prop:bring-harmonic-types; Riera-Rodriguez 1992). Bean qou-89sw.",
    },
  ],
});
