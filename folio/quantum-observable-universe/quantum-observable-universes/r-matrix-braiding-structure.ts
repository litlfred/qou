import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:r-matrix-braiding-structure",
  proofs: ["prf:r-matrix-braiding-structure"],
  title: "Yang--Baxter equation and braid operator from the $R$-matrix",
  provedIn: { cite: "kassel1995", locator: "§VIII.2 (Yang–Baxter equation for a universal R-matrix, braid-group action on tensor products); Ch. XVII (universal R-matrix of U_h(sl2))" },
  cites: ["kassel1995"],
  tags: ["r-matrix", "yang-baxter", "quantum-group", "braiding"],
  lean: { ref: "qou:QOU.Mass.QuantumSl2.Alg.finiteDim_braiding",
    validation: "leanok",
  },
  uses: [
    "def:quantum-su2",
    "def:braid-twist-flip",
  ],
  examples: ["rem:r-matrix-braiding", "rem:skein-crossing-asymmetry"],
  authorNotes: [
    { kind: "note", date: "2026-12-22", body: "Bean qou-saiv: lean.ref now points at finiteDim_braiding (lean/BraidKnotOctonion/QuantumSl2FiniteDimBraiding.lean). Over a field with 2 ≠ 0 and q = s², s not a root of unity, for every finite-dimensional type-1 module M and every n it gives the homomorphism from the braid group on n + 2 strands to GL(M^{⊗(n+2)}) sending σ_i to Ř = P ∘ R on the factors i, i + 1, and proves that Ř is a module map. finiteDim_yang_baxter proves R₁₂R₁₃R₂₃ = R₂₃R₁₃R₁₂ and R Δ(x) = Δ^op(x) R on any three such modules; hexagon_left and hexagon_right (lean/BraidKnotOctonion/QuantumSl2WeightBraidAction.lean) prove (Δ ⊗ id)R = R₁₃R₂₃ and (id ⊗ Δ)R = R₁₃R₁₂; rOp_dsum covers different tensor factors through direct sums. The weight-module layer is over any commutative ring; the field is used only to diagonalise K, by complete reducibility (lean/MathlibExt/UqSl2CompleteReducibility.lean). Not constructed: the element R itself in the completed tensor square; the theorems are about its action, a finite sum on each pair of modules. Replaces the 2026-12-15 statement that general n and the axioms for U_q(sl2) are not formalised. Axioms: propext, Classical.choice, Quot.sound." },
    { kind: "note", date: "2026-12-15", body: "Bean qou-saiv: lean.ref now points at Quasitriangular.braid_relation (lean/MathlibExt/QuasitriangularYangBaxter.lean). For any K-algebra A with algebra map Δ : A → A ⊗ A and R ∈ A ⊗ A satisfying the quasitriangularity axioms (R Δ(x) = Δ^op(x) R, (Δ ⊗ id)R = R₁₃R₂₃, (id ⊗ Δ)R = R₁₃R₁₂), Quasitriangular.yang_baxter proves R₁₂R₁₃R₂₃ = R₂₃R₁₃R₁₂. For every representation ρ : A → End V, braid_relation proves Ř₁Ř₂Ř₁ = Ř₂Ř₁Ř₂ on V ⊗ V ⊗ V for Ř = P ∘ ρ(R). The general-n bookkeeping on V^{⊗n} is not formalised: there the generators act on three consecutive factors, and far generators commute. No field and no inverse of R are used; the axioms are propext and Quot.sound. Still cited (Kassel Ch. XVII): that the universal R-matrix of U_q(sl2), in the h-adic completion, satisfies the axioms." },
    {
      kind: "note",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`, `qou-z9ws`): `2026-08-30-context-classes-are-inhabited-by-zero.lean` records that any commutative multiplication satisfies the abstract Yang–Baxter equation (motivating retirement of `RMatrixBraidingContext` in favour of `YangBaxterHolds`).",
      see: "docs/audits/2026-08-30-context-classes-are-inhabited-by-zero.lean",
    },
  ],
});
