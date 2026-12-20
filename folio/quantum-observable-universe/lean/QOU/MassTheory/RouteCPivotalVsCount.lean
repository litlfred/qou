import Mathlib.Tactic

/-!
# Route C step 2 — the pivotal Markov parameter against the count-shaped one

Bean `qou-8uxw` (route C of the binding-gap survey,
`docs/audits/2026-09-05-binding-gap-groupoids-derived-categories-full-tower.md` §7d).
Route C step 1 showed the order-zero cross term is a Burnside fixed-point count.
Step 2 asks whether the framework's *q*-deformation of that count is itself an
unweighted count (a groupoid cardinality in the Baez–Hoffnung–Walker sense).

On the spin-½ tensor space `V^{⊗n}` with the §7a R-matrix (eigenvalues `q` on
`Sym²`, `−q⁻¹` on `Λ²`) there are two natural normalised traces of a single
crossing:

* the **pivotal** one, `K = diag(q, q⁻¹)` inserted on every strand — the
  framework's convention D, `zD q = q³ / (q² + 1)`;
* the **ordinary** one, no weight — the count-shaped reading,
  `zJ q = (3q − q⁻¹) / 4`.

This file carries the three algebraic facts the probe
`computations/probes/route_c_step2_pivotal_vs_count_probe.py` measures, stated
over a generic field so nothing archimedean enters:

1. `zJ_sub_zD` — the exact difference `zJ − zD = −(q² − 1)² / (4q(q² + 1))`, so
   the two agree at `q = 1` **and to first order** (double root) and split at
   second order;
2. `zJ_eq_zD_iff` — they coincide iff `q² = 1`;
3. `ordinary_partial_trace_scalar_iff` — the mechanism: the unweighted partial
   trace of the R-matrix over the closed strand is `diag(2q − q⁻¹, q)`, and
   that is scalar iff `q² = 1`.  A trace on `V^{⊗n}` is a Markov trace iff
   that partial trace is scalar, so the ordinary trace is not a Markov trace
   away from `q = ±1` — the framework's q-count is the K-weighted count.

The partial-trace matrix itself is computed in the probe (it is a 2×2
calculation); what is proved here is the scalar-iff-`q² = 1` step, which is the
step a numerical evaluation at one `q` cannot establish.

Base ring: a generic `[CommRing K] [Invertible (2 : K)]`; the units `q : Kˣ`
and `u : Kˣ` witnessing `q² + 1` carry the two denominators, and `[NoZeroDivisors K]`
supplies the zero-product converse. No `ℝ`.
-/

namespace QOU.Mass.RouteCPivotalVsCount

variable {K : Type*} [CommRing K]

/-- Convention-D (pivotal) Markov parameter on spin-½: `q³ / (q² + 1)`, with `u : Kˣ`
witnessing `q² + 1`. -/
def zD (q u : Kˣ) : K := (q : K) ^ 3 * (↑u⁻¹ : K)

/-- Ordinary-trace (count-shaped) Markov parameter on spin-½: `(3q − q⁻¹) / 4`. -/
def zJ [Invertible (2 : K)] (q : Kˣ) : K :=
  (3 * (q : K) - (↑q⁻¹ : K)) * ⅟(2 : K) ^ 2

/-- The exact difference: a double root at `q = 1` (and at `q = −1`), so the two
parameters share value and slope there and part at second order. -/
theorem zJ_sub_zD [Invertible (2 : K)] (q u : Kˣ) (hu : (u : K) = (q : K) ^ 2 + 1) :
    zJ q - zD q u =
      -((q : K) ^ 2 - 1) ^ 2 * (⅟(2 : K) ^ 2 * (↑q⁻¹ : K) * (↑u⁻¹ : K)) := by
  unfold zJ zD
  calc (3 * (q : K) - (↑q⁻¹ : K)) * ⅟(2 : K) ^ 2 - (q : K) ^ 3 * (↑u⁻¹ : K)
      = (3 * (q : K) * ((q : K) * (↑q⁻¹ : K)) - (↑q⁻¹ : K)) *
          ⅟(2 : K) ^ 2 * ((u : K) * (↑u⁻¹ : K)) -
          (q : K) ^ 3 * ((q : K) * (↑q⁻¹ : K)) * (((2 : K) * ⅟(2 : K)) ^ 2) * (↑u⁻¹ : K) := by
        rw [q.mul_inv, u.mul_inv, mul_invOf_self]
        ring
    _ = -((q : K) ^ 2 - 1) ^ 2 * (⅟(2 : K) ^ 2 * (↑q⁻¹ : K) * (↑u⁻¹ : K)) := by
        rw [hu]
        ring

/-- Both parameters are `1/2` (`⅟2`) at `q = 1` (`u = 2`). -/
theorem zD_one [Invertible (2 : K)] :
    zD (1 : Kˣ) (unitOfInvertible (2 : K)) = ⅟(2 : K) := by
  unfold zD
  have h2 : (↑((unitOfInvertible (2 : K))⁻¹) : K) = ⅟(2 : K) := rfl
  rw [Units.val_one, h2, one_pow, one_mul]

theorem zJ_one [Invertible (2 : K)] : zJ (1 : Kˣ) = ⅟(2 : K) := by
  unfold zJ
  have h1 : (↑((1 : Kˣ)⁻¹) : K) = 1 := rfl
  rw [Units.val_one, h1]
  linear_combination ⅟(2 : K) * mul_invOf_self (2 : K)

/-- The two parameters coincide iff `q² = 1`. -/
theorem zJ_eq_zD_iff [NoZeroDivisors K] [Invertible (2 : K)]
    (q u : Kˣ) (hu : (u : K) = (q : K) ^ 2 + 1) :
    zJ q = zD q u ↔ (q : K) ^ 2 = 1 := by
  rw [← sub_eq_zero, zJ_sub_zD q u hu]
  constructor
  · intro h
    have hmul := congrArg (fun x => x * (4 * (q : K) * (u : K))) h
    simp only [zero_mul] at hmul
    have h0 : -((q : K) ^ 2 - 1) ^ 2 = 0 := by
      calc -((q : K) ^ 2 - 1) ^ 2
          = -((q : K) ^ 2 - 1) ^ 2 * (((2 : K) * ⅟(2 : K)) ^ 2) *
              ((↑q⁻¹ : K) * (q : K)) * ((↑u⁻¹ : K) * (u : K)) := by
              rw [mul_invOf_self, q.inv_mul, u.inv_mul, one_pow, mul_one, mul_one, mul_one]
        _ = (-((q : K) ^ 2 - 1) ^ 2 * (⅟(2 : K) ^ 2 * (↑q⁻¹ : K) * (↑u⁻¹ : K))) *
              (4 * (q : K) * (u : K)) := by ring
        _ = 0 := hmul
    have hsq : ((q : K) ^ 2 - 1) ^ 2 = 0 := by linear_combination -h0
    exact sub_eq_zero.mp (pow_eq_zero_iff (n := 2) (by norm_num) |>.mp hsq)
  · intro h
    rw [h]
    ring

/-- The unweighted partial trace of the R-matrix over the closed strand is
`diag(2q − q⁻¹, q)` (computed in the probe); it is scalar iff its two diagonal
entries agree, i.e. iff `q² = 1`. This is the step that makes the ordinary
trace fail the Markov property away from `q = ±1`. -/
theorem ordinary_partial_trace_scalar_iff (q : Kˣ) :
    2 * (q : K) - (↑q⁻¹ : K) = (q : K) ↔ (q : K) ^ 2 = 1 := by
  constructor
  · intro h
    have h' : (q : K) = (↑q⁻¹ : K) := by linear_combination h
    calc (q : K) ^ 2 = (q : K) * (q : K) := sq (q : K)
      _ = (q : K) * (↑q⁻¹ : K) := by rw [← h']
      _ = 1 := q.mul_inv
  · intro h
    have hinv : (↑q⁻¹ : K) = (q : K) := by
      calc (↑q⁻¹ : K) = (↑q⁻¹ : K) * (q : K) ^ 2 := by rw [h, mul_one]
        _ = ((↑q⁻¹ : K) * (q : K)) * (q : K) := by ring
        _ = (q : K) := by rw [q.inv_mul, one_mul]
    rw [hinv]
    ring

/-- **Agreement of `zJ` and `zD` at `q = 1` (`qou-7p7d`).** -/
theorem zJ_one_eq_zD_one [Invertible (2 : K)] :
    zJ (1 : Kˣ) = zD (1 : Kˣ) (unitOfInvertible (2 : K)) := by
  rw [zJ_one, zD_one]

end QOU.Mass.RouteCPivotalVsCount
