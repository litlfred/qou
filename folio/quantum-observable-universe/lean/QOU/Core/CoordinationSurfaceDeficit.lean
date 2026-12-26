import QOU.MassTheory.CoordinationSaturation
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Push
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# The boundary deficit of a bounded-degree bond count: the algebraic part

**Algebraic part, moved out of `QOU.Transcendental.MassTheory.CoordinationSurfaceDeficit`**
(per-theorem strangler, `skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old
name and namespace. The handshake decomposition `bondCount_split`, the per-nucleon split, the
approach from below, the scale-free surface-to-volume ratio and the ordered-field plateau
dominance live here; the packing surface law `A_surf = c·A^{2/3}` (which uses `rpow`) stays in
the Transcendental module.
-/

namespace QOU.Mass.CoordinationSurfaceDeficit

open QOU.Mass.CoordinationSaturation

/-- Total bond count of a cluster with `A_int` interior nucleons of degree `k` and `A_surf`
boundary nucleons of degree `k'`, by the handshake lemma. Real-valued so the surface law can
be fed in continuously. -/
noncomputable def bondCount (k k' : ℝ) (Aint Asurf : ℝ) : ℝ := (k * Aint + k' * Asurf) / 2

/-- **The boundary deficit, exactly.** With `A = A_int + A_surf`, the bond count is the
uniform-degree count `k·A/2` minus `(k − k')·A_surf/2`. -/
theorem bondCount_split (k k' Aint Asurf A : ℝ) (hA : A = Aint + Asurf) :
    bondCount k k' Aint Asurf = k * A / 2 - (k - k') * Asurf / 2 := by
  unfold bondCount
  rw [hA]; ring

/-- **Per-nucleon binding splits into a volume term and a boundary deficit.** With one uniform
per-bond energy `ε`, `B/A = ε·k/2 − (ε(k−k')/2)·(A_surf/A)`. The `A`-dependence of the
correction lives entirely in the surface fraction. -/
theorem perNucleon_split (ε k k' Aint Asurf A : ℝ) (hA : A = Aint + Asurf) (hA0 : A ≠ 0) :
    ε * bondCount k k' Aint Asurf / A
      = ε * k / 2 - (ε * (k - k') / 2) * (Asurf / A) := by
  rw [bondCount_split k k' Aint Asurf A hA]
  have e := mul_inv_cancel₀ hA0
  linear_combination ε * k / 2 * e

/-- **The plateau is approached from below.** If the surface degree is strictly smaller
(`k' < k`) and the cluster has a boundary (`A_surf > 0`), the per-nucleon binding is strictly
less than the uniform-degree plateau `ε·k/2`. -/
theorem perNucleon_lt_plateau (ε k k' Aint Asurf A : ℝ) (hε : 0 < ε) (hkk : k' < k)
    (hsurf : 0 < Asurf) (hA : A = Aint + Asurf) (hApos : 0 < A) :
    ε * bondCount k k' Aint Asurf / A < ε * k / 2 := by
  rw [perNucleon_split ε k k' Aint Asurf A hA (ne_of_gt hApos)]
  have hfrac : 0 < Asurf / A := div_pos hsurf hApos
  have hcoef : 0 < ε * (k - k') / 2 := by
    have : 0 < k - k' := sub_pos.mpr hkk
    positivity
  nlinarith [mul_pos hcoef hfrac]

/-- **The surface-to-volume coefficient ratio is scale-free.** `ε` cancels, so
`a_S/a_V = c·(k−k')/k` is a pure-geometry number, testable against the measured residual
shape with no scale input. -/
theorem surfaceToVolume_ratio (ε k k' c : ℝ) (hε : ε ≠ 0) (hk : k ≠ 0) :
    (ε * c * (k - k') / 2) / (ε * k / 2) = c * (k - k') / k := by
  have e := mul_inv_cancel₀ hε
  linear_combination c * (k - k') / k * e

/-- **Rational-power plateau dominance (`perNucleon_rationalSurface_plateau_dominance`):**
Over every ordered commutative ring, let the surface count `S` obey `S ^ q = c * A ^ p` with
`p < q`, and let `C ≥ 0` bound the deficit coefficient (`C = |ε * (k - k') / 2|`).
Then the boundary deficit `C * (S / A)` is below a tolerance `δ > 0` as soon as `A ≥ 1` and
`c * C ^ q < δ ^ q * A`; stated without division as `C * S < δ * A`. Over an ordered field such
`A` are exactly those above `c * C ^ q / δ ^ q`, so the uniform-degree plateau `ε * k / 2` is
recovered by polynomial degree dominance, without filters or topology (`qou-dk7p`). The threshold
has to be a hypothesis over a ring: with `δ` infinitesimal no `A` need reach it. -/
theorem perNucleon_rationalSurface_plateau_dominance
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {c C S A δ : K} {p q : ℕ} (hpq : p < q) (hS : S ^ q = c * A ^ p)
    (hδ : 0 < δ) (hA : 1 ≤ A) (hthr : c * C ^ q < δ ^ q * A) :
    C * S < δ * A := by
  have hA0 : 0 < A := one_pos.trans_le hA
  refine lt_of_pow_lt_pow_left₀ q (mul_pos hδ hA0).le ?_
  calc (C * S) ^ q = (c * C ^ q) * A ^ p := by rw [mul_pow, hS]; ring
    _ < (δ ^ q * A) * A ^ p := mul_lt_mul_of_pos_right hthr (pow_pos hA0 p)
    _ = δ ^ q * A ^ (p + 1) := by ring
    _ ≤ δ ^ q * A ^ q :=
        mul_le_mul_of_nonneg_left (pow_le_pow_right₀ hA hpq) (pow_pos hδ q).le
    _ = (δ * A) ^ q := (mul_pow δ A q).symm

/-- **Exact bond-count boundary deficit and zero-deficit reduction (`qou-v0yw`).**
When `A = Aint + Asurf`, the deficit `k * A / 2 - bondCount k k' Aint Asurf` equals
`(k - k') * Asurf / 2`, and vanishes when `k' = k`. -/
theorem bondCount_deficit_and_uniform_eq (k k' Aint Asurf A : ℝ) (hA : A = Aint + Asurf) :
    k * A / 2 - bondCount k k' Aint Asurf = (k - k') * Asurf / 2 ∧
    bondCount k k Aint Asurf = k * A / 2 := by
  constructor
  · rw [bondCount_split k k' Aint Asurf A hA]
    ring
  · rw [bondCount_split k k Aint Asurf A hA]
    ring

end QOU.Mass.CoordinationSurfaceDeficit
