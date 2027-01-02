import Mathlib.Tactic

/-!
# The per-state normalisation of a sector mass is forced: uniqueness of the tracial state

Named choice N33 (the β-decay functional is the per-state sector mass of `udd` minus that of
`uud`, each normalised by its own number of states), milestone `qou-nt00`.
Audit: `docs/audits/2026-12-07-n-table-colour-flavour.md`.

`def:sector-labelled-mass` defines the per-state sector mass
`m̂_s(β) = F · Tr_s(K^{⊗3} β) / dim W_s` (owner ruling 2026-12-05: "a particle's mass is an
expectation in its own states"). On a sector `K^{⊗3}` is a scalar `k_s`, so
`m̂_s(β) = F · τ_s(k_s β)` with `τ_s = Tr_s / dim W_s`.

This file proves, completely basis-free (Stage `T2`, zero `Matrix` and zero `LinearMap`) over any
commutative ring `R`, any `R`-algebra `A` equipped with a finite system of units `e : n → n → A`
(`e i j * e k l = δ_{jk} e i l`, `∑ i, e i i = 1`), and any additive `R`-homogeneous tracial
functional `τ : A → R`:

* `diag_const` / `offdiag_zero`: `τ (e i i) = τ (e j j)` and `τ (e i j) = 0` for `i ≠ j`;
* `eq_smul_trace`: on any element `x = ∑ i j, c i j • e i j`, `τ x = τ (e i₀ i₀) * ∑ i, c i i`;
* `tracial_state_eq`: if moreover `τ 1 = 1` and `card n` is a unit `u : Rˣ`, then
  `τ x = u⁻¹ * ∑ i, c i i`;
* `perState_difference`: hence for two sectors of the same size `d` (`d` a unit), the difference of
  the tracial states evaluated on the pivotally weighted words is
  `d⁻¹ (k_n tr β_n - k_p tr β_p)`: the N33 functional with `d = 3`.

So once "the mass of a particle whose states are a sector is a tracial state of that sector"
is granted, the per-state normalisation `1 / dim W_s` is not a further choice. What remains of N33
is that principle (a state, normalised at the identity), the pivotal weight inside the trace (the
convention-D weight of the mass), and the sign (2026-12-05 label ruling).
No numerical value of `q` enters. Ref: the uniqueness of the trace on a split central simple algebra
(e.g. Lam, *A First Course in Noncommutative Rings*, or any text on central simple algebras).
-/

set_option autoImplicit false

namespace QOU.StandardModel.SectorTracialStateUniqueness

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
  {n : Type*} [Fintype n] [DecidableEq n]

/-- A finite system of abstract units `e : n → n → A` generating a split simple `R`-algebra
(`e i j * e k l = δ_{jk} e i l` and `∑ i, e i i = 1`), without coordinate arrays. -/
structure SplitSimpleUnits (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    (n : Type*) [Fintype n] [DecidableEq n] where
  /-- Generators `e_{ij} ∈ A`. -/
  e : n → n → A
  /-- Multiplication rule `e_{ij} e_{kl} = δ_{jk} e_{il}`. -/
  mul_rule : ∀ i j k l, e i j * e k l = if j = k then e i l else 0
  /-- Partition of unity `∑_i e_{ii} = 1`. -/
  sum_diag : ∑ i : n, e i i = 1

/-- Tracial additive functionals take the same value on every diagonal idempotent `e i i`. -/
theorem diag_const (U : SplitSimpleUnits R A n) (τ : A → R)
    (hτ : ∀ x y, τ (x * y) = τ (y * x)) (i j : n) :
    τ (U.e i i) = τ (U.e j j) := by
  have h1 : U.e i j * U.e j i = U.e i i := by simp [U.mul_rule]
  have h2 : U.e j i * U.e i j = U.e j j := by simp [U.mul_rule]
  rw [← h1, hτ, h2]

/-- Tracial additive functionals vanish on off-diagonal units `e i j` (`i ≠ j`). -/
theorem offdiag_zero (U : SplitSimpleUnits R A n) (τ : A → R)
    (hτ_zero : τ 0 = 0) (hτ : ∀ x y, τ (x * y) = τ (y * x)) (i j : n) (hij : i ≠ j) :
    τ (U.e i j) = 0 := by
  have h1 : U.e i j * U.e j j = U.e i j := by simp [U.mul_rule]
  have h2 : U.e j j * U.e i j = 0 := by simp [U.mul_rule, Ne.symm hij]
  rw [← h1, hτ, h2, hτ_zero]

/-- **A tracial functional is a multiple of the canonical diagonal sum.** -/
theorem eq_smul_trace (U : SplitSimpleUnits R A n) (τ : A → R)
    (hτ_add : ∀ x y, τ (x + y) = τ x + τ y) (hτ_zero : τ 0 = 0)
    (hτ_smul : ∀ (r : R) (x : A), τ (r • x) = r * τ x)
    (hτ : ∀ x y, τ (x * y) = τ (y * x)) (i₀ : n) (c : n → n → R) :
    τ (∑ i : n, ∑ j : n, c i j • U.e i j) = τ (U.e i₀ i₀) * ∑ i : n, c i i := by
  have hsum : ∀ (s : Finset n) (f : n → A), τ (∑ k ∈ s, f k) = ∑ k ∈ s, τ (f k) := by
    intro s f
    induction s using Finset.induction_on with
    | empty => simp [hτ_zero]
    | insert a s ha ih => rw [Finset.sum_insert ha, Finset.sum_insert ha, hτ_add, ih]
  rw [hsum]
  have hinner : ∀ i : n, τ (∑ j : n, c i j • U.e i j) = c i i * τ (U.e i₀ i₀) := by
    intro i
    rw [hsum]
    have hterm : ∀ j : n, τ (c i j • U.e i j) = if i = j then c i i * τ (U.e i₀ i₀) else 0 := by
      intro j
      rw [hτ_smul]
      split_ifs with h
      · subst h; rw [diag_const U τ hτ i i₀]
      · rw [offdiag_zero U τ hτ_zero hτ i j h, mul_zero]
    simp_rw [hterm]
    simp
  simp_rw [hinner]
  rw [← Finset.sum_mul, mul_comm]

/-- **Uniqueness of the tracial state.** If `τ 1 = 1` and `card n` is a unit `u : Rˣ`, then
`τ (∑ i j, c i j • e i j) = u⁻¹ * ∑ i, c i i`. -/
theorem tracial_state_eq (U : SplitSimpleUnits R A n) (τ : A → R)
    (hτ_add : ∀ x y, τ (x + y) = τ x + τ y) (hτ_zero : τ 0 = 0)
    (hτ_smul : ∀ (r : R) (x : A), τ (r • x) = r * τ x)
    (hτ : ∀ x y, τ (x * y) = τ (y * x))
    (h1 : τ 1 = 1) (u : Rˣ) (hu : (u : R) = (Fintype.card n : R)) [Nonempty n]
    (c : n → n → R) :
    τ (∑ i : n, ∑ j : n, c i j • U.e i j) = ((u⁻¹ : Rˣ) : R) * ∑ i : n, c i i := by
  obtain ⟨i₀⟩ := (inferInstance : Nonempty n)
  have hone : (1 : A) = ∑ i : n, ∑ j : n, (if i = j then (1 : R) else 0) • U.e i j := by
    rw [← U.sum_diag]
    refine Finset.sum_congr rfl fun i _ => ?_
    simp
  have hc := eq_smul_trace U τ hτ_add hτ_zero hτ_smul hτ i₀ (fun i j => if i = j then (1 : R) else 0)
  rw [← hone, h1] at hc
  simp only [ite_true, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one] at hc
  rw [← hu] at hc
  have hcu : τ (U.e i₀ i₀) = ((u⁻¹ : Rˣ) : R) := by
    calc τ (U.e i₀ i₀) = τ (U.e i₀ i₀) * ((u : R) * ((u⁻¹ : Rˣ) : R)) := by
          rw [Units.mul_inv, mul_one]
      _ = (τ (U.e i₀ i₀) * (u : R)) * ((u⁻¹ : Rˣ) : R) := by ring
      _ = ((u⁻¹ : Rˣ) : R) := by rw [← hc, one_mul]
  rw [eq_smul_trace U τ hτ_add hτ_zero hτ_smul hτ i₀ c, hcu]

/-- **The N33 functional.** For two sectors of the same size `card n` (a unit `u`), with tracial
states `τn`, `τp` and pivotal scalars `kn`, `kp`, the difference of per-state masses is
`u⁻¹ (kn tr βn - kp tr βp)`. At `card n = 3` this is the register's `([2]³/3)` times the share
difference. -/
theorem perState_difference [Nonempty n] (U : SplitSimpleUnits R A n) (τn τp : A → R)
    (hn_add : ∀ x y, τn (x + y) = τn x + τn y) (hn_zero : τn 0 = 0)
    (hn_smul : ∀ (r : R) (x : A), τn (r • x) = r * τn x)
    (hp_add : ∀ x y, τp (x + y) = τp x + τp y) (hp_zero : τp 0 = 0)
    (hp_smul : ∀ (r : R) (x : A), τp (r • x) = r * τp x)
    (hn : ∀ x y, τn (x * y) = τn (y * x)) (hp : ∀ x y, τp (x * y) = τp (y * x))
    (hn1 : τn 1 = 1) (hp1 : τp 1 = 1) (u : Rˣ) (hu : (u : R) = (Fintype.card n : R))
    (F kn kp : R) (cn cp : n → n → R) :
    F * τn (kn • ∑ i : n, ∑ j : n, cn i j • U.e i j) -
        F * τp (kp • ∑ i : n, ∑ j : n, cp i j • U.e i j) =
      F * ((u⁻¹ : Rˣ) : R) * (kn * (∑ i : n, cn i i) - kp * (∑ i : n, cp i i)) := by
  rw [hn_smul, hp_smul,
    tracial_state_eq U τn hn_add hn_zero hn_smul hn hn1 u hu cn,
    tracial_state_eq U τp hp_add hp_zero hp_smul hp hp1 u hu cp]
  ring

end QOU.StandardModel.SectorTracialStateUniqueness
