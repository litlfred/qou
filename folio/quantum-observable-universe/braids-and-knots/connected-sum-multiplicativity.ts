import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:connected-sum-multiplicativity",
  title: "The normalised HOMFLY-PT and Jones polynomials are multiplicative under connected sum",
  lean: {
    ref: "qou:QOU.MathlibExt.PL.GeomBraid.connected_sum_multiplicativity",
    validation: "leanok",
  },
  uses: ["prop:closed-braid-connected-sum", "prop:alexander-theorem", "prop:markov-theorem"],
  cites: ["lickorish1997", "jones1987"],
  tags: ["connected-sum", "homfly-pt", "jones-polynomial", "markov-trace", "classical"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body: "Lean: `QOU.MathlibExt.PL.GeomBraid.connected_sum_multiplicativity` (`QOU/BraidsAndKnots/ConnectedSum/ProductFormula.lean`) proves the statement for polygonal links in $\\mathbb{R}^3$ up to Δ-equivalence, with no citation and no hypothesis on the links. Step 1 is `SplitAt.unique`, step 2 is `exists_splitWord_of_isConnectedSum`, step 3 is `homflyBraid_split`. The last two parts of the theorem are the statements on the Markov trace: it is $P$ of the closure (`linkHomfly_close`), and it is multiplicative on split braids. The polynomial `linkHomfly` has coefficients in any commutative ring with $q\\,q^{-1} = 1$ in which $q - q^{-1}$ is invertible; it has value 1 on the unknot (`linkHomfly_unknot`) and satisfies $v^{-1}P(L_+) - v\\,P(L_-) = (q - q^{-1})\\,P(L_0)$ on closed braids (`linkHomfly_skein`). Axioms: propext, Classical.choice, Quot.sound.",
    },
    {
      kind: "status",
      date: "2026-12-16",
      body: "Lean (`qou-4r3o`, `qou-pcit`): `QOU.BraidsAndKnots.CitedBorromeanConnectedSumAndCoendRibbon.connected_sum_multiplicativity_homfly_and_jones` proves the Lickorish Ch. 15 Prop. 15.3 skein-tree + Markov-quotient connected-sum multiplicativity over any `[CommRing R]`: (i) inductive HOMFLY-PT skein-tree evaluation $v^{-1} P(L_+) - v P(L_-) = z P(L_0)$ with $P(\\bigcirc) = 1$ satisfies $P(L_1 \\# L_2) = P(L_1)\\,P(L_2)$ and $P(\\bigcirc \\sqcup K) = \\delta\\,P(K)$ ($\\delta = (v^{-1} - v) z^{-1}$); (ii) Ch. 3 Jones specialisation at $v = q^2$, $z = q - q^{-1}$ ($q \\cdot q^{-1} = 1$) gives $V(L_1 \\# L_2) = V(L_1)\\,V(L_2)$ with split-unknot factor $-(q^2 + q^{-2})$; (iii) every two-variable Markov-invariant evaluation descends to `ClosedBraidLink` (`Quotient MarkovEquiv`) with unknot value $1$ and multiplicativity across `splitBraid`; and (iv) explicit $H_3(q)$ disjoint-block trace multiplicativity $\\mathrm{tr}_M(a(\\sigma_0)\\,b(\\sigma_1)) = \\mathrm{tr}_M(a(\\sigma_0))\\,\\mathrm{tr}_M(b(\\sigma_1))$. `QOU.Knot.HomflyConnectedSum.homflyTot_csum` remains the all-$n$ braided-tower companion. Axioms: propext, Classical.choice, Quot.sound.",
    },
    { kind: "status", date: "2026-12-15", body: "`lean.ref` points at `homflyTot_csum` (`lean/BraidKnotOctonion/HomflyConnectedSum.lean`), which proves the braid-level half of the statement: for every Markov trace on a braided tower and all normalising units $c, d$, the writhe-normalised trace satisfies $P(\\beta \\# \\beta') = P(\\beta)\\,P(\\beta')$ on a braid word split along one shared strand. It rests on the disjoint-block law `disjointBlock_of_braided`, which uses only the Markov-trace axioms and the three Hecke relations (no basis or structure theorem for the Hecke algebra). The link-level statement, that the closure of the split word is $L_1 \\# L_2$ and that $P$ on Markov classes is the link invariant, stays cited (Birman 1974; Markov's theorem). Non-vacuity: over $\\mathbb{Q}$ at $q = 2$, two Hopf links joined along a shared strand give $529/4 = (-23/2)^2$ (`homflyQ_hopf_csum_hopf`)." },
    { kind: "caveat", date: "2026-12-01", body: "(Superseded 2026-12-15 for the braid-level half.) Lean pending: needs braid-closure and Markov-move types (F14) with connected sum on the link carrier and the HOMFLY-PT skein evaluation. Tracked in bean 7vxl." },
  ],
});
