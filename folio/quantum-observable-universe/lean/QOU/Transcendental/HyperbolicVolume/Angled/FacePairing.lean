import Mathlib.Analysis.Complex.Polynomial.Basic
import QOU.Core.MobiusDivisionRing
import QOU.Core.GluingSigns
import QOU.Transcendental.HyperbolicVolume.Angled.VertexBracket

/-!
# Face pairings of ideal tetrahedra in standard position

Any two ideal triangles are related by an element of `SL(2, ℂ)`. So the glued faces of ideal
tetrahedra in standard position have pairings, and the two pairings of a glued face can be chosen
inverse to each other.

Archimedean step: T3 exists_facePairing
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Archimedean.IdealPoincare
open QOU.Core.QuaternionPoincare QOU.Core.MobiusDivisionRing

/-- **Face pairings that match the ideal vertices.** -/
theorem exists_facePairing {n : ℕ} {G : Gluing n} (h : G.WellFormed) {p : Fin n × Fin 3 → ℝ}
    (hp : ∀ i c, 0 < p (i, c)) (ht : ∀ i, ∑ c, p (i, c) = Real.pi) : ∃ M : Fin n → Fin 4 → SL2C,
      (∀ i k, M (G.partner i k).1 (G.partner i k).2 = (M i k)⁻¹) ∧
      ∀ i k m, m ≠ k → ∃ c : ℂ, c ≠ 0 ∧ (M i k).1.mulVec (stdVertexOf 1 0 (p (i, 0)) (p (i, 2)) m) =
        c • stdVertexOf 1 0 (p ((G.partner i k).1, 0)) (p ((G.partner i k).1, 2))
          (G.perm i k m) := by
  let V : Fin n → Fin 4 → Fin 2 → ℂ := fun i m => stdVertexOf 1 0 (p (i, 0)) (p (i, 2)) m
  have W : ∀ i m m', m ≠ m' → bracket (V i m) (V i m') ≠ 0 := fun i =>
    (shape_bracket (p := p) (i := i) (hp i)
      (by rw [← ht i, Fin.sum_univ_three]) 1 0).1
  have triple : ∀ {a b c a' b' c' : Fin 2 → ℂ}, bracket a b ≠ 0 → bracket b c ≠ 0 →
      bracket a c ≠ 0 → bracket a' b' ≠ 0 → bracket b' c' ≠ 0 → bracket a' c' ≠ 0 →
      ∃ (g : SL2C) (α β γ : ℂ), α ≠ 0 ∧ β ≠ 0 ∧ γ ≠ 0 ∧ g.1.mulVec a = α • a' ∧
        g.1.mulVec b = β • b' ∧ g.1.mulVec c = γ • c' := by
    intro a b c a' b' c' h1 h2 h3 h1' h2' h3'
    obtain ⟨α, hα⟩ := IsAlgClosed.exists_pow_nat_eq
      (bracket a b * bracket a c * bracket b' c' / (bracket b c * bracket a' b' * bracket a' c'))
      two_pos
    have α0 : α ≠ 0 := fun e => by
      rw [e, zero_pow two_ne_zero, eq_comm, div_eq_zero_iff] at hα
      simp [h1, h2, h3, h1', h2', h3'] at hα
    have hα' : α ^ 2 * (bracket b c * bracket a' b' * bracket a' c') =
        bracket a b * bracket a c * bracket b' c' := by
      rw [hα]
      field_simp
    obtain ⟨g, g1, g2, g3⟩ := exists_sl_triple (a := a) (b := b)
      (c := c) (a' := a') (b' := b') (c' := c') (α := α) (β := bracket a b / (α * bracket a' b'))
      (γ := bracket a c / (α * bracket a' c')) (u := (bracket a b)⁻¹) (inv_mul_cancel₀ h1)
      (by change α * _ * bracket a' b' = bracket a b; field_simp)
      (by
        change _ * _ * bracket b' c' = bracket b c
        field_simp
        linear_combination -hα')
      (by change α * _ * bracket a' c' = bracket a c; field_simp)
    exact ⟨g, _, _, _, α0, div_ne_zero h1 (mul_ne_zero α0 h1'),
      div_ne_zero h3 (mul_ne_zero α0 h3'), g1, g2, g3⟩
  have h0 : ∀ i k, ∃ g : SL2C, ∀ m, m ≠ k → ∃ c : ℂ, c ≠ 0 ∧ g.1.mulVec (V i m) =
      c • V (G.partner i k).1 (G.perm i k m) := fun i k => by
    have hinj := perm_injective h i k
    have dis : ∀ k : Fin 4, k + 1 ≠ k + 2 ∧ k + 2 ≠ k + 3 ∧ k + 1 ≠ k + 3 ∧
        ∀ m, m ≠ k → m = k + 1 ∨ m = k + 2 ∨ m = k + 3 := by decide
    obtain ⟨d1, d2, d3, d4⟩ := dis k
    obtain ⟨g, α, β, γ, α0, β0, γ0, g1, g2, g3⟩ := triple (W i _ _ d1) (W i _ _ d2) (W i _ _ d3)
      (W (G.partner i k).1 _ _ (hinj.ne d1)) (W (G.partner i k).1 _ _ (hinj.ne d2))
      (W (G.partner i k).1 _ _ (hinj.ne d3))
    refine ⟨g, fun m hm => ?_⟩
    rcases d4 m hm with rfl | rfl | rfl
    · exact ⟨α, α0, g1⟩
    · exact ⟨β, β0, g2⟩
    · exact ⟨γ, γ0, g3⟩
  choose N hN using h0
  let e : Fin n × Fin 4 ≃ Fin (Fintype.card (Fin n × Fin 4)) := Fintype.equivFin _
  let M : Fin n → Fin 4 → SL2C := fun i k => if e (i, k) < e (G.partner i k) then N i k else
    (N (G.partner i k).1 (G.partner i k).2)⁻¹
  refine ⟨M, fun i k => ?_, fun i k m hm => ?_⟩
  · have hne : e (i, k) ≠ e (G.partner i k) := e.injective.ne (h.1 i k).symm
    simp only [M, h.2.1, Prod.mk.eta]
    rcases lt_or_gt_of_ne hne with l | l
    · rw [if_pos l, if_neg l.asymm]
    · rw [if_pos l, if_neg l.asymm, inv_inv]
  · by_cases l : e (i, k) < e (G.partner i k)
    · simp only [M, if_pos l]
      exact hN i k m hm
    · simp only [M, if_neg l]
      have hm' : G.perm i k m ≠ (G.partner i k).2 := by
        rw [← h.2.2.1]
        exact (perm_injective h i k).ne hm
      obtain ⟨c, c0, hc⟩ := hN (G.partner i k).1 (G.partner i k).2 (G.perm i k m) hm'
      rw [h.2.2.2.1, h.2.1] at hc
      exact ⟨c⁻¹, inv_ne_zero c0, inv_mulVec (inv_mul_cancel₀ c0) hc⟩

end QOU.HyperbolicVolume.Angled
