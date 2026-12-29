/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.OS.HadjiMortonIndependent
import Mathlib.RingTheory.Localization.Basic

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Hadji–Morton, Theorem 3.4, over the coefficient ring of the paper

The coefficient ring of Hadji and Morton is `ℤ[s^{±1}, v^{±1}]` with the elements `s ^ r - s ^ (-r)` inverted
for `r > 0`. Here `R` is this ring over any domain `k` of characteristic zero, that is, a localization of
`k[s][v]` at the monoid `den k`. The row idempotents exist over it, and the elements `Q_{λ,μ}` are linearly
independent (`hadji_morton_independent`).

-- Ref: [arxiv-math-0408078v2] Hadji, Morton, A basis for the full Homfly skein of the annulus,
Theorem 3.4
-/

namespace QOU.OrientedSkein.OS

open Polynomial QOU.SchurWeyl QOU.OrientedSkein.Morton QOU.OrientedSkein.AnnulusRow
  _root_.MathlibExt.MurphySeries

/-- A polynomial in two variables is not zero at `(s, s ^ M)` if `M` is greater than all degrees in `s`. -/
theorem eval_pow_ne_zero {k : Type*} [CommRing k] {M : ℕ} : ∀ (n : ℕ) (p : k[X][X]), p.natDegree ≤ n → p ≠ 0 →
    (∀ j, (p.coeff j).natDegree < M) → p.eval (X ^ M) ≠ 0 := by
  intro n
  induction n with
  | zero =>
    intro p hp h0 _
    rw [eq_C_of_natDegree_le_zero hp] at h0 ⊢
    rw [eval_C]; exact fun h => h0 (by rw [h, C_0])
  | succ n ih =>
    intro p hp h0 hM
    have e := divX_mul_X_add p
    by_cases hc : p.coeff 0 = 0
    · rw [hc, C_0, add_zero] at e
      have h1 : p.divX ≠ 0 := fun h => h0 (by rw [← e, h, zero_mul])
      have h2 := ih p.divX (by rw [natDegree_divX_eq_natDegree_tsub_one]; omega) h1
        (fun j => by rw [coeff_divX]; exact hM _)
      rw [← e, eval_mul, eval_X]
      exact fun h => h2 (((monic_X_pow M).mul_left_eq_zero_iff).1 h)
    · intro h
      rw [← e, eval_add, eval_mul, eval_X, eval_C] at h
      have h3 : (X : k[X]) ^ M ∣ p.coeff 0 := ⟨-(p.divX.eval (X ^ M)), by linear_combination h⟩
      refine hc (Polynomial.ext fun d => ?_)
      rcases lt_or_ge d M with hd | hd
      · rw [X_pow_dvd_iff.1 h3 d hd, coeff_zero]
      · rw [coeff_eq_zero_of_natDegree_lt ((hM 0).trans_le hd), coeff_zero]

universe r u

variable (k : Type u) [CommRing k]

/-- the denominators: products of `s`, `v` and `s ^ (2 r) - 1` for `r > 0` -/
noncomputable def den : Submonoid k[X][X] :=
  Submonoid.closure ({C X, X} ∪ Set.range fun r : ℕ => C (X ^ (2 * (r + 1)) - 1))

/-- the evaluation `s ↦ s`, `v ↦ s ^ (2 m)` in Laurent series -/
noncomputable def ev2 (m : ℕ) : k[X][X] →+* Laurent k :=
  (ps k).comp ((coeToPowerSeries.ringHom).comp (evalRingHom (X ^ (2 * m))))

variable {k}

theorem ev2_C (m : ℕ) (p : k[X]) : ev2 k m (C p) = ps k (p : PowerSeries k) := by simp [ev2]

theorem ev2_s (m : ℕ) : ev2 k m (C X) = svar k := by rw [ev2_C, coe_X, ps_X]

theorem ev2_v (m : ℕ) : ev2 k m X = (svar k : Laurent k) ^ (2 * m) := by simp [ev2, ps_X]

theorem ev2_unit (m : ℕ) (y : den k) : IsUnit (ev2 k m y) := by
  obtain ⟨y, hy⟩ := y
  change IsUnit (ev2 k m y)
  induction hy using Submonoid.closure_induction with
  | mem y hy =>
    rcases hy with (rfl | rfl) | ⟨r, rfl⟩
    · rw [ev2_s]; exact Units.isUnit _
    · rw [ev2_v]; exact (Units.isUnit _).pow _
    · beta_reduce
      rw [ev2_C]
      refine IsUnit.map _ (PowerSeries.isUnit_iff_constantCoeff.2 ?_)
      simp
  | one => rw [map_one]; exact isUnit_one
  | mul a b _ _ ha hb => rw [map_mul]; exact ha.mul hb

theorem ev2_ne_zero (p : k[X][X]) (hp : p ≠ 0) (M₀ : ℕ) : ∃ m ≥ M₀, ev2 k m p ≠ 0 := by
  let B := ∑ j ∈ p.support, (p.coeff j).natDegree
  refine ⟨M₀ + B + 1, by omega, fun h => ?_⟩
  have h1 : ((p.eval (X ^ (2 * (M₀ + B + 1))) : k[X]) : PowerSeries k) = 0 :=
    ps_injective (h.trans (map_zero _).symm)
  refine eval_pow_ne_zero _ p le_rfl hp (fun j => ?_) (coe_eq_zero_iff.1 h1)
  by_cases hj : p.coeff j = 0
  · rw [hj, natDegree_zero]; omega
  · have := Finset.single_le_sum (f := fun j => (p.coeff j).natDegree) (fun _ _ => Nat.zero_le _)
      (mem_support_iff.2 hj)
    beta_reduce at this
    omega

variable {R : Type r} [CommRing R] [Algebra k[X][X] R] [IsLocalization (den k) R]

/-- the model for `v = s ^ (2 m)` -/
noncomputable def psi (m : ℕ) : R →+* Laurent k := IsLocalization.lift (M := den k) (ev2_unit m)

theorem psi_ne_zero (r : R) (hr : r ≠ 0) (M₀ : ℕ) : ∃ m ≥ M₀, psi (k := k) m r ≠ 0 := by
  obtain ⟨⟨p, y⟩, rfl⟩ := IsLocalization.mk'_surjective (den k) r
  change IsLocalization.mk' R p y ≠ 0 at hr
  have hp : p ≠ 0 := by rintro rfl; exact hr (IsLocalization.mk'_zero y)
  obtain ⟨m, hm, h⟩ := ev2_ne_zero p hp M₀
  refine ⟨m, hm, fun h1 => h ?_⟩
  rw [psi, IsLocalization.lift_mk'_spec, mul_zero] at h1
  exact h1

variable {s v : Rˣ}

theorem psi_model (hs : (s : R) = algebraMap k[X][X] R (C X)) (hv : (v : R) = algebraMap k[X][X] R X) (m : ℕ) : Model s v m (psi (k := k) (R := R) m) where
  hs := by rw [hs, psi, IsLocalization.lift_eq, ev2_s]
  hv := by rw [hv, psi, IsLocalization.lift_eq, ev2_v]

include k in
/-- the quantum integers are units in the coefficient ring -/
theorem cc_unit (hs : (s : R) = algebraMap k[X][X] R (C X)) (n : ℕ) :
    IsUnit (cc ((s⁻¹ : Rˣ) : R) (n + 1)) := by
  have h1 : IsUnit ((s : R) ^ (2 * (n + 1)) - 1) := by
    have := IsLocalization.map_units R (⟨C (X ^ (2 * (n + 1)) - 1), Submonoid.subset_closure (.inr ⟨n, rfl⟩)⟩ : den k)
    rw [hs]
    simpa using this
  have h2 := cc_mul s.mul_inv (n + 1)
  have h3 : ((s : R) - ((s⁻¹ : Rˣ) : R)) * ((s⁻¹ : Rˣ) : R) * cc ((s⁻¹ : Rˣ) : R) (n + 1) =
      ((s : R) ^ (2 * (n + 1)) - 1) * ((s⁻¹ ^ (2 * (n + 1)) : Rˣ) : R) := by
    rw [h2, sub_mul, one_mul, Units.val_pow_eq_pow_val, ← mul_pow, s.mul_inv, one_pow]
  exact isUnit_of_mul_isUnit_right (h3 ▸ h1.mul (Units.isUnit _))

variable (k) in
/-- **Hadji–Morton, Theorem 3.4, over the coefficient ring of the paper.** Let `k` be a domain of
characteristic zero (`ℤ` in the paper) and let `R` be `k[s^{±1}, v^{±1}]` with `s ^ r - s ^ (-r)` inverted for all
`r > 0`. For partitions `λ`, `μ` the element `Q_{λ,μ}` of the Homfly skein of the annulus is an eigenvector of the
two meridian maps with eigenvalues `s_{λ,μ}` and `s_{μ,λ}`, and all these elements are linearly independent. In
particular none of them is zero. -/
theorem hadji_morton_independent [CharZero k] [IsDomain k] {δ : R}
    (hs : (s : R) = algebraMap k[X][X] R (C X)) (hv : (v : R) = algebraMap k[X][X] R X)
    (hδ : ((s : R) - ((s⁻¹ : Rˣ) : R)) * δ = ((v⁻¹ : Rˣ) : R) - v) :
    ∃ H, RowIdempotents R (s : R) ((s⁻¹ : Rˣ) : R) s.mul_inv H ∧
      (∀ lam mu, merF hδ (Q hδ H lam mu) =
        _root_.MathlibExt.MeridianDeterminant.contentValue s v δ lam mu • Q hδ H lam mu) ∧
      (∀ lam mu, merE hδ (Q hδ H lam mu) =
        _root_.MathlibExt.MeridianDeterminant.contentValue s v δ mu lam • Q hδ H lam mu) ∧
      LinearIndependent R fun p : YoungDiagram × YoungDiagram => Q hδ H p.1 p.2 := by
  obtain ⟨H, hH⟩ := RowIdempotents.exists s.mul_inv (cc_unit (k := k) hs)
  refine ⟨H, hH, merF_Q hδ hH, merE_Q hδ hH, Q_linearIndependent hδ k hH fun r hr M₀ => ?_⟩
  obtain ⟨m, hm, h⟩ := psi_ne_zero (k := k) r hr M₀
  exact ⟨m, hm, psi (k := k) m, psi_model hs hv m, h⟩

end QOU.OrientedSkein.OS
