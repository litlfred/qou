import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:confined-body-from-outside",
  title: "A probe around a whole body does not see its inside",
  tags: ["observation", "braiding", "naturality", "pre-transcription"],
  proofs: ["prf:confined-body-from-outside"],
  lean: { ref: "qou:QOU.Electromagnetism.ConfinedFromOutside.body_from_outside", validation: "leanok" },
  uses: [],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card 2027-01-02, \"May the proposition 'A probe around a whole body does not see its inside' go into Foundations, after the remark 'Observations are read out through closed diagrams'?\", answer \"Yes, nucleon as remark (Recommended)\". Lean: QOU/Electromagnetism/ConfinedFromOutside.lean: turn_passes_inside and history_eq (item 1), body_from_outside and sum_over_insides (item 2), electric_from_outside (item 3, in any linear category and with any way out), part_twice (an example for the last sentence). The processes are called f_j, since T is the time. Bean qou-vwl3." },
  ],
});
