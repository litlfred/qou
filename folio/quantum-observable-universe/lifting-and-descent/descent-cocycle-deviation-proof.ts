import { remark } from "../../schema/builders";

export default remark({
  label: "rem:descent-cocycle-deviation-computation",
  title: "When the cocycle deviation recursion holds",
  uses: ["rem:descent-cocycle-deviation", "prop:descent-condition"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Formerly the proof block `prf:descent-cocycle-deviation`; it became this remark when the lemma it proved was reclassified as `rem:descent-cocycle-deviation` (owner: \"Fix all as proposed\", 2026-12-07)." },
  ],
});
