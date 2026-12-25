/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# QOU.MassTheory.ConeJacksonVolume — the `1/ħ_q²` of the muon relation as a double Jackson sum

Human statement. Let `p = q⁻¹` and `ħ_q = 1 − p`. For a function `F` (the geometric volume
function of the connector bundle along its shape path, `F(1) = Vol(4₁)`), write
`Δ_p F (x) = F x − F (p x)` for the q-difference with step `ħ_q`, so that the Jackson rotation
generator is `θ_p = Δ_p / ħ_q`. Then:

* `jacksonDiff_monomial`: `Δ_p (xᵐ) = ħ_q · [m]_p · xᵐ` with `[m]_p = Σ_{i<m} pⁱ`, so `θ_p` has
  eigenvalue `[m]_p` on `xᵐ`: the angular momentum of the ħ_q chart.
* `cone_double_telescope`: for every `F` and `N`, summing `Δ_p² F` over the square
  `{(a, b) : a, b < N}` of the invariant cone `ℕ²`, at the points `p^(a+b)`, gives
  `F 1 − 2 F (pᴺ) + F (p^(2N))`.

So `ħ_q² · Σ_{cone} (θ_p² F)(p^{|γ|}) = F(1) − 2F(pᴺ) + F(p²ᴺ)`; as `N → ∞` with `F(pᴺ) → F(0) = 0`
(the archimedean step, not in this file) the cone sum of the squared angular momentum of the
volume function is `F(1)/ħ_q² = Vol(4₁)/ħ_q²`, exactly, for any such `F`.

Base ring (§7c): any commutative ring, values in any additive commutative group; no division,
no `ℝ`, no limits. No measured value.
-/

namespace QOU.MassTheory.ConeJacksonVolume

open Finset

variable {R M : Type*} [CommRing R] [AddCommGroup M]

/-- The q-difference with ratio `p` (step `ħ_q = 1 − p`): `Δ_p F x = F x − F (p x)`. -/
def jacksonDiff (p : R) (F : R → M) : R → M := fun x => F x - F (p * x)

/-- **Double telescoping over the cone.** For any `F`, `p` and `N`,
`Σ_{a<N} Σ_{b<N} Δ_p² F (p^(a+b)) = F 1 − 2 • F (pᴺ) + F (p^(2N))`. -/
theorem cone_double_telescope (p : R) (F : R → M) (N : ℕ) :
    ∑ a ∈ range N, ∑ b ∈ range N, jacksonDiff p (jacksonDiff p F) (p ^ (a + b)) =
      F 1 - 2 • F (p ^ N) + F (p ^ (2 * N)) := by
  -- inner sum telescopes in `b`
  have inner : ∀ a : ℕ, ∑ b ∈ range N, jacksonDiff p (jacksonDiff p F) (p ^ (a + b)) =
      jacksonDiff p F (p ^ a) - jacksonDiff p F (p ^ (a + N)) := by
    intro a
    have h := Finset.sum_range_sub' (fun b => jacksonDiff p F (p ^ (a + b))) N
    simp only [add_zero] at h
    rw [← h]
    refine Finset.sum_congr rfl (fun b _ => ?_)
    simp only [jacksonDiff]
    rw [show p ^ (a + (b + 1)) = p * p ^ (a + b) by ring]
  simp only [inner, Finset.sum_sub_distrib]
  have h1 := Finset.sum_range_sub' (fun a => F (p ^ a)) N
  have h2 := Finset.sum_range_sub' (fun a => F (p ^ (a + N))) N
  have e1 : ∑ a ∈ range N, jacksonDiff p F (p ^ a) = F (p ^ 0) - F (p ^ N) := by
    rw [← h1]
    refine Finset.sum_congr rfl (fun a _ => ?_)
    simp only [jacksonDiff, pow_succ']
  have e2 : ∑ a ∈ range N, jacksonDiff p F (p ^ (a + N)) =
      F (p ^ (0 + N)) - F (p ^ (N + N)) := by
    rw [← h2]
    refine Finset.sum_congr rfl (fun a _ => ?_)
    simp only [jacksonDiff]
    rw [show p ^ (a + 1 + N) = p * p ^ (a + N) by ring]
  rw [e1, e2, pow_zero, zero_add, two_mul, two_nsmul]
  abel

/-- `1 − pᵐ = ħ_q · [m]_p` with `ħ_q = 1 − p` and `[m]_p = Σ_{i<m} pⁱ`. -/
theorem one_sub_pow_eq (p : R) (m : ℕ) :
    1 - p ^ m = (1 - p) * ∑ i ∈ range m, p ^ i := by
  exact (mul_neg_geom_sum p m).symm

/-- **The angular momentum of the ħ_q chart.** On the monomial `xᵐ`, `Δ_p (xᵐ) = ħ_q [m]_p xᵐ`:
the Jackson rotation generator `θ_p = Δ_p / ħ_q` has eigenvalue the Jackson integer `[m]_p`. -/
theorem jacksonDiff_monomial (p : R) (m : ℕ) (x : R) :
    jacksonDiff p (fun y : R => y ^ m) x = ((1 - p) * ∑ i ∈ range m, p ^ i) * x ^ m := by
  simp only [jacksonDiff]
  rw [← one_sub_pow_eq, mul_pow]
  ring

/-- Squared: `Δ_p² (xᵐ) = ħ_q² [m]_p² xᵐ`. -/
theorem jacksonDiff_sq_monomial (p : R) (m : ℕ) (x : R) :
    jacksonDiff p (jacksonDiff p (fun y : R => y ^ m)) x =
      ((1 - p) * ∑ i ∈ range m, p ^ i) ^ 2 * x ^ m := by
  have h : jacksonDiff p (fun y : R => y ^ m) =
      fun y => ((1 - p) * ∑ i ∈ range m, p ^ i) * y ^ m := by
    funext y; exact jacksonDiff_monomial p m y
  rw [h]
  simp only [jacksonDiff]
  rw [← one_sub_pow_eq, mul_pow]
  ring

/-! ### The cone identity is lattice Stokes

For any `G : ℕ → ℕ → M`, the mixed second difference summed over the square `[0,N)²` is the
signed sum of `G` at the four corners: the discrete Stokes theorem on a square, whose
boundary is the four corners with alternating orientation. The cone identity is the case
`G a b = F (p^(a+b))`. -/

/-- **Lattice Stokes on a square.** -/
theorem lattice_stokes_square (G : ℕ → ℕ → M) (N : ℕ) :
    ∑ a ∈ range N, ∑ b ∈ range N,
        (G a b - G (a + 1) b - G a (b + 1) + G (a + 1) (b + 1)) =
      G 0 0 - G N 0 - G 0 N + G N N := by
  have inner : ∀ a : ℕ, ∑ b ∈ range N,
      (G a b - G (a + 1) b - G a (b + 1) + G (a + 1) (b + 1)) =
      (G a 0 - G (a + 1) 0) - (G a N - G (a + 1) N) := by
    intro a
    have h := Finset.sum_range_sub' (fun b => G a b - G (a + 1) b) N
    rw [← h]
    refine Finset.sum_congr rfl (fun b _ => ?_)
    abel
  rw [Finset.sum_congr rfl (fun a _ => inner a), Finset.sum_sub_distrib,
    Finset.sum_range_sub' (fun a => G a 0) N, Finset.sum_range_sub' (fun a => G a N) N]
  abel

/-- The summand of the cone sum is the mixed second difference of `G a b = F (p^(a+b))`. -/
theorem cone_summand_eq_mixed_difference (p : R) (F : R → M) (a b : ℕ) :
    jacksonDiff p (jacksonDiff p F) (p ^ (a + b)) =
      F (p ^ (a + b)) - F (p ^ (a + 1 + b)) - F (p ^ (a + (b + 1))) +
        F (p ^ (a + 1 + (b + 1))) := by
  have e1 : p * p ^ (a + b) = p ^ (a + 1 + b) := by ring
  have e2 : p * (p * p ^ (a + b)) = p ^ (a + 1 + (b + 1)) := by ring
  have e3 : p ^ (a + (b + 1)) = p ^ (a + 1 + b) := by ring
  show F (p ^ (a + b)) - F (p * p ^ (a + b)) -
      (F (p * p ^ (a + b)) - F (p * (p * p ^ (a + b)))) = _
  rw [e2, e1, e3]
  abel

/-- **The cone identity, as lattice Stokes.** -/
theorem cone_double_telescope_eq_stokes (p : R) (F : R → M) (N : ℕ) :
    ∑ a ∈ range N, ∑ b ∈ range N, jacksonDiff p (jacksonDiff p F) (p ^ (a + b)) =
      F (p ^ 0) - F (p ^ N) - F (p ^ N) + F (p ^ (N + N)) := by
  simp only [cone_summand_eq_mixed_difference]
  have := lattice_stokes_square (fun a b => F (p ^ (a + b))) N
  simpa only [add_zero, zero_add] using this

/-! ### Light speed, the cat map and the Jackson ceiling (algebraic half)

Statements of `rem:hbar-square-cone-jackson` that need no limit, over a commutative ring
(an ordered one for signs). The limit is `QOU.Transcendental.ConeJacksonLimit`. -/

/-- `ħ_q (1 + c_q) = 1`: with `p q = 1` and `(q − 1) c = 1`, `1/ħ_q = 1 + c_q`. -/
theorem hbar_mul_one_add_lightSpeed (q p c : R) (hp : q * p = 1) (hc : (q - 1) * c = 1) :
    (1 - p) * (1 + c) = 1 := by
  linear_combination (-c) * hp + p * hc

/-- The right and left Dehn twists on `H₁(fibre) = R²`. -/
def twistR (v : R × R) : R × R := (v.1 + v.2, v.2)
/-- See `twistR`. -/
def twistL (v : R × R) : R × R := (v.1, v.1 + v.2)

/-- The cat map `RL = [[2,1],[1,1]]`. -/
def catMap (v : R × R) : R × R := (2 * v.1 + v.2, v.1 + v.2)

theorem catMap_eq_twistR_twistL (v : R × R) : catMap v = twistR (twistL v) := by
  simp only [catMap, twistR, twistL, Prod.mk.injEq]; exact ⟨by ring, trivial⟩

/-- Trace `3`, determinant `1`: the cat map satisfies `T² = 3T − 1`. -/
theorem catMap_char (v : R × R) : catMap (catMap v) = 3 • catMap v - v := by
  simp only [catMap, Prod.ext_iff, Prod.smul_fst, Prod.smul_snd, Prod.fst_sub, Prod.snd_sub,
    nsmul_eq_mul]
  constructor <;> push_cast <;> ring

/-- The cat map sends the cone `ℕ²` into itself: on natural-number points it is the cast of a
natural-number point. -/
theorem catMap_natCast (a b : ℕ) :
    catMap ((a : R), (b : R)) = (((2 * a + b : ℕ) : R), ((a + b : ℕ) : R)) := by
  simp only [catMap]; push_cast; rfl

/-- The Jackson integer `[m]_p = Σ_{i<m} pⁱ`. -/
def jacksonInt (p : R) (m : ℕ) : R := ∑ i ∈ range m, p ^ i

theorem jacksonInt_succ (p : R) (m : ℕ) : jacksonInt p (m + 1) = jacksonInt p m + p ^ m := by
  simp only [jacksonInt, sum_range_succ]

section Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- For `0 < p`, the Jackson integers strictly increase. -/
theorem jacksonInt_strictMono {p : K} (hp : 0 < p) : StrictMono (jacksonInt p) :=
  strictMono_nat_of_lt_succ (fun m => by
    rw [jacksonInt_succ]; exact lt_add_of_pos_right _ (pow_pos hp m))

/-- For `0 < p`, the Jackson integers stay below the ceiling: `ħ_q · [m]_p < 1`. -/
theorem hbar_mul_jacksonInt_lt_one {p : K} (hp : 0 < p) (m : ℕ) :
    (1 - p) * jacksonInt p m < 1 := by
  rw [jacksonInt, ← one_sub_pow_eq]; exact sub_lt_self 1 (pow_pos hp m)

end Ordered

end QOU.MassTheory.ConeJacksonVolume
