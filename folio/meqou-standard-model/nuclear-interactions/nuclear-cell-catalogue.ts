import { remark } from "../../schema/builders";

export default remark({
  label: "rem:nuclear-cell-catalogue",
  title: "The cell catalogue of nuclear binding: where the light-nucleus gap sits",
  interprets: "meqou-foundations:thm:cell-expansion-connected",
  tags: ["cell-expansion", "nuclear-binding", "cup-cap", "tetrahedron", "comparison"],
  uses: ["meqou-foundations:thm:cell-expansion-exhaustive", "meqou-foundations:thm:cell-expansion-connected", "meqou-foundations:rem:cell-expansion-catalogue"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-11",
      body:
        "Owner asks 2026-12-11 (\"how do we know we have all cell terms\"; \"go\"; \"make sure it " +
        "goes in paper too\"). Computations `computations/cell_expansion/`; cup–cap trace values " +
        "from the P1 routes of `computations/probes/cupcap_cycle_term/` (PR 13472). Audit " +
        "`docs/audits/2026-12-11-mobius-cell-catalogue.md`. AME2020 is a comparison target only: " +
        "nothing is fitted, selected or wired.",
    },
  ],
});
