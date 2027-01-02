import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-foundations:def:probe-increment",
  label: "rem:observation-intent-energy",
  title: "Intent and the energetic cost of observation",
  tags: [
    "observation",
    "intent",
    "energy",
    "crossing",
    "entropy",
  ],
  uses: [
    "meqou-foundations:def:probe-increment",
    "def:crossing-energy",
    "meqou-foundations:prop:observation-energy",
  ],
  authorNotes: [
    { kind: "note", date: "2027-01-02", body: "Owner card answer 2027-01-02, verbatim option \"C: cost of observing (Recommended)\": with a shift of q greater than zero." },
    { kind: "note", date: "2027-01-02", body: "Owner card answer 2027-01-02, verbatim option \"Only the shift of q costs (Recommended)\"." },
  ],
});
