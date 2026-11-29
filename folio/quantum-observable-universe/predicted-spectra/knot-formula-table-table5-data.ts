import { table } from "../../schema/builders";
export default table({
  label: "tbl:knot-formula-table-table5-data",
  title: "Composite nucleon–electron knot formulas for light neutral atoms",
  uses: ["rem:knot-formula-table"],
  tags: ["extracted-table"],
  authorNotes: [
    { kind: "note", date: "2026-11-21", body: "Electron ruling (owner, 2026-11-21): atom formulas write the electron as e^- instead of T_{2,3}. The formula appends Z electrons and does not depend on which word the electron is." },
  ],
});
