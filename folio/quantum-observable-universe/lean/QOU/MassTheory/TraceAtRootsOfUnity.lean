import QOU.MassTheory.MarkovTracePoleStructure
import HeckeTemperleyLieb.OcneanuTraceAnyRing

/-!
# The values of the Markov trace at the roots of unity of order `2p`

Let `q = u²`, so that the parameter of the trace satisfies `(u⁴ + 1) z = u⁶`.

* `isUnit_add_one`: if `η` has odd order and `η ≠ 1`, in a domain, then `η + 1` is a unit.
* `value_at_root`: let `p` be odd and `u` a primitive `2p`-th root of unity in a domain `L`, for
  instance `L = ℤ[ζ_{2p}]`.  Then there is exactly one `z` in `L` with `(u⁴ + 1) z = u⁶`, and for
  every ring homomorphism `φ` into `L` with `φ(u) = ζ_{2p}` the value `φ(tr x)` is the trace over
  `L` of the image of `x`.  So for all odd `p` the values are the images of the one element `tr x`
  under ring homomorphisms.
* `no_value_at_two`: for `p = 2`, `u = i`, no `z ∈ ℤ[i]` satisfies `(u⁴ + 1) z = u⁶`.

## Base ring (§7c)

An integral domain containing the root of unity.
-/

namespace QOU.MassTheory.TraceAtRootsOfUnity

open QOU.SchurWeyl QOU.SchurWeyl.HeckeCoset QOU.SchurWeyl.Hecke
open QOU.MassTheory.MarkovTracePoleStructure

/-- `η + 1` is a unit when `η ≠ 1` has odd order. -/
theorem isUnit_add_one {L : Type*} [CommRing L] [IsDomain L] {η : L} {k : ℕ}
    (h : η ^ (2 * k + 1) = 1) (h1 : η ≠ 1) : IsUnit (η + 1) := by
  refine IsUnit.of_mul_eq_one (∑ j ∈ Finset.range (k + 1), (η ^ 2) ^ j) ?_
  have hs : (∑ j ∈ Finset.range (k + 1), (η ^ 2) ^ j) * (η ^ 2 - 1) = (η ^ 2) ^ (k + 1) - 1 :=
    geom_sum_mul _ _
  have he : (η ^ 2) ^ (k + 1) = η := by
    rw [← pow_mul, show 2 * (k + 1) = (2 * k + 1) + 1 by ring, pow_succ, h, one_mul]
  rw [he] at hs
  exact mul_right_cancel₀ (sub_ne_zero.2 h1) (by linear_combination hs)

/-- For odd `p ≠ 1` the factor `ζ_{2p}⁴ + 1` is a unit. -/
theorem isUnit_factor_at_root {L : Type*} [CommRing L] [IsDomain L] {p : ℕ} (hp : Odd p)
    (hp1 : p ≠ 1) {ζ : L} (hζ : IsPrimitiveRoot ζ (2 * p)) : IsUnit (ζ ^ 4 + 1) := by
  obtain ⟨k, hk⟩ := hp
  refine isUnit_add_one (k := k) ?_ fun h => ?_
  · rw [← hk, ← pow_mul, show 4 * p = 2 * p * 2 by ring, pow_mul, hζ.pow_eq_one, one_pow]
  · have h4 := Nat.le_of_dvd (by norm_num) (hζ.dvd_of_pow_eq_one 4 h)
    omega

/-- **The values at `u = ζ_{2p}`, `p` odd, are images of one element.**  The equation for the Markov
parameter has exactly one solution in `L`, and every ring homomorphism `φ` with `φ(u) = ζ_{2p}`
sends `tr x` to the Markov trace over `L`, at that parameter, of the image of `x`. -/
theorem value_at_root {L : Type*} [CommRing L] [IsDomain L] {p : ℕ} (hp : Odd p) (hp1 : p ≠ 1)
    {ζ : L} (hζ : IsPrimitiveRoot ζ (2 * p)) :
    (∃! z' : L, (ζ ^ 4 + 1) * z' = ζ ^ 6) ∧
    ∀ {K : Type*} [CommRing K] {u ui z : K} (φ : K →+* L), (u ^ 4 + 1) * z = u ^ 6 → φ u = ζ →
      (ζ ^ 4 + 1) * φ z = ζ ^ 6 ∧
      ∀ (T : MarkovTraceFamily K (u ^ 2) (ui ^ 2) z) (m : ℕ) {x : Hecke K (u ^ 2) (ui ^ 2) m},
        x ∈ Algebra.adjoin (coeffRing (u ^ 2) (ui ^ 2)) (Set.range (σ K (u ^ 2) (ui ^ 2) m)) →
        φ (T.tr m x) = (OcneanuTraceAnyRing.ocneanuTraceFamily (φ (u ^ 2)) (φ (ui ^ 2)) (φ z)).tr m
          (baseMap φ (u ^ 2) (ui ^ 2) m x) := by
  have hu := isUnit_factor_at_root hp hp1 hζ
  refine ⟨?_, fun φ hz hφ => ⟨?_, fun T m x hx => markovTrace_baseChange φ T _ m hx⟩⟩
  · obtain ⟨b, hb⟩ := hu.exists_right_inv
    exact ⟨b * ζ ^ 6, by linear_combination ζ ^ 6 * hb, fun y hy =>
      hu.mul_left_cancel (by linear_combination hy - ζ ^ 6 * hb)⟩
  · rw [← hφ, ← map_pow, ← map_pow, ← map_one φ, ← map_add, ← map_mul, hz]

/-- **At `p = 2` there is no value**: with `u = i` the equation has no solution in `ℤ[i]`. -/
theorem no_value_at_two : ¬ ∃ z : GaussianInt, (gaussI ^ 4 + 1) * z = gaussI ^ 6 := by
  rintro ⟨z, hz⟩
  have h2 : (gaussI : GaussianInt) ^ 2 = -1 := gaussI_sq
  have h : (2 : GaussianInt) * z = -1 := by
    linear_combination hz - (gaussI ^ 2 - 1) * z * h2 + (gaussI ^ 4 - gaussI ^ 2 + 1) * h2
  have := congrArg Zsqrtd.re h
  simp at this
  omega

end QOU.MassTheory.TraceAtRootsOfUnity
