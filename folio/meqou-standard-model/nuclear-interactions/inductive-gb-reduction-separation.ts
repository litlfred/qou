import { remark } from "../../schema/builders";

export default remark({
  label: "rem:inductive-gb-reduction-separation",
  interprets: "prop:inductive-gb-reduction",
  title: "Separated supports do not split",
  uses: ["prop:inductive-gb-reduction", "prop:nuclear-groebner-reduction", "prop:separated-support-count"],
  cites: ["humphreys1990"],
  tags: ["groebner-shirshov", "hecke-algebra", "normal-form"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"It is not formalised.\"" },
  ],
});
