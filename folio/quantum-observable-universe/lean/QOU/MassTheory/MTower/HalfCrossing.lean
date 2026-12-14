import Mathlib.Tactic
import Mathlib.Algebra.Order.Field.Power

/-!
# F8l: the half-crossing reading of the tree prefactor `q`: obstruction

Lead option 1 of the F8h card (#10586). Owner rule, 2026-12-01 (owner-rulings #10604):
*"formalize first.... only reduce fittings from here on out.. do not add"*. Pre-registration:
`computations/probes/mtower/f8l_preregistration.md`. The route must derive the bar-odd prefactor
`q` of both trees, EW `q([2]/2)[4][6][8]` and EM `q[9][10]`, or report failure.

**Results.**
* `curl_D`, `curl_D_bar`: at convention D the loop-normalised framing curl on a fundamental strand
  is `θ = [2] z_D = q²`, and its bar image is `[2] z̄_D = q⁻²` (`z̄_D = z_D − h`). So the prefactor
  is exactly half a curl: `q² = θ` (`prefactor_sq_eq_curl`). That is the half-crossing reading,
  as an identity.
* **Obstruction 1** (`framing_ne_q`): for `q > 1`, no integer framing produces it.
  `θ^m = q^{2m} ≠ q` for every `m : ℤ`. A closed framed link has integer framings, so framing
  alone cannot supply an odd power of `q`.
* **Obstruction 2** (`no_count_is_one`): a half-twist rule `θ^{n/2}` with `n` read off the sector
  data needs `n = 1` in both sectors. Five counts were tested: carriers `(3, 2)`, carrier pairs
  `(3, 1)`, link components `(6, 2)`, crossings `(18, 19)` and Seifert genus `(6, 8)`. None is `1`
  in both. The lead's "one half-twist per carrier pair" gives `n = 3` for EW (`pairs_ew`), i.e.
  `q³`, not `q`.
* The only count that is `1` in both sectors is "one per sector". That is a new selection, which
  the owner rule forbids adopting. **Verdict: not derived. The prefactor `q` stays an underived
  choice.**

No `sorry`, no `Coev`.
-/

set_option autoImplicit false

namespace QOU.MTower.HalfCrossing

/-! ## The curl at convention D -/

section Curl

variable {K : Type*} [CommRing K] (q : K) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1))
include hq h2

/-- `[2] z_D = q²`: the loop-normalised curl on a fundamental strand. -/
theorem curl_D : (q + Ring.inverse q) * (q ^ 3 * Ring.inverse (q ^ 2 + 1)) = q ^ 2 := by
  have e := Ring.mul_inverse_cancel _ hq
  have e2 := Ring.mul_inverse_cancel _ h2
  · linear_combination (-q^2*(q^2*Ring.inverse (q ^ 2 + 1) - 1)) * e + (q^3*Ring.inverse q) * e2

/-- `[2] z̄_D = q⁻²`, `z̄_D = z_D − h`: the bar image of the curl. -/
theorem curl_D_bar :
    (q + Ring.inverse q) * (q ^ 3 * Ring.inverse (q ^ 2 + 1) - (q - Ring.inverse q)) =
      (Ring.inverse q) ^ 2 := by
  have e := Ring.mul_inverse_cancel _ hq
  have e2 := Ring.mul_inverse_cancel _ h2
  · linear_combination (-q^2*(q^2*Ring.inverse (q ^ 2 + 1) - 1)) * e + (q^3*Ring.inverse q) * e2

/-- The prefactor is half a curl: `q² = [2] z_D`. -/
theorem prefactor_sq_eq_curl : q ^ 2 = (q + Ring.inverse q) * (q ^ 3 * Ring.inverse (q ^ 2 + 1)) :=
  (curl_D q hq h2).symm

end Curl

/-! ## Obstruction 1: integer framings give even powers only -/

/-- For `q > 1`, no integer power of the curl `θ = q²` equals `q`. -/
theorem framing_ne_q (q : ℝ) (hq : 1 < q) (m : ℤ) : (q ^ 2) ^ m ≠ q := by
  intro h
  have e : (q ^ 2) ^ m = q ^ (2 * m) := by rw [zpow_mul]; norm_cast
  have h1 : q ^ (2 * m) = q ^ (1 : ℤ) := by rw [← e, h, zpow_one]
  have := zpow_right_injective₀ (by linarith : (0 : ℝ) < q) (by linarith : q ≠ 1) h1
  omega

/-! ## Obstruction 2: no sector count is `1` in both sectors -/

/-- A torus-link carrier `T(p, r)`. -/
structure Carrier where
  p : ℕ
  r : ℕ

/-- EW carriers `T(2,4), T(2,6), T(2,8)`; EM carriers `T(2,9), T(3,5)`. -/
def ew : List Carrier := [⟨2, 4⟩, ⟨2, 6⟩, ⟨2, 8⟩]
def em : List Carrier := [⟨2, 9⟩, ⟨3, 5⟩]

def nCarriers (s : List Carrier) : ℕ := s.length
def nPairs (s : List Carrier) : ℕ := s.length.choose 2
/-- Components of `T(p, r)`: `gcd p r`. -/
def nComponents (s : List Carrier) : ℕ := (s.map fun c => Nat.gcd c.p c.r).sum
/-- Crossings of the positive braid word `(σ₁⋯σ_{p−1})^r`: `(p − 1) r` (its writhe). -/
def nCrossings (s : List Carrier) : ℕ := (s.map fun c => (c.p - 1) * c.r).sum
/-- Seifert genus of `T(p, r)` with `d` components: `((p − 1)(r − 1) − d + 1)/2`. -/
def genus (s : List Carrier) : ℕ :=
  (s.map fun c => ((c.p - 1) * (c.r - 1) + 1 - Nat.gcd c.p c.r) / 2).sum

theorem counts_ew : nCarriers ew = 3 ∧ nPairs ew = 3 ∧ nComponents ew = 6 ∧ nCrossings ew = 18 ∧
    genus ew = 6 := by decide

theorem counts_em : nCarriers em = 2 ∧ nPairs em = 1 ∧ nComponents em = 2 ∧ nCrossings em = 19 ∧
    genus em = 8 := by decide

/-- The lead's "one half-twist per carrier pair" gives `n = 3` in the EW sector. -/
theorem pairs_ew : nPairs ew = 3 := by decide

/-- **No tested count is `1` in both sectors.** -/
theorem no_count_is_one :
    ∀ f ∈ [nCarriers, nPairs, nComponents, nCrossings, genus], ¬ (f ew = 1 ∧ f em = 1) := by
  decide

end QOU.MTower.HalfCrossing
