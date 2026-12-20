import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:milnor-total-curvature-bridge",
  title: "Milnor's theorem: the least total curvature in an isotopy class is $2\\pi$ times the bridge number",
  tracking: ["qou-63xn"],
  provedIn: { cite: "milnor1950", locator: "§3–§4, Thm. 3.3 and Cor." },
  cites: ["milnor1950"],
  tags: ["total-curvature", "bridge-number", "fary-milnor", "classical", "knot-theory"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-01", body: "Lean pending: needs braid-closure and Markov-move types (F14) together with total curvature of space curves and the bridge number. Tracked in bean x4wf." },
  ],
});
