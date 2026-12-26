import { remark } from "../../schema/builders";

export default remark({
  label: "rem:crossing-energy-crossing-sum",
  title: "Crossing energy as a crossing sum, its sign convention and reading",
  interprets: "def:crossing-energy",
  tags: ["crossing", "energy", "skein", "homfly"],
  cites: ["morton1986", "franks1987", "cromwell1989"],
  uses: [
    "def:crossing-energy",
    "def:categorical-hamiltonian",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Split from def:crossing-energy (bean cldt, clarity-defn-tight): the Morton-Franks-Williams relation to the crossing sum, the sign convention and the physical reading, unchanged." },
  ],
});
