import HeckeTemperleyLieb.SchurWeyl.HeckeAlgebra
import Mathlib.GroupTheory.FreeGroup.Basic
import Mathlib.RingTheory.Ideal.Basic

/-!
# Every braid has the top confinement level

Let `e λ` be nonzero idempotents of a ring `A` that commute with everything, such as the central
primitive idempotents of the Hecke algebra at generic `q`, and give each an energy `E λ` in a linear
order. `confinementIdeal c` consists of the elements whose component `x * e λ` is `0` for every `λ`
of energy greater than `c`; when the `e λ` add up to `1` it is the sum of the blocks of energy at
most `c`. The confinement level of an element is the least level at which it lies in this increasing
family of ideals.

A braid acts by an invertible element, and an ideal that contains an invertible element is
everything. So the image of a braid lies in `confinementIdeal c` exactly when `c` bounds all the
energies (`braid_mem_iff`), and all braids on `n + 1` strands have the same level
(`braid_mem_iff_braid_mem`).
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.ConfinementLevelOfBraids

section Ring

variable {A ι V : Type*} [Ring A] [LinearOrder V] (e : ι → A) (E : ι → V)

/-- The elements whose components in the blocks of energy greater than `c` are `0`. -/
def confinementIdeal (c : V) : Ideal A where
  carrier := {x | ∀ i, c < E i → x * e i = 0}
  add_mem' hx hy i h := by rw [add_mul, hx i h, hy i h, add_zero]
  zero_mem' i _ := zero_mul _
  smul_mem' a x hx i h := by rw [smul_eq_mul, mul_assoc, hx i h, mul_zero]

theorem confinementIdeal_mono {c d : V} (h : c ≤ d) :
    confinementIdeal e E c ≤ confinementIdeal e E d :=
  fun _ hx i hi => hx i (h.trans_lt hi)

/-- When the central idempotents are orthogonal and add up to `1`, the ideal is the sum of the
blocks of energy at most `c`: `x` lies in it exactly when `x` is the sum of those components. -/
theorem mem_iff_eq_sum [Fintype ι] (hsum : ∑ i, e i = 1) (horth : ∀ i j, i ≠ j → e i * e j = 0)
    (c : V) (x : A) :
    x ∈ confinementIdeal e E c ↔ x = ∑ i with E i ≤ c, x * e i := by
  constructor
  · intro hx
    rw [Finset.sum_filter_of_ne fun i _ hi => not_lt.1 fun h => hi (hx i h), ← Finset.mul_sum, hsum,
      mul_one]
  · intro hx i hi
    rw [hx, Finset.sum_mul]
    refine Finset.sum_eq_zero fun j hj => ?_
    rw [mul_assoc, horth j i (fun h => not_lt.2 (Finset.mem_filter.1 hj).2 (h ▸ hi)), mul_zero]

/-- **An invertible element lies in the ideal of level `c` exactly when `c` bounds every
energy.** -/
theorem mem_iff_of_isUnit (he : ∀ i, e i ≠ 0) {x : A} (hx : IsUnit x) (c : V) :
    x ∈ confinementIdeal e E c ↔ ∀ i, E i ≤ c := by
  constructor
  · intro h i
    by_contra hi
    exact he i ((hx.mul_right_eq_zero).1 (h i (not_le.1 hi)))
  · exact fun h i hi => absurd (h i) (not_le.2 hi)

end Ring

variable {K : Type*} [CommRing K] (q qi : K) (hqi : q * qi = 1) (n : ℕ)

/-- The action of braid words: the letter `i` acts by the generator `σ_i`, which is invertible. -/
def braidWord : FreeGroup (Fin n) →* (Hecke K q qi n)ˣ :=
  FreeGroup.lift fun i => Hecke.σUnit K q qi n hqi i

variable {ι V : Type*} [LinearOrder V] (e : ι → Hecke K q qi n) (he : ∀ i, e i ≠ 0) (E : ι → V)

include he

/-- **A braid lies in the ideal of level `c` exactly when `c` bounds every energy.** -/
theorem braid_mem_iff (w : FreeGroup (Fin n)) (c : V) :
    (braidWord q qi hqi n w : Hecke K q qi n) ∈ confinementIdeal e E c ↔ ∀ i, E i ≤ c :=
  mem_iff_of_isUnit e E he (Units.isUnit _) c

/-- **All braids on the same number of strands have the same confinement level.** -/
theorem braid_mem_iff_braid_mem (w w' : FreeGroup (Fin n)) (c : V) :
    (braidWord q qi hqi n w : Hecke K q qi n) ∈ confinementIdeal e E c
      ↔ (braidWord q qi hqi n w' : Hecke K q qi n) ∈ confinementIdeal e E c :=
  (braid_mem_iff q qi hqi n e he E w c).trans (braid_mem_iff q qi hqi n e he E w' c).symm

end QOU.SchurWeyl.ConfinementLevelOfBraids
