import Mathlib.Data.Nat.GCD.Basic
import HeckeTemperleyLieb.BraidedStrandAction
import QOU.BraidsAndKnots.ComponentCountSelectivity

-- Ref: [leitner2026] Ch. 6, §3
-- Fermions are knots (1 component, odd n in T(2,n)).
-- Bosons are links (2 components, even n in T(2,n)).
-- The non-zero-weight projection wt_{≠0} detects the Reeb winding number (a torus weight).

noncomputable section

/-- A torus knot/link T(2,n) on the Bring surface. -/
structure TorusKnotLink (n : ℕ) where
  /-- Number of components = gcd(2, n) -/
  components : ℕ := Nat.gcd 2 n
  /-- Seifert genus -/
  genus : ℕ := (n - 1) / 2

/-- T(2,n) is a fermion iff n is odd (1 component). -/
theorem fermion_iff_odd (n : ℕ) (hn : n ≥ 2) :
    ({ } : TorusKnotLink n).components = 1 ↔ n % 2 = 1 := by
  show Nat.gcd 2 n = 1 ↔ n % 2 = 1
  constructor
  · intro h
    -- gcd(2, n) = 1 means 2 ∤ n, so n % 2 = 1
    have h2 : ¬ (2 ∣ n) := by
      intro hdvd
      have := Nat.dvd_gcd (dvd_refl 2) hdvd
      omega
    omega
  · intro h
    -- n % 2 = 1 means n is odd, so gcd(2, n) = 1
    have h2 : ¬ (2 ∣ n) := by omega
    have hg : Nat.gcd 2 n ∣ 2 := Nat.gcd_dvd_left 2 n
    have hg2 : Nat.gcd 2 n ∣ n := Nat.gcd_dvd_right 2 n
    -- gcd divides 2, so gcd ∈ {1, 2}; but gcd ∣ n and 2 ∤ n, so gcd = 1
    have : Nat.gcd 2 n = 1 ∨ Nat.gcd 2 n = 2 := by
      have hle : Nat.gcd 2 n ≤ 2 := Nat.le_of_dvd (by decide) hg
      have hpos : 0 < Nat.gcd 2 n := Nat.gcd_pos_of_pos_left n (by decide)
      omega
    rcases this with h1 | h1
    · exact h1
    · exfalso; exact h2 (h1 ▸ hg2)

/-- T(2,n) is a boson iff n is even (2 components). -/
theorem boson_iff_even (n : ℕ) (hn : n ≥ 2) :
    ({ } : TorusKnotLink n).components = 2 ↔ n % 2 = 0 := by
  show Nat.gcd 2 n = 2 ↔ n % 2 = 0
  constructor
  · intro h
    -- gcd(2, n) = 2 means 2 ∣ n
    have hg2 : Nat.gcd 2 n ∣ n := Nat.gcd_dvd_right 2 n
    rw [h] at hg2
    omega
  · intro h
    -- n % 2 = 0 means 2 ∣ n, so gcd(2, n) = 2
    have h2 : 2 ∣ n := by omega
    exact Nat.gcd_eq_left h2

end

/-! ## The component count of `T(2,n)` derived from the braid

`TorusKnotLink.components` above is *defined* as `gcd(2, n)`. Here the count is derived: `T(2,n)`
is the closure of `σ₀ⁿ ∈ B₂`, the number of closure components is the number of orbits of the
strand permutation of the braid (`QOU.BraidsAndKnots.closureComponents`), and that number is
`gcd(2, n)`. The identification of one-component closures with fermions (`α_{≠0} ≠ 0`) and
two-component closures with bosons (`α_{≠0} = 0`) is not formalised here; the proof block calls it
asserted. -/

namespace QOU.BraidsAndKnots.FermionBosonKnotLink

open Equiv QOU.MathlibExt.Braid QOU.HeckeTemperleyLieb.BraidedStrandAction

/-- The braid `σ₀ⁿ ∈ B₂` whose closure is the torus knot or link `T(2,n)`. -/
def t2Braid (n : ℕ) : BraidGroup 1 := σ 0 ^ n

theorem braidPerm_t2Braid (n : ℕ) :
    braidPerm 1 (t2Braid n) = swap (0 : Fin 2) 1 ^ n := by
  simp [t2Braid, map_pow, braidPerm_σ]

theorem swap_pow_even (k : ℕ) : swap (0 : Fin 2) 1 ^ (2 * k) = 1 := by
  rw [pow_mul, sq, swap_mul_self, one_pow]

theorem swap_pow_odd (k : ℕ) : swap (0 : Fin 2) 1 ^ (2 * k + 1) = swap 0 1 := by
  rw [pow_succ, pow_mul, sq, swap_mul_self, one_pow, one_mul]

/-- The swap of the two strands has a single orbit: one closure component. -/
theorem closureComponents_swap :
    closureComponents (swap (0 : Fin 2) 1) = 1 := by
  unfold closureComponents
  rw [Nat.card_eq_one_iff_unique]
  refine ⟨⟨fun x y => ?_⟩, ⟨Quotient.mk _ 0⟩⟩
  induction x using Quotient.inductionOn with
  | h a =>
  induction y using Quotient.inductionOn with
  | h b =>
  apply Quotient.sound
  show a ∈ MulAction.orbit (Subgroup.zpowers (swap (0 : Fin 2) 1)) b
  by_cases hab : a = b
  · subst hab; exact MulAction.mem_orbit_self a
  · refine ⟨⟨swap 0 1, Subgroup.mem_zpowers _⟩, ?_⟩
    show swap (0 : Fin 2) 1 b = a
    fin_cases a <;> fin_cases b <;> simp_all

/-- **The closure of `σ₀ⁿ ∈ B₂` has `gcd(2, n)` components**, computed from the strand
permutation of the braid. -/
theorem t2_closure_components (n : ℕ) :
    closureComponents (braidPerm 1 (t2Braid n)) = Nat.gcd 2 n := by
  rw [braidPerm_t2Braid]
  obtain ⟨k, rfl | rfl⟩ := Nat.even_or_odd' n
  · rw [swap_pow_even, ComponentCountSelectivity.closureComponents_one]
    exact (Nat.gcd_mul_right_right k 2).symm
  · rw [swap_pow_odd, closureComponents_swap]
    have : Nat.gcd 2 (2 * k + 1) = 1 := by
      rw [Nat.gcd_comm, Nat.gcd_mul_left_add_left]; rfl
    exact this.symm

/-- **`prop:fermion-boson-knot-link`, topological half.** The closure of `σ₀ⁿ` is a knot (one
component) iff `n` is odd, and a two-component link iff `n` is even. -/
theorem t2_knot_iff_odd_link_iff_even (n : ℕ) :
    (closureComponents (braidPerm 1 (t2Braid n)) = 1 ↔ n % 2 = 1) ∧
    (closureComponents (braidPerm 1 (t2Braid n)) = 2 ↔ n % 2 = 0) := by
  rw [t2_closure_components]
  rcases Nat.even_or_odd' n with ⟨k, rfl | rfl⟩
  · have : Nat.gcd 2 (2 * k) = 2 := Nat.gcd_mul_right_right k 2
    rw [this]; omega
  · have : Nat.gcd 2 (2 * k + 1) = 1 := by
      rw [Nat.gcd_comm, Nat.gcd_mul_left_add_left]; rfl
    rw [this]; omega

/-- **Every item of the knot-or-link page.** For `n ≥ 2` the closure of `σ₀ⁿ ∈ B₂` has `gcd(2, n)`
components; it is a knot if and only if `n` is odd, and a two-component link if and only if `n` is
even. -/
theorem knot_link_every_item (n : ℕ) (_ : 2 ≤ n) :
    closureComponents (braidPerm 1 (t2Braid n)) = Nat.gcd 2 n ∧
    (closureComponents (braidPerm 1 (t2Braid n)) = 1 ↔ Odd n) ∧
    (closureComponents (braidPerm 1 (t2Braid n)) = 2 ↔ Even n) := by
  rw [Nat.odd_iff, Nat.even_iff]
  exact ⟨t2_closure_components n, t2_knot_iff_odd_link_iff_even n⟩

end QOU.BraidsAndKnots.FermionBosonKnotLink
