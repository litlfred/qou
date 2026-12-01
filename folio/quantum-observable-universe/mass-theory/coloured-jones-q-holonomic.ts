import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:coloured-jones-q-holonomic",
  title: "The coloured Jones function of a knot is $q$-holonomic",
  cites: ["garoufalidis-le-2005"],
  tags: ["coloured-jones", "q-holonomic", "q-difference", "classical", "knot-invariant"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-01", body: "Lean pending: needs $q$-holonomic sequence types (no front yet). Tracked in bean 2820." },
  ],
});
