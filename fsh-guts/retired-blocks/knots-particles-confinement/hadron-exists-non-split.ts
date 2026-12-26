import { remark } from "../../schema/builders";

export default remark({
  label: "rem:hadron-exists-non-split",
  title: "The witness of the existence of hadrons is non-split",
  interprets: "prop:hadron-exists",
  tags: ["hadron", "linking-number", "non-split"],
  uses: [
    "prop:hadron-exists",
    "def:hadron",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Moved here from the statement of prop:hadron-exists (owner standing rule 2026-12-11, case 3) after the 2026-12-26 re-review (r3) found that neither the narrative proof nor hadron_exists_stable proves the linking number or non-splitness. The argument below is the classical one; its Lean formalisation (the linking number of the closure of sigma_1^{-2}, and that a split PL link has linking number 0) is tracked by bean qou-f3lk." },
  ],
});
