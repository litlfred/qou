import QOU.Transcendental.InformationTheory.BraidDensity.Placement.SumNormRestr

/-!
# One estimate for all positions of a gate

A register of qubits is encoded by basis vectors of a larger space, indexed by `ι`. A gate changes
only a segment, indexed by `κ`, and leaves the context `y` alone. If an isometry `A` of the larger
space restricts to one and the same operator `A₀` on the segment for every context, then `A`
approximates the placed gate as well as `A₀` approximates the gate (`norm_placed_le`). The contexts
are orthogonal to each other, so the error does not grow with their number.

Archimedean step: T3 `norm_placed_le`
-/

namespace QOU.InformationTheory

open Finset

variable {ι κ β Y R : Type*} [Fintype ι] [Fintype κ] [Fintype β] [Fintype Y] [Fintype R]

/-- **One estimate for all contexts.** -/
theorem norm_placed_le [DecidableEq ι] {Φ : Y → κ → ι} (hΦ : Function.Injective fun p : Y × κ => Φ p.1 p.2)
    {code₀ : β → κ} (h₀ : Function.Injective code₀) {code : R → ι} (hc : Function.Injective code)
    (e : R ≃ Y × β) (he : ∀ x, code x = Φ (e x).1 (code₀ (e x).2))
    {A : EuclideanSpace ℂ ι → EuclideanSpace ℂ ι} (hA : ∀ v, ‖A v‖ = ‖v‖)
    {A₀ : EuclideanSpace ℂ κ → EuclideanSpace ℂ κ} (hA₀ : ∀ v, ‖A₀ v‖ = ‖v‖)
    (hr : ∀ y v, restr (Φ y) (A v) = A₀ (restr (Φ y) v))
    {U : EuclideanSpace ℂ β → EuclideanSpace ℂ β} {z : ℂ} {ε : ℝ} (hε : 0 ≤ ε)
    (h : ∀ φ, ‖A₀ (encode h₀ φ) - z • encode h₀ (U φ)‖ ≤ ε * ‖φ‖)
    {ψ ψ' : EuclideanSpace ℂ R}
    (hψ : ∀ y, restr (fun b => e.symm (y, b)) ψ' = U (restr (fun b => e.symm (y, b)) ψ)) :
    ‖A (encode hc ψ) - z • encode hc ψ'‖ ≤ ε * ‖ψ‖ := by
  have hs : ∀ y (ψ : EuclideanSpace ℂ R), restr (Φ y) (encode hc ψ) =
      encode h₀ (restr (fun b => e.symm (y, b)) ψ) := by
    intro y ψ
    funext u
    by_cases hu : ∃ b, code₀ b = u
    · obtain ⟨b, rfl⟩ := hu
      have hx := he (e.symm (y, b))
      rw [e.apply_symm_apply] at hx
      rw [encode_apply]
      show encode hc ψ (Φ y (code₀ b)) = _
      rw [← hx, encode_apply]; rfl
    · rw [encode_apply' h₀ _ fun b hb => hu ⟨b, hb⟩]
      refine encode_apply' hc _ fun x hx => hu ⟨(e x).2, ?_⟩
      rw [he] at hx
      exact congrArg Prod.snd (@hΦ ((e x).1, code₀ (e x).2) (y, u) hx)
  have hoff : ∀ (ψ : EuclideanSpace ℂ R) i, (∀ y u, Φ y u ≠ i) → encode hc ψ i = 0 :=
    fun ψ i hi => encode_apply' hc _ fun x hx => hi _ _ ((he x).symm.trans hx)
  have hsum := sum_norm_restr e
  -- the image of an encoded state has no part outside the contexts
  have hAoff : ∀ i, (∀ y u, Φ y u ≠ i) → A (encode hc ψ) i = 0 := by
    intro i hi
    obtain ⟨s, hs1, hs2⟩ := sum_restr_add hΦ (A (encode hc ψ))
    have h1 : ∑ y, ‖restr (Φ y) (A (encode hc ψ))‖ ^ 2 = ‖A (encode hc ψ)‖ ^ 2 := by
      rw [hA, (encode hc).norm_map, ← hsum ψ]
      refine sum_congr rfl fun y _ => ?_
      rw [hr, hA₀, hs, (encode h₀).norm_map]
    have h2 : ∑ i ∈ s, ‖A (encode hc ψ) i‖ ^ 2 = 0 := by linarith
    have h3 := (sum_eq_zero_iff_of_nonneg fun _ _ => sq_nonneg _).1 h2 i ((hs1 i).2 hi)
    exact norm_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 h3)
  obtain ⟨s, hs1, hs2⟩ := sum_restr_add hΦ (A (encode hc ψ) - z • encode hc ψ')
  have h4 : ∑ i ∈ s, ‖(A (encode hc ψ) - z • encode hc ψ') i‖ ^ 2 = 0 := by
    refine sum_eq_zero fun i hi => ?_
    show ‖A (encode hc ψ) i - z * encode hc ψ' i‖ ^ 2 = 0
    rw [hAoff i ((hs1 i).1 hi), hoff ψ' i ((hs1 i).1 hi)]; simp
  refine (sq_le_sq₀ (norm_nonneg _) (by positivity)).1 ?_
  rw [← hs2, h4, add_zero, mul_pow, ← hsum ψ, mul_sum]
  refine sum_le_sum fun y _ => ?_
  have h5 : restr (Φ y) (A (encode hc ψ) - z • encode hc ψ') =
      A₀ (encode h₀ (restr (fun b => e.symm (y, b)) ψ)) -
        z • encode h₀ (U (restr (fun b => e.symm (y, b)) ψ)) := by
    rw [← hψ, ← hs y ψ, ← hs y ψ', ← hr]; rfl
  rw [h5, ← mul_pow]
  exact pow_le_pow_left₀ (norm_nonneg _) (h _) 2

end QOU.InformationTheory
