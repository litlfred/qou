import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The shell energy of evenly spread bands, and the proton-neutron cross term

* `band_law`: levels spread evenly over bands of capacity `Ω` leave the shell energy
  `(gap) m (Ω - m) / (2 Ω)` above the smooth parabola through the closures.  The parabolic shape
  and the amplitude `Ω * gap / 12` in front of `6 f (1 - f)` are therefore not free.
* `zero_at_closure`: that energy is zero at a closure.  The tabulated form `1 - 6 f (1 - f)` is the
  same shape moved by a constant (`tabulated_shape_sum`).
* `growing_law`, `skew_eq_four_growth`: when the capacity grows by the fraction `r` per shell, the
  coefficient of `f (1 - f) (1 - 2 f)` is `4 r` to first order.  A coefficient of 4 would need
  shells that double in size at each step.
* `closed_shell_quadrupole`, `quanta_product`, `shared_volume_cross`: protons and neutrons that
  share one volume are coupled through the product of their quadrupole quanta, with a strength
  fixed by the number of quanta, and a full shell does not contribute.

Everything holds over a commutative ring, with denominators cleared.  Not claimed: that the levels
of the model are evenly spread, or any value of the level parameters.  No measured value enters.
-/

open Finset

namespace QOU.MassTheory.BandShellLaw

variable {R : Type*} [CommRing R]

/-- Twice `Ω` times the height of level `i` in band `c`: band centres `ω` apart, levels spread
evenly over a width `w`. -/
def level (Ω : ℕ) (ω w : R) (c i : ℕ) : R :=
  Ω * ω * (2 * c + 1) + w * (2 * i + 1 - Ω)

/-- The lowest `c * Ω + m` levels: `c` full bands and `m` levels of the next one. -/
def energy (Ω : ℕ) (ω w : R) (c m : ℕ) : R :=
  (∑ k ∈ range c, ∑ i ∈ range Ω, level Ω ω w k i) + ∑ i ∈ range m, level Ω ω w c i

theorem sum_level (Ω : ℕ) (ω w : R) (c m : ℕ) :
    ∑ i ∈ range m, level Ω ω w c i = m * (Ω * ω * (2 * c + 1)) + w * (m * (m - Ω)) := by
  induction m with
  | zero => simp
  | succ m ih => rw [sum_range_succ, ih, level]; push_cast; ring

theorem closed_bands (Ω : ℕ) (ω w : R) (c : ℕ) :
    ∑ k ∈ range c, ∑ i ∈ range Ω, level Ω ω w k i = ω * (c * Ω) ^ 2 := by
  induction c with
  | zero => simp
  | succ c ih => rw [sum_range_succ, ih, sum_level]; push_cast; ring

/-- **Band law.** The exact energy minus the smooth parabola through the closures is the gap
`ω - w` times `m (Ω - m)`. -/
theorem band_law (Ω : ℕ) (ω w : R) (c m : ℕ) :
    energy Ω ω w c m - ω * ((c * Ω + m : ℕ) : R) ^ 2 = (ω - w) * (m * (Ω - m)) := by
  rw [energy, closed_bands, sum_level]; push_cast; ring

/-- The shell energy is zero at each closure, whatever the gap. -/
theorem zero_at_closure (Ω : ℕ) (ω w : R) (c : ℕ) :
    energy Ω ω w c 0 - ω * ((c * Ω + 0 : ℕ) : R) ^ 2 = 0 := by
  rw [band_law]; simp

/-- The tabulated shape `Ω² - 6 m (Ω - m)` sums to `Ω` over a band: it is the band law moved by a
constant, so that its mean is zero up to `1/Ω²`. -/
theorem tabulated_shape_sum (Ω : ℕ) :
    ∑ m ∈ range Ω, ((Ω : R) ^ 2 - 6 * ((m : R) * (Ω - m))) = (Ω : R) := by
  have h : ∀ n : ℕ, ∑ m ∈ range n, ((Ω : R) ^ 2 - 6 * ((m : R) * (Ω - m)))
      = (n : R) * Ω ^ 2 - 3 * Ω * ((n : R) * (n - 1)) + (n : R) * (n - 1) * (2 * n - 1) := by
    intro n
    induction n with
    | zero => simp
    | succ n ih => rw [sum_range_succ, ih]; push_cast; ring
  rw [h]; ring

/-! ### Shells whose capacity grows -/

/-- Six times the energy of `c` full shells of capacity `a + b k` at heights `2 k + 1`. -/
theorem growing_closed (a b : R) (c : ℕ) :
    6 * ∑ k ∈ range c, (a + b * k) * (2 * k + 1)
      = 6 * a * c ^ 2 + b * (4 * c ^ 3 - 3 * c ^ 2 - c) := by
  induction c with
  | zero => simp
  | succ c ih => rw [sum_range_succ, mul_add, ih]; push_cast; ring

/-- The smooth energy: the polynomial of `growing_closed` at any point `x`. -/
def smooth (a b x : R) : R := 6 * a * x ^ 2 + b * (4 * x ^ 3 - 3 * x ^ 2 - x)

/-- **Growing shells.** `s` runs from 0 to 1 across shell `c`, and
`2 (a + b c) s + b s (s - 1)` is twice the number of particles in it. -/
theorem growing_law (a b c s : R) :
    3 * (2 * c + 1) * (2 * (a + b * c) * s + b * (s * (s - 1)))
        - (smooth a b (c + s) - smooth a b c)
      = 6 * (a + b * c) * (s * (1 - s)) - 2 * b * (s * (1 - s) * (1 - 2 * s)) := by
  unfold smooth; ring

/-- **The skew is four times the growth.** To first order (`ε² = 0`), for shells growing by the
fraction `2 ε`, the law in the filled fraction `f` is the tabulated form, with amplitudes
`1 - ε` and `1 + ε` at the two closures and skew coefficient `4 * (2 ε)`. -/
theorem skew_eq_four_growth (ε f s : R) (hε : ε ^ 2 = 0) (hs : s = f + ε * (f * (1 - f))) :
    6 * (s * (1 - s)) - 2 * (2 * ε) * (s * (1 - s) * (1 - 2 * s))
      = ((1 - f) * (1 - ε) + f * (1 + ε)) * (6 * (f * (1 - f)))
        + 4 * (2 * ε) * (f * (1 - f) * (1 - 2 * f)) := by
  subst hs
  linear_combination
    (-6 * (f * (1 - f)) ^ 2 + 8 * (f * (1 - f)) ^ 2 - 4 * (f * (1 - f)) * (1 - 2 * f) ^ 2
      + ε * (12 * (f * (1 - f)) ^ 2 * (1 - 2 * f)) - ε ^ 2 * (8 * (f * (1 - f)) ^ 3)) * hε

/-- `s` and `f` count the same particles to first order. -/
theorem fraction_of_coordinate (ε f s : R) (hε : ε ^ 2 = 0) (hs : s = f + ε * (f * (1 - f))) :
    s + ε * (s * (s - 1)) = f := by
  subst hs
  linear_combination (f * (1 - f) * (2 * f - 1) + ε * (f * (1 - f)) ^ 2) * hε

/-! ### Protons and neutrons in one oscillator -/

/-- The quadrupole quanta of a full `j`-shell add to zero (`2 j + 1 = 2 n`). -/
theorem closed_shell_quadrupole (n : ℕ) :
    ∑ i ∈ range n, ((4 * (n : R) ^ 2 - 1) - 3 * (2 * (i : R) + 1) ^ 2) = 0 := by
  have h : ∀ k : ℕ, ∑ i ∈ range k, ((4 * (n : R) ^ 2 - 1) - 3 * (2 * (i : R) + 1) ^ 2)
      = 4 * (k : R) * ((n : R) ^ 2 - (k : R) ^ 2) := by
    intro k
    induction k with
    | zero => simp
    | succ k ih => rw [sum_range_succ, ih]; push_cast; ring
  rw [h]; ring

/-- Quanta `L - t, L - t, L + 2 t` on the three axes: at fixed volume the energy is three times
the cube root of this product, so `t` enters first through `-3 L t²`. -/
theorem quanta_product (L t : R) :
    (L - t) ^ 2 * (L + 2 * t) = L ^ 3 - 3 * L * t ^ 2 + 2 * t ^ 3 := by ring

/-- **Cross term.** With `t = p + n` from protons and neutrons, what the shared volume adds beyond
the two separate gains is `6 L p n`: its strength is fixed by `L`. -/
theorem shared_volume_cross (L p n : R) :
    3 * L * (p + n) ^ 2 - (3 * L * p ^ 2 + 3 * L * n ^ 2) = 6 * L * (p * n) := by ring

end QOU.MassTheory.BandShellLaw
