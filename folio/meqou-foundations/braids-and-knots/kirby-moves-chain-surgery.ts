import { remark } from "../../schema/builders";

export default remark({
  label: "rem:kirby-moves-chain-surgery",
  title: "Kirby moves: the linking matrix, and the surgery sum on chains of unknots",
  lean: {
    ref: "qou:QOU.BraidKnot.Kirby.ModularSurgeryDatum.chainWord_blowUp_interior",
  },
  uses: [],
  cites: ["kirby1978", "fennrourke1979", "reshetikhin1991", "lickorish1997", "neumann1981"],
  tags: ["kirby-calculus", "surgery", "lens-space", "reshetikhin-turaev", "modular-data"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-07",
      body:
        "Added on the owner's card choice 'Both remarks (recommended)' (2026-12-07, milestone qou-rtxm, bean rtkb, PR #13010). Lean, sorry-free, axioms propext/Classical.choice/Quot.sound: `lean/BraidKnotOctonion/KirbyLinkingMatrix.lean` (`handleSlide_isSymm`, `blowUp_isSymm`, `natAbs_det_handleSlide`, `natAbs_det_blowUp`, `H1_handleSlideEquiv`, `H1_blowUpEquiv`, `chainBlowUp_congr`, `slamDunk_congr`) and `lean/BraidKnotOctonion/KirbyModularChainSurgery.lean` (`ModularSurgeryDatum`, `chainEval`, `chainWord_blowUp_interior(_pos/_neg)`, `chainEval_blowUp_end/_start/_isolated`, `chainWord_slamDunk_interior`, `chainEval_slamDunk_end`, `killing_property`, `tlDatum`, `tlDatum_zmod17`). Named hypothesis, no instance: `RTKirbyInvariance` (handle-slide and blow-up invariance of the normalised RT sum for arbitrary framed links); proved from it: `tau_step`, `tau_eq_of_eqvGen`. Cited, not formalised: Kirby's theorem (Kirby 1978; Fenn–Rourke 1979). Not done: the signature b± on the linking-matrix side (needs Sylvester's law of inertia) and plumbing trees beyond linear chains.",
    },
    {
      kind: "note",
      date: "2026-12-07",
      body:
        "Round 2 (milestone qou-rtxm, bean rtkb, lane kirby2): plumbing trees are now done in `lean/BraidKnotOctonion/KirbyPlumbingTree.lean` (sorry-free; axioms propext/Classical.choice/Quot.sound). `PlumbingDatum` (`ModularSurgeryDatum` + `S` symmetric + vacuum row `S_{0λ}` as units, named fields), the tree contraction `planted`/`eval` of the state sum with vertex factor `θ^a S_{0λ}^{2−deg}`, `eval_chainTree` (= `chainEval` on chains), and Neumann's moves anywhere in a tree: `eval_leafBlowUp(_pos/_neg)`, `eval_edgeBlowUp(_pos/_neg)`, `eval_zeroAbsorb`, `eval_zeroLeaf`, `eval_zeroLeaf_root`. `Σ(2,3,5)`: `e8Tree`, `PTree.linkMat`, `e8_linkMat_mul_inv`, `isUnit_det_linkMat_e8`, `H1_e8_subsingleton`; the star `(−1; −2, −3, −5)`: `isUnit_det_linkMat_star235`. Non-vacuity: `tlPlumbing` (SU(2)_k over any field with a primitive 4(k+2)-th root). Still not done: the signature b±. The prose of this remark is unchanged; a sentence on trees is proposed in the PR.",
    },
    {
      kind: "note",
      date: "2026-12-07",
      body:
        "Plumbing-tree sentence added on the owner's card 'Merge PRs 13013, 13069 and 13126, and update the volume wording?', choice 'Merge all three, update wording' (2026-12-07T21:42:34Z, milestone qou-rtxm). Lean: `QOU.BraidKnot.Kirby.PlumbingDatum.eval_leafBlowUp(_pos/_neg)`, `eval_edgeBlowUp(_pos/_neg)`, `eval_zeroAbsorb`, `eval_zeroLeaf`, `eval_zeroLeaf_root`, `eval_chainTree`; `e8Tree`, `isUnit_det_linkMat_e8`, `H1_e8_subsingleton` (lean/BraidKnotOctonion/KirbyPlumbingTree.lean). Cited, not formalised (Neumann 1981): that surgery on `PTree.linkMat` is the boundary of the plumbing, and that Neumann's moves preserve the manifold. Not done: the signature b±.",
    },
    {
      kind: "note",
      date: "2026-12-23",
      body:
        "The $\\mathrm{SU}(2)_k$ data over every commutative ring, on the owner's rule of 2026-12-23 ('If a proof is over a field, reprove COMMRING r'). Lean: `MathlibExt.RegularRoot` ($\\omega$ of order $n$, $\\omega^j - 1$ not a zero divisor for $0 < j < n$; `IsPrimitiveRoot.regularRoot` for a domain), `sMatrix_mul_self`, `sMatrix_tMatrix_cube`, `sMatrix_det_regular`, `tlDatum`, `tlPlumbing`. An element of the right order alone is not enough: the character sums of the proof cancel $\\omega^{2j} - 1$. Off the page, in the same files: the matrices from braided Jones–Wenzl projectors (`TLBraidedModular.braidS_eq_sMatrix`) over every commutative ring in which $[1], \\dots, [k+1]$ are units, and the list of simple objects of the quotient (`TLNegligible.simple_mvn_stdLt_root`) over every such local ring; `TLCupCap.exists_simple_not_mvn_std` shows that the list fails when the ring has an idempotent other than $0$ and $1$.",
    },
  ],
});
