import { remark } from "../../schema/builders";

export default remark({
  label: "rem:confined-body-nucleon",
  title: "The charge of a nucleon is read from outside",
  tags: ["observation", "nucleon", "charge", "interpretation"],
  interprets: "prop:confined-body-from-outside",
  uses: ["prop:confined-body-from-outside", "meqou-standard-model:def:standard-model"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card 2027-01-02, answer \"Yes, nucleon as remark (Recommended)\"; option text: \"The proposition and proof go in; how it applies to the nucleon stands in a separate remark, because that needs an extra assumption.\" The symmetry g is not the photon." },
  ],
});
