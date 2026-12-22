import MathlibExt.CrossingMoments
import Mathlib.Algebra.Module.LinearMap.Basic
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Abel

/-!
# Algebra behind the moment problem of the `q`-Gaussian

Everything here is over a commutative ring.  The `q`-Hermite polynomials are
rescaled by a square root of `q - 1`, so that no division is left in their
recurrence.  The square of the antisymmetric two-mode vector is computed for any
form in which creators are adjoint to annihilators.
-/

namespace MathlibExt.CrossingMoments

open Finset

variable {R : Type*} [CommRing R]

/-- `P k (y)`, the `q`-Hermite polynomials rescaled: `P k (s x) = s ^ k H k (x)`
when `s ^ 2 = q - 1`. -/
def scaledHermite (q y : R) : ℕ → R
  | 0 => 1
  | 1 => y
  | k + 2 => y * scaledHermite q y (k + 1) - (q ^ (k + 1) - 1) * scaledHermite q y k

theorem scaledHermite_mul {q s : R} (hs : s ^ 2 = q - 1) (x : R) :
    ∀ k, scaledHermite q (s * x) k = s ^ k * hermite q x k
  | 0 => by simp [scaledHermite, hermite]
  | 1 => by simp [scaledHermite, hermite]
  | k + 2 => by
    have hg : (∑ i ∈ range (k + 1), q ^ i) * (q - 1) = q ^ (k + 1) - 1 := geom_sum_mul q _
    rw [scaledHermite, scaledHermite_mul hs x (k + 1), scaledHermite_mul hs x k, hermite, ← hg,
      ← hs]
    ring

theorem scaledHermite_neg (q y : R) : ∀ k, scaledHermite q (-y) k = (-1) ^ k * scaledHermite q y k
  | 0 => by simp [scaledHermite]
  | 1 => by simp [scaledHermite]
  | k + 2 => by
    rw [scaledHermite, scaledHermite, scaledHermite_neg q y (k + 1), scaledHermite_neg q y k]
    ring

/-- `∏_{i<k} (1 - z q^i)` satisfies the recurrence dual to that of the
`q`-Hermite polynomials. -/
theorem prod_recurrence {R : Type*} [CommRing R] (q z : R) (k : ℕ) :
    ∏ i ∈ range (k + 2), (1 - z * q ^ i) =
      ∏ i ∈ range (k + 1), (1 - z * q ^ i) - z * ∏ i ∈ range (k + 1), (1 - z * q * q ^ i) -
        (q ^ (k + 1) - 1) * (z * ∏ i ∈ range k, (1 - z * q * q ^ i)) := by
  have h : ∀ n, ∏ i ∈ range (n + 1), (1 - z * q ^ i) =
      (1 - z) * ∏ i ∈ range n, (1 - z * q * q ^ i) := by
    intro n
    rw [prod_range_succ', pow_zero, mul_one, mul_comm]
    congr 1
    exact prod_congr rfl fun i _ => by ring
  rw [h (k + 1), h k, prod_range_succ]
  ring

/-- Two modes with `a i c j - q c j a i = δ i j`, creators `c` adjoint to
annihilators `a` for a form `B`, and a vacuum `Ω` killed by both `a i`: the
vector `c 0 c 1 Ω - c 1 c 0 Ω` has square `2 (1 - q) B(Ω, Ω)`. -/
theorem form_antisymmetric_sq {V : Type*} [AddCommGroup V] [Module R V] (B : V →+ V →ₗ[R] R)
    (q : R) (a c : Fin 2 → V →ₗ[R] V) (hadj : ∀ i x y, B (c i x) y = B x (a i y))
    (hcomm : ∀ i j x, a i (c j x) - q • c j (a i x) = if i = j then x else 0)
    (Ω : V) (hΩ : ∀ i, a i Ω = 0) :
    B (c 0 (c 1 Ω) - c 1 (c 0 Ω)) (c 0 (c 1 Ω) - c 1 (c 0 Ω)) = 2 * (1 - q) * B Ω Ω := by
  have h : ∀ i j x, a i (c j x) = q • c j (a i x) + if i = j then x else 0 := by
    intro i j x
    rw [← hcomm i j x]; abel
  simp only [map_sub, LinearMap.sub_apply, hadj, map_add, map_smul, h, hΩ, map_zero, smul_zero,
    zero_add, if_true]
  simp
  ring

/-- **No `q`-Fock space for `q > 1`.**  Let `K` be an ordered commutative ring,
`R` a commutative `K`-algebra with a `K`-linear "real part" to `K`, and `B` a
form whose real part is positive definite.  Two modes with the `q`-commutation
relations, creators adjoint to annihilators, have no nonzero vacuum. -/
theorem no_fock_vacuum {K V : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    [Algebra K R] [AddCommGroup V] [Module R V] (re : R →ₗ[K] K) (B : V →+ V →ₗ[R] R)
    (hpos : ∀ x, 0 ≤ re (B x x)) (hdef : ∀ x, re (B x x) = 0 → x = 0)
    {q : K} (hq : 1 < q) (a c : Fin 2 → V →ₗ[R] V) (hadj : ∀ i x y, B (c i x) y = B x (a i y))
    (hcomm : ∀ i j x, a i (c j x) - algebraMap K R q • c j (a i x) = if i = j then x else 0)
    (Ω : V) (hΩ : ∀ i, a i Ω = 0) : Ω = 0 := by
  have h := congrArg re (form_antisymmetric_sq B (algebraMap K R q) a c hadj hcomm Ω hΩ)
  have e : 2 * (1 - algebraMap K R q) * B Ω Ω = (2 * (1 - q)) • B Ω Ω := by
    rw [Algebra.smul_def, map_mul, map_sub, map_one, map_ofNat]
  rw [e, map_smul, smul_eq_mul] at h
  refine hdef Ω (le_antisymm ?_ (hpos Ω))
  nlinarith [hpos (c 0 (c 1 Ω) - c 1 (c 0 Ω)), hpos Ω]

end MathlibExt.CrossingMoments
