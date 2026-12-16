import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:connected-sum-multiplicativity",
  title: "The normalised HOMFLY-PT and Jones polynomials are multiplicative under connected sum",
  lean: { ref: "qou:QOU.Knot.HomflyConnectedSum.homflyTot_csum", validation: "leanok" },
  uses: ["prop:closed-braid-connected-sum"],
  provedIn: { cite: "lickorish1997", locator: "Ch. 15, Prop. 15.3 (and Ch. 3 for the Jones specialisation)" },
  cites: ["lickorish1997", "jones1987"],
  tags: ["connected-sum", "homfly-pt", "jones-polynomial", "markov-trace", "classical"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "`lean.ref` points at `homflyTot_csum` (`lean/BraidKnotOctonion/HomflyConnectedSum.lean`), which proves the braid-level half of the statement: for every Markov trace on a braided tower and all normalising units $c, d$, the writhe-normalised trace satisfies $P(\\beta \\# \\beta') = P(\\beta)\\,P(\\beta')$ on a braid word split along one shared strand. It rests on the disjoint-block law `disjointBlock_of_braided`, which uses only the Markov-trace axioms and the three Hecke relations (no basis or structure theorem for the Hecke algebra). The link-level statement, that the closure of the split word is $L_1 \\# L_2$ and that $P$ on Markov classes is the link invariant, stays cited (Birman 1974; Markov's theorem). Non-vacuity: over $\\mathbb{Q}$ at $q = 2$, two Hopf links joined along a shared strand give $529/4 = (-23/2)^2$ (`homflyQ_hopf_csum_hopf`)." },
    { kind: "caveat", date: "2026-12-01", body: "(Superseded 2026-12-15 for the braid-level half.) Lean pending: needs braid-closure and Markov-move types (F14) with connected sum on the link carrier and the HOMFLY-PT skein evaluation. Tracked in bean 7vxl." },
  ],
});
