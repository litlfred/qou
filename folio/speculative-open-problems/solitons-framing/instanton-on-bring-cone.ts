import { remark } from "../../schema/builders";

export default remark({
  label: "rem:instanton-on-bring-cone",
  title: "A non-abelian instanton on the cone",
  interprets: "prop:bring-cone-colour-roots",
  uses: ["rem:bring-cone-over-pair-plane"],
  cites: ["belavin-polyakov-schwartz-tyupkin1975"],
  tags: ["instanton", "brings-surface"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "The argument is in the text and not in Lean. The instanton on R^4 is classical (Belavin, Polyakov, Schwarz, Tyupkin 1975); the source was not reread for this page, only the standard formula is used." },
  ],
});
