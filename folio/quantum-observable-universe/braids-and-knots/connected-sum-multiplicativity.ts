import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:connected-sum-multiplicativity",
  title: "The normalised HOMFLY-PT and Jones polynomials are multiplicative under connected sum",
  uses: ["prop:closed-braid-connected-sum"],
  tracking: ["qou-4r3o"],
  provedIn: { cite: "lickorish1997", locator: "Ch. 15, Prop. 15.3 (and Ch. 3 for the Jones specialisation)" },
  cites: ["lickorish1997", "jones1987"],
  tags: ["connected-sum", "homfly-pt", "jones-polynomial", "markov-trace", "classical"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-01", body: "Lean pending: needs braid-closure and Markov-move types (F14) with connected sum on the link carrier and the HOMFLY-PT skein evaluation. Tracked in bean 7vxl." },
  ],
});
