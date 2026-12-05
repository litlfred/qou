import QOU.MassTheory.CoordinationSaturation
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Push
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# QOU.Mass.CoordinationSurfaceDeficit — the boundary deficit of a bounded-degree bond count

`QOU.Mass.CoordinationSaturation` proves the structural dichotomy: complete-graph coordination
gives unbounded `B/A` (refuted by saturation), bounded-degree coordination gives **constant**
`B/A = ε·k/2`. That constant is a *pure volume term*: `perNucleonBounded` counts `k·A/2` bonds,
i.e. it gives **every** nucleon `k` neighbours.

A finite cluster cannot do that. Nucleons on the boundary have fewer neighbours than interior
ones, so the true bond count is smaller than `k·A/2` by a **boundary deficit**. This file is the
exact bookkeeping of that deficit and what it does to `B/A`.

## The result

Split `A = A_int + A_surf` with interior degree `k` and surface degree `k' ≤ k`. Handshake gives

    M(A) = (k·A_int + k'·A_surf)/2 = k·A/2 − (k − k')·A_surf/2         (`bondCount_split`)

so, with a single uniform per-bond energy `ε` (the only arrangement-invariant regime, by
`QOU.MassTheory.ChainBondOrderDependence.orderIndependent_iff`),

    B(A)/A = ε·k/2 − (ε(k − k')/2)·(A_surf/A)                          (`perNucleon_split`)

**The first term is the SEMF volume term and the second is a deficit with the SEMF sign.** Its
`A`-dependence is carried entirely by the surface fraction `A_surf/A`, so the shape of the
correction is a question about the *geometry of the cluster*, not about the algebra.

Feeding in the compact-packing surface law `A_surf = c·A^{2/3}` — stated as a **hypothesis**,
see the scope note — gives exactly

    B(A)/A = ε·k/2 − (ε·c·(k − k')/2)·A^(−1/3)                         (`perNucleon_surfaceLaw`)

which is the volume-minus-surface form of the semi-empirical mass formula, with **no constant
beyond the packing data `(k, k', c)`**. Two corollaries worth having:

* `perNucleon_lt_plateau` — the deficit is strictly negative when `k' < k` and `A_surf > 0`, so
  the plateau is approached **from below**: `B/A < ε·k/2` at every finite `A`.
* `perNucleon_tendsto_plateau` — `B/A → ε·k/2` as `A → ∞` under the surface law, so
  `CoordinationSaturation.bounded_degree_saturates` is recovered as the limit. This file
  **refines** that lemma, it does not contradict it.

And the ratio the data can be checked against is scale-free:

    a_S / a_V = c·(k − k')/k                                            (`surfaceToVolume_ratio`)

`ε` cancels, so this is a pure-geometry prediction testable against the measured residual shape.

## Scope — what is proved and what is assumed

* **Proved:** the handshake decomposition, the per-nucleon split, the SEMF shape under the
  surface law, approach from below, the `A → ∞` dominance bound (`perNucleon_rationalSurface_plateau_dominance`
  and `perNucleon_tendsto_plateau`), and the scale-free ratio. All exact, no fit, `ε, k, k', c` free.
* **Assumed (hypothesis, not proved here):** that the coordination graph is a compact 3-D
  packing whose surface count obeys `A_surf = c·A^{2/3}`. That is standard packing geometry
  and is *stated as a hypothesis* everywhere it is used; proving an isoperimetric bound for
  sphere packings is not attempted.
* **NOT derived, and this is the honest gap:** that the substrate *emits* such a coordination
  graph. #6611's decision frame §5.2 asks for an edge set derived **from the braid geometry**;
  this file assumes a packing instead, which is a weaker input. The linking-vs-self-energy
  amplitude assignment (`qou-brng`) remains the open input, exactly as
  `CoordinationSaturation` records.
* **Not a fit.** No coefficient here is chosen against data. The probe
  `computations/probes/coordination_surface_deficit_probe.py` measures what ratio the AME data
  want and compares; it does not search on it.

-- Ref: [leitner2026] folio/quantum-observable-universe/lean/QOU/MassTheory/CoordinationSaturation.lean
-- Ref: [leitner2026] docs/audits/2026-09-04-normalised-law-residual-shape.md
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
  field_simp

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

/-! ## The compact-packing surface law -/

/-- The surface count of a compact 3-D packing, **as a hypothesis**: `A_surf = c·A^(2/3)`. -/
noncomputable def surfaceCount (c A : ℝ) : ℝ := c * A ^ ((2 : ℝ) / 3)

/-- **The SEMF volume-minus-surface shape, exactly.** Under the packing surface law the
per-nucleon binding is `ε·k/2 − (ε·c·(k−k')/2)·A^(−1/3)` — the volume term and the surface
term of the semi-empirical mass formula, with no constant beyond `(ε, k, k', c)`. -/
theorem perNucleon_surfaceLaw (ε k k' c A : ℝ) (hApos : 0 < A)
    (Aint : ℝ) (hA : A = Aint + surfaceCount c A) :
    ε * bondCount k k' Aint (surfaceCount c A) / A
      = ε * k / 2 - (ε * c * (k - k') / 2) * A ^ (-(1 : ℝ) / 3) := by
  rw [perNucleon_split ε k k' Aint (surfaceCount c A) A hA (ne_of_gt hApos)]
  unfold surfaceCount
  have hpow : A ^ ((2 : ℝ) / 3) / A = A ^ (-(1 : ℝ) / 3) := by
    calc A ^ ((2 : ℝ) / 3) / A
        = A ^ ((2 : ℝ) / 3) / A ^ ((1 : ℝ)) := by rw [Real.rpow_one]
      _ = A ^ ((2 : ℝ) / 3 - (1 : ℝ)) := (Real.rpow_sub hApos _ _).symm
      _ = A ^ (-(1 : ℝ) / 3) := by norm_num
  rw [show c * A ^ ((2 : ℝ) / 3) / A = c * (A ^ ((2 : ℝ) / 3) / A) by ring, hpow]
  ring

/-- **The surface-to-volume coefficient ratio is scale-free.** `ε` cancels, so
`a_S/a_V = c·(k−k')/k` is a pure-geometry number, testable against the measured residual
shape with no scale input. -/
theorem surfaceToVolume_ratio (ε k k' c : ℝ) (hε : ε ≠ 0) (hk : k ≠ 0) :
    (ε * c * (k - k') / 2) / (ε * k / 2) = c * (k - k') / k := by
  field_simp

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

/-- **The limit recovers saturation (explicit `δ`-`A₀` dominance, zero `Filter`/`Tendsto`).**
Under the surface law, `B/A` approaches `ε·k/2` within any `δ > 0` for all `A ≥ A₀`: this file
refines `CoordinationSaturation.bounded_degree_saturates` (which is the plateau itself) by giving
the `A^(−1/3)` approach to it, and does not contradict it. -/
theorem perNucleon_tendsto_plateau (ε k k' c : ℝ) :
    ∀ δ : ℝ, 0 < δ → ∃ A₀ : ℝ, 0 < A₀ ∧ ∀ A : ℝ, A₀ ≤ A →
      |(ε * k / 2 - (ε * c * (k - k') / 2) * A ^ (-(1 : ℝ) / 3)) - ε * k / 2| < δ := by
  intro δ hδ
  let C : ℝ := |ε * c * (k - k') / 2|
  let η : ℝ := δ / (C + 1)
  have hC_nn : 0 ≤ C := abs_nonneg _
  have hC1_pos : 0 < C + 1 := by linarith
  have hη_pos : 0 < η := div_pos hδ hC1_pos
  have hη3_pos : 0 < η ^ 3 := pow_pos hη_pos 3
  refine ⟨max 1 ((η ^ 3)⁻¹ + 1), by positivity, fun A hA => ?_⟩
  have hA1 : (1 : ℝ) ≤ A := le_trans (le_max_left _ _) hA
  have hApos : 0 < A := lt_of_lt_of_le zero_lt_one hA1
  have hA_gt : (η ^ 3)⁻¹ < A := by
    have : (η ^ 3)⁻¹ + 1 ≤ A := le_trans (le_max_right _ _) hA
    linarith
  let u : ℝ := A ^ (-(1 : ℝ) / 3)
  have hu_pos : 0 < u := Real.rpow_pos_of_pos hApos _
  have hu3 : u ^ (3 : ℕ) = A⁻¹ := by
    dsimp only [u]
    rw [← Real.rpow_natCast, ← Real.rpow_mul hApos.le]
    norm_num
    exact Real.rpow_neg_one A
  have hu3_lt : u ^ 3 < η ^ 3 := by
    rw [hu3]
    exact inv_lt_of_inv_lt₀ hη3_pos hA_gt
  have hu_lt : u < η := by
    by_contra hge
    push_neg at hge
    have hpow_le : η ^ 3 ≤ u ^ 3 := pow_le_pow_left₀ hη_pos.le hge 3
    linarith
  have hsimp : (ε * k / 2 - (ε * c * (k - k') / 2) * u) - ε * k / 2 =
      -((ε * c * (k - k') / 2) * u) := by ring
  change |(ε * k / 2 - (ε * c * (k - k') / 2) * u) - ε * k / 2| < δ
  rw [hsimp, abs_neg, abs_mul, abs_of_pos hu_pos]
  calc C * u
      ≤ C * η := mul_le_mul_of_nonneg_left hu_lt.le hC_nn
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
