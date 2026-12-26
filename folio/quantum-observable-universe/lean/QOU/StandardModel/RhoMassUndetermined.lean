import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

set_option autoImplicit false

/-!
# The chiral sum rules leave the rho mass undetermined

The relations used to pass from the pion decay constant to the rho mass are the two Weinberg sum
rules, the splitting `m_a1² = 2 m_rho²`, vector dominance `g_rho F_V = m_rho` and the KSRF relation.
All of them involve only squares, so they are stated here for the squares:

* `f` for `f_pi²`, `V` for `F_V²`, `A` for `F_A²`,
* `M` for `m_rho²`, `N` for `m_a1²`, `G` for `g_rho²`.

## Results

* `ChiralRelations.family`: for every `f` and every `G` the relations have the solution
  `A = f`, `V = 2 f`, `M = 2 G f`, `N = 4 G f`. The coupling is free.
* `rho_mass_not_function_of_decay_constant`: no function of `f` gives `M` on all positive solutions.
* `onset_eq_of_first_moment`, `duality_fixes_rho_mass`: the relations fix `M` once two further premises
  are added, a sharp continuum onset `S` common to both channels and the factorised dimension-six
  condensate with ratio `-28 : 44`. Then `48 S (25 M² - 6 S²) = 0` with `S = p f`, `p` standing for
  `(4 pi)²`.
* `scale_lock_incompatible_with_duality`: the alternative premise `m_a1² = (4 pi)² f_pi²` contradicts
  those two premises: together they force `12 S³ = 0`.
-/

namespace QOU.StandardModel.RhoMassUndetermined

/-- The two Weinberg sum rules, the axial splitting, vector dominance and KSRF, for the squares. -/
structure ChiralRelations {R : Type*} [CommRing R] (f V A M N G : R) : Prop where
  /-- First Weinberg sum rule. -/
  wsr1 : V = A + f
  /-- Second Weinberg sum rule. -/
  wsr2 : M * V = N * A
  /-- Axial splitting. -/
  split : N = 2 * M
  /-- Vector dominance, squared. -/
  vmd : G * V = M
  /-- KSRF. -/
  ksrf : M = 2 * G * f

section CommRing

variable {R : Type*} [CommRing R]

/-- Every coupling `G` is allowed at every decay constant `f`. -/
theorem ChiralRelations.family (f G : R) :
    ChiralRelations f (2 * f) f (2 * G * f) (4 * G * f) G where
  wsr1 := by ring
  wsr2 := by ring
  split := by ring
  vmd := by ring
  ksrf := by ring

/-- First moment of the vector channel with KSRF value `V = 2 f`: the onset is `S = p f`, up to the
factor `4`. The hypothesis is `2 V = (4/3) (3/p) S` with the denominator cleared. -/
theorem onset_eq_of_first_moment {f V S p : R} (hV : V = 2 * f) (h1 : 2 * p * V = 4 * S) :
    4 * (S - p * f) = 0 := by
  subst hV
  linear_combination -h1

/-- Dimension-six moments of the two channels at a common onset `S = p f`, with condensate terms in the
ratio `-28 : 44`, fix the rho mass: `48 S (25 M² - 6 S²) = 0`. -/
theorem duality_fixes_rho_mass {f V A M N G S p Y : R} (h : ChiralRelations f V A M N G)
    (hA : A = f) (hS : S = p * f)
    (hV3 : 6 * p * V * M ^ 2 - 4 * S ^ 3 = -28 * Y)
    (hA3 : 6 * p * A * N ^ 2 - 4 * S ^ 3 = 44 * Y) :
    48 * S * (25 * M ^ 2 - 6 * S ^ 2) = 0 := by
  have hV : V = 2 * f := by rw [h.wsr1, hA]; ring
  have hN := h.split
  subst hN hA
  rw [hV] at hV3
  subst hS
  linear_combination 44 * hV3 + 28 * hA3

/-- The scale lock `N = S` (`m_a1 = 4 pi f_pi`) and the duality premises together force `12 S³ = 0`. -/
theorem scale_lock_incompatible_with_duality {f V A M N G S p Y : R}
    (h : ChiralRelations f V A M N G) (hA : A = f) (hS : S = p * f)
    (hV3 : 6 * p * V * M ^ 2 - 4 * S ^ 3 = -28 * Y)
    (hA3 : 6 * p * A * N ^ 2 - 4 * S ^ 3 = 44 * Y) (hlock : N = S) :
    12 * S ^ 3 = 0 := by
  have hd := duality_fixes_rho_mass h hA hS hV3 hA3
  have hM : 2 * M = S := by rw [← h.split, hlock]
  linear_combination hd - 300 * S * (2 * M + S) * hM

end CommRing

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- No function of the decay constant returns the rho mass on all positive solutions: at `f = 1` the
couplings `1` and `2` give `M = 2` and `M = 4`. -/
theorem rho_mass_not_function_of_decay_constant :
    ¬ ∃ φ : R → R, ∀ f V A M N G : R, 0 < f → 0 < G → ChiralRelations f V A M N G → M = φ f := by
  rintro ⟨φ, hφ⟩
  have h1 := hφ 1 _ _ _ _ 1 one_pos one_pos (ChiralRelations.family 1 1)
  have h2 := hφ 1 _ _ _ _ 2 one_pos two_pos (ChiralRelations.family 1 2)
  linarith

end Ordered

end QOU.StandardModel.RhoMassUndetermined
