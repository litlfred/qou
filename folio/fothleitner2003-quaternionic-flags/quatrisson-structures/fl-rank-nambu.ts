import { remark } from "../../schema/builders";

export default remark({
  label: "rem:fl-rank-nambu",
  title: "Lemma 3.6 under the Nambu fundamental identity",
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Added on the author's card choice \"Both true versions, with Lean\" (2026-12-15). The decomposability theorem is cited, not formalised." },
  ],
  uses: ["prop:fl-rank-corrected", "def:fl-quatrisson", "fl-hp1-rank"],
  cites: ["fothleitner2003", "takhtajan1994", "gautheron1996", "alekseevsky-guha1996"],
});
