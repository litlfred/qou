import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:probe-increment",
  label: "rem:observation-braid",
  title: "Observation as an open map: conjugation and input",
  tags: [
    "observation",
    "braid",
    "open-map",
    "intent",
    "conjugation",
    "input",
    "turing-machine",
  ],
  uses: [
    "def:probe-increment",
  ],
  authorNotes: [
    { kind: "note", date: "2027-01-02", body: "Owner card answer 2027-01-02, verbatim option \"Acts from both sides (Recommended)\": conjugation, as in def:observation. The picture is the owner's, 2027-01-02: \"it is like a lens on the strnads... hence the tangent\"." },
  ],
});
