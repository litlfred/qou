import { remark } from "../../schema/builders";

export default remark({
  label: "rem:vertex-operator-modes",
  title: "Modes of the vertex operator: module structure, recursion and trace",
  interprets: "def:vertex-operator",
  uses: ["def:vertex-operator", "thm:jones-markov-trace"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Split from def:vertex-operator (bean cldt, clarity-defn-tight): the right-module, Hecke-recursion and vacuum-trace sentences, unchanged." },
  ],
});
