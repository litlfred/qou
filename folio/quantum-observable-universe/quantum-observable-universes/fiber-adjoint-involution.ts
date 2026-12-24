import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fiber-adjoint-involution",
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Items 1 and 3 restated over a commutative ring (owner, 2026-12-23: 'If a proof is over a field, reprove COMMRING r'). Item 1 assumed a finite-dimensional algebra over a field; it now assumes a finitely generated projective algebra over a commutative ring and that every linear form is represented, and proves uniqueness (MathlibExt.bijective_of_surjective_dual). Injectivity alone is not enough over a ring: over the integers, the form n ↦ 2n on ℤ gives an injective map that is not onto. Item 3 assumed a domain with 2 ≠ 0; it is now an equivalence with '2 is not a zero divisor' over any commutative ring." },
    { kind: "caveat", date: "2026-12-08", body: "The Lean declaration `fiber_adjoint_involution` proves the three items: (1) $a \\mapsto \\lambda(a \\cdot -)$ is bijective when it is onto the dual, for a finitely generated projective algebra over a commutative ring; (2) over a commutative ring with $2t = 1$, $\\rho \\mapsto 2\\rho - 1$ is a bijection from trace-1 projectors in $M_2(R)$ onto traceless involutions (`Set.BijOn`), inverse $X \\mapsto t(X + 1)$; (3) `exists_axiom_2_observability` over a commutative ring. The identification of the fibre with $A$, and so the composite $\\mathbb{P}(V) \\hookrightarrow \\mathrm{Ad}(A) \\hookrightarrow A^{\\vee}$ of the diagram, is not formalised." },
  ],
  lean: { ref: "qou:QOU.FiberAdjointInvolution.fiber_adjoint_involution", validation: "not_checked" },
  title: "Fiber--adjoint-fiber involution",
  uses: [
    "def:frobenius-pairing",
    "def:projective-line-object",
  ],
  proofs: ["prf:fiber-adjoint-involution"],
  examples: ["ex:fiber-adjoint-su2"],
  tags: ["involution", "adjoint"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/fiber-adjoint-involution-0.svg", blockIndex: 0, hash: "8f8f52667504" },
  ],

});
