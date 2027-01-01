import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:r-matrix-braiding-structure",
  proofs: ["prf:r-matrix-braiding-structure"],
  title: "Yang--Baxter equation and braid operator from the $R$-matrix",
  cites: ["kassel1995"],
  tags: ["r-matrix", "yang-baxter", "quantum-group", "braiding"],
  lean: { ref: "qou:QOU.Mass.QuantumSl2.Alg.uq_rMatrix_braiding_structure",
    validation: "leanok",
  },
  uses: [
    "def:quantum-su2",
    "def:braid-twist-flip",
  ],
  examples: ["rem:r-matrix-braiding", "meqou-standard-model:rem:skein-crossing-asymmetry"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Restated over a commutative ring (owner, 2026-12-23: 'If a proof is over a field, reprove COMMRING r'). uq_rMatrix_braiding_structure now takes a commutative ring in which every q^n - 1, n >= 1, is a unit; this makes q - q⁻¹ and all quantum factorials units, which the coefficients of the R-matrix need. Type 1 is now the condition that a product of factors K - q^a, a in a finite set of integers, vanishes, with no finiteness of the module; exists_wtRep_of_typeOne (lean/BraidKnotOctonion/QuantumSl2TypeOne.lean) gives the weight projections by Lagrange polynomials in K, and WtRep.isTypeOneRing is the converse. The field statement is the last clause of part 3. There 2 ≠ 0 is needed: if 2 = 0, K = (1 1; 0 1), E = F = 0 is a module with the one eigenvalue 1, and K is not diagonalisable. Part 4 names the module by its basis and gives the two eigenvectors, because over a ring 'the simple module' and 'the eigenvalues' have no meaning." },
    { kind: "status", date: "2026-12-23", body: "Bean qou-saiv: proved in full, so provedIn is removed. lean.ref points at uq_rMatrix_braiding_structure (lean/BraidKnotOctonion/QuantumSl2FiniteDimBraiding.lean), whose four parts are the four parts of the statement. New: the PBW basis F^a K^n E^b of U_q(sl2) and the separation of the elements of U, U ⊗ U and U ⊗ U ⊗ U by the modules V_{m+1}, over any commutative ring in which q - q⁻¹ has an inverse and no q^k - 1 is a zero divisor (lean/BraidKnotOctonion/QuantumSl2PBW.lean); the embeddings toHat1, toHat2, toHat3 and their compatibility with the coproducts (lean/BraidKnotOctonion/QuantumSl2CompletionEmbedding.lean); the quadratic relation of s Ř on the fundamental module, over any commutative ring. Statement changes: the field, the hypothesis on q, the completion and type 1 are now written out, and the embedding (part 1) is added; the earlier text said 'any tensor product of finite-dimensional modules' without type 1. The completion is the one over weight algebras, not Drinfeld's h-adic one. Axioms: propext, Classical.choice, Quot.sound." },
    { kind: "note", date: "2026-12-22", body: "Bean qou-saiv: lean.ref now points at rMatrix_braiding_structure (lean/BraidKnotOctonion/QuantumSl2FiniteDimBraiding.lean), which has two parts. (1) universalR (lean/BraidKnotOctonion/QuantumSl2UniversalR.lean) is one element of a completed tensor square of U_q(sl2): the algebra of families, one member in X ⊗ Y for every pair of algebras X, Y with a representation of finitely many integral weights, compatible with all maps between them. It is invertible, satisfies R Δ(x) = Δ^op(x) R for every x of the completion, (Δ ⊗ id)R = R₁₃R₂₃, (id ⊗ Δ)R = R₁₃R₁₂ and R₁₂R₁₃R₂₃ = R₂₃R₁₃R₁₂, over any commutative ring in which s² − s⁻² and the quantum factorials are units. (2) finiteDim_braiding: over a field with 2 ≠ 0 and q = s², s not a root of unity, for every finite-dimensional type-1 module M and every n it gives the homomorphism from the braid group on n + 2 strands to GL(M^{⊗(n+2)}) sending σ_i to Ř = P ∘ R on the factors i, i + 1, and proves that Ř is a module map. finiteDim_yang_baxter proves R₁₂R₁₃R₂₃ = R₂₃R₁₃R₁₂ and R Δ(x) = Δ^op(x) R on any three such modules; hexagon_left and hexagon_right (lean/BraidKnotOctonion/QuantumSl2WeightBraidAction.lean) prove (Δ ⊗ id)R = R₁₃R₂₃ and (id ⊗ Δ)R = R₁₃R₁₂; rOp_dsum covers different tensor factors through direct sums. The weight-module layer is over any commutative ring; the field is used only to diagonalise K, by complete reducibility (lean/MathlibExt/UqSl2CompleteReducibility.lean). This completion is not Drinfeld's h-adic one, and that U_q(sl2) embeds in it is not proved. Replaces the 2026-12-15 statement that general n and the axioms for U_q(sl2) are not formalised. Axioms: propext, Classical.choice, Quot.sound." },
    { kind: "note", date: "2026-12-15", body: "Bean qou-saiv: lean.ref now points at Quasitriangular.braid_relation (lean/MathlibExt/QuasitriangularYangBaxter.lean). For any K-algebra A with algebra map Δ : A → A ⊗ A and R ∈ A ⊗ A satisfying the quasitriangularity axioms (R Δ(x) = Δ^op(x) R, (Δ ⊗ id)R = R₁₃R₂₃, (id ⊗ Δ)R = R₁₃R₁₂), Quasitriangular.yang_baxter proves R₁₂R₁₃R₂₃ = R₂₃R₁₃R₁₂. For every representation ρ : A → End V, braid_relation proves Ř₁Ř₂Ř₁ = Ř₂Ř₁Ř₂ on V ⊗ V ⊗ V for Ř = P ∘ ρ(R). The general-n bookkeeping on V^{⊗n} is not formalised: there the generators act on three consecutive factors, and far generators commute. No field and no inverse of R are used; the axioms are propext and Quot.sound. Still cited (Kassel Ch. XVII): that the universal R-matrix of U_q(sl2), in the h-adic completion, satisfies the axioms." },
    {
      kind: "note",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`, `qou-z9ws`): `2026-08-30-context-classes-are-inhabited-by-zero.lean` records that any commutative multiplication satisfies the abstract Yang–Baxter equation (motivating retirement of `RMatrixBraidingContext` in favour of `YangBaxterHolds`).",
      see: "docs/audits/2026-08-30-context-classes-are-inhabited-by-zero.lean",
    },
  ],
});
