import { proof } from "../../schema/builders";

export default proof({
  label: "prf:nucleon-word-characters",
  of: "prop:nucleon-word-characters",
  title: "Proof of the nucleon word characters",
  uses: ["prop:nucleon-word-characters"],
  lean: { ref: "qou:QOU.Confinement.nucleon_characters_every_item", validation: "not_checked" },
  authorNotes: [
    { kind: "note", date: "2026-12-28", body: "Lean: `four_term_pair_nucleon` checks each step." },
  ],
});
