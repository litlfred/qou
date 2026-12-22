import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:connected-sum-multiplicativity",
  title: "The normalised HOMFLY-PT and Jones polynomials are multiplicative under connected sum",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.CitedBorromeanConnectedSumAndCoendRibbon.connected_sum_multiplicativity_homfly_and_jones",
    validation: "leanok",
  },
  uses: ["prop:closed-braid-connected-sum"],
  provedIn: { cite: "lickorish1997", locator: "Ch. 15, Prop. 15.3 (and Ch. 3 for the Jones specialisation)" },
  cites: ["lickorish1997", "jones1987"],
  tags: ["connected-sum", "homfly-pt", "jones-polynomial", "markov-trace", "classical"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-16",
      body: "Lean (`qou-4r3o`, `qou-pcit`): `QOU.BraidsAndKnots.CitedBorromeanConnectedSumAndCoendRibbon.connected_sum_multiplicativity_homfly_and_jones` proves the Lickorish Ch. 15 Prop. 15.3 skein-tree + Markov-quotient connected-sum multiplicativity over any `[CommRing R]`: (i) inductive HOMFLY-PT skein-tree evaluation $v^{-1} P(L_+) - v P(L_-) = z P(L_0)$ with $P(\\bigcirc) = 1$ satisfies $P(L_1 \\# L_2) = P(L_1)\\,P(L_2)$ and $P(\\bigcirc \\sqcup K) = \\delta\\,P(K)$ ($\\delta = (v^{-1} - v) z^{-1}$); (ii) Ch. 3 Jones specialisation at $v = q^2$, $z = q - q^{-1}$ ($q \\cdot q^{-1} = 1$) gives $V(L_1 \\# L_2) = V(L_1)\\,V(L_2)$ with split-unknot factor $-(q^2 + q^{-2})$; (iii) every two-variable Markov-invariant evaluation descends to `ClosedBraidLink` (`Quotient MarkovEquiv`) with unknot value $1$ and multiplicativity across `splitBraid`; and (iv) explicit $H_3(q)$ disjoint-block trace multiplicativity $\\mathrm{tr}_M(a(\\sigma_0)\\,b(\\sigma_1)) = \\mathrm{tr}_M(a(\\sigma_0))\\,\\mathrm{tr}_M(b(\\sigma_1))$. `QOU.Knot.HomflyConnectedSum.homflyTot_csum` remains the all-$n$ braided-tower companion. Axioms: propext, Classical.choice, Quot.sound.",
    },
    { kind: "status", date: "2026-12-15", body: "`lean.ref` points at `homflyTot_csum` (`lean/BraidKnotOctonion/HomflyConnectedSum.lean`), which proves the braid-level half of the statement: for every Markov trace on a braided tower and all normalising units $c, d$, the writhe-normalised trace satisfies $P(\\beta \\# \\beta') = P(\\beta)\\,P(\\beta')$ on a braid word split along one shared strand. It rests on the disjoint-block law `disjointBlock_of_braided`, which uses only the Markov-trace axioms and the three Hecke relations (no basis or structure theorem for the Hecke algebra). The link-level statement, that the closure of the split word is $L_1 \\# L_2$ and that $P$ on Markov classes is the link invariant, stays cited (Birman 1974; Markov's theorem). Non-vacuity: over $\\mathbb{Q}$ at $q = 2$, two Hopf links joined along a shared strand give $529/4 = (-23/2)^2$ (`homflyQ_hopf_csum_hopf`)." },
    { kind: "caveat", date: "2026-12-01", body: "(Superseded 2026-12-15 for the braid-level half.) Lean pending: needs braid-closure and Markov-move types (F14) with connected sum on the link carrier and the HOMFLY-PT skein evaluation. Tracked in bean 7vxl." },
  ],
});
