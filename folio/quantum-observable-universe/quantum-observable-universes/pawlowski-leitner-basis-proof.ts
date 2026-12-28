import { proof } from "../../schema/builders";

export default proof({
  label: "prf:pawlowski-leitner-basis",
  title: "Proof of the Pawlowski--Leitner basis",
  uses: [
    "prop:pawlowski-leitner-basis",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean theorem `ballot_hook` is this induction over the integers, its inductive step closed by the linear combination above, and `pawLei_dim` is the restriction to $b \\leq a$." },
  ],
  lean: { ref: "qou:QOU.PawLeiBasis.ballot_every_item" },
});
