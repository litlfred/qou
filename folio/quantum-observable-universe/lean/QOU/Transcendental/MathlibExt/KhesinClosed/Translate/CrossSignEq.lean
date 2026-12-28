import QOU.Transcendental.MathlibExt.KhesinClosed.Translate.PlMemClosedBall

/-!
# The two ways to write the linking number: `crossSign_eq`

One step towards `isLinkingNumber_iff`; see `Translate.lean`.

Archimedean step: T1 crossSign_eq
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] {μ : ThreeForm I M}

/-- The sign of a crossing in the two ways. -/
lemma crossSign_eq {F : KhesinCorrected.E2 → M} {b : ℝ → M} {L : ℝ} (hL : 0 < L) {w : ℂ} {t : ℝ}
    (hF : MDifferentiableAt 𝓘(ℝ, KhesinCorrected.E2) I F (pl w)) (h : b (L * t) = F (pl w)) :
    crossSign μ F b (pl w) (L * t) h = edgeSign μ (fun w => F (pl w)) (fun s => b (L * s)) w t := by
  have h1 : ∀ v : ℂ, (mfderiv 𝓘(ℝ, ℂ) I (fun w => F (pl w)) w v : KhesinCorrected.E3) =
      mfderiv 𝓘(ℝ, KhesinCorrected.E2) I F (pl w) (pl v) := fun v => by
    have h2 : HasMFDerivAt 𝓘(ℝ, ℂ) 𝓘(ℝ, KhesinCorrected.E2) (fun w => pl w) w
        (pl.toContinuousLinearEquiv : ℂ →L[ℝ] KhesinCorrected.E2) :=
      (pl.toContinuousLinearEquiv.hasFDerivAt (x := w)).hasMFDerivAt
    exact congrArg (fun T => T v) (hF.hasMFDerivAt.comp w h2).mfderiv
  have h3 : (vel (I := I) (fun s => b (L * s)) t : KhesinCorrected.E3) =
      L • (vel (I := I) b (L * t) : KhesinCorrected.E3) := by
    have k1 : ∀ r (_ : r = L * t), (vel (I := I) b r : KhesinCorrected.E3) = vel (I := I) b
        (L * t) := by
      rintro r rfl; rfl
    have k2 : ∀ c (_ : c = fun s => b (L * s)), (vel (I := I) c t : KhesinCorrected.E3) =
        vel (I := I) (fun s => b (L * s)) t := by rintro c rfl; rfl
    have h4 := vel_affine (I := I) (c := b) (k := L) (d := 0) (s := t) hL.ne'
    refine (k2 _ (funext fun s => by rw [add_zero])).symm.trans (Eq.trans h4 ?_)
    exact congrArg (fun v : KhesinCorrected.E3 => L • v) (k1 _ (add_zero _))
  have h5 : ∀ (y : M) (h : b (L * t) = y), (h ▸ vel (I := I) b (L * t) : TangentSpace I y) =
      (vel (I := I) b (L * t) : KhesinCorrected.E3) := by rintro y rfl; rfl
  unfold crossSign edgeSign
  rw [h5 _ h, h1, h1, h3, pl_one, pl_I]
  unfold triple
  have h6 : ∀ (f : KhesinCorrected.E3 [⋀^Fin 3]→L[ℝ] ℝ) (x y v : KhesinCorrected.E3),
      f ![x, y, L • v] = L * f ![x, y, v] := fun f x y v => by
    have h7 := f.map_update_smul ![x, y, v] 2 L v
    have e1 : Function.update ![x, y, v] 2 (L • v) = ![x, y, L • v] := by
      ext i : 1; fin_cases i <;> rfl
    have e2 : Function.update ![x, y, v] 2 v = ![x, y, v] := by
      ext i : 1; fin_cases i <;> rfl
    rw [e1, e2] at h7
    exact h7
  refine Eq.symm ((congrArg SignType.sign (h6 (μ (F (pl w))) _ _ _)).trans ?_)
  rw [sign_mul, sign_pos hL, one_mul]
  rfl

end

end MathlibExt.KhesinClosed
