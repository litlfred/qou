import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:probe-increment",
  label: "rem:observation-physical-roles",
  title: "Physical roles of the observation components",
  tags: ["observation", "interpretation", "jet", "adjoint"],
  uses: ["def:probe-increment", "rem:observation-photon-probe"],
  authorNotes: [
    { kind: "note", date: "2027-01-02", body: "Owner card answer 2027-01-02, verbatim option \"Only the shift of q costs (Recommended)\"." },
  ],
});
