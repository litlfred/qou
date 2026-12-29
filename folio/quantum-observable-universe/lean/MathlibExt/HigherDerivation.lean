import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Algebra.Hom
import Mathlib.Algebra.BigOperators.NatAntidiagonal
import Mathlib.Data.ENat.Basic
import Mathlib.Tactic.Ring

/-!
# Higher derivations (Hasse–Schmidt derivations)

Let `B` and `R` be algebras over a commutative ring `A`, and let `m` be a natural number or `∞`. A
higher derivation of order `m` from `B` to `R` over `A` is a sequence `D₀, D₁, …, D_m`. The first
map `D₀ : B → R` is a homomorphism of `A`-algebras. The others are additive, they vanish on the
image of `A`, and `D_k(xy) = ∑_{i+j=k} D_i(x) D_j(y)`.

A sequence of finite length is stored here with the value `0` after the place `m`, so that two
higher derivations are equal exactly when their terms up to `m` are.

`IsHigherDerivation` states the conditions of the source, and `isHigherDerivation_iff` proves that
they are equivalent to those of Matsumura: every `D_i` is a homomorphism of `A`-modules, `D₀` is a
ring homomorphism, and the Leibniz rule holds. No division occurs, and `A` is any commutative ring.

The case `B = R`, `D₀ = id`, `m = ∞` is `HasseSchmidtDerivation` in
`MathlibExt.HasseSchmidtAndQDividedPowerRMatrix`.

-- Ref: [vojta2007] Vojta, Jets via Hasse-Schmidt derivations (2007), Definition 1.1
-/

namespace MathlibExt.HigherDerivation

open Finset

variable (A : Type*) {B R : Type*} [CommRing A] [CommRing B] [CommRing R] [Algebra A B]
  [Algebra A R]

/-- The Leibniz rule up to the order `m`: `D_k(xy) = ∑_{i+j=k} D_i(x) D_j(y)` for `k ≤ m`. -/
def Leibniz (m : ℕ∞) (D : ℕ → B →+ R) : Prop :=
  ∀ k : ℕ, (k : ℕ∞) ≤ m → ∀ x y : B, D k (x * y) = ∑ p ∈ antidiagonal k, D p.1 x * D p.2 y

/-- The sequence `D₀, …, D_m` is a **higher derivation of order `m`** from `B` to `R` over `A`:
`D₀` is a homomorphism of `A`-algebras, the other maps vanish on the image of `A`, and the Leibniz
rule holds. -/
structure IsHigherDerivation (m : ℕ∞) (D : ℕ → B →+ R) : Prop where
  /-- `D₀` is a homomorphism of `A`-algebras. -/
  zeroth : ∃ φ : B →ₐ[A] R, ∀ x, D 0 x = φ x
  /-- `D_i` vanishes on the image of `A` for `1 ≤ i ≤ m`. -/
  algebraMap_eq_zero : ∀ i : ℕ, 1 ≤ i → (i : ℕ∞) ≤ m → ∀ a : A, D i (algebraMap A B a) = 0
  leibniz : Leibniz m D
  /-- There is no term after the place `m`. -/
  beyond : ∀ i : ℕ, m < i → D i = 0

variable {A}

/-- If `D₀(1) = 1` and the Leibniz rule holds, then `D_k(1) = 0` for `1 ≤ k ≤ m`: apply the rule to
`1 = 1 · 1`. -/
theorem map_one_eq_zero {m : ℕ∞} {D : ℕ → B →+ R} (h1 : D 0 1 = 1) (hL : Leibniz m D) :
    ∀ k : ℕ, 1 ≤ k → (k : ℕ∞) ≤ m → D k 1 = 0 := by
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    intro hk hm
    obtain ⟨n, rfl⟩ : ∃ n, k = n + 1 := ⟨k - 1, by omega⟩
    have h := hL (n + 1) hm 1 1
    rw [mul_one, Nat.sum_antidiagonal_succ, Nat.sum_antidiagonal_eq_sum_range_succ_mk,
      sum_range_succ] at h
    have h0 : ∑ i ∈ range n, D (i + 1) 1 * D (n - i) 1 = 0 := by
      refine sum_eq_zero fun i hi => ?_
      have hi' := mem_range.1 hi
      rw [ih (i + 1) (by omega) (by omega)
        (le_trans (by exact_mod_cast (by omega : i + 1 ≤ n + 1)) hm), zero_mul]
    simp only [h0, Nat.sub_self, h1, one_mul, mul_one, zero_add] at h
    exact left_eq_add.1 h

/-- **The two definitions of a higher derivation agree.** A sequence of additive maps is a higher
derivation of order `m` exactly when `D₀` preserves `1`, the Leibniz rule holds, and every `D_i`
with `i ≤ m` is a homomorphism of `A`-modules (and there is no term after the place `m`).

**Why.** Suppose that `D_i` vanishes on `A` for `i ≥ 1`. Then only one term of the Leibniz rule for
`a · x` is left, `D₀(a) D_k(x) = a D_k(x)`. Conversely, `D_i(a) = a D_i(1)`, and `D_i(1) = 0` for
`i ≥ 1` by the Leibniz rule for `1 = 1 · 1`.

Cited result: arxiv-math-0407113v3#definition:1.1 -/
-- Ref: [vojta2007] Definition 1.1 and Remark (b)
theorem isHigherDerivation_iff {m : ℕ∞} {D : ℕ → B →+ R} :
    IsHigherDerivation A m D ↔ D 0 1 = 1 ∧ Leibniz m D ∧
      (∀ i : ℕ, (i : ℕ∞) ≤ m → ∀ (a : A) (x : B), D i (a • x) = a • D i x) ∧
        ∀ i : ℕ, m < i → D i = 0 := by
  constructor
  · rintro ⟨⟨φ, hφ⟩, hA, hL, hb⟩
    refine ⟨by rw [hφ, map_one], hL, fun k hk a x => ?_, hb⟩
    rw [Algebra.smul_def, hL k hk, sum_eq_single (0, k), hφ, φ.commutes, Algebra.smul_def]
    · rintro ⟨i, j⟩ hp hne
      have hij := mem_antidiagonal.1 hp
      have hi : 1 ≤ i := by
        rcases Nat.eq_zero_or_pos i with rfl | h
        · exact absurd (by rw [← hij, zero_add]) hne
        · exact h
      have : (i : ℕ∞) ≤ m := le_trans (by exact_mod_cast (by simp at hij; omega : i ≤ k)) hk
      rw [hA i hi this, zero_mul]
    · exact fun h => absurd (mem_antidiagonal.2 (zero_add k)) h
  · rintro ⟨h1, hL, hs, hb⟩
    have hz : ((0 : ℕ) : ℕ∞) ≤ m := by first | simp | exact zero_le | exact bot_le | (rw [Nat.cast_zero]; exact zero_le)
    refine ⟨⟨AlgHom.mk ⟨⟨⟨D 0, h1⟩, fun x y => ?_⟩, map_zero _, map_add _⟩ fun a => ?_,
      fun _ => rfl⟩, fun i hi hm a => ?_, hL, hb⟩
    · simpa using hL 0 hz x y
    · change D 0 (algebraMap A B a) = _
      rw [Algebra.algebraMap_eq_smul_one, hs 0 hz, h1, Algebra.algebraMap_eq_smul_one]
    · rw [Algebra.algebraMap_eq_smul_one, hs i hm, map_one_eq_zero h1 hL i hi hm, smul_zero]

/-- A homomorphism `ψ : R → R'` of `A`-algebras carries a higher derivation `(D₀, …, D_m)` from `B`
to `R` to a higher derivation `(ψ ∘ D₀, …, ψ ∘ D_m)` from `B` to `R'`.

Cited result: arxiv-math-0407113v3#remark:1.2 -/
-- Ref: [vojta2007] Remark 1.2
theorem IsHigherDerivation.comp {R' : Type*} [CommRing R'] [Algebra A R'] {m : ℕ∞}
    {D : ℕ → B →+ R} (h : IsHigherDerivation A m D) (ψ : R →ₐ[A] R') :
    IsHigherDerivation A m fun i => (ψ : R →+ R').comp (D i) := by
  obtain ⟨φ, hφ⟩ := h.zeroth
  refine ⟨⟨ψ.comp φ, fun x => by simp [hφ]⟩, fun i hi hm a => by
    simp [h.algebraMap_eq_zero i hi hm a], fun k hk x y => ?_, fun i hi => by
    ext x; simp [h.beyond i hi]⟩
  simp [h.leibniz k hk x y]

end MathlibExt.HigherDerivation
