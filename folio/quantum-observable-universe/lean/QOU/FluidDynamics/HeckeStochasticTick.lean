import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.RingTheory.Nilpotent.Defs
import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Order

/-!
# The Hecke crossing as a stochastic tick (route B* for `ν_q`, bean `qou-jvlg`)

Audit: `docs/audits/2026-11-30-qns-nu-q-route-b-star.md`.
Exact companion: `computations/qns_nu_q_route_b_star_probe.py` (checks K1–K11).

Corpus convention: `σ² = (q − q⁻¹)σ + 1`. On a two-site exclusion bond, the
stochastic normalisation `T = σ/q` hops right with probability `1` and left with
probability `q⁻²` (Alcaraz–Rittenberg realisation; record only, not read).

This file proves the pure algebra, over any commutative ring `K`:

* `sigma1_braid_one`, `sigma1_braid_two`: `σ₁σ₂σ₁ = σ₂σ₁σ₂` for `σ = q·T` in the
  one-particle and two-particle sectors of three sites (the zero- and
  three-particle sectors are scalar `q`).
* `bond_quadratic`: the bond block of `σ = q·T` satisfies the corpus quadratic
  relation.
* `bond_det_neg`: over an ordered ring the bond block of `T` has determinant
  `−q⁻² < 0`. So it is not the square of a matrix (`bondT_ne_mul_self`). The time-`t` map
  `exp(tG)` of a process with constant rates is a square, so `T` is a discrete tick.
* `exchangeStep`: the same step for sites whose states lie in any linearly ordered
  set `Ω`, acting on functions of the state, with any `p ∈ K` in place of `q⁻²`.
  `exchangeStep_quadratic`, `exchangeStep_braid`, `exchangeStep_add_swap` and
  `exchangeStep_comp_monotone` are the Hecke relation, the braid relation on three
  sites, the direction-independent part, and the projection along a monotone map
  of states. `exchangeStep_eq_bondT` identifies the two-state case with `bondT`.
* `gap_bgk_R2`, `gap_poisson_R1`: the transport numbers `tanh(ln q)/2` and
  `1/(q²+1)` differ from the targets `ℏ_q/2` and `1/(2q)` by
  `±(q−1)²/(2q(q²+1))`, whenever `2`, `q` and `q²+1` are units. The gap is zero
  only if `(q−1)² = 0` (`gap_eq_zero_iff`).

Nothing here selects `ν_q = ℏ_q/2`; the gaps are reported as found (anti-fit).

Base ring (§7c): a commutative ring with the units named in each statement; only
`bond_det_neg` needs an order.
-/

namespace QOU.FluidDynamics.HeckeStochasticTick

open Matrix

variable {K : Type*} [CommRing K]

/-- `σ₁ = q·T₁` on the one-particle sector of three sites (basis: particle at
site 1, 2, 3; column = from, row = to). -/
def s1one (q : Kˣ) : Matrix (Fin 3) (Fin 3) K :=
  !![0, ↑q⁻¹, 0; ↑q, q - ↑q⁻¹, 0; 0, 0, ↑q]

/-- `σ₂ = q·T₂` on the one-particle sector. -/
def s2one (q : Kˣ) : Matrix (Fin 3) (Fin 3) K :=
  !![↑q, 0, 0; 0, 0, ↑q⁻¹; 0, ↑q, q - ↑q⁻¹]

/-- `σ₁` on the two-particle sector (basis: hole at site 1, 2, 3). -/
def s1two (q : Kˣ) : Matrix (Fin 3) (Fin 3) K :=
  !![q - ↑q⁻¹, ↑q, 0; ↑q⁻¹, 0, 0; 0, 0, ↑q]

/-- `σ₂` on the two-particle sector. -/
def s2two (q : Kˣ) : Matrix (Fin 3) (Fin 3) K :=
  !![↑q, 0, 0; 0, q - ↑q⁻¹, ↑q; 0, ↑q⁻¹, 0]

theorem sigma1_braid_one (q : Kˣ) :
    s1one q * s2one q * s1one q = s2one q * s1one q * s2one q := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [s1one, s2one, Matrix.mul_apply, Fin.sum_univ_succ] <;> ring1

theorem sigma1_braid_two (q : Kˣ) :
    s1two q * s2two q * s1two q = s2two q * s1two q * s2two q := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [s1two, s2two, Matrix.mul_apply, Fin.sum_univ_succ] <;> ring1

/-- The stochastic bond block `T` (basis `10`, `01`; column = from). -/
def bondT (q : Kˣ) : Matrix (Fin 2) (Fin 2) K :=
  !![0, (↑q⁻¹ : K) ^ 2; 1, 1 - (↑q⁻¹ : K) ^ 2]

theorem bondT_col_sums (q : Kˣ) :
    (bondT q 0 0 + bondT q 1 0 = 1) ∧ (bondT q 0 1 + bondT q 1 1 = 1) := by
  simp [bondT]

/-- `σ = q·T` on the bond block satisfies `σ² = (q − q⁻¹)σ + 1`. -/
theorem bond_quadratic (q : Kˣ) :
    ((q : K) • bondT q) * ((q : K) • bondT q) =
      ((q : K) - ↑q⁻¹) • ((q : K) • bondT q) + 1 := by
  have e : (q : K) * ↑q⁻¹ = 1 := q.mul_inv
  have e2 : (q : K) ^ 2 * (↑q⁻¹ : K) ^ 2 = 1 := by rw [← mul_pow, e, one_pow]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [bondT, Matrix.mul_apply, -Units.val_inv_eq_inv_val]
  · linear_combination e2
  · linear_combination (↑q⁻¹ : K) ^ 2 * (e - e2)
  · linear_combination -(↑q⁻¹ : K) * e
  · linear_combination (1 - (↑q⁻¹ : K) ^ 2) * (e - e2) + e2

theorem bond_det (q : Kˣ) : (bondT q).det = -((↑q⁻¹ : K) ^ 2) := by
  simp [bondT, Matrix.det_fin_two]

theorem bond_det_neg [LinearOrder K] [IsStrictOrderedRing K] (q : Kˣ) :
    (bondT q).det < 0 := by
  rw [bond_det q, neg_lt_zero]
  exact sq_pos_of_ne_zero (q⁻¹).ne_zero

/-! ### Any linearly ordered set of states -/

section States

variable {Ω Ω' : Type*} [LinearOrder Ω] [LinearOrder Ω']

/-- One exchange step on two neighbouring sites with states in `Ω`, on functions of the
state: `(T f)(a, b)` is the mean of `f` after one step from `(a, b)`. The two states are
exchanged with weight `1` if the larger is on the left and with weight `p` if it is on the
right; equal states stay. -/
def exchangeStep (p : K) (f : Ω → Ω → K) (a b : Ω) : K :=
  if b < a then f b a else if a < b then p * f b a + (1 - p) * f a b else f a b

theorem exchangeStep_const (p c : K) :
    exchangeStep p (fun _ _ : Ω => c) = fun _ _ => c := by
  funext a b
  simp only [exchangeStep]
  split_ifs <;> ring

/-- `T² = (1 − p)T + p`. -/
theorem exchangeStep_sq (p : K) (f : Ω → Ω → K) (a b : Ω) :
    exchangeStep p (exchangeStep p f) a b = (1 - p) * exchangeStep p f a b + p * f a b := by
  rcases lt_trichotomy a b with h | rfl | h
  · simp only [exchangeStep, h, h.not_gt, if_true, if_false]; ring
  · simp only [exchangeStep, lt_irrefl, if_false]; ring
  · simp only [exchangeStep, h, h.not_gt, if_true, if_false]; ring

/-- `σ = q·T` with `p = q⁻²` satisfies `σ² = (q − q⁻¹)σ + 1`. -/
theorem exchangeStep_quadratic (q : Kˣ) (f : Ω → Ω → K) (a b : Ω) :
    (q : K) * exchangeStep ((↑q⁻¹ : K) ^ 2)
        (fun c d => (q : K) * exchangeStep ((↑q⁻¹ : K) ^ 2) f c d) a b =
      ((q : K) - ↑q⁻¹) * ((q : K) * exchangeStep ((↑q⁻¹ : K) ^ 2) f a b) + f a b := by
  have e : (q : K) * ↑q⁻¹ = 1 := q.mul_inv
  have hl : exchangeStep ((↑q⁻¹ : K) ^ 2)
      (fun c d => (q : K) * exchangeStep ((↑q⁻¹ : K) ^ 2) f c d) a b =
      (q : K) * exchangeStep ((↑q⁻¹ : K) ^ 2) (exchangeStep ((↑q⁻¹ : K) ^ 2) f) a b := by
    simp only [exchangeStep]
    split_ifs <;> ring
  rw [hl, exchangeStep_sq]
  linear_combination (exchangeStep ((↑q⁻¹ : K) ^ 2) f a b * (1 - (q : K) * ↑q⁻¹ - 1) +
    f a b * ((q : K) * ↑q⁻¹ + 1)) * e

/-- The braid relation on three sites, for every `p` and every ordered set of states. -/
theorem exchangeStep_braid (p : K) (f : Ω → Ω → Ω → K) (a b c : Ω) :
    let T₁ : (Ω → Ω → Ω → K) → Ω → Ω → Ω → K :=
      fun g a b c => exchangeStep p (fun x y => g x y c) a b
    let T₂ : (Ω → Ω → Ω → K) → Ω → Ω → Ω → K := fun g a => exchangeStep p (g a)
    T₁ (T₂ (T₁ f)) a b c = T₂ (T₁ (T₂ f)) a b c := by
  intro T₁ T₂
  simp only [T₁, T₂]
  rcases lt_trichotomy a b with h | h | h <;> rcases lt_trichotomy b c with h' | h' | h' <;>
    rcases lt_trichotomy a c with h'' | h'' | h'' <;>
    first
    | (exfalso; order)
    | (try subst h
       try subst h'
       simp only [exchangeStep, *, lt_irrefl, not_lt_of_gt, if_true, if_false] <;> ring1)

/-- The part of the step that does not see the direction: `T + P T P = (1 − p) + (1 + p) P`
for the exchange `P` of the two sites. -/
theorem exchangeStep_add_swap (p : K) (f : Ω → Ω → K) (a b : Ω) :
    exchangeStep p f a b + exchangeStep p (fun x y => f y x) b a =
      (1 - p) * f a b + (1 + p) * f b a := by
  rcases lt_trichotomy a b with h | rfl | h
  · simp only [exchangeStep, h, h.not_gt, if_true, if_false]; ring
  · simp only [exchangeStep, lt_irrefl, if_false]; ring
  · simp only [exchangeStep, h, h.not_gt, if_true, if_false]; ring

/-- A monotone map of states carries the step to the step. The threshold maps
`a ↦ 1` if `s ≤ a` and `a ↦ 0` otherwise are the case `Ω' = {0, 1}`. -/
theorem exchangeStep_comp_monotone (p : K) {π : Ω → Ω'} (hπ : Monotone π) (f : Ω' → Ω' → K)
    (a b : Ω) :
    exchangeStep p (fun x y => f (π x) (π y)) a b = exchangeStep p f (π a) (π b) := by
  rcases lt_trichotomy a b with h | rfl | h
  · rcases (hπ h.le).lt_or_eq with h' | h'
    · simp only [exchangeStep, h, h.not_gt, h', h'.not_gt, if_true, if_false]
    · simp only [exchangeStep, h, h.not_gt, h', lt_irrefl, if_true, if_false]; ring
  · simp only [exchangeStep, lt_irrefl, if_false]
  · rcases (hπ h.le).lt_or_eq with h' | h'
    · simp only [exchangeStep, h, h', if_true]
    · simp only [exchangeStep, h, h', lt_irrefl, if_true, if_false]

/-- The threshold map at `s` is monotone. -/
theorem threshold_monotone (s : Ω) :
    Monotone (fun a : Ω => if s ≤ a then (1 : Fin 2) else 0) := by
  intro a b h
  by_cases ha : s ≤ a
  · simp only [ha, ha.trans h, if_true, le_refl]
  · simp only [ha, if_false, Fin.zero_le]

/-- With the two states `0` (empty) and `1` (one particle), the step on the two states with
one particle is the bond block: column `0` starts with the particle on the left. -/
theorem exchangeStep_eq_bondT (q : Kˣ) (f : Fin 2 → Fin 2 → K) :
    exchangeStep ((↑q⁻¹ : K) ^ 2) f 1 0 = bondT q 0 0 * f 1 0 + bondT q 1 0 * f 0 1 ∧
      exchangeStep ((↑q⁻¹ : K) ^ 2) f 0 1 = bondT q 0 1 * f 1 0 + bondT q 1 1 * f 0 1 := by
  simp [exchangeStep, bondT]

end States

/-! ### The gap to the target value -/

/-- R2 under the lattice-BGK reading: relaxation factor `λ = −q⁻²`,
`1/(1−λ) − ½ = (q²−1)/(2(q²+1))`. -/
theorem bgk_R2 (q : Kˣ) (h2 : IsUnit (2 : K)) (h1 : IsUnit ((q : K) ^ 2 + 1)) :
    Ring.inverse (1 - (-((↑q⁻¹ : K) ^ 2))) - Ring.inverse 2 =
      ((q : K) ^ 2 - 1) * Ring.inverse (2 * ((q : K) ^ 2 + 1)) := by
  obtain ⟨t, ht⟩ := h2
  obtain ⟨u, hu⟩ := h1
  have e : (q : K) * ↑q⁻¹ = 1 := q.mul_inv
  have hv : (1 : K) - -((↑q⁻¹ : K) ^ 2) = ↑(u * q⁻¹ ^ 2) := by
    rw [Units.val_mul, hu, Units.val_pow_eq_pow_val]
    linear_combination (-(q : K) * ↑q⁻¹ - 1) * e
  have ht' : (2 : K) * ↑t⁻¹ = 1 := by rw [← ht, Units.mul_inv]
  have hu' : ((q : K) ^ 2 + 1) * ↑u⁻¹ = 1 := by rw [← hu, Units.mul_inv]
  rw [hv, ← hu, ← ht, ← Units.val_mul, Ring.inverse_unit, Ring.inverse_unit, Ring.inverse_unit,
    mul_inv, mul_inv, inv_pow, inv_inv, Units.val_mul, Units.val_mul, Units.val_pow_eq_pow_val]
  linear_combination (-(↑u⁻¹ : K) * (q : K) ^ 2) * ht' + (↑t⁻¹ : K) * hu'

/-- Gap of the R2/BGK transport number to `ℏ_q/2 = (q−1)/(2q)`. -/
theorem gap_bgk_R2 (q : Kˣ) (h2 : IsUnit (2 : K)) (h1 : IsUnit ((q : K) ^ 2 + 1)) :
    ((q : K) ^ 2 - 1) * Ring.inverse (2 * ((q : K) ^ 2 + 1)) -
        ((q : K) - 1) * Ring.inverse (2 * (q : K)) =
      ((q : K) - 1) ^ 2 * Ring.inverse (2 * (q : K) * ((q : K) ^ 2 + 1)) := by
  obtain ⟨t, ht⟩ := h2
  obtain ⟨u, hu⟩ := h1
  have e : (q : K) * ↑q⁻¹ = 1 := q.mul_inv
  have hu' : ((q : K) ^ 2 + 1) * ↑u⁻¹ = 1 := by rw [← hu, Units.mul_inv]
  rw [← hu, ← ht, ← Units.val_mul, ← Units.val_mul, ← Units.val_mul, Ring.inverse_unit,
    Ring.inverse_unit, Ring.inverse_unit, mul_inv, mul_inv, mul_inv, mul_inv]
  simp only [Units.val_mul]
  linear_combination (-((q : K) ^ 2 - 1) * ↑t⁻¹ * ↑u⁻¹) * e +
    (((q : K) - 1) * ↑t⁻¹ * ↑q⁻¹) * hu'

/-- Gap of the R1/Poisson transport number `1/(q²+1)` to `1/(2q)`. -/
theorem gap_poisson_R1 (q : Kˣ) (h2 : IsUnit (2 : K)) (h1 : IsUnit ((q : K) ^ 2 + 1)) :
    Ring.inverse ((q : K) ^ 2 + 1) - Ring.inverse (2 * (q : K)) =
      -(((q : K) - 1) ^ 2 * Ring.inverse (2 * (q : K) * ((q : K) ^ 2 + 1))) := by
  obtain ⟨t, ht⟩ := h2
  obtain ⟨u, hu⟩ := h1
  have e : (q : K) * ↑q⁻¹ = 1 := q.mul_inv
  have ht' : (2 : K) * ↑t⁻¹ = 1 := by rw [← ht, Units.mul_inv]
  have hu' : ((q : K) ^ 2 + 1) * ↑u⁻¹ = 1 := by rw [← hu, Units.mul_inv]
  rw [← hu, ← ht, ← Units.val_mul, ← Units.val_mul, Ring.inverse_unit,
    Ring.inverse_unit, Ring.inverse_unit, mul_inv, mul_inv, mul_inv]
  simp only [Units.val_mul]
  linear_combination (-(↑u⁻¹ : K)) * ht' - (2 * ↑t⁻¹ * ↑u⁻¹ : K) * e + (↑t⁻¹ * ↑q⁻¹ : K) * hu'

/-- The gap is zero exactly when `(q − 1)² = 0`. -/
theorem gap_eq_zero_iff (q : Kˣ) (h2 : IsUnit (2 : K)) (h1 : IsUnit ((q : K) ^ 2 + 1)) :
    ((q : K) - 1) ^ 2 * Ring.inverse (2 * (q : K) * ((q : K) ^ 2 + 1)) = 0 ↔
      ((q : K) - 1) ^ 2 = 0 :=
  ((h2.mul q.isUnit).mul h1).ringInverse.mul_left_eq_zero

/-- In a reduced ring, for example in a field, the gap is non-zero away from the classical
point. -/
theorem gap_ne_zero [IsReduced K] (q : Kˣ) (h2 : IsUnit (2 : K))
    (h1 : IsUnit ((q : K) ^ 2 + 1)) (hq : (q : K) ≠ 1) :
    ((q : K) - 1) ^ 2 * Ring.inverse (2 * (q : K) * ((q : K) ^ 2 + 1)) ≠ 0 := fun h =>
  hq (sub_eq_zero.1 (IsNilpotent.eq_zero ⟨2, (gap_eq_zero_iff q h2 h1).1 h⟩))

/-! ### The whole statement -/

/-- A step with `0 ≤ p ≤ 1` keeps nonnegative functions nonnegative. -/
theorem exchangeStep_nonneg {Ω : Type*} [LinearOrder Ω] [LinearOrder K] [IsStrictOrderedRing K]
    {p : K} (h0 : 0 ≤ p) (h1 : p ≤ 1) {f : Ω → Ω → K} (hf : ∀ a b, 0 ≤ f a b) (a b : Ω) :
    0 ≤ exchangeStep p f a b := by
  simp only [exchangeStep]
  split_ifs
  · exact hf b a
  · exact add_nonneg (mul_nonneg h0 (hf b a)) (mul_nonneg (sub_nonneg.2 h1) (hf a b))
  · exact hf a b

/-- For a unit `q ≥ 1` of an ordered ring, `0 ≤ q⁻² ≤ 1`. -/
theorem inv_sq_mem_unit_interval [LinearOrder K] [IsStrictOrderedRing K] (q : Kˣ)
    (hq : 1 ≤ (q : K)) : 0 ≤ (↑q⁻¹ : K) ^ 2 ∧ (↑q⁻¹ : K) ^ 2 ≤ 1 := by
  have e : (q : K) * ↑q⁻¹ = 1 := q.mul_inv
  have h0 : 0 ≤ (↑q⁻¹ : K) := by
    by_contra! h
    exact absurd (mul_neg_of_pos_of_neg (zero_lt_one.trans_le hq) h) (by rw [e]; exact zero_le_one.not_gt)
  have h1 : (↑q⁻¹ : K) ≤ 1 := by
    calc (↑q⁻¹ : K) = 1 * ↑q⁻¹ := (one_mul _).symm
      _ ≤ q * ↑q⁻¹ := mul_le_mul_of_nonneg_right hq h0
      _ = 1 := e
  exact ⟨sq_nonneg _, pow_le_one₀ h0 h1⟩

/-- Over an ordered ring the bond block of `T` is not a square, because its determinant is
negative. So `T` is not the time-`t` map of a process with constant rates, which is the square of
the time-`t/2` map. -/
theorem bondT_ne_mul_self [LinearOrder K] [IsStrictOrderedRing K] (q : Kˣ) :
    ∀ S, S * S ≠ bondT q := fun S h => by
  have h1 := bond_det_neg q
  have h2 : (S * S).det = S.det * S.det := by simp
  rw [← h, h2] at h1
  exact (mul_self_nonneg S.det).not_gt h1

/-- **The Hecke crossing as one step of an exclusion process**, for sites whose states lie in any
linearly ordered set `Ω`, over any commutative ring `K` with a unit `q`. -/
theorem hecke_crossing_stochastic_tick (q : Kˣ) :
    -- the block on one particle at two sites
    ((bondT q 0 0 + bondT q 1 0 = 1 ∧ bondT q 0 1 + bondT q 1 1 = 1) ∧
      (bondT q).det = -((↑q⁻¹ : K) ^ 2) ∧
      ((q : K) • bondT q) * ((q : K) • bondT q) =
        ((q : K) - ↑q⁻¹) • ((q : K) • bondT q) + 1 ∧
      ∀ [LinearOrder K] [IsStrictOrderedRing K], ∀ S, S * S ≠ bondT q) ∧
    -- the step for any set of states
    (∀ {Ω : Type*} [LinearOrder Ω],
      (∀ c : K, exchangeStep ((↑q⁻¹ : K) ^ 2) (fun _ _ : Ω => c) = fun _ _ => c) ∧
      (∀ [LinearOrder K] [IsStrictOrderedRing K], 1 ≤ (q : K) → ∀ f : Ω → Ω → K,
        (∀ a b, 0 ≤ f a b) → ∀ a b, 0 ≤ exchangeStep ((↑q⁻¹ : K) ^ 2) f a b) ∧
      (∀ (f : Ω → Ω → K) (a b : Ω),
        (q : K) * exchangeStep ((↑q⁻¹ : K) ^ 2)
            (fun c d => (q : K) * exchangeStep ((↑q⁻¹ : K) ^ 2) f c d) a b =
          ((q : K) - ↑q⁻¹) * ((q : K) * exchangeStep ((↑q⁻¹ : K) ^ 2) f a b) + f a b) ∧
      (∀ (f : Ω → Ω → Ω → K) (a b c : Ω),
        let T₁ : (Ω → Ω → Ω → K) → Ω → Ω → Ω → K :=
          fun g a b c => exchangeStep ((↑q⁻¹ : K) ^ 2) (fun x y => g x y c) a b
        let T₂ : (Ω → Ω → Ω → K) → Ω → Ω → Ω → K :=
          fun g a => exchangeStep ((↑q⁻¹ : K) ^ 2) (g a)
        T₁ (T₂ (T₁ f)) a b c = T₂ (T₁ (T₂ f)) a b c) ∧
      (∀ (f : Ω → Ω → K) (a b : Ω),
        exchangeStep ((↑q⁻¹ : K) ^ 2) f a b +
            exchangeStep ((↑q⁻¹ : K) ^ 2) (fun x y => f y x) b a =
          (1 - (↑q⁻¹ : K) ^ 2) * f a b + (1 + (↑q⁻¹ : K) ^ 2) * f b a) ∧
      ∀ {Ω' : Type*} [LinearOrder Ω'] (π : Ω → Ω'), Monotone π → ∀ (f : Ω' → Ω' → K) (a b : Ω),
        exchangeStep ((↑q⁻¹ : K) ^ 2) (fun x y => f (π x) (π y)) a b =
          exchangeStep ((↑q⁻¹ : K) ^ 2) f (π a) (π b)) ∧
    -- with two states it is the block above
    (∀ f : Fin 2 → Fin 2 → K,
      exchangeStep ((↑q⁻¹ : K) ^ 2) f 1 0 = bondT q 0 0 * f 1 0 + bondT q 1 0 * f 0 1 ∧
        exchangeStep ((↑q⁻¹ : K) ^ 2) f 0 1 = bondT q 0 1 * f 1 0 + bondT q 1 1 * f 0 1) ∧
    -- the two numbers
    (IsUnit (2 : K) → IsUnit ((q : K) ^ 2 + 1) →
      Ring.inverse (1 - (-((↑q⁻¹ : K) ^ 2))) - Ring.inverse 2 =
          ((q : K) ^ 2 - 1) * Ring.inverse (2 * ((q : K) ^ 2 + 1)) ∧
        ((q : K) ^ 2 - 1) * Ring.inverse (2 * ((q : K) ^ 2 + 1)) -
            ((q : K) - 1) * Ring.inverse (2 * (q : K)) =
          ((q : K) - 1) ^ 2 * Ring.inverse (2 * (q : K) * ((q : K) ^ 2 + 1)) ∧
        (((q : K) - 1) ^ 2 * Ring.inverse (2 * (q : K) * ((q : K) ^ 2 + 1)) = 0 ↔
          ((q : K) - 1) ^ 2 = 0)) :=
  ⟨⟨bondT_col_sums q, bond_det q, bond_quadratic q, bondT_ne_mul_self q⟩,
    fun {_} _ => ⟨fun c => exchangeStep_const _ c,
      fun hq _ hf => exchangeStep_nonneg (inv_sq_mem_unit_interval q hq).1
        (inv_sq_mem_unit_interval q hq).2 hf,
      exchangeStep_quadratic q, exchangeStep_braid _, exchangeStep_add_swap _,
      fun _ hπ f => exchangeStep_comp_monotone _ hπ f⟩,
    exchangeStep_eq_bondT q, fun h2 h1 => ⟨bgk_R2 q h2 h1, gap_bgk_R2 q h2 h1,
      gap_eq_zero_iff q h2 h1⟩⟩

end QOU.FluidDynamics.HeckeStochasticTick
