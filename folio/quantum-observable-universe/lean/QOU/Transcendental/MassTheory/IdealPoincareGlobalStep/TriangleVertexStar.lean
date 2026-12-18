/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.TriangleEdgeStar
import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.Algebra.Order.ToIntervalMod

/-!
# Triangles round a vertex whose angles sum to `2π` cover a disc

Put triangles `tri v (p s) (p (s + 1))`, `s < N`, round a common vertex `v`, with
`p s = v + ρ s (cos φ s, sin φ s)`. The directions turn by `φ₀ < φ₁ < ⋯ < φ_N = φ₀ + 2π`, and
each step (the angle of a triangle at `v`) is less than `π`. Then there is a disc round `v`
on which:

* every point lies in one of the triangles;
* the side of each triangle opposite `v` is strict, so no far edge meets the disc;
* two different triangles meet only at `v` or on the ray they share (`s' = s + 1`, or the
  closing pair `s = 0`, `s' = N − 1` on the ray of `p 0`).

This is the local star at a vertex of the developed cusp link: the two-dimensional edge step
(P2), where the angles are the dihedral angles at the edge.

The angular part runs on the argument `ψ` of `z − v`, reduced into `[φ₀, φ₀ + 2π)`. The side
functions are `|z − v| sin(ψ − φ_s)`.

Archimedean step: T3 tri_vertex_star

-- Ref: [ratcliffe] §11.2 (the cycle condition at an edge); [epstein-petronio1994]
-/

namespace QOU.Archimedean.IdealPoincareGlobalStep

open QOU.Core.PlaneTriangle

open Real

/-- **Vertex star.** Triangles round `v` with angles less than `π` that sum to `2π` cover a
disc round `v`. On it their far sides are strict, and two of them meet only at `v` or on a
shared ray. -/
theorem tri_vertex_star {N : ℕ} (hN : 0 < N) (v : ℂ) (ρ φ : ℕ → ℝ) (hρ : ∀ s, 0 < ρ s)
    (hmono : ∀ s < N, φ s < φ (s + 1)) (hlt : ∀ s < N, φ (s + 1) - φ s < π)
    (hsum : φ N = φ 0 + 2 * π) (p : ℕ → ℂ)
    (hp : ∀ s, p s = v + (ρ s : ℂ) * ⟨Real.cos (φ s), Real.sin (φ s)⟩) :
    ∃ r > 0, ∀ z ∈ Metric.ball v r,
      (∃ s < N, z ∈ tri v (p s) (p (s + 1))) ∧
      (∀ s < N, 0 < cross (p (s + 1) - p s) (z - p s)) ∧
      (∀ s < N, ∀ s' < N, s < s' → z ∈ tri v (p s) (p (s + 1)) →
        z ∈ tri v (p s') (p (s' + 1)) →
          z = v ∨ (s' = s + 1 ∧ cross (p s' - v) (z - v) = 0) ∨
            (s = 0 ∧ s' = N - 1 ∧ cross (p 0 - v) (z - v) = 0)) := by
  -- Strict monotonicity on `[0, N]`.
  have hsm : ∀ i j, i < j → j ≤ N → φ i < φ j := by
    intro i j hij hjN
    induction j with
    | zero => omega
    | succ j ih =>
      rcases Nat.lt_succ_iff_lt_or_eq.mp hij with h | h
      · exact (ih h (by omega)).trans (hmono j (by omega))
      · subst h; exact hmono i (by omega)
  have hmle : ∀ i j, i ≤ j → j ≤ N → φ i ≤ φ j := by
    intro i j hij hjN
    rcases hij.lt_or_eq with h | h
    · exact (hsm i j h hjN).le
    · rw [h]
  have hinj : ∀ i j, i ≤ N → j ≤ N → φ i = φ j → i = j := by
    intro i j hi hj h
    rcases lt_trichotomy i j with hij | hij | hij
    · exact absurd h (hsm i j hij hj).ne
    · exact hij
    · exact absurd h.symm (hsm j i hij hi).ne
  -- The side functions in coordinates.
  have hcr : ∀ s (w : ℂ), cross (p s - v) w =
      ρ s * (Real.cos (φ s) * w.im - Real.sin (φ s) * w.re) := by
    intro s w
    rw [hp]
    simp only [cross, add_sub_cancel_left, Complex.mul_re, Complex.mul_im, Complex.ofReal_re,
      Complex.ofReal_im]
    ring
  have hside3 : ∀ s (z : ℂ), cross (v - p s) (z - p s) = -cross (p s - v) (z - v) := by
    intro s z
    simp only [cross, Complex.sub_re, Complex.sub_im]
    ring
  -- The far side is strict at `v`, hence on a disc.
  have hfar : ∀ s < N, 0 < cross (p (s + 1) - p s) (v - p s) := by
    intro s hs
    have hst := Real.sin_pos_of_pos_of_lt_pi (sub_pos.mpr (hmono s hs)) (hlt s hs)
    rw [Real.sin_sub] at hst
    rw [hp s, hp (s + 1)]
    simp only [cross, Complex.sub_re, Complex.sub_im, Complex.add_re, Complex.add_im,
      Complex.mul_re, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im]
    have := mul_pos (mul_pos (hρ s) (hρ (s + 1))) hst
    nlinarith [this]
  have hev : ∀ᶠ z in nhds v, ∀ s ∈ Finset.range N, 0 < cross (p (s + 1) - p s) (z - p s) := by
    rw [Filter.eventually_all_finset]
    intro s hs
    have hc : Continuous fun z : ℂ => cross (p (s + 1) - p s) (z - p s) := by
      unfold cross; fun_prop
    exact hc.continuousAt.eventually (lt_mem_nhds (hfar s (Finset.mem_range.mp hs)))
  obtain ⟨r, hr, hball⟩ := Metric.eventually_nhds_iff_ball.mp hev
  refine ⟨r, hr, fun z hz => ?_⟩
  have hfarz : ∀ s < N, 0 < cross (p (s + 1) - p s) (z - p s) :=
    fun s hs => hball z hz s (Finset.mem_range.mpr hs)
  -- The argument of `z − v`, reduced into `[φ₀, φ₀ + 2π)`.
  set w := z - v with hw
  have hpos2 : (0 : ℝ) < 2 * π := by positivity
  set ψ := toIcoMod hpos2 (φ 0) (Complex.arg w) with hψ
  have hψmem := toIcoMod_mem_Ico hpos2 (φ 0) (Complex.arg w)
  rw [← hψ] at hψmem
  have hψsin : ∀ a, Real.sin (Complex.arg w - a) = Real.sin (ψ - a) := by
    intro a
    have h := self_sub_toIcoMod hpos2 (φ 0) (Complex.arg w)
    rw [← hψ, zsmul_eq_mul] at h
    rw [show ψ - a = (Complex.arg w - a) - (toIcoDiv hpos2 (φ 0) (Complex.arg w) : ℝ) * (2 * π)
      by linarith, Real.sin_sub_int_mul_two_pi]
  -- For `w ≠ 0`, each side function is `‖w‖ ρ sin(ψ − φ_s)`.
  have hcrw : w ≠ 0 → ∀ s, cross (p s - v) w = ρ s * ‖w‖ * Real.sin (ψ - φ s) := by
    intro hw0 s
    rw [hcr, ← hψsin, Real.sin_sub, Complex.sin_arg, Complex.cos_arg hw0]
    have hn : ‖w‖ ≠ 0 := norm_ne_zero_iff.mpr hw0
    field_simp
  -- Membership in a triangle, for `w ≠ 0`, is a pair of sine signs.
  have hmem : w ≠ 0 → ∀ s < N, (z ∈ tri v (p s) (p (s + 1)) ↔
      0 ≤ Real.sin (ψ - φ s) ∧ Real.sin (ψ - φ (s + 1)) ≤ 0) := by
    intro hw0 s hs
    have hk : 0 < ‖w‖ := norm_pos_iff.mpr hw0
    have e1 := hcrw hw0 s
    have e2 := hcrw hw0 (s + 1)
    have e3 := hside3 (s + 1) z
    rw [← hw] at e3
    simp only [tri, Set.mem_setOf_eq]
    rw [e1, e3, e2]
    constructor
    · rintro ⟨h1, -, h3⟩
      exact ⟨nonneg_of_mul_nonneg_right (by linarith) (mul_pos (hρ s) hk),
        by nlinarith [mul_pos (hρ (s + 1)) hk]⟩
    · rintro ⟨h1, h3⟩
      exact ⟨mul_nonneg (mul_pos (hρ s) hk).le h1, (hfarz s hs).le,
        by nlinarith [mul_pos (hρ (s + 1)) hk]⟩
  -- A closed sector condition places `ψ` in `[φ_s, φ_{s+1}]`, or at the closing ray.
  have hloc : ∀ s < N, 0 ≤ Real.sin (ψ - φ s) → Real.sin (ψ - φ (s + 1)) ≤ 0 →
      (φ s ≤ ψ ∧ ψ ≤ φ (s + 1)) ∨ (s + 1 = N ∧ ψ = φ 0) := by
    intro s hs h1 h2
    rcases le_or_gt ψ (φ (s + 1)) with hu | hu
    · rcases le_or_gt (φ s) ψ with hl | hl
      · exact Or.inl ⟨hl, hu⟩
      · -- `ψ < φ_s`: then `ψ − φ_s ∈ (−2π, −π]` and `ψ − φ_{s+1} = −2π`.
        have hφs : φ s - φ 0 < 2 * π := by
          have := hsm s N hs le_rfl; linarith
        have he1 : ψ - φ s ≤ -π := by
          by_contra hcon
          push_neg at hcon
          have := Real.sin_neg_of_neg_of_neg_pi_lt (by linarith) hcon
          linarith
        have hf : -(2 * π) ≤ ψ - φ (s + 1) := by
          have := hmle (s + 1) N (by omega) le_rfl; linarith [hψmem.1]
        rcases hf.lt_or_eq with hf | hf
        · exfalso
          have hneg : ψ - φ (s + 1) + 2 * π < π := by
            have := hmono s hs; linarith
          have := Real.sin_pos_of_pos_of_lt_pi (by linarith) hneg
          rw [show ψ - φ (s + 1) + 2 * π = (ψ - φ (s + 1)) - ((-1 : ℤ) : ℝ) * (2 * π) by
            push_cast; ring, Real.sin_sub_int_mul_two_pi] at this
          linarith
        · right
          have hφ : φ (s + 1) = φ N := by
            have := hmle (s + 1) N (by omega) le_rfl; linarith [hψmem.1, hsum]
          have := hinj (s + 1) N (by omega) le_rfl hφ
          refine ⟨this, ?_⟩
          have : φ (s + 1) = φ 0 + 2 * π := by rw [hφ, hsum]
          linarith [hψmem.1]
    · -- `ψ > φ_{s+1}`: then `sin(ψ − φ_s) < 0`.
      exfalso
      have hd2 : ψ - φ (s + 1) < π ∨ π ≤ ψ - φ (s + 1) := lt_or_ge _ _
      rcases hd2 with hd2 | hd2
      · have := Real.sin_pos_of_pos_of_lt_pi (by linarith) hd2
        linarith
      · have hupper : ψ - φ s < 2 * π := by
          have := hmle 0 s (by omega) (by omega); linarith [hψmem.2]
        have hlower : π < ψ - φ s := by have := hmono s hs; linarith
        have := Real.sin_neg_of_neg_of_neg_pi_lt (show ψ - φ s - 2 * π < 0 by linarith)
          (by linarith)
        rw [show ψ - φ s - 2 * π = (ψ - φ s) - ((1 : ℤ) : ℝ) * (2 * π) by push_cast; ring,
          Real.sin_sub_int_mul_two_pi] at this
        linarith
  refine ⟨?_, hfarz, ?_⟩
  · -- Covering.
    rcases eq_or_ne w 0 with hw0 | hw0
    · have hzv : z = v := by rw [hw] at hw0; exact sub_eq_zero.mp hw0
      refine ⟨0, hN, ?_⟩
      have h0 := hfarz 0 hN
      simp only [tri, Set.mem_setOf_eq, hzv, sub_self]
      refine ⟨le_of_eq (by unfold cross; simp), ?_, le_of_eq (by unfold cross; ring)⟩
      rw [hzv] at h0; exact h0.le
    · -- The largest `s` with `φ_s ≤ ψ`.
      have hfind : ∀ m ≤ N, ψ < φ m → ∃ s < m, φ s ≤ ψ ∧ ψ < φ (s + 1) := by
        intro m
        induction m with
        | zero => intro _ h; exact absurd hψmem.1 (not_le.mpr h)
        | succ m ih =>
          intro hm h
          rcases lt_or_ge ψ (φ m) with h' | h'
          · obtain ⟨s, hs, hs'⟩ := ih (by omega) h'
            exact ⟨s, by omega, hs'⟩
          · exact ⟨m, by omega, h', h⟩
      obtain ⟨s, hs, hl, hu⟩ := hfind N le_rfl (by rw [hsum]; exact hψmem.2)
      refine ⟨s, hs, (hmem hw0 s hs).2 ⟨Real.sin_nonneg_of_nonneg_of_le_pi (by linarith)
        (by have := hlt s hs; linarith), ?_⟩⟩
      exact (Real.sin_neg_of_neg_of_neg_pi_lt (by linarith)
        (by have := hlt s hs; linarith)).le
  · -- Overlaps.
    intro s hs s' hs' hss' h1 h2
    rcases eq_or_ne w 0 with hw0 | hw0
    · left; rw [hw] at hw0; exact sub_eq_zero.mp hw0
    right
    obtain ⟨a1, b1⟩ := (hmem hw0 s hs).1 h1
    obtain ⟨a2, b2⟩ := (hmem hw0 s' hs').1 h2
    rcases hloc s hs a1 b1 with ⟨l1, u1⟩ | ⟨e1, -⟩
    · rcases hloc s' hs' a2 b2 with ⟨l2, u2⟩ | ⟨e2, e2'⟩
      · left
        have hle : φ (s + 1) ≤ φ s' := hmle (s + 1) s' (by omega) (by omega)
        have hψs' : ψ = φ s' := le_antisymm (u1.trans hle) l2
        have hψs1 : ψ = φ (s + 1) := le_antisymm u1 (hle.trans hψs'.ge)
        refine ⟨hinj s' (s + 1) (by omega) (by omega) (hψs'.symm.trans hψs1), ?_⟩
        rw [hcrw hw0, hψs', sub_self, Real.sin_zero, mul_zero]
      · right
        have hs0 : s = 0 := by
          by_contra hne
          have := hsm 0 s (Nat.pos_of_ne_zero hne) (by omega)
          linarith
        refine ⟨hs0, by omega, ?_⟩
        rw [hcrw hw0, e2', sub_self, Real.sin_zero, mul_zero]
    · omega

end QOU.Archimedean.IdealPoincareGlobalStep
