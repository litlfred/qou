import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.FaceContinuous
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.DiagAtContinuousOn
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.FderivLog
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.FluxFaces
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.IntegralSymbol

/-!
# The change of the linear form on a face

For two linear forms, the integrals of `h ∧ dl` over the triangle differ by the integral of `dl ∧ dl'`, which is an integral over the edges.

Archimedean step: T3 faceInt_sub
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.CornerSimplex
open MeasureTheory Set
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- The integral of `½ (f dg - g df)` over the edge that does not contain the first vertex. -/
noncomputable def edgeInt (f g : (Fin 2 → ℝ) → ℂ) : ℂ := ∫ t in (0 : ℝ)..1, theta (fun t => f ![1 - t, t]) (fun t => g ![1 - t, t]) t

/-- **The change of the linear form on the face opposite to the first vertex.** -/
theorem faceInt_sub {β : (Fin 3 → ℝ) → SL2C} {U : Set (Fin 3 → ℝ)} (hU : IsOpen U) (hS : ∀ r ∈ corner ℝ 2, face 0 r ∈ U)
    (hβ : ∀ i j, ContDiffOn ℝ 2 (fun q => β q i j) U) {x y : Fin 2 → ℂ} (hx : ∀ q ∈ U, columnForm x β q ≠ 0) (hy : ∀ q ∈ U, columnForm y β q ≠ 0)
    {l m : (Fin 3 → ℝ) → ℂ} (hl : ContDiffOn ℝ 2 l U) (hm : ContDiffOn ℝ 2 m U) (h : ∀ q ∈ U, Complex.exp (2 * l q) = columnForm x β q ^ 2)
    (h' : ∀ q ∈ U, Complex.exp (2 * m q) = columnForm y β q ^ 2) :
    faceInt (fun r => β (face 0 r)) (fun r => l (face 0 r)) - faceInt (fun r => β (face 0 r)) (fun r => m (face 0 r)) =
      edgeInt (fun r => l (face 1 r)) (fun r => m (face 1 r)) - edgeInt (fun r => l (face 2 r)) (fun r => m (face 2 r)) +
        edgeInt (fun r => l (face 3 r)) (fun r => m (face 3 r)) := by
  have diagAt_sub : ∀ (B : (Fin 3 → ℝ) → SL2C) (r v w : Fin 3 → ℝ), diagAt B r (v - w) = diagAt B r v - diagAt B r w := fun B r v w => by
    simp only [diagAt, formH, map_sub]; ring
  obtain ⟨L, hL, hLk⟩ := exists_hasFDerivAt_face 0
  let V : Set (Fin 2 → ℝ) := face 0 ⁻¹' U
  have hV : IsOpen V := hU.preimage (continuous_face 0)
  have hSV : corner ℝ 2 ⊆ V := fun r hr => hS r hr
  have hc : ContDiff ℝ 2 (face (R := ℝ) 0) := by
    refine contDiff_pi.2 fun j => ?_
    fin_cases j
    · exact ((contDiff_const.sub (contDiff_apply ℝ (fun _ : Fin 2 => ℝ) (0 : Fin 2))).sub (contDiff_apply ℝ (fun _ : Fin 2 => ℝ) (1 : Fin 2)))
    · exact contDiff_apply ℝ (fun _ : Fin 2 => ℝ) (0 : Fin 2)
    · exact contDiff_apply ℝ (fun _ : Fin 2 => ℝ) (1 : Fin 2)
  have hBV : ∀ i j, ContDiffOn ℝ 2 (fun r => β (face 0 r) i j) V := fun i j => (hβ i j).comp hc.contDiffOn fun r hr => hr
  have hlV : ContDiffOn ℝ 2 (fun r => l (face 0 r)) V := hl.comp hc.contDiffOn fun r hr => hr
  have hmV : ContDiffOn ℝ 2 (fun r => m (face 0 r)) V := hm.comp hc.contDiffOn fun r hr => hr
  have hdc : ∀ {k : (Fin 2 → ℝ) → ℂ}, ContDiffOn ℝ 2 k V → ∀ v, ContinuousOn (fun r => fderiv ℝ k r v) V := fun hk v =>
    (hk.continuousOn_fderiv_of_isOpen hV (by norm_num)).clm_apply continuousOn_const
  have hi : ∀ {k : (Fin 2 → ℝ) → ℂ}, ContDiffOn ℝ 2 k V → IntegrableOn (fun r => diagAt (fun r => β (face 0 r)) r (Pi.single 0 1) *
      fderiv ℝ k r (Pi.single 1 1) - diagAt (fun r => β (face 0 r)) r (Pi.single 1 1) * fderiv ℝ k r (Pi.single 0 1)) (corner ℝ 2) := fun hk =>
    ((((continuousOn_diagAt hV hBV _).mul (hdc hk _)).sub ((continuousOn_diagAt hV hBV _).mul (hdc hk _))).mono hSV).integrableOn_compact
      (isCompact_corner 2)
  have key := integral_symbol_corner hV hSV hlV hmV
  rw [faceInt, faceInt, ← integral_sub (hi hlV) (hi hmV)]
  refine Eq.trans (setIntegral_congr_fun (isCompact_corner 2).isClosed.measurableSet fun r hr => ?_) (key.trans ?_)
  · have hr' := hS r hr
    have hn := hU.mem_nhds hr'
    have hβd : ∀ i j, DifferentiableAt ℝ (fun q => β q i j) (face 0 r) := fun i j => ((hβ i j).contDiffAt hn).differentiableAt (by norm_num)
    have hld : DifferentiableAt ℝ l (face 0 r) := (hl.contDiffAt hn).differentiableAt (by norm_num)
    have hmd : DifferentiableAt ℝ m (face 0 r) := (hm.contDiffAt hn).differentiableAt (by norm_num)
    have h3 : ∀ {k : (Fin 3 → ℝ) → ℂ}, DifferentiableAt ℝ k (face 0 r) → ∀ v, fderiv ℝ (fun r => k (face 0 r)) r v = fderiv ℝ k (face 0 r) (L v) :=
      fun hk v => congrArg (fun T : (Fin 2 → ℝ) →L[ℝ] ℂ => T v) (hk.hasFDerivAt.comp r (hL r)).fderiv
    have e0 : faceEdge (R := ℝ) 0 0 = Pi.single 1 1 - Pi.single 0 1 := rfl
    have e1 : faceEdge (R := ℝ) 0 1 = Pi.single 2 1 - Pi.single 0 1 := rfl
    simp only [diagAt_comp (hL r) hβd, h3 hld, h3 hmd, hLk, e0, e1, diagAt_sub, map_sub,
      fderiv_log_eq hβd (hx _ hr') hld (Filter.eventually_of_mem hn h), fderiv_log_eq hβd (hy _ hr') hmd (Filter.eventually_of_mem hn h')]
    ring
  · have f1 : ∀ t : ℝ, face 0 ![1 - t, t] = face 1 ![1 - t, t] := fun t => by funext j; fin_cases j <;> simp [face]
    have f2 : ∀ t : ℝ, face 0 ![0, t] = face 2 ![1 - t, t] := fun t => by funext j; fin_cases j <;> simp [face]
    have f3 : ∀ t : ℝ, face 0 ![t, 0] = face 3 ![1 - t, t] := fun t => by funext j; fin_cases j <;> simp [face]
    simp only [edgeInt, f1, f2, f3]

end QOU.HyperbolicVolume.Neumann
