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

/-- **Ordered-field rational-power plateau dominance (`perNucleon_rationalSurface_plateau_dominance`):**
Over every ordered field `K`, for any surface count `Asurf : K → K` obeying `(Asurf A) ^ q = c * A ^ p`
with `p < q` (`0 ≤ c`, `0 ≤ Asurf A` for `0 < A`), the boundary deficit `(ε * (k - k') / 2) * (Asurf A / A)`
is smaller than any tolerance `δ > 0` for all sufficiently large `A ≥ A₀`, recovering the uniform-degree
plateau `ε * k / 2` purely by polynomial degree dominance without filters or topology (`qou-dk7p`). -/
theorem perNucleon_rationalSurface_plateau_dominance
    {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (ε k k' c : K) (_hc : 0 ≤ c) {p q : ℕ} (hpq : p < q)
    (Asurf : K → K) (hsurf : ∀ A : K, 0 < A → 0 ≤ Asurf A ∧ (Asurf A) ^ q = c * A ^ p) :
    ∀ δ : K, 0 < δ → ∃ A₀ : K, 0 < A₀ ∧ ∀ A : K, A₀ ≤ A →
      |(ε * k / 2 - (ε * (k - k') / 2) * (Asurf A / A)) - ε * k / 2| < δ := by
  intro δ hδ
  have hq_pos : 0 < q := by omega
  have hqp_pos : 1 ≤ q - p := by omega
  let C : K := |ε * (k - k') / 2|
  let η : K := δ / (C + 1)
  have hC_nn : 0 ≤ C := abs_nonneg _
  have hC1_pos : 0 < C + 1 := by linarith
  have hη_pos : 0 < η := div_pos hδ hC1_pos
  have hηq_pos : 0 < η ^ q := pow_pos hη_pos q
  refine ⟨max 1 (c / η ^ q + 1), by positivity, fun A hA => ?_⟩
  have hA1 : (1 : K) ≤ A := le_trans (le_max_left _ _) hA
  have hApos : 0 < A := lt_of_lt_of_le zero_lt_one hA1
  have hAc : c / η ^ q < A := by
    have : c / η ^ q + 1 ≤ A := le_trans (le_max_right _ _) hA
    linarith
  obtain ⟨hS_nn, hS_pow⟩ := hsurf A hApos
  have hfrac_nn : 0 ≤ Asurf A / A := div_nonneg hS_nn hApos.le
  have hAp_le : A ≤ A ^ (q - p) := le_self_pow₀ hA1 (by omega)
  have hAq_eq : A ^ q = A ^ p * A ^ (q - p) := by
    rw [← pow_add, Nat.add_sub_of_le (le_of_lt hpq)]
  have hfrac_pow : (Asurf A / A) ^ q < η ^ q := by
    rw [div_pow, hS_pow, hAq_eq, mul_comm c (A ^ p),
      mul_div_mul_left _ _ (pow_ne_zero p hApos.ne')]
    have hA_qp_pos : 0 < A ^ (q - p) := pow_pos hApos (q - p)
    rw [div_lt_iff₀ hA_qp_pos]
    have hc_lt : c < η ^ q * A := (div_lt_iff₀' hηq_pos).mp hAc
    calc c < η ^ q * A := hc_lt
      _ ≤ η ^ q * A ^ (q - p) := mul_le_mul_of_nonneg_left hAp_le hηq_pos.le
  have hfrac_lt : Asurf A / A < η := by
    by_contra hge
    push_neg at hge
    have hpow_le : η ^ q ≤ (Asurf A / A) ^ q := pow_le_pow_left₀ hη_pos.le hge q
    linarith
  have hsimp : (ε * k / 2 - (ε * (k - k') / 2) * (Asurf A / A)) - ε * k / 2 =
      -((ε * (k - k') / 2) * (Asurf A / A)) := by ring
  rw [hsimp, abs_neg, abs_mul, abs_of_nonneg hfrac_nn]
  calc C * (Asurf A / A)
      ≤ C * η := mul_le_mul_of_nonneg_left hfrac_lt.le hC_nn
    _ < (C + 1) * η := mul_lt_mul_of_pos_right (by linarith) hη_pos
    _ = δ := mul_div_cancel₀ δ hC1_pos.ne'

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
