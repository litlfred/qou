import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-word-length-functional",
  title: "The word-length functional under Gröbner--Shirshov reduction in $H_n(q)$",
  lean: { ref: "qou:QOU.MassTheory.Archimedean.energyPathChange_completePath" },
  uses: [
    "prop:nuclear-groebner-reduction",
    "def:hecke-normal-form",
    "unital-groebner-bases:thm:ugb-main",
  ],
  cites: ["bergman1978"],
  tags: ["groebner-shirshov", "hecke-algebra", "normal-form", "division-algorithm"],
  proofs: ["prf:hecke-word-length-functional"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-29",
      body: "Moved to Volume I from items 1 to 4 of `thm:groebner-shirshov-energy` and Parts 1 to 4 of its proof, so that Volume II applies it to the nucleon normal forms in one line (owner plan DR-3662, issue #21446, step 5; owner card \"All five\", 2026-12-29). Lean, sorry-free, in the Volume II sibling `nuclear-interactions/groebner-shirshov-energy.lean` (namespace `QOU.MassTheory.Archimedean`): `wordEnergy_add_of_disjoint`, `lengthPreserving_step_energy_eq`, `lengthPreserving_step_can_change_energy_on_merge` (item 1); `energyPath_telescopes`, `energyPathChange_eq_sub`, `exists_completePath`, `energyPathChange_completePath` (item 2); `heckeStep_energy_change_of_isolated`, `heckeStep_can_lower_energy` (item 3); `trace_hecke_skein_invariance`, `hecke_markov_braid_word_invariance` (item 4). No Lean change; the file keeps its Volume II place until the Lean 4.35 port lands.",
    },
  ],
});
