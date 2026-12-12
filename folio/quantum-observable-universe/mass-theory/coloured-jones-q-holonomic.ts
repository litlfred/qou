import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:coloured-jones-q-holonomic",
  title: "The coloured Jones function of a knot is $q$-holonomic",
  cites: ["garoufalidis-le-2005"],
  tracking: ["qou-c7bo"],
  provedIn: { cite: "garoufalidis-le-2005", locator: "Thm 1" },
  tags: ["coloured-jones", "q-holonomic", "q-difference", "classical", "knot-invariant"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-01", body: "Proved in the cited paper (Garoufalidis and Le 2005, Theorem 1). A Lean statement needs $q$-holonomic sequence types (no front yet). Tracked in bean 2820." },
  ],
});
