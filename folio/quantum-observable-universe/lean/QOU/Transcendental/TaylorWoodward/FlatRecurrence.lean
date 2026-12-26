/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatSigns
import QOU.Transcendental.TaylorWoodward.PhaseOfTetrahedron

set_option autoImplicit false

/-!
# The recurrence along an edge near a flat tetrahedron

The normalised `6j` symbols along an edge solve the perturbed recurrence with a turning point.
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt TurningPoint EdgeSpace

noncomputable section

variable {p q r σ : ℝ} {y y₀ : EdgeSpace}

/-- the values along the edge -/
def vals (p σ : ℝ) (m : ℕ) (h : ℝ) (x : ℕ) (M : ℕ × ℕ × ℕ × ℕ × ℕ) (n : ℕ) : ℝ :=
  (-1) ^ m * p ^ n * (√(gg (Lab.pos h (along σ x n, M))) * Lab.labValue h (along σ x n, M))

/-- the bounds of the recurrence -/
structure RecBounds (y₀ : EdgeSpace) (K δ ρ : ℝ) : Prop where
  K0 : 0 ≤ K
  δ0 : 0 < δ
  o : ∀ z ∈ Metric.ball y₀ (2 * ρ), ∀ h : ℝ, |h| < δ → |gg (shift z h) / √(gg (shift z (2 * h)) * gg z) - 1| ≤ K * h ^ 2
  m : ∀ z ∈ Metric.ball y₀ (2 * ρ), ∀ h : ℝ, |h| < δ → |2 * Real.sinh z.1 * angleTop h z / (Real.sinh (z.1 - h) * Real.sinh (z.1 + h)) / gg z - 2 * edgeCos z| ≤ K * h ^ 2

theorem vals_rec {C c ρ K δ : ℝ} (B : Bounds y₀ p σ C c ρ) (R : RecBounds y₀ K δ ρ) (hp : p = 1 ∨ p = -1) (hσ : σ = 1 ∨ σ = -1) {h : ℝ} (h0 : 0 < h) (hδ : h < δ)
    {x : ℕ} {M : ℕ × ℕ × ℕ × ℕ × ℕ} (A : Lab.Adm (x, M)) (hy : dist (Lab.pos h (x, M)) y₀ < ρ) {N : ℕ} (m : ℕ) (hN : (N + 1 : ℕ) * (2 * h) ≤ ρ) (hx : 2 * (N + 1) ≤ x) :
    TurningPoint.Rec (2 * h) K (c0 p σ (Lab.pos h (x, M))) (vals p σ m h x M) N := by
  intro n hn
  set y := Lab.pos h (x, M) with hyd
  have mem : ∀ s : ℝ, 0 ≤ s → s ≤ (N + 1 : ℕ) * (2 * h) → shift y (σ * s) ∈ Metric.ball y₀ (2 * ρ) := fun s s0 s1 =>
    shift_mem hσ hy (by rw [abs_of_nonneg s0]; exact s1.trans hN)
  have fd : ∀ s : ℝ, 0 ≤ s → s ≤ (N + 1 : ℕ) * (2 * h) → shift y (σ * s) ∈ faceDom := fun s s0 s1 => (B.smooth _ (mem s s0 s1)).1.dom
  have cN : ((n + 2 : ℕ) : ℝ) ≤ (N + 1 : ℕ) := Nat.cast_le.2 (by omega)
  push_cast at cN
  have bd : ∀ v : ℝ, 0 ≤ n + v → v ≤ 2 → 0 ≤ (n + v) * (2 * h) ∧ (n + v) * (2 * h) ≤ (N + 1 : ℕ) * (2 * h) := fun v v0 v2 => by
    refine ⟨by positivity, mul_le_mul_of_nonneg_right ?_ (by linarith)⟩
    push_cast; linarith
  have n0 : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  -- the centre
  set z := shift y (σ * ((n + 1) * (2 * h))) with hz
  have sh : ∀ v : ℝ, shift z (σ * (v * h)) = shift y (σ * ((n + (1 + v / 2)) * (2 * h))) := fun v => by
    rw [hz, shift_shift]; congr 1; ring
  have P : ∀ v : ℝ, |v| ≤ 2 → shift z (σ * (v * h)) ∈ faceDom := fun v hv => by
    have := abs_le.1 hv
    rw [sh]
    obtain ⟨b1, b2⟩ := bd (1 + v / 2) (by linarith) (by linarith)
    exact fd _ b1 b2
  have zz : z ∈ Metric.ball y₀ (2 * ρ) := by obtain ⟨b1, b2⟩ := bd 1 (by linarith) (by norm_num); exact mem _ b1 b2
  have pos_along : ∀ {k : ℕ}, 2 * k ≤ x → Lab.pos h (along σ x k, M) = shift (Lab.pos h (x, M)) (σ * (k * (2 * h))) := fun hk =>
    shift_along (by norm_num) hσ hk h _
  have p0 := pos_along (show 2 * n ≤ x by omega)
  have p1 := pos_along (show 2 * (n + 1) ≤ x by omega)
  have p2 := pos_along (show 2 * (n + 2) ≤ x by omega)
  rw [← hyd] at p0 p1 p2
  have q1 : Lab.pos h (along σ x (n + 1), M) = z := by rw [p1, hz]; push_cast; rfl
  have q2 : Lab.pos h (along σ x (n + 2), M) = shift z (σ * (2 * h)) := by rw [p2, sh]; push_cast; congr 2; ring
  have q0 : Lab.pos h (along σ x n, M) = shift z (σ * (-2 * h)) := by rw [p0, sh]; congr 2; ring
  -- the recurrence
  set V : ℕ → ℝ := fun k => √(gg (Lab.pos h (along σ x k, M))) * Lab.labValue h (along σ x k, M) with hV
  have main : |V (n + 2) + V n - 2 * edgeCos z * V (n + 1)| ≤ K * h ^ 2 * (|V (n + 2)| + |V n| + |V (n + 1)|) := by
    have hd : |h| < δ := by rwa [abs_of_pos h0]
    have hd' : |-h| < δ := by rwa [abs_neg]
    have o1 := R.o z zz h hd
    have o2 := R.o z zz (-h) hd'
    have o3 := R.m z zz h hd
    rw [neg_sq, mul_neg] at o2
    have u : ∀ v : ℝ, |v| ≤ 2 → shift z (v * h) ∈ faceDom := fun v hv => by
      rcases hσ with hs | hs
      · have := P v hv; rwa [hs, one_mul] at this
      · have := P (-v) (by rwa [abs_neg]); rwa [hs, neg_one_mul, neg_mul, neg_neg] at this
    have f1 := u 1 (by norm_num)
    have f2 := u (-1) (by norm_num)
    have f3 := u 2 (by norm_num)
    have f4 := u (-2) (by norm_num)
    rw [one_mul] at f1
    rw [neg_one_mul] at f2
    rw [neg_mul] at f4
    have fz := (B.smooth z zz).1.dom
    rcases hσ with hs | hs
    · have a1 : along σ x (n + 1) = along σ x n + 2 := by rw [along, along, if_pos hs, if_pos hs]; ring
      have a2 : along σ x (n + 2) = along σ x n + 4 := by rw [along, along, if_pos hs, if_pos hs]; ring
      replace q2 := q2.trans (show _ = shift z (2 * h) by rw [hs, one_mul])
      replace q0 := q0.trans (show _ = shift z (-(2 * h)) by rw [hs, one_mul, neg_mul])
      have rc := rec_domF h0 (adm_along (σ := σ) (show 2 * n ≤ x by omega) A) (by rw [q0]; exact f4) (by rw [← a2, q2]; exact f3)
      rw [← a1, ← a2, q1] at rc
      have := normalisedF fz f1 f2 f3 f4 rc o1 o2 o3
      simp only [hV]
      rw [q0, q1, q2]
      exact this
    · have hs' : σ ≠ 1 := by rw [hs]; norm_num
      have a1 : along σ x (n + 1) = along σ x (n + 2) + 2 := by rw [along, along, if_neg hs', if_neg hs']; omega
      have a2 : along σ x n = along σ x (n + 2) + 4 := by rw [along, along, if_neg hs', if_neg hs']; omega
      replace q2 := q2.trans (show _ = shift z (-(2 * h)) by rw [hs, neg_one_mul])
      replace q0 := q0.trans (show _ = shift z (2 * h) by rw [hs, neg_one_mul, neg_mul, neg_neg])
      have rc := rec_domF h0 (adm_along (σ := σ) (show 2 * (n + 2) ≤ x by omega) A) (by rw [q2]; exact f4) (by rw [← a2, q0]; exact f3)
      rw [← a1, ← a2, q1] at rc
      have := normalisedF fz f1 f2 f3 f4 rc o1 o2 o3
      simp only [hV]
      rw [q0, q1, q2, add_comm (√(gg (shift z (-(2 * h)))) * _), add_comm |√(gg (shift z (-(2 * h)))) * _|]
      exact this
  -- the signs
  have ps : ∀ k, |(-1 : ℝ) ^ m * p ^ k| = 1 := fun k => by rw [abs_mul, abs_pow, abs_pow, abs_neg, abs_one, one_pow, (abs_eq zero_le_one).2 hp, one_pow, one_mul]
  have p2' : p * p = 1 := by rcases hp with rfl | rfl <;> norm_num
  have va : ∀ k, |vals p σ m h x M k| = |V k| := fun k => by rw [vals, abs_mul, ps, one_mul]
  have ca : c0 p σ y ((n + 1 : ℕ) * (2 * h)) = p * edgeCos z := by rw [c0, co, hz]; push_cast; rfl
  rw [va, va, va, ca]
  have e : vals p σ m h x M (n + 2) + vals p σ m h x M n - 2 * (p * edgeCos z) * vals p σ m h x M (n + 1) =
      (-1) ^ m * p ^ n * (V (n + 2) + V n - 2 * edgeCos z * V (n + 1)) := by
    simp only [vals, hV]
    rw [pow_add p n 2, pow_succ p n]
    linear_combination ((-1) ^ m * p ^ n * (√(gg (Lab.pos h (along σ x (n + 2), M))) * Lab.labValue h (along σ x (n + 2), M)) -
      2 * edgeCos z * (-1) ^ m * p ^ n * (√(gg (Lab.pos h (along σ x (n + 1), M))) * Lab.labValue h (along σ x (n + 1), M))) * p2'
  rw [e, abs_mul, ps, one_mul]
  refine main.trans ?_
  have : 0 ≤ K * h ^ 2 * (|V (n + 2)| + |V n| + |V (n + 1)|) := by have := R.K0; positivity
  linarith

end

end QOU.TaylorWoodward
