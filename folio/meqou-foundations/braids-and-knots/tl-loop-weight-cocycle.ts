import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tl-loop-weight-cocycle",
  lean: { ref: "qou:QOU.HeckeTemperleyLieb.TLLoopWeightBlocks.loop_weight_class" },
  title: "The loop-weight derivative of Temperley–Lieb multiplication is a Hochschild 2-cocycle, not a coboundary on nonsemisimple blocks",
  uses: ["meqou-annexes:rem:glossary-temperley-lieb-algebra"],
  cites: ["lopatkin2026"],
  proofs: ["prf:tl-loop-weight-cocycle"],
  tags: ["temperley-lieb", "hochschild-cohomology", "deformation", "root-of-unity"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body:
        "Bean qou-tlhh. Both items are `loop_weight_class` in HeckeTemperleyLieb/TLLoopWeightBlocks.lean, sorry-free. Cells and the abstract argument: MathlibExt/{CellChain,CellDeformation,CentralCornerRadical}.lean, `cellChainOf` in TLThroughStrands.lean; the twist scalar: `tw_mod_thr` in TLFullTwistScalar.lean, over every commutative ring; link to the cocycle: `family_scalars` in TLLoopWeightCells.lean. The example TL_3(1) is `three_strands` in TLLoopWeightThreeStrands.lean. Still cited: the class spans HH^2 of the block.",
    },
    {
      kind: "status",
      date: "2026-12-25",
      body:
        "Owner tap \"Cited block + Lean cocycle\" (thread \"Decide whether T3 is a line or a state\", 2026-12-25). Item 1 is Lean, sorry-free over any commutative ring and every delta: HeckeTemperleyLieb/TLLoopWeightCocycle.lean (phi_cocycle, the epsilon-part of RTL.Assoc.compLin_assoc_all over the dual numbers). Item 2 is cited from Lopatkin, arXiv:2611.04022v1 (Thms 1.2, 19.4), an unrefereed preprint that declares AI assistance; not formalised. Bean qou-tcl6 part 2.",
    },
  ],
});
