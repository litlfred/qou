import Mathlib.Algebra.Group.TypeTags.Hom
import Mathlib.GroupTheory.PresentedGroup
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Abel
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

/-!
# The step scale of the bare beta shift: what additivity forces

Bean qou-78fk, `conj:beta-transfer-matrix-per-quark-scale`: the bare shift is
`Q = c · |log_q (P_dau / P_par)|` with `3c = ħ_q m_e`, `ħ_q = 1 - q⁻¹`. No measured value appears here.

An energy that adds along composition is a homomorphism `E` from braids to an additive group.

* `step_eq`, `electron_eq`: the braid relation forces one energy `c` for both generators, so the
  electron word `σ₀σ₁σ₀` has energy `3c`. The equal split into three is a theorem, and the three
  are the letters of the electron word.
* `exists_additive`: every `c` occurs, so additivity does not fix `c`.
* `scale_iff`: `3c = ħ_q m` says exactly that the electron word has energy `ħ_q m`.
* `not_both_scales`: that word cannot have energy `m` as well, unless `m = 0`.
* `muon_eq_electron`, `pion_electron`: the muon word has the energy of the electron word, and
  `3E(π) = 2E(e)`. So `E` can carry one unit only and is not a mass.
* `quark_split_of_symm`, `quark_split_not_forced`: three interchangeable quarks share equally; the
  symmetry of `d` alone, with one quark converted, leaves the split free.
* `free_neutron_shift`: a single nucleon has no pair, its chain product is empty and its shift is
  zero for every `c`. The decay energy of the free neutron cannot fix `c`.
* `no_common_sign`: the absolute value gives a decay and its reverse the same positive energy.
-/

set_option autoImplicit false

namespace QOU.Nuclear.BetaStepScale

section Additive

variable {G A : Type*} [Group G] [AddCommGroup A] (E : G →* Multiplicative A)

/-- The energy of a braid, written additively. -/
def en (g : G) : A := Multiplicative.toAdd (E g)

theorem en_mul (g h : G) : en E (g * h) = en E g + en E h := by simp [en]

theorem en_inv (g : G) : en E g⁻¹ = -en E g := by simp [en]

theorem en_pow (g : G) (n : ℕ) : en E (g ^ n) = n • en E g := by simp [en]

variable {s₀ s₁ : G}

/-- The braid relation forces equal energy per crossing. -/
theorem step_eq (hb : s₀ * s₁ * s₀ = s₁ * s₀ * s₁) : en E s₁ = en E s₀ := by
  have h := congrArg (en E) hb
  simp only [en_mul] at h
  have h2 : (en E s₀ + en E s₁) + en E s₀ = (en E s₀ + en E s₁) + en E s₁ := by
    rw [h]; abel
  exact (add_left_cancel h2).symm

/-- The electron word `σ₀σ₁σ₀` has three times the energy of one crossing. -/
theorem electron_eq (hb : s₀ * s₁ * s₀ = s₁ * s₀ * s₁) :
    en E (s₀ * s₁ * s₀) = 3 • en E s₀ := by
  rw [en_mul, en_mul, step_eq E hb]; abel

/-- The positron word has the opposite energy. -/
theorem positron_eq (hb : s₀ * s₁ * s₀ = s₁ * s₀ * s₁) :
    en E (s₀⁻¹ * s₁⁻¹ * s₀⁻¹) = -(3 • en E s₀) := by
  rw [en_mul, en_mul, en_inv, en_inv, step_eq E hb]; abel

/-- The muon word `σ₀⁴σ₁⁻¹` has the same energy as the electron word. -/
theorem muon_eq_electron (hb : s₀ * s₁ * s₀ = s₁ * s₀ * s₁) :
    en E (s₀ ^ 4 * s₁⁻¹) = en E (s₀ * s₁ * s₀) := by
  rw [electron_eq E hb, en_mul, en_pow, en_inv, step_eq E hb]; abel

/-- The Borromean core `(σ₀σ₁⁻¹)³` has energy zero. -/
theorem borromean_eq (hb : s₀ * s₁ * s₀ = s₁ * s₀ * s₁) :
    en E ((s₀ * s₁⁻¹) ^ 3) = 0 := by
  rw [en_pow, en_mul, en_inv, step_eq E hb]; simp

/-- Three pion words `σ₀²` weigh as much as two electron words. -/
theorem pion_electron (hb : s₀ * s₁ * s₀ = s₁ * s₀ * s₁) :
    3 • en E (s₀ ^ 2) = 2 • en E (s₀ * s₁ * s₀) := by
  rw [electron_eq E hb, en_pow, smul_smul, smul_smul, mul_comm]

end Additive

section Existence

/-- The braid relation on two letters. -/
def braidRel : Set (FreeGroup (Fin 2)) :=
  {FreeGroup.of 0 * FreeGroup.of 1 * FreeGroup.of 0 *
    (FreeGroup.of 1 * FreeGroup.of 0 * FreeGroup.of 1)⁻¹}

/-- The braid group on three strands. -/
abbrev B3 := PresentedGroup braidRel

/-- **Every energy per crossing occurs.** Additivity fixes the ratios between words, not `c`. -/
theorem exists_additive {A : Type*} [AddCommGroup A] (c : A) :
    ∃ E : B3 →* Multiplicative A,
      en E (PresentedGroup.of 0) = c ∧ en E (PresentedGroup.of 1) = c := by
  have h : ∀ r ∈ braidRel, FreeGroup.lift (fun _ : Fin 2 => Multiplicative.ofAdd c) r = 1 := by
    rintro r rfl
    simp [mul_assoc]
  exact ⟨PresentedGroup.toGroup h, by simp [en], by simp [en]⟩

end Existence

section Scale

variable {G R : Type*} [Group G] [CommRing R] (E : G →* Multiplicative R) {s₀ s₁ : G}

/-- The conjectured scale says that the electron word has energy `ħ_q m`. -/
theorem scale_iff (hb : s₀ * s₁ * s₀ = s₁ * s₀ * s₁) (hq m : R) :
    3 * en E s₀ = hq * m ↔ en E (s₀ * s₁ * s₀) = hq * m := by
  rw [electron_eq E hb, nsmul_eq_mul]; norm_num

/-- With energy `m` on the electron word the scale is `3c = m`, with no factor `ħ_q`. -/
theorem scale_of_electron (hb : s₀ * s₁ * s₀ = s₁ * s₀ * s₁) (m : R)
    (hm : en E (s₀ * s₁ * s₀) = m) : 3 * en E s₀ = m := by
  rw [← hm, electron_eq E hb, nsmul_eq_mul]; norm_num

/-- `3c = (1 - q⁻¹) m` and electron energy `m` hold together only for `m = 0`. -/
theorem not_both_scales (hb : s₀ * s₁ * s₀ = s₁ * s₀ * s₁) (q qi m : R) (hq : q * qi = 1)
    (hc : 3 * en E s₀ = (1 - qi) * m) (hm : en E (s₀ * s₁ * s₀) = m) : m = 0 := by
  have h := scale_of_electron E hb m hm
  linear_combination q * hc - q * h - m * hq

end Scale

section Quarks

variable {R : Type*} [CommRing R]

/-- Shares that do not change under any permutation of the three quarks are equal. -/
theorem quark_split_of_symm (w : Fin 3 → R) (e : R) (hw : ∀ (p : Equiv.Perm (Fin 3)) i, w (p i) = w i)
    (hs : ∑ i, w i = e) (i : Fin 3) : 3 * w i = e := by
  have h : ∀ j, w j = w i := fun j => by
    have := hw (Equiv.swap i j) i
    rwa [Equiv.swap_apply_left] at this
  rw [← hs, Fin.sum_univ_three, h 0, h 1, h 2]; ring

/-- One quark converts and the other two are interchangeable. For every `b` there is a split with
total `e` in which each spectator has share `b`; `b = 0` puts all of `e` on the converting quark. -/
theorem quark_split_not_forced (e b : R) :
    ∃ w : Fin 3 → R, ∑ i, w i = e ∧ (∀ i, w (Equiv.swap 1 2 i) = w i) ∧
      w 0 = e - 2 * b ∧ w 1 = b := by
  refine ⟨![e - 2 * b, b, b], ?_, ?_, rfl, rfl⟩
  · rw [Fin.sum_univ_three]
    show e - 2 * b + b + b = e
    ring
  · intro i; fin_cases i <;> rfl

end Quarks

section Chain

variable {R : Type*} [CommRing R]

/-- The chain product of a list of nucleon types: one factor per nucleon that has later partners. -/
def chainProduct {τ : Type*} (V : τ → List τ → R) : List τ → R
  | [] => 1
  | [_] => 1
  | a :: b :: l => V a (b :: l) * chainProduct V (b :: l)

/-- **One nucleon has no shift.** For any generator volumes, any additive `L` and any `c`. -/
theorem free_neutron_shift {τ : Type*} (V : τ → List τ → R) (n p : τ) (L : Rˣ → R)
    (hL : ∀ x y, L (x * y) = L x + L y) (c : R) (r : Rˣ)
    (hr : chainProduct V [p] = r * chainProduct V [n]) : c * L r = 0 := by
  have h1 : (r : R) = 1 := by simpa [chainProduct] using hr.symm
  have h2 : r = 1 := Units.ext h1
  have h3 : L 1 = 0 := by
    have := hL 1 1
    rw [one_mul] at this
    linear_combination -this
  rw [h2, h3, mul_zero]

/-- No scale gives the free neutron a non-zero decay energy. -/
theorem no_scale_for_free_neutron {τ : Type*} (V : τ → List τ → R) (n p : τ) (L : Rˣ → R)
    (hL : ∀ x y, L (x * y) = L x + L y) (r : Rˣ)
    (hr : chainProduct V [p] = r * chainProduct V [n]) (Q : R) (hQ : Q ≠ 0) :
    ¬ ∃ c : R, c * L r = Q := by
  rintro ⟨c, hc⟩
  exact hQ (hc ▸ free_neutron_shift V n p L hL c r hr)

/-- A decay and its reverse release opposite energies. With the absolute value they release the
same, so both vanish. -/
theorem no_common_sign {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (c x : K) (hc : 0 < c) (h : c * |x| + c * |(-x)| = 0) : x = 0 := by
  rw [abs_neg] at h
  have h1 : 0 ≤ |x| := abs_nonneg x
  by_contra hx
  have h2 : 0 < |x| := abs_pos.mpr hx
  have := mul_pos hc h2
  linarith

end Chain

end QOU.Nuclear.BetaStepScale
