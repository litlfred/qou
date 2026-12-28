import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.DlogOfExp
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.Face
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.DensityEqDivSymbol

/-!
# The flux of `h ∧ dl` through the faces of a tetrahedron

The divergence theorem for the field `h ∧ dl` gives the integral of the density as a sum over the four faces. The first vertex may be a
singular point of the field.

Archimedean step: T3 density_faces_of_div
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.CornerSimplex
open MeasureTheory Set
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- The field of the 2-form `h ∧ dl`. -/
noncomputable def logField (β : (Fin 3 → ℝ) → SL2C) (l : (Fin 3 → ℝ) → ℂ) (p : Fin 3 → ℝ) : Fin 3 → ℂ :=
  wedge (diagForm β p) fun k => fderiv ℝ l p (Pi.single k 1)

/-- The divergence theorem for `W` on the tetrahedron. -/
def DivFormula (W : (Fin 3 → ℝ) → Fin 3 → ℂ) : Prop := ∫ p in corner ℝ 3, div W p =
  (∫ r in corner ℝ 2, (W ![1 - r 0 - r 1, r 0, r 1] 0 + W ![1 - r 0 - r 1, r 0, r 1] 1 + W ![1 - r 0 - r 1, r 0, r 1] 2)) -
    (∫ r in corner ℝ 2, W ![0, r 0, r 1] 0) - (∫ r in corner ℝ 2, W ![r 0, 0, r 1] 1) - ∫ r in corner ℝ 2, W ![r 0, r 1, 0] 2

/-- **The density as a flux through the faces.** -/
theorem density_faces_of_div {β : (Fin 3 → ℝ) → SL2C} {U : Set (Fin 3 → ℝ)} (hU : IsOpen U) (hS : corner ℝ 3 \ {0} ⊆ U)
    (hβ : ∀ i j, ContDiffOn ℝ 2 (fun q => β q i j) U) {x : Fin 2 → ℂ} (hx : ∀ q ∈ U, columnForm x β q ≠ 0) {l : (Fin 3 → ℝ) → ℂ}
    (hl : ContDiffOn ℝ 2 l U) (h : ∀ q ∈ U, Complex.exp (2 * l q) = columnForm x β q ^ 2)
    (key : (∀ i, ContDiffOn ℝ 1 (fun q => logField β l q i) U) → (∀ᵐ p ∂(volume.restrict (corner ℝ 3)), density β p = div (logField β l) p) →
      DivFormula (logField β l)) :
    ∫ p in corner ℝ 3, density β p = faceInt (fun r => β (face 0 r)) (fun r => l (face 0 r)) - faceInt (fun r => β (face 1 r)) (fun r => l (face 1 r)) +
      faceInt (fun r => β (face 2 r)) (fun r => l (face 2 r)) - faceInt (fun r => β (face 3 r)) (fun r => l (face 3 r)) := by
  have hβ' : ∀ p ∈ U, ∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) p := fun p hp i j => (hβ i j).contDiffAt (hU.mem_nhds hp)
  have hβd : ∀ p ∈ U, ∀ i j, DifferentiableAt ℝ (fun q => β q i j) p := fun p hp i j => (hβ' p hp i j).differentiableAt (by norm_num)
  have hld : ∀ p ∈ U, DifferentiableAt ℝ l p := fun p hp => (hl.contDiffAt (hU.mem_nhds hp)).differentiableAt (by norm_num)
  have hdl : ∀ p ∈ U, ∀ k, dlogForm x β p k = fderiv ℝ l p (Pi.single k 1) := fun p hp k =>
    dlogForm_eq_fderiv (hβd p hp) (hx p hp) (hld p hp) (Filter.eventually_of_mem (hU.mem_nhds hp) h) k
  let W : (Fin 3 → ℝ) → Fin 3 → ℂ := logField β l
  have hW : ∀ p ∈ U, symbolField x β p = W p := fun p hp => by
    simp only [symbolField, W, logField, show dlogForm x β p = _ from funext (hdl p hp)]
  have hdiag : ∀ k, ContDiffOn ℝ 1 (fun p => diagForm β p k) U := fun k p hp => by
    have h1 : ∀ i j, ContDiffAt ℝ 1 (fun q => β q i j) p := fun i j => (hβ' p hp i j).of_le (by norm_num)
    have h2 : ∀ i j, ContDiffAt ℝ 1 (fun q => partialDeriv β q k i j) p := fun i j =>
      ((hβ' p hp i j).fderiv_right (m := 1) (by norm_num)).clm_apply contDiffAt_const
    exact (((h1 1 1).mul (h2 0 0)).sub ((h1 0 1).mul (h2 1 0))).contDiffWithinAt
  have hdlc : ∀ k, ContDiffOn ℝ 1 (fun p => fderiv ℝ l p (Pi.single k 1)) U := fun k =>
    (hl.fderiv_of_isOpen hU (m := 1) (by norm_num)).clm_apply contDiffOn_const
  have hWc : ∀ i, ContDiffOn ℝ 1 (fun q => W q i) U := fun i => by
    fin_cases i
    exacts [((hdiag 1).mul (hdlc 2)).sub ((hdiag 2).mul (hdlc 1)), ((hdiag 2).mul (hdlc 0)).sub ((hdiag 0).mul (hdlc 2)),
      ((hdiag 0).mul (hdlc 1)).sub ((hdiag 1).mul (hdlc 0))]
  have diagForm_eq : ∀ (β : (Fin 3 → ℝ) → SL2C) (p : Fin 3 → ℝ) (k : Fin 3), diagForm β p k = diagAt β p (Pi.single k 1) := fun _ _ _ => rfl
  have hm : ∀ n, MeasurableSet (corner ℝ n) := fun n => (isCompact_corner n).isClosed.measurableSet
  have hae : ∀ m, ∀ᵐ r ∂(volume.restrict (corner ℝ (m + 1))), r ≠ 0 := fun m => ae_restrict_of_ae (compl_mem_ae_iff.2 (measure_singleton _))
  have h0 : ∀ᵐ p ∂(volume.restrict (corner ℝ 3)), density β p = div W p := by
    filter_upwards [ae_restrict_mem (hm 3), hae 2] with p hp hp0
    have hp' := hS ⟨hp, hp0⟩
    rw [density_eq_div_symbol (hβ' p hp') (hx p hp')]
    refine Finset.sum_congr rfl fun i _ => ?_
    have h2 : (fun q => symbolField x β q i) =ᶠ[nhds p] fun q => W q i :=
      Filter.eventually_of_mem (hU.mem_nhds hp') fun q hq => congrFun (hW q hq) i
    rw [h2.fderiv_eq]
  have h1 : ∫ p in corner ℝ 3, density β p = ∫ p in corner ℝ 3, div W p := integral_congr_ae h0
  have hf : ∀ i, faceInt (fun r => β (face i r)) (fun r => l (face i r)) = ∫ r in corner ℝ 2,
      (diagAt β (face i r) (faceEdge i 0) *
        fderiv ℝ l (face i r) (faceEdge i 1) -
      diagAt β (face i r) (faceEdge i 1) *
        fderiv ℝ l (face i r) (faceEdge i 0)) := fun i => by
    obtain ⟨L, hL, e0⟩ := exists_hasFDerivAt_face i
    refine integral_congr_ae ?_
    filter_upwards [ae_restrict_mem (hm 2), hae 1] with r hr hr0
    have hr' : face i r ∈ U := hS ⟨face_mem i hr, fun e => hr0 (by
      have e0 := congrFun e 0
      have e1 := congrFun e 1
      have e2 := congrFun e 2
      funext j
      fin_cases i <;> fin_cases j <;> simp_all [face])⟩
    have h3 : ∀ v, fderiv ℝ (fun r => l (face i r)) r v = fderiv ℝ l (face i r) (L v) := fun v =>
      congrArg (fun T : (Fin 2 → ℝ) →L[ℝ] ℂ => T v) ((hld _ hr').hasFDerivAt.comp r (hL r)).fderiv
    simp only [diagAt_comp (hL r) (hβd _ hr'), h3, e0]
  have k : DivFormula W := key hWc h0
  rw [DivFormula] at k
  rw [h1, k, hf, hf, hf, hf]
  have g0 : ∀ r, W ![1 - r 0 - r 1, r 0, r 1] 0 + W ![1 - r 0 - r 1, r 0, r 1] 1 + W ![1 - r 0 - r 1, r 0, r 1] 2 =
      diagAt β (face 0 r) (Pi.single 1 1 - Pi.single 0 1) * fderiv ℝ l (face 0 r) (Pi.single 2 1 - Pi.single 0 1) -
        diagAt β (face 0 r) (Pi.single 2 1 - Pi.single 0 1) * fderiv ℝ l (face 0 r) (Pi.single 1 1 - Pi.single 0 1) := fun r => by
    have diagAt_sub : ∀ (B : (Fin 3 → ℝ) → SL2C) (r v w : Fin 3 → ℝ), diagAt B r (v - w) = diagAt B r v - diagAt B r w := fun B r v w => by
      simp only [diagAt, formH, map_sub]; ring
    simp only [diagAt_sub, map_sub]
    show W (face 0 r) 0 + W (face 0 r) 1 + W (face 0 r) 2 = _
    simp only [W, logField, wedge, diagForm_eq β, Matrix.cons_val]
    ring
  have g2 : -(∫ r in corner ℝ 2, W ![r 0, 0, r 1] 1) = ∫ r in corner ℝ 2, (diagAt β (face 2 r) (Pi.single 0 1) * fderiv ℝ l (face 2 r) (Pi.single 2 1) -
      diagAt β (face 2 r) (Pi.single 2 1) * fderiv ℝ l (face 2 r) (Pi.single 0 1)) := by
    rw [← integral_neg]
    refine setIntegral_congr_fun (hm 2) fun r _ => ?_
    show -W (face 2 r) 1 = _
    simp only [W, logField, wedge, diagForm_eq β, Matrix.cons_val]
    ring
  simp only [g0]
  rw [sub_eq_add_neg (_ - _) (∫ r in corner ℝ 2, W ![r 0, 0, r 1] 1), g2]
  rfl

end QOU.HyperbolicVolume.Neumann
