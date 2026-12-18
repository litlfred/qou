import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:r-matrix-braiding-structure",
  proofs: ["prf:r-matrix-braiding-structure"],
  title: "Yang--Baxter equation and braid operator from the $R$-matrix",
  provedIn: { cite: "kassel1995", locator: "§VIII.2 (Yang–Baxter equation for a universal R-matrix, braid-group action on tensor products); Ch. XVII (universal R-matrix of U_h(sl2))" },
  cites: ["kassel1995"],
  tags: ["r-matrix", "yang-baxter", "quantum-group", "braiding"],
  lean: { ref: "qou:Quasitriangular.braid_relation",
    validation: "leanok",
  },
  uses: [
    "def:quantum-su2",
    "def:braid-twist-flip",
  ],
  examples: ["rem:r-matrix-braiding", "rem:skein-crossing-asymmetry"],
  authorNotes: [
    { kind: "note", date: "2026-12-15", body: "Bean qou-saiv: lean.ref now points at Quasitriangular.braid_relation (lean/MathlibExt/QuasitriangularYangBaxter.lean). For any K-algebra A with algebra map Δ : A → A ⊗ A and R ∈ A ⊗ A satisfying the quasitriangularity axioms (R Δ(x) = Δ^op(x) R, (Δ ⊗ id)R = R₁₃R₂₃, (id ⊗ Δ)R = R₁₃R₁₂), Quasitriangular.yang_baxter proves R₁₂R₁₃R₂₃ = R₂₃R₁₃R₁₂. For every representation ρ : A → End V, braid_relation proves Ř₁Ř₂Ř₁ = Ř₂Ř₁Ř₂ on V ⊗ V ⊗ V for Ř = P ∘ ρ(R). The general-n bookkeeping on V^{⊗n} is not formalised: there the generators act on three consecutive factors, and far generators commute. No field and no inverse of R are used; the axioms are propext and Quot.sound. Still cited (Kassel Ch. XVII): that the universal R-matrix of U_q(sl2), in the h-adic completion, satisfies the axioms." },
    {
      kind: "note",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`, `qou-z9ws`): `2026-08-30-context-classes-are-inhabited-by-zero.lean` records that any commutative multiplication satisfies the abstract Yang–Baxter equation (motivating retirement of `RMatrixBraidingContext` in favour of `YangBaxterHolds`).",
      see: "docs/audits/2026-08-30-context-classes-are-inhabited-by-zero.lean",
    },
  ],
});
