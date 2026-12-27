/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LineIdentity.LatIsolated

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `nonRes`

A function that is differentiable off finitely many lattices and vanishes far up in the plane is zero; the constants of the solutions are analytic in the parameters.

Archimedean step: T3 `nonRes`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst Aconst fSol gSol InLattice Resonant phi Mexp)

open QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection (NonResonant row_eq)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

open MathlibExt.QPochhammerTheta (jacobiTheta qPochInf)

variable {n : ℕ} {τ : ℂ}

variable (h : 0 < τ.im)

include h

theorem nonRes {p : Param n} (hr : -τ ∉ Resonant p) (j : Fin (n + 1)) : NonResonant (-p) τ j := by
  simp only [Resonant, mem_setOf_eq, not_or, not_exists, not_and] at hr
  obtain ⟨r1, r2, r3, r4, r5⟩ := hr
  have lz : ∀ {x : ℂ}, e x = 1 → ∃ m : ℤ, x = m := e_eq_one
  have hz : ∀ k : ℤ, e τ ^ k = e (k * τ) := fun k => by
    cases k with
    | ofNat k => rw [Int.ofNat_eq_natCast, zpow_natCast, ← e_nat_mul]; push_cast; rfl
    | negSucc k => rw [zpow_negSucc, ← e_nat_mul, ← e_neg]; congr 1; push_cast; ring
  have b2 : ∀ i : Fin (n + 1), ∃ y : ℂ, b τ (-p) i = e y ∧ ((i = 0 ∧ y = τ) ∨ ∃ k, i = k.succ ∧ y = -p.2 k) := fun i =>
    Fin.cases ⟨τ, rfl, Or.inl ⟨rfl, rfl⟩⟩ (fun k => ⟨-p.2 k, rfl, Or.inr ⟨k, rfl, rfl⟩⟩) i
  refine ⟨fun i k r m hi => ?_, fun i s hi => ?_, fun i m hi => ?_, fun i => ?_, fun i => ?_, fun hj => ?_⟩
  · have h1 : e (-p.1 i + p.1 k + ((r : ℤ) - m : ℤ) * τ) = 1 := by
      rw [e_add, e_add, ← hz, zpow_sub₀ (e_ne_zero _), zpow_natCast, zpow_natCast]
      have h2 : e (-p.1 i) * e τ ^ r = e (-p.1 k) * e τ ^ m := hi
      have h3 := pow_ne_zero m (e_ne_zero τ)
      rw [mul_right_comm, ← mul_div_assoc, h2, e_neg]
      have := e_ne_zero (p.1 k); field_simp
    obtain ⟨u, hu⟩ := lz h1
    have hik : i = k := by
      by_contra hik
      exact r4 i k hik (lat_neg ⟨-u, r - m, by push_cast at hu ⊢; linear_combination -hu⟩)
    subst hik
    refine ⟨rfl, ?_⟩
    have h4 := congrArg Complex.im hu
    have h5 : ((r : ℝ) - m) * τ.im = 0 := by simpa using h4
    rcases mul_eq_zero.1 h5 with h6 | h6
    · exact_mod_cast sub_eq_zero.1 h6
    · exact absurd h6 h.ne'
  · obtain ⟨y, hy, hc⟩ := b2 j
    have h1 : e (-p.1 i + s * τ - y) = 1 := by
      rw [e_sub, e_add, ← hz, div_eq_one_iff_eq (e_ne_zero _), ← hy]; exact hi
    obtain ⟨u, hu⟩ := lz h1
    rcases hc with ⟨-, rfl⟩ | ⟨k, -, rfl⟩
    · exact r1 i (lat_neg ⟨-u, s - 1, by push_cast; linear_combination -hu⟩)
    · exact r3 i k (lat_neg ⟨-u, s, by push_cast; linear_combination -hu⟩)
  · obtain ⟨y, hy, hc⟩ := b2 j
    obtain ⟨x, hx, hd⟩ := b2 i
    rw [hx, hy, ← e_nat_mul, ← e_add, ← e_sub, ← e_add] at hi
    obtain ⟨u, hu⟩ := lz (sub_eq_zero.1 hi).symm
    have im0 : ∀ v : ℤ, ((v : ℂ) + 1) * τ = u → (v : ℝ) + 1 = 0 := fun v hv => by
      have h4 := congrArg Complex.im hv
      have h5 : ((v : ℝ) + 1) * τ.im = 0 := by simpa using h4
      exact (mul_eq_zero.1 h5).resolve_right h.ne'
    have m0 : ((m : ℤ) : ℝ) + 1 ≠ 0 := by have : (0 : ℝ) ≤ m := m.cast_nonneg; push_cast; linarith
    rcases hc with ⟨h1, rfl⟩ | ⟨k, h1, rfl⟩ <;> rcases hd with ⟨h2, rfl⟩ | ⟨l, h2, rfl⟩
    · exact m0 (im0 m (by push_cast; linear_combination hu))
    · exact r2 l (lat_neg ⟨-u, m, by push_cast; linear_combination -hu⟩)
    · exact r2 k (lat_neg ⟨u, -(m + 2), by push_cast; linear_combination hu⟩)
    · by_cases hkl : k = l
      · subst hkl; exact m0 (im0 m (by push_cast; linear_combination hu))
      · exact r5 k l hkl (lat_neg ⟨u, -(m + 1), by push_cast; linear_combination hu⟩)
  · exact th_ne h fun ⟨m, k, hk⟩ => r1 i (lat_neg ⟨-m, -k, by push_cast; simp only [Prod.fst_neg, Pi.neg_apply] at hk; linear_combination -hk⟩)
  · refine Fin.cases (pQ_ne h) (fun i => ?_) i
    have := pochInv_ne h fun hk => r2 i (lat_neg hk)
    unfold pochInv at this; rw [← e_neg] at this; exact this
  · obtain ⟨k, rfl⟩ := Fin.exists_succ_eq.2 hj
    exact th_ne h fun ⟨m, i, hk⟩ => r2 k (lat_neg ⟨-m, -i, by push_cast; simp only [Prod.snd_neg, Pi.neg_apply] at hk; linear_combination -hk⟩)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
