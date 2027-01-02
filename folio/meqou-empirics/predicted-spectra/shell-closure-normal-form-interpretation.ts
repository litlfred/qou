import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-standard-model:prop:shell-closure-normal-form",
  label: "rem:shell-closure-normal-form-interpretation",
  title: "Bruhat-symmetric shell filling and the shell-closure permutations",
  uses: [
    "meqou-standard-model:prop:shell-closure-normal-form",
    "meqou-standard-model:rem:nuclear-braid-word-normal-form",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): forward links #tbl:shell-closure-normal-form-table2-data, #tbl:shell-closure-normal-form-table3-data" },
  ],
});
