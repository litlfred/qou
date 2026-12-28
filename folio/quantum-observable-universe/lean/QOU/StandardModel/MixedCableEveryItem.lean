import QOU.StandardModel.N18MixedCableRecouplingDefect

/-!
# Recoupling across a mixed cable: every item in one theorem

`mixed_cable_every_item` states together the seven items of the page, over a commutative ring. The
recoupling is the array `F` with rows `(-1, [3])` and `(1, 1)`, and the glued trace is the sum of
`aᵢ Fᵢⱼ bⱼ Fⱼᵢ`.
-/

namespace QOU.StandardModel.N18Recoupling

/-- The recoupling array on the two channels of the hook, with denominators cleared. -/
def cableF {R : Type*} [CommRing R] (δ : R) : Fin 2 → Fin 2 → R :=
  ![![-1, δ ^ 2 - 1], ![1, 1]]

/-- The trace of `A F B F` for diagonal `A`, `B`. -/
def cableTrace {R : Type*} [CommRing R] (δ : R) (a b : Fin 2 → R) : R :=
  ∑ i, ∑ j, a i * cableF δ i j * b j * cableF δ j i

theorem cableTrace_eq {R : Type*} [CommRing R] (δ : R) (a b : Fin 2 → R) :
    cableTrace δ a b = gluedTrace (δ ^ 2 - 1) (a 0) (a 1) (b 0) (b 1) := by
  rw [glued_trace_eq]
  simp [cableTrace, cableF, Fin.sum_univ_two]
  ring

/-- **Recoupling across a mixed cable.** -/
theorem mixed_cable_every_item {R : Type*} [CommRing R] :
    (∀ {H : Type*} [Ring H] (δ e₁ e₂ : H), (∀ x : H, δ * x = x * δ) → e₁ * e₁ = δ * e₁ →
      e₁ * e₂ * e₁ = e₁ → e₁ * (δ - e₂) * e₁ = (δ * δ - 1) * e₁) ∧
    (∀ (δ : R) (i j : Fin 2), ∑ k, cableF δ i k * cableF δ k j = if i = j then δ ^ 2 else 0) ∧
    (∀ (δ : R) (a b : Fin 2 → R),
      cableTrace δ a b = a 0 * (b 0 + (δ ^ 2 - 1) * b 1) + a 1 * ((δ ^ 2 - 1) * b 0 + b 1) ∧
      2 * cableTrace δ a b - δ ^ 2 * ((a 0 + a 1) * (b 0 + b 1)) =
        -((δ ^ 2 - 2) * ((a 0 - a 1) * (b 0 - b 1))) ∧
      (NoZeroDivisors R → δ ^ 2 ≠ 2 →
        (2 * cableTrace δ a b - δ ^ 2 * ((a 0 + a 1) * (b 0 + b 1)) = 0 ↔
          a 0 = a 1 ∨ b 0 = b 1))) ∧
    (∀ {H : Type*} [Ring H] (τ : H → R), (∀ x y : H, τ (x * y) = τ (y * x)) →
      ∀ (c : R) (z E00 E01 E10 E11 : H), τ (z * (E01 * E10)) = c * τ (z * E00) →
        τ (z * (E10 * E01)) = c * τ (z * E11) → z * E01 = E01 * z →
          c * τ (z * E00) = c * τ (z * E11)) ∧
    (∀ q qi : R, q * qi = 1 →
      cableTrace (q + qi) ![-qi, q] ![-qi, q] = -(q + qi) ^ 2 ∧
      2 * cableTrace (q + qi) ![-qi, q] ![-qi, q] - (q + qi) ^ 2 * ((-qi + q) * (-qi + q)) =
        -(((q + qi) ^ 2 - 2) * (q + qi) ^ 2) ∧
      (∀ α β α' β' : R,
        2 * cableTrace (q + qi) ![α - β * qi, α + β * q] ![α' - β' * qi, α' + β' * q] -
            (q + qi) ^ 2 * ((α - β * qi + (α + β * q)) * (α' - β' * qi + (α' + β' * q))) =
          -(((q + qi) ^ 2 - 2) * (q + qi) ^ 2 * (β * β'))) ∧
      (q + qi) ^ 2 - 2 = (q + qi - 2) * (q + qi - 2 + 4) + 2 ∧
      (q + qi) ^ 2 - 2 = (q - qi) ^ 2 + 2) := by
  refine ⟨fun δ e₁ e₂ hδ h1 h => tl_recoupling_weights δ e₁ e₂ hδ h1 h, fun δ i j => ?_,
    fun δ a b => ?_,
    fun τ hτ c z E00 E01 E10 E11 h0 h1 hz => central_piece_balanced τ hτ c z E00 E01 E10 E11 h0 h1 hz,
    fun q qi hq => ?_⟩
  · fin_cases i <;> fin_cases j <;> simp [cableF, Fin.sum_univ_two]
  · rw [cableTrace_eq]
    refine ⟨glued_trace_eq _ _ _ _ _, mixed_cable_defect _ _ _ _ _, fun hR hδ => ?_⟩
    haveI := hR
    rw [sub_eq_zero]
    exact mixed_cable_multiplicative_iff _ _ _ _ _ (sub_ne_zero.2 hδ)
  · simp only [cableTrace_eq]
    exact ⟨generator_site_trace q qi hq, generator_site_defect q qi,
      fun α β α' β' => reaction_defect q qi α β α' β', defect_coefficient_forms q qi hq⟩

end QOU.StandardModel.N18Recoupling
