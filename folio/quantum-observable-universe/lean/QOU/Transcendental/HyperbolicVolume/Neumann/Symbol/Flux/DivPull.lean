import QOU.Transcendental.HyperbolicVolume.Neumann.IntegralDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Flux.TriDet
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Calculus.ContDiff.Basic
import Mathlib.Analysis.Calculus.ContDiff.Operations

/-!
# The pullback of a 2-form given by a vector field

Archimedean step: T3 div_pullField
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology

/-- The partial derivative of `P` in the direction of the coordinate `k`. -/
noncomputable def partialPt {n : ℕ} (P : (Fin n → ℝ) → Fin 3 → ℝ) (q : Fin n → ℝ) (k : Fin n) : Fin 3 → ℝ := fderiv ℝ P q (Pi.single k 1)

/-- The vector field of the pullback of the 2-form of `W` under `P`. -/
noncomputable def pullField (W : (Fin 3 → ℝ) → Fin 3 → ℂ) (P : (Fin 3 → ℝ) → Fin 3 → ℝ) (q : Fin 3 → ℝ) : Fin 3 → ℂ :=
  ![triDet (W (P q)) (partialPt P q 1) (partialPt P q 2), triDet (W (P q)) (partialPt P q 2) (partialPt P q 0),
    triDet (W (P q)) (partialPt P q 0) (partialPt P q 1)]

/-- **The divergence of the pullback.** -/
theorem div_pullField {W : (Fin 3 → ℝ) → Fin 3 → ℂ} {P : (Fin 3 → ℝ) → Fin 3 → ℝ} {q : Fin 3 → ℝ} (hP : ContDiffAt ℝ 2 P q)
    (hW : ∀ i, ContDiffAt ℝ 1 (fun p => W p i) (P q)) :
    (∀ i, ContDiffAt ℝ 1 (fun q => pullField W P q i) q) ∧ div (pullField W P) q = triDet (fun i => (partialPt P q 0 i : ℂ)) (partialPt P q 1) (partialPt P q 2) * div W (P q) := by
  have hP1 : ∀ k i, ContDiffAt ℝ 1 (fun r => partialPt P r k i) q := fun k i =>
    contDiffAt_pi.1 ((hP.fderiv_right (m := 1) (by norm_num)).clm_apply contDiffAt_const) i
  have hPc : ∀ k i, ContDiffAt ℝ 1 (fun r => (partialPt P r k i : ℂ)) q := fun k i => Complex.ofRealCLM.contDiff.contDiffAt.comp q (hP1 k i)
  have hWc : ∀ i, ContDiffAt ℝ 1 (fun r => W (P r) i) q := fun i => ContDiffAt.comp (g := fun p => W p i) q (hW i) (hP.of_le (by norm_num))
  have hT : ∀ k l, ContDiffAt ℝ 1 (fun r => triDet (W (P r)) (partialPt P r k) (partialPt P r l)) q := fun k l => by
    unfold triDet
    exact ((((hWc 0).mul (((hPc k 1).mul (hPc l 2)).sub ((hPc k 2).mul (hPc l 1)))).add
      ((hWc 1).mul (((hPc k 2).mul (hPc l 0)).sub ((hPc k 0).mul (hPc l 2))))).add
      ((hWc 2).mul (((hPc k 0).mul (hPc l 1)).sub ((hPc k 1).mul (hPc l 0)))))
  refine ⟨fun i => by fin_cases i; exacts [hT 1 2, hT 2 0, hT 0 1], ?_⟩
  -- the derivatives of the factors
  let A : Fin 3 → Fin 3 → Fin 3 → ℂ := fun m k i => fderiv ℝ (fun r => (partialPt P r k i : ℂ)) q (Pi.single m 1)
  let V : Fin 3 → Fin 3 → ℂ := fun m i => fderiv ℝ (fun r => W (P r) i) q (Pi.single m 1)
  let G : Fin 3 → Fin 3 → ℂ := fun i j => fderiv ℝ (fun p => W p i) (P q) (Pi.single j 1)
  have hA : ∀ m k i, A m k i = A k m i := fun m k i => by
    have h1 : ∀ k m, A m k i = ((fderiv ℝ (fderiv ℝ P) q (Pi.single m 1) (Pi.single k 1) i : ℝ) : ℂ) := fun k m => by
      have h2 : HasFDerivAt (fderiv ℝ P) (fderiv ℝ (fderiv ℝ P) q) q :=
        ((hP.fderiv_right (m := 1) (by norm_num)).differentiableAt (by simp)).hasFDerivAt
      have h3 := hasFDerivAt_pi'.1 (h2.clm_apply (hasFDerivAt_const (Pi.single k (1 : ℝ)) q)) i
      have h4 := (Complex.ofRealCLM.hasFDerivAt (x := partialPt P q k i)).comp q h3
      show fderiv ℝ (fun r => (partialPt P r k i : ℂ)) q (Pi.single m 1) = _
      have h5 := h4.fderiv
      simp only [Function.comp_def] at h5
      have h6 : (fun r => (partialPt P r k i : ℂ)) = fun x => Complex.ofRealCLM (fderiv ℝ P x (Pi.single k 1) i) := rfl
      rw [h6, h5]
      simp
    rw [h1, h1]
    have h2 := (hP.isSymmSndFDerivAt (by simp)).eq (Pi.single m 1) (Pi.single k 1)
    rw [h2]
  have hV : ∀ m i, V m i = G i 0 * partialPt P q m 0 + G i 1 * partialPt P q m 1 + G i 2 * partialPt P q m 2 := fun m i => by
    have h1 := ((hW i).differentiableAt (by simp)).hasFDerivAt.comp q (hP.differentiableAt (by norm_num)).hasFDerivAt
    have h2 : V m i = fderiv ℝ (fun p => W p i) (P q) (partialPt P q m) := by
      show fderiv ℝ (fun r => W (P r) i) q _ = _
      have h3 := h1.fderiv
      simp only [Function.comp_def] at h3
      rw [h3]; rfl
    have h3 : partialPt P q m = ∑ j, partialPt P q m j • (Pi.single j (1 : ℝ) : Fin 3 → ℝ) := by
      funext k; simp [Finset.sum_apply, Pi.single_apply]
    rw [h2]
    conv_lhs => rw [h3]
    rw [Fin.sum_univ_three, map_add, map_add, map_smul, map_smul, map_smul]
    simp only [Complex.real_smul, G]
    ring
  have hd : ∀ m k l, fderiv ℝ (fun r => triDet (W (P r)) (partialPt P r k) (partialPt P r l)) q (Pi.single m 1) = _ := fun m k l =>
    fderiv_triDet (w' := V m) (a' := A m k) (b' := A m l) (fun i => (hWc i).differentiableAt one_ne_zero) (fun i => (hPc k i).differentiableAt one_ne_zero)
      (fun i => (hPc l i).differentiableAt (by simp)) (fun _ => rfl) (fun _ => rfl) fun _ => rfl
  have h0 : div (pullField W P) q = fderiv ℝ (fun r => triDet (W (P r)) (partialPt P r 1) (partialPt P r 2)) q (Pi.single 0 1) +
      fderiv ℝ (fun r => triDet (W (P r)) (partialPt P r 2) (partialPt P r 0)) q (Pi.single 1 1) +
      fderiv ℝ (fun r => triDet (W (P r)) (partialPt P r 0) (partialPt P r 1)) q (Pi.single 2 1) := by
    rw [div, Fin.sum_univ_three]; rfl
  have h1 : div W (P q) = G 0 0 + G 1 1 + G 2 2 := by rw [div, Fin.sum_univ_three]
  rw [h0, h1, hd, hd, hd]
  have hA10 := hA 1 0; have hA20 := hA 2 0; have hA21 := hA 2 1
  clear_value A V G
  simp only [triDet, hV, hA10, hA20, hA21]
  ring

end QOU.HyperbolicVolume.Neumann
