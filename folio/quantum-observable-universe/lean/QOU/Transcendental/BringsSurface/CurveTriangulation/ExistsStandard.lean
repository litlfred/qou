import QOU.Transcendental.BringsSurface.CurveTriangulation.SqFix

/-!
# The fundamental triangle in standard position

Archimedean step: T3 `IsModel.exists_standard`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold QOU.Brings.TriangleSides QOU.Brings.ChamberTable

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- **The fundamental triangle with standard reflections.** -/
theorem IsModel.exists_standard (h : IsModel E) (S : Symmetries E) [CompactSpace X] [T2Space X] : ∃ s : (Fin 3 → ℝ) → X, ContinuousOn s Tri ∧
    (∀ t ∈ Tri, shape (E (s t)) = t ∧ 0 ≤ orient (E (s t))) ∧
    ∀ e, ∀ t ∈ Tri, t e = 0 → S.kappa (s t) = S.act (std e) (s t) := by
  have half : 2 * (1 / 2 : ℝ) = 1 := by norm_num
  obtain ⟨s, hs, hsT⟩ := h.exists_fundamental
  choose σ hσ using fun e => h.exists_reflection S hs hsT e
  have hm : ∀ e, shape (E (s (mid (1 / 2 : ℝ) e))) = mid (1 / 2 : ℝ) e := fun e => (hsT _ (mid_mem (R := ℝ) half e).1).1
  have hmσ : ∀ e, S.kappa (s (mid (1 / 2 : ℝ) e)) = S.act (σ e) (s (mid (1 / 2 : ℝ) e)) := fun e =>
    hσ e _ (mid_mem (R := ℝ) half e).1 (mid_mem (R := ℝ) half e).2.1
  have hsq : ∀ e, σ e * σ e = 1 := fun e =>
    h.sq_eq_one S (by rw [hm]; exact side_subset e (mid_mem (R := ℝ) half e)) (hmσ e)
  have hsg : ∀ e, Perm.sign (σ e) = if e = 0 then -1 else 1 := fun e =>
    h.sign_reflection S (by rw [hm]; exact mid_mem (R := ℝ) half e) (hmσ e)
  have hc : ∀ k, shape (E (s (corner ℝ k))) = corner ℝ k := fun k => (hsT _ (corner_mem k)).1
  have hrot : ∀ k e f, e ≠ k → f ≠ k → S.act (σ e * σ f) (s (corner ℝ k)) = s (corner ℝ k) := by
    intro k e f he hf
    rw [(h.act_laws S).2.1, ← hσ f _ (corner_mem k) (corner_ne hf), hσ e _ (corner_mem k) (corner_ne he),
      ← (h.act_laws S).2.1, hsq, (h.act_laws S).1]
  -- the reflections in standard form
  obtain ⟨a, ha⟩ := conjA (σ 0) (hsq 0) (by simpa using hsg 0)
  have mulc : ∀ a x y : Perm (Fin 5), a * (x * y) * a⁻¹ = (a * x * a⁻¹) * (a * y * a⁻¹) := fun a x y => by group
  have powc : ∀ (a x : Perm (Fin 5)) (n : ℕ), a * x ^ n * a⁻¹ = (a * x * a⁻¹) ^ n := fun a x n => (conj_pow).symm
  have sgc : ∀ a x : Perm (Fin 5), Perm.sign (a * x * a⁻¹) = Perm.sign x := fun a x => by
    rw [Perm.sign_mul, Perm.sign_mul, Perm.sign_inv, mul_comm, ← mul_assoc, Int.units_mul_self, one_mul]
  have onec : ∀ a : Perm (Fin 5), a * 1 * a⁻¹ = 1 := fun a => by group
  have r2 := h.sq_fix S (hc 2) (hrot 2 0 1 (by decide) (by decide))
  have r0 := h.pow_five_fix S (hc 0) (hrot 0 1 2 (by decide) (by decide))
  have r1 := h.pow_four_fix S (hc 1) (hrot 1 0 2 (by decide) (by decide))
  have r1' := r1.2 (by rw [Perm.sign_mul, hsg, hsg]; simp)
  have hb := conjB (a * σ 1 * a⁻¹) (by rw [← mulc, hsq, onec]) (by rw [sgc, hsg]; simp)
    (by rw [← ha, ← mulc, ← mulc, r2, onec])
  rcases hb with hb | ⟨b, hb1, hb2⟩
  · exfalso
    have h1 : σ 1 = 1 := by
      have : σ 1 = a⁻¹ * (a * σ 1 * a⁻¹) * a := by group
      rw [this, hb]; group
    rw [h1, one_mul] at r0
    have h2 : σ 2 = 1 := by
      have h5 : σ 2 ^ 5 = (σ 2 * σ 2) ^ 2 * σ 2 := by rw [← pow_two, ← pow_mul, ← pow_succ]
      rw [h5, hsq] at r0; simpa using r0
    rw [h2, mul_one, pow_two, hsq] at r1'
    exact r1' rfl
  have e0 : (b * a) * σ 0 * (b * a)⁻¹ = s5 := by rw [← hb1, ← ha]; group
  have e1 : (b * a) * σ 1 * (b * a)⁻¹ = s4 := by rw [← hb2]; group
  obtain ⟨c, hc1, hc2, hc3⟩ := conjC ((b * a) * σ 2 * (b * a)⁻¹)
    ⟨⟨by rw [← mulc, hsq, onec], by rw [sgc, hsg]; simp⟩,
      by rw [← e1, ← mulc, ← powc, r0, onec], by rw [← e0, ← mulc, ← powc, r1.1, onec],
      fun k => r1' (by
        rw [← e0, ← mulc, ← powc] at k
        have : (σ 0 * σ 2) ^ 2 = (b * a)⁻¹ * ((b * a) * (σ 0 * σ 2) ^ 2 * (b * a)⁻¹) * (b * a) := by group
        rw [this, k]; group)⟩
  set g := c * (b * a) with hg
  have f0 : g * σ 0 * g⁻¹ = s5 := by rw [← hc1, ← e0, hg]; group
  have f1 : g * σ 1 * g⁻¹ = s4 := by rw [← hc2, ← e1, hg]; group
  have f2 : g * σ 2 * g⁻¹ = s2 := by rw [← hc3, hg]; group
  have hstd : ∀ e, g * σ e * g⁻¹ = std e := by
    intro e; fin_cases e
    · exact f0
    · exact f1
    · exact f2
  refine ⟨fun t => S.act g (s t), ((h.continuous_symmetries S).1 g).comp_continuousOn hs, fun t ht => ?_, fun e t ht h0 => ?_⟩
  · rw [show shape (E (S.act g (s t))) = _ from (h.invariant_act S g (s t)).1, show orient (E (S.act g (s t))) = _ from (h.invariant_act S g (s t)).2]
    exact hsT t ht
  · rw [(h.kappa_laws S).2, hσ e t ht h0, ← (h.act_laws S).2.1, ← (h.act_laws S).2.1, ← hstd]
    congr 1; group

end QOU.Brings.CurveChambers
