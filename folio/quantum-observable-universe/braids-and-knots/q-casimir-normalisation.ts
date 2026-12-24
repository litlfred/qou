import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:q-casimir-unique",
  label: "rem:q-casimir-normalisation",
  title: "The centre and the normalisation of the $q$-Casimir",
  uses: ["prop:q-casimir-unique", "prop:q-casimir-exists", "prop:q-casimir-centre"],
  cites: ["kassel1995"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Moved from the statement of prop:q-casimir-unique, where the scalar-shift sentence contradicted the uniqueness claim and was not proved (owner standing rule 2026-12-11: unproved trailing claim → remark). Bean qou-n2un.",
    },
    { kind: "status", date: "2026-12-23", body: "The description of the centre is proved in prop:q-casimir-centre; Kassel is cited for the field case as prior art." },
  ],
  tags: ["casimir", "centre", "normalisation"],
});
