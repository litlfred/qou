import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Abel

/-!
# The lattice `A₄*` as histories on four links

`A₄*` is `ℤ⁵` modulo the diagonal. Read the fifth coordinate as time. Then

* `clock` (`4 m₅ - (m₁ + m₂ + m₃ + m₄)`) is well defined on classes; each of the first four links
  moves it by one unit, the fifth by four the other way (`clock_link`, `clock_fifth`);
* `exists_unique_history`: every class has exactly one representative with `m₅ = 0`, that is, a
  count of how often each of four links was used. The clock is minus the total count
  (`clock_history`);
* `same_time_iff`: two histories are at the same time iff their difference is a loop current on the
  four links (sum zero).

For the field equation on `A₄*`:

* `symbol_split`: with one phase `s i` for each of the four links (product one is not needed for the
  identity) and time factor `z`, the Laplacian symbol is a rest part plus a hop part;
* `hop_quadratic`: for small phases (`s = 1 + ε a + ε² b`, `ε³ = 0`, sum of `a` zero and inverse
  pairs) the hop part is a multiple of `∑ a i ^ 2`: motion is isotropic at long wavelength;
* `pole_shift`: along the walls of a root, a hop term `ℓ` moves the pole `q` to `z` with
  `(z - q) (1 - q⁻¹ z⁻¹) = ℓ`, exactly.
-/

set_option autoImplicit false

namespace HistoryLattice

/-- Four times the fifth coordinate minus the sum of the first four. -/
def clock (m : Fin 4 → ℤ) (t : ℤ) : ℤ := 4 * t - ∑ i, m i

/-- The clock does not see the diagonal. -/
theorem clock_diag (m : Fin 4 → ℤ) (t k : ℤ) : clock (fun i => m i + k) (t + k) = clock m t := by
  simp only [clock, Fin.sum_univ_four]; ring

theorem clock_link (m : Fin 4 → ℤ) (t : ℤ) (j : Fin 4) :
    clock (m + Pi.single j 1) t = clock m t - 1 := by
  simp only [clock, Pi.add_apply, Finset.sum_add_distrib, Finset.sum_pi_single', Finset.mem_univ,
    if_true]; ring

theorem clock_fifth (m : Fin 4 → ℤ) (t : ℤ) : clock m (t + 1) = clock m t + 4 := by
  simp only [clock]; ring

/-- **Every point of `A₄*` is one history on four links.** -/
theorem exists_unique_history (m : Fin 4 → ℤ) (t : ℤ) :
    ∃! h : Fin 4 → ℤ, ∃ k : ℤ, (∀ i, h i = m i + k) ∧ 0 = t + k := by
  refine ⟨fun i => m i - t, ⟨-t, fun i => by ring, by ring⟩, ?_⟩
  rintro h ⟨k, hk, h0⟩
  funext i
  rw [hk i]; linear_combination -h0

theorem clock_history (h : Fin 4 → ℤ) : clock h 0 = -∑ i, h i := by simp [clock]

/-- **Places at one time are the loop currents.** -/
theorem same_time_iff (h h' : Fin 4 → ℤ) : clock h 0 = clock h' 0 ↔ ∑ i, (h i - h' i) = 0 := by
  rw [clock_history, clock_history, Finset.sum_sub_distrib]
  constructor <;> intro e
  · linear_combination -e
  · linear_combination -e

section Symbol

variable {R : Type*} [CommRing R]

/-- Symbol of the Laplacian of `A₄*`: links `z' s i` for `i < 4` and `z ^ 4`. -/
def symbol (z z' : R) (s s' : Fin 4 → R) : R :=
  10 - (z ^ 4 + z' ^ 4) - ∑ i, (z' * s i + z * s' i)

def rest (z z' : R) : R := 10 - (z ^ 4 + z' ^ 4) - 4 * (z + z')

def hop (z z' : R) (s s' : Fin 4 → R) : R := ∑ i, (z' * (1 - s i) + z * (1 - s' i))

theorem symbol_split (z z' : R) (s s' : Fin 4 → R) :
    symbol z z' s s' = rest z z' + hop z z' s s' := by
  simp only [symbol, rest, hop, Fin.sum_univ_four]; ring

/-- For link phases `1 + ε a + ε² b` with inverse `1 - ε a + ε² (a² - b)` and `ε³ = 0`: with
`∑ a = 0`, the hop part is second order. It is isotropic if `2 b = a²`, as for `s = exp (ε a)`. -/
theorem hop_quadratic (z z' ε : R) (a b : Fin 4 → R) (ha : ∑ i, a i = 0)
    (hb : ∀ i, 2 * b i = a i ^ 2) :
    2 * hop z z' (fun i => 1 + ε * a i + ε ^ 2 * b i) (fun i => 1 - ε * a i + ε ^ 2 * b i)
      = -(ε ^ 2 * (z + z') * ∑ i, a i ^ 2) := by
  simp only [hop, Fin.sum_univ_four] at *
  linear_combination (2 * ε * (z - z')) * ha - ε ^ 2 * (z + z') * (hb 0 + hb 1 + hb 2 + hb 3)

/-- **Exact shift of the pole.** -/
theorem pole_shift (q q' z z' l : R) (hq : q * q' = 1) (hz : z * z' = 1)
    (h : z + z' = q + q' + l) : (z - q) * (1 - q' * z') = l := by
  linear_combination h - q' * hz + z' * hq

end Symbol

end HistoryLattice
