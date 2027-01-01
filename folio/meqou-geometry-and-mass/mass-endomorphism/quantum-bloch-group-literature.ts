import { remark } from "../../schema/builders";

export default remark({
  label: "rem:quantum-bloch-group-literature",
  title: "The quantum Bloch group: pentagon and Yang–Baxter, framework connection, extended Bloch group",
  interprets: "def:quantum-bloch-group",
  cites: ["baseilhac-benedetti2007", "arxiv-2304.12545v1", "neumann2004", "kashaev1996-heisenberg-double"],
  uses: ["def:quantum-bloch-group", "def:habiro-ring"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Split from def:quantum-bloch-group (bean cldt, clarity-defn-tight): the Heisenberg-double, framework-connection and extended-Bloch-group paragraphs, unchanged." },
  ],
});
