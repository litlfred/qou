import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tl-loop-weight-cocycle",
  lean: { ref: "qou:QOU.HeckeTemperleyLieb.TLLoopWeightCocycle.phi_cocycle" },
  title: "The loop-weight derivative of Temperley–Lieb multiplication is a Hochschild 2-cocycle",
  uses: ["rem:glossary-temperley-lieb-algebra"],
  cites: ["lopatkin2026"],
  proofs: ["prf:tl-loop-weight-cocycle"],
  tags: ["temperley-lieb", "hochschild-cohomology", "deformation", "root-of-unity", "cited-result"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-25",
      body:
        "Owner tap \"Cited block + Lean cocycle\" (thread \"Decide whether T3 is a line or a state\", 2026-12-25). Item 1 is Lean, sorry-free over any commutative ring and every delta: HeckeTemperleyLieb/TLLoopWeightCocycle.lean (phi_cocycle, the epsilon-part of RTL.Assoc.compLin_assoc_all over the dual numbers). Item 2 is cited from Lopatkin, arXiv:2611.04022v1 (Thms 1.2, 19.4), an unrefereed preprint that declares AI assistance; not formalised. Bean qou-tcl6 part 2.",
    },
  ],
});
