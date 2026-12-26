import QOU.Transcendental.HyperbolicVolume.Neumann.ContinuousDensity
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffLogDeriv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleBound
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleFieldDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnCoeff

/-!
# The 2-form near a curve has the size `1/ρ`

Archimedean step: T3 po_turnField
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {K : Set (Fin 3 → ℝ)}

theorem Bd.comp {f : (Fin 3 → ℝ) → ℝ} (hf : Bd K f) {F : ℝ → ℝ} (hF : Continuous F) : Bd K fun y => F (f y) := by
  obtain ⟨C, h0, h⟩ := hf
  obtain ⟨M, hM⟩ := (isCompact_Icc (a := -C) (b := C)).exists_bound_of_continuousOn hF.continuousOn
  exact ⟨max M 0, le_max_right _ _, fun y hy h1 => (hM _ (abs_le.1 (h y hy h1))).trans (le_max_left _ _)⟩

theorem bd_tri {R : Type*} [NormedCommRing R] {a b c : (Fin 3 → ℝ) → Fin 3 → R} (ha : ∀ i, Bd K fun y => a y i) (hb : ∀ i, Bd K fun y => b y i)
    (hc : ∀ i, Bd K fun y => c y i) : Bd K fun y => tri (a y) (b y) (c y) :=
  (((ha 0).mul (((hb 1).mul (hc 2)).sub ((hb 2).mul (hc 1)))).sub ((hb 0).mul (((ha 1).mul (hc 2)).sub ((ha 2).mul (hc 1))))).add
    ((hc 0).mul (((ha 1).mul (hb 2)).sub ((ha 2).mul (hb 1))))

theorem bd_circle (u : (Fin 3 → ℝ) → Circle) : (Bd K fun y => (u y : ℂ)) ∧ Bd K fun y => star (u y : ℂ) :=
  ⟨⟨1, zero_le_one, fun y _ _ => (Circle.norm_coe _).le⟩, 1, zero_le_one, fun y _ _ => by rw [norm_star]; exact (Circle.norm_coe _).le⟩

theorem bd_pairVec {a b : (Fin 3 → ℝ) → ℂ} (ha : Bd K a) (hb : Bd K b) (i : Fin 4) : Bd K fun y => pairVec (a y) (b y) i := by
  fin_cases i
  exacts [ha.re, ha.im, hb.re, hb.im]

theorem bd_tail {x : (Fin 3 → ℝ) → Fin 4 → ℝ} (hx : ∀ i, Bd K fun y => x y i) (i : Fin 3) : Bd K fun y => tail (x y) i := by
  fin_cases i
  exacts [hx 1, hx 2, hx 3]

/-- The bounds for a smooth map. -/
theorem bd_smooth (hK : IsCompact K) {β : (Fin 3 → ℝ) → SL2C} (hβ : ∀ y ∈ K, ∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) y) :
    (∀ i j, Bd K fun y => β y i j) ∧ (∀ m i j, Bd K fun y => partialDeriv β y m i j) ∧ (∀ m i, Bd K fun y => logDeriv β y m i) ∧
      Bd K (density β) := by
  refine ⟨fun i j => Bd.of_continuousOn hK fun y hy => (hβ y hy i j).continuousAt.continuousWithinAt, fun m i j => ?_, fun m i => ?_, ?_⟩
  · refine Bd.of_continuousOn hK fun y hy => ContinuousAt.continuousWithinAt ?_
    exact ((ContinuousLinearMap.apply ℝ ℂ (Pi.single m (1 : ℝ) : Fin 3 → ℝ)).continuous.continuousAt).comp
      ((hβ y hy i j).fderiv_right (m := 1) (by norm_num)).continuousAt
  · exact Bd.of_continuousOn hK fun y hy => (contDiffAt_logDeriv (hβ y hy) m i).continuousAt.continuousWithinAt
  · exact Bd.of_continuousOn hK fun y hy => (continuousAt_density (hβ y hy)).continuousWithinAt

theorem bd_mixed {b g : (Fin 3 → ℝ) → SL2C} (hb : ∀ m i, Bd K fun y => logDeriv b y m i) (hg : ∀ m i, Bd K fun y => logDeriv g y m i)
    (m l : Fin 3) : Bd K (mixed b g m l) := by
  have h : ∀ m l, Bd K fun y => tr (logDeriv b y m) (logDeriv g y l) := fun m l =>
    (((Bd.const 2).mul ((hb m 0).mul (hg l 0))).add ((hb m 1).mul (hg l 2))).add ((hb m 2).mul (hg l 1))
  exact (h m l).sub (h l m)

theorem bd_quat {g : (Fin 3 → ℝ) → SL2C} (hg : ∀ i j, Bd K fun y => g y i j) (u : (Fin 3 → ℝ) → Circle) (i : Fin 4) :
    Bd K fun y => quat (g y * rotation (u y)) i := by
  simp only [quat_mul_rotation]
  exact bd_pairVec ((hg 0 0).mul (bd_circle u).1) ((hg 0 1).mul (bd_circle u).2) i

/-- **The field has the size `1/ρ`.** -/
theorem po_turnField (hK : IsCompact K) {ψ : ℝ → ℝ} (hψ : Continuous ψ) (k : SL2C) {b g : (Fin 3 → ℝ) → SL2C}
    (hb : ∀ y ∈ K, ∀ i j, ContDiffAt ℝ 2 (fun q => b q i j) y) (hg : ∀ y ∈ K, ∀ i j, ContDiffAt ℝ 2 (fun q => (g q) i j) y)
    (hkg : ∀ y ∈ K, ∀ i j, ContDiffAt ℝ 2 (fun q => (k * g q) i j) y) (u : (Fin 3 → ℝ) → Circle) (i : Fin 3) :
    Po K fun y => turnField ψ k b g (angleForm y) (u y) y i := by
  obtain ⟨-, -, b3, -⟩ := bd_smooth hK hb
  obtain ⟨-, -, g3, -⟩ := bd_smooth hK hg
  obtain ⟨g1, g2, -, -⟩ := bd_smooth hK hkg
  obtain ⟨u1, u2⟩ := bd_circle (K := K) u
  have hX := bd_quat g1 u
  have hP : ∀ m i, Bd K fun y => turnP (fun q => k * g q) y (u y) m i := fun m i => bd_pairVec ((g2 m 0 0).mul u1) ((g2 m 0 1).mul u2) i
  have hQ : ∀ i, Bd K fun y => turnQ (k * g y) (u y) i := fun i =>
    bd_pairVec ((Bd.const _).mul ((g1 0 0).mul u1)) ((Bd.const _).mul ((g1 0 1).mul u2)) i
  have hS : ∀ m, Bd K fun y => turnPart ψ k b g (u y) m y := fun m =>
    ((Bd.const Complex.I).mul ((b3 m 0).sub (g3 m 0))).add ((Bd.const 4).mul (((hX 0).comp hψ).mul
      (bd_tri (bd_tail hX) (bd_tail (hP m)) (bd_tail hQ))).ofReal)
  have hR : ∀ m l, Bd K fun y => turnRest ψ k b g (u y) m l y := fun m l =>
    (bd_mixed b3 g3 m l).add ((Bd.const 4).mul (((hX 0).comp hψ).mul (bd_tri (bd_tail hX) (bd_tail (hP m)) (bd_tail (hP l)))).ofReal)
  have hC : ∀ m l, Po K fun y => turnCoeff ψ k b g (angleForm y) (u y) m l y := fun m l =>
    ((hR m l).po hK).add (((po_angleForm K l).ofReal.mul_bd (hS m)).sub ((po_angleForm K m).ofReal.mul_bd (hS l)))
  fin_cases i
  exacts [hC 1 2, hC 2 0, hC 0 1]

/-- The densities of the turned maps have the size `1/ρ`. -/
theorem po_density (hK : IsCompact K) {β : (Fin 3 → ℝ) → SL2C} (hβ : ∀ y ∈ K, ∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) y)
    {ε : (Fin 3 → ℝ) → (Fin 3 → ℝ) → Circle} (hε : ∀ y ∈ K, axisSq y ≠ 0 → HasHalfAngle (ε y) y (angleForm y)) :
    Po K fun y => density (fun q => β q * rotation (ε y q)) y := by
  obtain ⟨-, -, b3, b4⟩ := bd_smooth hK hβ
  have hm : ∀ m l, Bd K fun y => logDeriv β y m 1 * logDeriv β y l 2 - logDeriv β y m 2 * logDeriv β y l 1 := fun m l =>
    ((b3 m 1).mul (b3 l 2)).sub ((b3 m 2).mul (b3 l 1))
  have h := (b4.po hK).add ((Bd.const (Complex.I / 2)).mul_po ((((po_angleForm K 0).ofReal.mul_bd (hm 1 2)).sub
    ((po_angleForm K 1).ofReal.mul_bd (hm 0 2))).add ((po_angleForm K 2).ofReal.mul_bd (hm 0 1))))
  obtain ⟨C, h0, h⟩ := h
  refine ⟨C, h0, fun y hy h1 => ?_⟩
  exact (congrArg norm (density_mul_rotation (fun i j => (hβ y hy i j).differentiableAt (by norm_num)) (hε y hy h1))).trans_le (h y hy h1)

/-- **The derivative has the size `1/ρ`.** -/
theorem po_turnDiv (hK : IsCompact K) {ψ : ℝ → ℝ} (hψ : ContDiff ℝ 1 ψ) (k : SL2C) {b τ g : (Fin 3 → ℝ) → SL2C}
    (hb : ∀ y ∈ K, ∀ i j, ContDiffAt ℝ 2 (fun q => b q i j) y) (hτ : ∀ y ∈ K, ∀ i j, ContDiffAt ℝ 2 (fun q => τ q i j) y)
    (hg : ∀ y ∈ K, ∀ i j, ContDiffAt ℝ 2 (fun q => g q i j) y) (hkg : ∀ y ∈ K, ∀ i j, ContDiffAt ℝ 2 (fun q => (k * g q) i j) y)
    {ε : (Fin 3 → ℝ) → (Fin 3 → ℝ) → Circle} (hε : ∀ y ∈ K, axisSq y ≠ 0 → HasHalfAngle (ε y) y (angleForm y)) :
    Po K fun y => 2 * density τ y - 2 * density (fun q => b q * rotation (ε y q)) y +
      2 * ((1 - radialFactor ψ (quat (k * g y * rotation (ε y y)) 0) : ℝ) : ℂ) * density (fun q => g q * rotation (ε y q)) y := by
  obtain ⟨-, -, -, b4⟩ := bd_smooth hK hτ
  obtain ⟨g1, -, -, -⟩ := bd_smooth hK hkg
  have hX := bd_quat g1 fun y => ε y y
  have hc : Continuous fun t => 1 - radialFactor ψ t := by
    have h1 := hψ.continuous
    have h2 := hψ.continuous_deriv le_rfl
    unfold radialFactor; fun_prop
  exact ((((Bd.const 2).mul b4).po hK).sub ((Bd.const 2).mul_po (po_density hK hb hε))).add
    (((Bd.const 2).mul ((hX 0).comp hc).ofReal).mul_po (po_density hK hg hε))

end QOU.HyperbolicVolume.Neumann
