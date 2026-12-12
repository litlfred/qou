import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:closed-braid-connected-sum",
  title: "A braid word split along one shared strand closes to a connected sum",
  uses: ["prop:markov-theorem"],
  tracking: ["qou-dme6"],
  provedIn: { cite: "birman1974", locator: "Ch. 2 (closed-braid connected sum along a shared strand)" },
  cites: ["birman1974"],
  tags: ["connected-sum", "braid-closure", "classical", "knot-theory"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-01", body: "Lean pending: needs braid-closure and Markov-move types (F14) with a geometric link carrier carrying connected sum. Tracked in bean yhwl." },
  ],
});
