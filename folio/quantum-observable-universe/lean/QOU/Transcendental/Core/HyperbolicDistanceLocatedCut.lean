import QOU.Transcendental.MassTheory.HyperbolicMetric
import QOU.Core.LawvereCut

/-!
# The hyperbolic path-length distance `dH` on `H³` as a variational located cut

Owner rulings 2026-11-30 ("push coev": constructive two-sided variational cut with explicit
finite-resolution certificate) and 2026-12-04 (per-theorem strangler: one archimedean statement
per module).

For `x, y ∈ upperH`, the variational path-length cut `pathDistCut x y` accepts:
* a lower probe `a : ℝ` when `ENNReal.ofReal a ≤ pathLenH γ 0 1` for every `AdmissiblePath γ x y`;
* an upper probe `b : ℝ` when `0 ≤ b` and some `AdmissiblePath γ x y` satisfies
  `pathLenH γ 0 1 ≤ ENNReal.ofReal b`.

Lawvere interval soundness (`ev`) holds directly from `ENNReal.ofReal_le_ofReal_iff`, without
mentioning `dH` or `iInf`. Evaluating at `a = 0` and the straight Euclidean segment
`segPath x y t = x + t • (y - x)` yields the constructive finite-resolution certificate
`WithinResolution (‖y - x‖ / min (x 2) (y 2))`, proves finiteness `ENNReal.ofReal (dH x y).toReal = dH x y`,
and locates `(dH x y).toReal` as the unique point of `pathDistCut x y`.

Archimedean step: T3 dH_pathDistCut_located

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.HyperbolicDistanceLocatedCut

open QOU.Core.LawvereCut QOU.Archimedean.HyperbolicMetric MeasureTheory Set
open scoped ENNReal

/-- Straight affine segment `t ↦ x + t • (y - x)` in `E = EuclideanSpace ℝ (Fin 3)`. -/
noncomputable def segPath (x y : E) (t : ℝ) : E := x + t • (y - x)

/-- Variational path-length cut between `x` and `y` in `H³`. Neither `lower`, `upper`, nor `ev`
mentions `dH` or `iInf`. -/
def pathDistCut (x y : E) : Cut ℝ where
  lower a := ∀ γ, AdmissiblePath γ x y → ENNReal.ofReal a ≤ pathLenH γ 0 1
  upper b := 0 ≤ b ∧ ∃ γ, AdmissiblePath γ x y ∧ pathLenH γ 0 1 ≤ ENNReal.ofReal b
  lower_down _ _ h ha γ hγ := (ENNReal.ofReal_le_ofReal h).trans (ha γ hγ)
  upper_up _ _ h := fun ⟨hb0, γ, hγ, hlen⟩ =>
    ⟨hb0.trans h, γ, hγ, hlen.trans (ENNReal.ofReal_le_ofReal h)⟩
  ev _ _ ha := fun ⟨hb0, γ, hγ, hlen⟩ =>
    (ENNReal.ofReal_le_ofReal_iff hb0).mp ((ha γ hγ).trans hlen)

/-- **The hyperbolic distance `dH x y` is finite on `upperH` and its real value `(dH x y).toReal`
is the point of the located variational path-length cut**, with explicit straight-segment
resolution `‖y - x‖ / min (x 2) (y 2)`. -/
theorem dH_pathDistCut_located {x y : E} (hx : x ∈ upperH) (hy : y ∈ upperH) :
    (pathDistCut x y).WithinResolution (‖y - x‖ / min (x 2) (y 2)) ∧
    (pathDistCut x y).Located ∧
    (pathDistCut x y).Contains (dH x y).toReal ∧
    ENNReal.ofReal (dH x y).toReal = dH x y := by
  have hmin : 0 < min (x 2) (y 2) := lt_min hx hy
  have hder : ∀ t : ℝ, HasDerivAt (segPath x y) (y - x) t := fun t => by
    unfold segPath
    simpa [one_smul] using (((hasDerivAt_id t).smul_const (y - x)).const_add x)
  have hheight : ∀ t ∈ Set.Icc (0 : ℝ) 1, min (x 2) (y 2) ≤ (segPath x y t) 2 := by
    intro t ⟨ht0, ht1⟩
    have hcoord : (segPath x y t) 2 = (1 - t) * x 2 + t * y 2 := by
      simp [segPath]
      ring
    rw [hcoord]
    have h1t : 0 ≤ 1 - t := by linarith
    have hmx : min (x 2) (y 2) ≤ x 2 := min_le_left _ _
    have hmy : min (x 2) (y 2) ≤ y 2 := min_le_right _ _
    calc min (x 2) (y 2) = (1 - t) * min (x 2) (y 2) + t * min (x 2) (y 2) := by ring
      _ ≤ (1 - t) * x 2 + t * y 2 :=
        add_le_add (mul_le_mul_of_nonneg_left hmx h1t) (mul_le_mul_of_nonneg_left hmy ht0)
  have hadm : AdmissiblePath (segPath x y) x y := {
    source := by simp [segPath]
    target := by simp [segPath]
    mem := fun t ht => lt_of_lt_of_le hmin (hheight t ht)
    diff := fun t _ => (hder t).differentiableAt
  }
  set B : ℝ := ‖y - x‖ / min (x 2) (y 2)
  have hB0 : 0 ≤ B := div_nonneg (norm_nonneg _) hmin.le
  have hseg_len : pathLenH (segPath x y) 0 1 ≤ ENNReal.ofReal B := by
    unfold pathLenH
    calc ∫⁻ t in Set.Icc (0 : ℝ) 1, ENNReal.ofReal (‖deriv (segPath x y) t‖ / (segPath x y t) 2)
        ≤ ∫⁻ _t in Set.Icc (0 : ℝ) 1, ENNReal.ofReal B := by
          refine setLIntegral_mono' measurableSet_Icc fun t ht => ENNReal.ofReal_le_ofReal ?_
          rw [(hder t).deriv]
          exact div_le_div_of_nonneg_left (norm_nonneg _) hmin (hheight t ht)
      _ = ENNReal.ofReal B := by
          rw [setLIntegral_const, Real.volume_Icc, sub_zero, ENNReal.ofReal_one, mul_one]
  have hdH_le : ∀ γ, AdmissiblePath γ x y → dH x y ≤ pathLenH γ 0 1 := fun γ hγ =>
    iInf_le_of_le γ (iInf_le _ hγ)
  have hdH_fin : dH x y ≠ ⊤ :=
    ne_top_of_le_ne_top ENNReal.ofReal_ne_top ((hdH_le _ hadm).trans hseg_len)
  have hofReal : ENNReal.ofReal (dH x y).toReal = dH x y := ENNReal.ofReal_toReal hdH_fin
  have hlow_dH : (pathDistCut x y).lower (dH x y).toReal := fun γ hγ => by
    rw [hofReal]; exact hdH_le γ hγ
  refine ⟨?_, ?_, ?_, hofReal⟩
  · refine ⟨0, B, ?_, ⟨hB0, segPath x y, hadm, hseg_len⟩, by linarith⟩
    intro γ _
    simp
  · intro ε hε
    have hL0 : 0 ≤ (dH x y).toReal := ENNReal.toReal_nonneg
    have hlt : ENNReal.ofReal (dH x y).toReal < ENNReal.ofReal ((dH x y).toReal + ε) :=
      (ENNReal.ofReal_lt_ofReal_iff (by linarith)).mpr (by linarith)
    rw [hofReal] at hlt
    unfold dH at hlt
    obtain ⟨γ, hlt'⟩ := iInf_lt_iff.mp hlt
    obtain ⟨hγ, hlen⟩ := iInf_lt_iff.mp hlt'
    refine ⟨(dH x y).toReal, (dH x y).toReal + ε, hlow_dH,
      ⟨by linarith, γ, hγ, hlen.le⟩, by linarith⟩
  · refine ⟨fun a ha => ?_, fun b ⟨hb0, γ, hγ, hlen⟩ => ?_⟩
    · have hle : ENNReal.ofReal a ≤ dH x y :=
        le_iInf fun γ => le_iInf fun hγ => ha γ hγ
      rw [← hofReal] at hle
      exact (ENNReal.ofReal_le_ofReal_iff ENNReal.toReal_nonneg).mp hle
    · have hle : ENNReal.ofReal (dH x y).toReal ≤ ENNReal.ofReal b := by
        rw [hofReal]; exact (hdH_le γ hγ).trans hlen
      exact (ENNReal.ofReal_le_ofReal_iff hb0).mp hle

end QOU.Transcendental.HyperbolicDistanceLocatedCut
