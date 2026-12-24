/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.PeriodLattice

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: moves of the parameters

The opposite parameters `-p`: the values `a_i = e(α_i)` and `b_i = e(β_i)` are inverted and the resonances are
kept, with `-τ` in place of `τ`. Translates of the lattice and the action of `γ` on them. `slide`: the
parameters with `α₀` replaced by `α₀ - s`, over any commutative ring.

-- Ref: [garoufalidis-wheeler-modular] §1.4, §3.2.
-/

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e
open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_int jfac actT)
open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b InLattice Resonant)
open scoped MatrixGroups

variable {n : ℕ}

theorem e_neg_inv (x : ℂ) : e (-x) = (e x)⁻¹ :=
  eq_inv_of_mul_eq_one_left (by rw [← e_add, neg_add_cancel]; simpa using e_int 0)

theorem a_neg (p : Param n) (i : Fin (n + 1)) : a (-p) i = (a p i)⁻¹ := e_neg_inv _

theorem b_neg (σ : ℂ) (p : Param n) (i : Fin (n + 1)) : b σ (-p) i = (b (-σ) p i)⁻¹ := by
  refine Fin.cases ?_ (fun i => ?_) i
  · simp only [b, Fin.cons_zero]; rw [e_neg_inv, inv_inv]
  · simp only [b, Fin.cons_succ, Prod.snd_neg, Pi.neg_apply]; rw [e_neg_inv]

/-- the lattice of `-τ` is the lattice of `τ` -/
theorem lat_neg {x σ : ℂ} (hx : InLattice x σ) : InLattice x (-σ) := by
  obtain ⟨m, k, hk⟩ := hx; exact ⟨m, -k, by rw [hk]; push_cast; ring⟩

theorem s_img (p : Param n) (z τ : ℂ) : z / τ + formShift (τ⁻¹ • p) = (z + formShift p) / τ := by rw [formShift_smul, ← div_eq_inv_mul, add_div]

section Lattice

variable {τ : ℂ}

theorem not_lat_neg {x : ℂ} (hx : ¬ InLattice x τ) : ¬ InLattice (-x) τ := fun ⟨m, k, hk⟩ => hx ⟨-m, -k, by push_cast; linear_combination -hk⟩

theorem lat_translate {x y : ℂ} (hx : ¬ InLattice x τ) (m k : ℤ) (hy : y = x + m + k * τ) : ¬ InLattice y τ := fun ⟨m', k', hk⟩ =>
  hx ⟨m' - m, k' - k, by push_cast; linear_combination hk - hy⟩

theorem res_neg {p : Param n} (hr : τ ∉ Resonant p) : -τ ∉ Resonant (-p) := by
  have k : ∀ {x y : ℂ}, InLattice y (-τ) → y = -x → InLattice x τ := fun ⟨m, k, hk⟩ hy => ⟨-m, k, by push_cast; linear_combination -hk + hy⟩
  rintro (⟨i, hi⟩ | ⟨i, hi⟩ | ⟨i, j, hi⟩ | ⟨i, j, hij, hi⟩ | ⟨i, j, hij, hi⟩)
  · exact hr (Or.inl ⟨i, k hi rfl⟩)
  · exact hr (Or.inr (Or.inl ⟨i, k hi rfl⟩))
  · exact hr (Or.inr (Or.inr (Or.inl ⟨i, j, k hi (by simp only [Prod.fst_neg, Prod.snd_neg, Pi.neg_apply]; ring)⟩)))
  · exact hr (Or.inr (Or.inr (Or.inr (Or.inl ⟨i, j, hij, k hi (by simp only [Prod.fst_neg, Pi.neg_apply]; ring)⟩))))
  · exact hr (Or.inr (Or.inr (Or.inr (Or.inr ⟨i, j, hij, k hi (by simp only [Prod.snd_neg, Pi.neg_apply]; ring)⟩))))

theorem not_lat_act (γ : SL(2, ℤ)) {τ z x : ℂ} (hj : jfac γ τ ≠ 0) (h : ¬ InLattice (z + x) τ) : ¬ InLattice (z / jfac γ τ + (jfac γ τ)⁻¹ * x) (actT γ τ) := fun h1 =>
  h (lat_act γ hj (by rwa [← div_eq_inv_mul, ← add_div] at h1))

end Lattice

/-- the parameters with `α₀` replaced by `α₀ - s` -/
def slideParam {R : Type*} [CommRing R] (p : RingParam R n) (s : R) : RingParam R n := (Fin.cons (p.1 0 - s) fun i => p.1 i.succ, p.2)

theorem slideParam_zero {R : Type*} [CommRing R] (p : RingParam R n) : slideParam p 0 = p := by
  refine Prod.ext (funext fun i => ?_) rfl
  refine Fin.cases ?_ (fun i => ?_) i <;> simp [slideParam]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
