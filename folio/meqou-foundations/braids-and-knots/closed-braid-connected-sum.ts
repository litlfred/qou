import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:closed-braid-connected-sum",
  title: "A braid word split along one shared strand closes to a connected sum",
  lean: {
    ref: "qou:QOU.MathlibExt.PL.GeomBraid.closed_braid_connected_sum",
    validation: "leanok",
  },
  uses: ["def:connected-sum-links", "def:polygonal-link-type"],
  cites: ["birman1974"],
  tags: ["connected-sum", "braid-closure", "classical", "knot-theory"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body: "Lean (`qou-yhwl`): `QOU.MathlibExt.PL.GeomBraid.closed_braid_connected_sum` proves the three parts for closed braids as polygonal links in $\\mathbb{R}^3$, up to Δ-equivalence, with no citation. Part 1 is `isConnectedSum_closureLink` (`QOU/BraidsAndKnots/ConnectedSum/Words.lean`), part 2 is `closureLink_one_crossing` (from the stabilisation theorem `deltaEquiv_closureLink_stabW`), part 3 is `isConnectedSum_unknot` and `IsConnectedSum.deltaEquiv_of_unknot` (`BraidKnotOctonion/Topology/PL/ConnectedSum/ArcFromSplit.lean`). The statement says `a connected sum`: the Lean relation does not record which components are joined; the narrative proof says that they are the ones through strand $k$. Axioms: propext, Classical.choice, Quot.sound.",
    },
    {
      kind: "status",
      date: "2026-12-16",
      body: "Lean (`qou-dme6`, `qou-pcit`): `QOU.BraidsAndKnots.CitedBorromeanConnectedSumAndCoendRibbon.closed_braid_connected_sum_complete` formalises the Artin braid-group and Markov-quotient core (`ClosedBraidLink := Quotient MarkovEquiv` on $\\Sigma_n \\mathrm{BraidGroup}\\,n$): (i) active strand supports $\\{0,\\dots,m\\} \\cap \\{m,\\dots,m+r\\} = \\{m\\}$ intersecting exclusively in the single shared strand $m$; (ii) strand-permutation separation ($\\beta_1$ fixes strands $> m$, $\\beta_2$ fixes strands $< m$); (iii) writhe additivity $w(\\mathrm{splitBraid}\\,\\beta_1\\,\\beta_2) = w(\\beta_1) + w(\\beta_2)$; (iv) 2-strand torus-unknot destabilisation $\\widehat{\\sigma_1^{\\pm 1}} = \\bigcirc$ in `ClosedBraidLink`; and (v) two-sided unknot neutrality of `splitBraid` under both $1 \\in B_1$ and $\\sigma_1^{\\pm 1} \\in B_2$ (via full-cycle conjugation $\\Delta_{\\mathrm{cyc}}^{-1} \\sigma_0 \\Delta_{\\mathrm{cyc}} = \\Delta_{\\mathrm{cyc},m} \\sigma_m \\Delta_{\\mathrm{cyc},m}^{-1}$ and Markov I+II), together with right Markov II compatibility. Geometric 3-sphere ambient-isotopy identification with $L_1 \\# L_2$ stays cited to Birman (1974) Ch. 2. Axioms: propext, Classical.choice, Quot.sound.",
    },
    { kind: "status", date: "2026-12-15", body: "The braid word split along one shared strand is defined in Lean as `QOU.Knot.HomflyConnectedSum.csum`, and its trace-level consequence is proved there (`homflyTot_csum`, used by [connected-sum multiplicativity](#prop:connected-sum-multiplicativity)). The statement here is topological (the closure is a connected sum of links) and still needs a geometric link carrier, so it stays cited." },
    { kind: "caveat", date: "2026-12-01", body: "(Resolved 2026-12-16 at the Artin/Markov-quotient level in `closed_braid_connected_sum_complete`.) Lean pending: needs braid-closure and Markov-move types (F14) with a geometric link carrier carrying connected sum. Tracked in bean yhwl." },
  ],
});
