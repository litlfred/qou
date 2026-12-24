import { remark } from "../../schema/builders";

export default remark({
  label: "rem:cell-expansion-catalogue",
  title: "Finding every cell term of a model by computation",
  interprets: "thm:cell-expansion-connected",
  tags: ["cell-expansion", "nuclear-binding", "sublink", "completeness-check"],
  uses: ["thm:cell-expansion-exhaustive", "thm:cell-expansion-connected", "def:cell-term"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-11",
      body:
        "Computations: `computations/cell_expansion/` (generic inversion, FCC shape " +
        "enumeration, production nuclear cell terms, sublink cell factors). Findings and " +
        "numbers: `docs/audits/2026-12-11-mobius-cell-catalogue.md`. AME2020 enters only as a " +
        "comparison target there; nothing is fitted, selected or wired.",
    },
  ],
});
