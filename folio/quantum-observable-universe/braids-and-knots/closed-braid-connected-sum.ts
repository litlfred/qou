import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:closed-braid-connected-sum",
  title: "A braid word split along one shared strand closes to a connected sum",
  uses: ["prop:markov-theorem"],
  provedIn: { cite: "birman1974", locator: "Ch. 2 (closed-braid connected sum along a shared strand)" },
  cites: ["birman1974"],
  tags: ["connected-sum", "braid-closure", "classical", "knot-theory"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "The braid word split along one shared strand is defined in Lean as `QOU.Knot.HomflyConnectedSum.csum`, and its trace-level consequence is proved there (`homflyTot_csum`, used by [connected-sum multiplicativity](#prop:connected-sum-multiplicativity)). The statement here is topological (the closure is a connected sum of links) and still needs a geometric link carrier, so it stays cited." },
    { kind: "caveat", date: "2026-12-01", body: "Lean pending: needs braid-closure and Markov-move types (F14) with a geometric link carrier carrying connected sum. Tracked in bean yhwl." },
  ],
});
