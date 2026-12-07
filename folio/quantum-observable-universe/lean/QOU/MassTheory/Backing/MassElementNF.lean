import Mathlib.LinearAlgebra.Basis.Basic
import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic

/-!
# Normal form of the Hecke mass element (`prop:mass-element-nf`)

`H₃(R, q)` is free over `R` on the six normal-form words, indexed here by `Fin 6`:
`0 = γ = 𝟏`, `1 = σ₀`, `2 = σ₁`, `3 = L₊ = σ₀σ₁`, `4 = L₋ = σ₁σ₀`, `5 = e⁻ = σ₀σ₁σ₀`.
The swap automorphism `s` (`σ₀ ↔ σ₁`) permutes this basis by `swapIdx`
(`γ ↦ γ`, `σ₀ ↔ σ₁`, `L₊ ↔ L₋`, `e⁻ ↦ e⁻`, the last by the braid relation); only
this action on the basis, and `R`-linearity, are used.

Hypothesis 1 of the proposition (level-0 filtration) is
`Φdesc ∈ span {γ}` and `Φtrans ∈ span {σ₀, σ₁, L₊, L₋, e⁻}`; hypothesis 2 is
`s Φ = Φ`.  The conclusion is the displayed normal form.

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/mass-element-nf.md
-/

namespace QOU.MassTheory.Backing.MassElementNF

/-- Action of the swap `σ₀ ↔ σ₁` on the indices of the normal-form basis. -/
def swapIdx : Fin 6 → Fin 6 := ![0, 2, 1, 4, 3, 5]

/-- **Proposition (`prop:mass-element-nf`).**  Let `b` be the normal-form basis of an
`R`-module `H` (the Hecke algebra `H₃(R, q)`), `s` an `R`-linear map permuting it as
the swap does, and `Φ = Φdesc + Φtrans` with `Φdesc ∈ span{γ}`,
`Φtrans ∈ span{σ₀, σ₁, L₊, L₋, e⁻}` and `s Φ = Φ`.  Then there are
`a₀ a₁ a₃ a₅ : R` with `Φdesc = a₀ γ`,
`Φtrans = a₁ (σ₀ + σ₁) + a₃ (L₊ + L₋) + a₅ e⁻`, and `Φ = a₀ γ + Φtrans`. -/
theorem mass_element_nf {R H : Type*} [CommRing R] [AddCommGroup H] [Module R H]
    (b : Module.Basis (Fin 6) R H) (s : H →ₗ[R] H) (hs : ∀ i, s (b i) = b (swapIdx i))
    (Φ Φdesc Φtrans : H) (hΦ : Φ = Φdesc + Φtrans)
    (hdesc : Φdesc ∈ Submodule.span R {b 0})
    (htrans : Φtrans ∈ Submodule.span R (b '' {i | i ≠ 0}))
    (hsym : s Φ = Φ) :
    ∃ a₀ a₁ a₃ a₅ : R,
      Φdesc = a₀ • b 0 ∧
      Φtrans = a₁ • (b 1 + b 2) + a₃ • (b 3 + b 4) + a₅ • b 5 ∧
      Φ = a₀ • b 0 + Φtrans := by
  -- Step 2: the descended part is a multiple of `γ`.
  obtain ⟨a₀, rfl⟩ := Submodule.mem_span_singleton.mp hdesc
  -- the transient part has zero `γ` coordinate
  have hγ : b.repr Φtrans 0 = 0 := by
    have hsub := (b.mem_span_image).mp htrans
    by_contra h
    exact (hsub (Finsupp.mem_support_iff.mpr h)) rfl
  -- Step 3: the transient part is swap-symmetric (`s γ = γ`).
  have hsymT : s Φtrans = Φtrans := by
    have h0 : s (a₀ • b 0) = a₀ • b 0 := by
      rw [map_smul, hs]; rfl
    have := hsym
    rw [hΦ, map_add, h0] at this
    exact add_left_cancel this
  -- Step 4: equal coordinates on each swap orbit.
  set c := b.repr Φtrans with hc
  have hexp : Φtrans = ∑ i, c i • b i := (b.sum_repr Φtrans).symm
  have hsexp : s Φtrans = ∑ i, c i • b (swapIdx i) := by
    conv_lhs => rw [hexp]
    simp [map_sum, map_smul, hs]
  have hcoord : ∀ j, b.repr (s Φtrans) j = c (swapIdx j) := by
    intro j
    rw [hsexp]
    simp only [Fin.sum_univ_six]
    fin_cases j <;> simp [swapIdx]
  have h12 : c 1 = c 2 := by
    have := hcoord 1; rw [hsymT] at this; simpa [swapIdx] using this
  have h34 : c 3 = c 4 := by
    have := hcoord 3; rw [hsymT] at this; simpa [swapIdx] using this
  refine ⟨a₀, c 1, c 3, c 5, rfl, ?_, hΦ⟩
  rw [hexp, Fin.sum_univ_six]
  have hc0 : c 0 = 0 := hγ
  rw [hc0, ← h12, ← h34]
  simp only [zero_smul, zero_add, smul_add]
  abel

end QOU.MassTheory.Backing.MassElementNF
