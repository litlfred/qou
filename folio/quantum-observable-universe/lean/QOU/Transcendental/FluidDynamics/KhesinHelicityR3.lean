import QOU.FluidDynamics.KhesinHelicityAlgebraic
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Calculus.FDeriv.Mul
import Mathlib.Analysis.Calculus.FDeriv.Pi
import Mathlib.LinearAlgebra.CrossProduct
import Mathlib.LinearAlgebra.Matrix.Adjugate
import Mathlib.MeasureTheory.Function.Jacobian

/-!
# QOU.FluidDynamics.KhesinHelicityR3 — helicity is invariant under volume-preserving maps (ℝ³)

-- Ref: [helicity03mmj] Khesin, *Geometry of higher helicities*, Def. 2.1 and Thm. 2.2 (§2,
-- p. 991); attributed there to Arnold, *The asymptotic Hopf invariant and its applications* (1974).

**Scope modelled.** Khesin states Thm. 2.2 on a 3-manifold `M` with volume form `μ`, for a
null-homologous divergence-free field `ξ` and a diffeomorphism `φ` with `φ^*μ = μ`. Mathlib has no
exterior derivative, wedge product or integration of forms on manifolds, so this file proves the
coordinate case `M = ℝ³` with its Lebesgue volume, where `ω_ξ = i_ξ μ`, `d⁻¹ω_ξ` is a vector
potential `A` with `curl A = ξ`, and `H(ξ) = ∫ ξ ⬝ᵥ A`. It is a special case of the source
theorem, not the theorem on a general `M`.

**Proved here, sorry-free.**
* `dForm_pullCov`: naturality of `d` on 1-forms, `d(ψ^*A)(u,v) = dA(Dψ u, Dψ v)`, from the
  symmetry of `D²ψ` (Schwarz, `ContDiffAt.isSymmSndFDerivAt`).
* `curl_pullCov`: `curl(ψ^*A) = adj(Dψ) · (curl A ∘ ψ)`, via the cofactor identity
  `(Mu) × (Mv) = adj(M)ᵀ(u × v)`.
* `VolDiffeo.curl_pullPot`: for `det Dφ = 1`, `adj(Dφ⁻¹) = Dφ ∘ φ⁻¹`, so the transported potential
  `(φ⁻¹)^*A` is a potential of the push-forward `φ_*ξ = (Dφ · ξ) ∘ φ⁻¹`.
* `helicity_pushVF_pullPot`: `H(φ_*ξ, (φ⁻¹)^*A) = H(ξ, A)`, by the change-of-variables formula
  (`integral_image_eq_integral_abs_det_fderiv_smul`) with `|det Dφ| = 1`.
* `khesinTheorem22_of_gauge`: Thm. 2.2 with an arbitrary `C¹` potential of `φ_*ξ`, from the named
  hypothesis below.

**Named hypothesis.** `HelicityGaugeInvariance`: the helicity does not depend on the choice of
potential (the "independent of the primitive" clause of Def. 2.1). It needs the Poincaré lemma
on `ℝ³` and an integration by parts; see its docstring for why it is true.

**Reading chosen.** Khesin's `ξ` is divergence-free and null-homologous; on `ℝ³` this is the
existence of a potential, which is taken as the hypothesis `curl A = ξ` (so no separate
divergence condition is needed). Fields are compactly supported, so the helicity integral exists.
`curl` is defined from the exterior derivative of the 1-form `B ⬝ᵥ ·` (`dForm`), and
`curl_eq_classical` checks it is the classical curl for differentiable `B`.

§7c: the base ring is `ℝ`; the statement involves Lebesgue integration, derivatives of real
vector fields and a determinant condition, all archimedean, as in the source.
-/

open Matrix

namespace QOU.FluidDynamics.KhesinHelicityR3

/-- Space `ℝ³` as `Fin 3 → ℝ`. -/
abbrev E3 := Fin 3 → ℝ

/-- Product rule for the dot product of two vector fields. -/
theorem hasFDerivAt_dot {F G : E3 → E3} {F' G' : E3 →L[ℝ] E3} {y : E3}
    (hF : HasFDerivAt F F' y) (hG : HasFDerivAt G G' y) :
    HasFDerivAt (fun z => F z ⬝ᵥ G z)
      (∑ i, (F y i • (ContinuousLinearMap.proj i).comp G' +
        G y i • (ContinuousLinearMap.proj i).comp F')) y := by
  have hFi : ∀ i : Fin 3, HasFDerivAt (fun z => F z i) ((ContinuousLinearMap.proj i).comp F') y :=
    fun i => hasFDerivAt_pi'.1 hF i
  have hGi : ∀ i : Fin 3, HasFDerivAt (fun z => G z i) ((ContinuousLinearMap.proj i).comp G') y :=
    fun i => hasFDerivAt_pi'.1 hG i
  simp only [dotProduct]
  exact HasFDerivAt.fun_sum fun i _ => (hFi i).mul (hGi i)

theorem fderiv_dot_apply {F G : E3 → E3} {y : E3} (hF : DifferentiableAt ℝ F y)
    (hG : DifferentiableAt ℝ G y) (u : E3) :
    fderiv ℝ (fun z => F z ⬝ᵥ G z) y u =
      fderiv ℝ F y u ⬝ᵥ G y + F y ⬝ᵥ fderiv ℝ G y u := by
  rw [(hasFDerivAt_dot hF.hasFDerivAt hG.hasFDerivAt).fderiv]
  simp only [ContinuousLinearMap.coe_sum', Finset.sum_apply, ContinuousLinearMap.add_apply,
    ContinuousLinearMap.smul_apply, ContinuousLinearMap.coe_comp', Function.comp_apply,
    ContinuousLinearMap.proj_apply, smul_eq_mul, dotProduct, Finset.sum_add_distrib]
  rw [add_comm]
  congr 1; all_goals exact Finset.sum_congr rfl fun i _ => mul_comm _ _


/-- The standard basis vector `eᵢ`. -/
abbrev e (i : Fin 3) : E3 := Pi.single i 1

theorem eq_sum_e (w : E3) : w = ∑ k, w k • e k := by
  ext j; fin_cases j <;> simp [e, Pi.single_apply]

/-- The exterior derivative of the 1-form `z ↦ B z ⬝ᵥ ·`, evaluated on `(u, v)`:
`dB(u, v) = ∂ᵤ(B ⬝ᵥ v) − ∂ᵥ(B ⬝ᵥ u)`. -/
noncomputable def dForm (B : E3 → E3) (y u v : E3) : ℝ :=
  fderiv ℝ (fun z => B z ⬝ᵥ v) y u - fderiv ℝ (fun z => B z ⬝ᵥ u) y v

/-- The curl, as the vector representing the 2-form `dB`:
`curl B = (dB(e₁,e₂), dB(e₂,e₀), dB(e₀,e₁))`. -/
noncomputable def curl (B : E3 → E3) (y : E3) : E3 :=
  ![dForm B y (e 1) (e 2), dForm B y (e 2) (e 0), dForm B y (e 0) (e 1)]

theorem dForm_of_differentiableAt {B : E3 → E3} {y : E3} (hB : DifferentiableAt ℝ B y)
    (u v : E3) : dForm B y u v = fderiv ℝ B y u ⬝ᵥ v - fderiv ℝ B y v ⬝ᵥ u := by
  unfold dForm
  rw [fderiv_dot_apply hB (differentiableAt_const v), fderiv_dot_apply hB (differentiableAt_const u)]
  simp

/-- Sanity check: for differentiable `B`, `curl` is the classical curl
`(∂₁B₂ − ∂₂B₁, ∂₂B₀ − ∂₀B₂, ∂₀B₁ − ∂₁B₀)`, with `∂ⱼBₖ = (DB · eⱼ)ₖ`. -/
theorem curl_eq_classical {B : E3 → E3} {y : E3} (hB : DifferentiableAt ℝ B y) :
    curl B y = ![fderiv ℝ B y (e 1) 2 - fderiv ℝ B y (e 2) 1,
      fderiv ℝ B y (e 2) 0 - fderiv ℝ B y (e 0) 2,
      fderiv ℝ B y (e 0) 1 - fderiv ℝ B y (e 1) 0] := by
  ext i; fin_cases i <;>
    simp [curl, dForm_of_differentiableAt hB, dotProduct, Fin.sum_univ_three, e]

theorem dForm_eq_curl_dot_cross {B : E3 → E3} {y : E3} (hB : DifferentiableAt ℝ B y)
    (u v : E3) : dForm B y u v = curl B y ⬝ᵥ (u ⨯₃ v) := by
  have hD : ∀ w : E3, fderiv ℝ B y w = ∑ k, w k • fderiv ℝ B y (e k) := fun w => by
    conv_lhs => rw [eq_sum_e w]
    simp [map_sum, map_smul]
  rw [curl_eq_classical hB, dForm_of_differentiableAt hB, hD u, hD v]
  simp [dotProduct, Fin.sum_univ_three, cross_apply]
  ring


/-- Pull-back of the covector field `A` along `ψ`: `(ψ^* A)(z) = (Dψ(z))ᵀ A(ψ z)`, i.e. the
vector representing the 1-form `w ↦ A(ψ z) ⬝ᵥ Dψ(z) w`. -/
noncomputable def pullCov (ψ A : E3 → E3) (z : E3) : E3 :=
  fun k => A (ψ z) ⬝ᵥ fderiv ℝ ψ z (e k)

theorem pullCov_dot (ψ A : E3 → E3) (z w : E3) :
    pullCov ψ A z ⬝ᵥ w = A (ψ z) ⬝ᵥ fderiv ℝ ψ z w := by
  conv_rhs => rw [eq_sum_e w]
  simp only [map_sum, map_smul, dotProduct_sum, dotProduct_smul, smul_eq_mul]
  simp only [dotProduct]
  exact Finset.sum_congr rfl fun k _ => mul_comm _ _

/-- **Naturality of the exterior derivative** (the step that needs `D²ψ` symmetric):
`d(ψ^* A)_y(u, v) = dA_{ψ y}(Dψ u, Dψ v)` for `ψ` of class `C²` at `y`. -/
theorem dForm_pullCov {ψ A : E3 → E3} {y : E3} (hψ : ContDiffAt ℝ 2 ψ y)
    (hA : DifferentiableAt ℝ A (ψ y)) (u v : E3) :
    dForm (pullCov ψ A) y u v = dForm A (ψ y) (fderiv ℝ ψ y u) (fderiv ℝ ψ y v) := by
  have hψd : DifferentiableAt ℝ ψ y := hψ.differentiableAt (by norm_num)
  have hAψ : DifferentiableAt ℝ (fun z => A (ψ z)) y := hA.comp y hψd
  have hDψ : DifferentiableAt ℝ (fderiv ℝ ψ) y :=
    (hψ.fderiv_right (m := 1) (by norm_num)).differentiableAt le_rfl
  have hcol : ∀ w : E3, DifferentiableAt ℝ (fun z => fderiv ℝ ψ z w) y := fun w =>
    hDψ.clm_apply (differentiableAt_const w)
  have hcolD : ∀ w x : E3, fderiv ℝ (fun z => fderiv ℝ ψ z w) y x =
      fderiv ℝ (fderiv ℝ ψ) y x w := fun w x => by
    rw [fderiv_clm_apply hDψ (differentiableAt_const w)]
    simp
  have hcomp : ∀ x : E3, fderiv ℝ (fun z => A (ψ z)) y x = fderiv ℝ A (ψ y) (fderiv ℝ ψ y x) :=
    fun x => by
      rw [show (fun z => A (ψ z)) = A ∘ ψ from rfl, fderiv_comp y hA hψd]
      rfl
  have hsymm := hψ.isSymmSndFDerivAt (by simp [minSmoothness_of_isRCLikeNormedField])
  unfold dForm
  simp only [pullCov_dot]
  rw [fderiv_dot_apply hAψ (hcol v), fderiv_dot_apply hAψ (hcol u), hcolD, hcolD, hcomp, hcomp,
    fderiv_dot_apply hA (differentiableAt_const _), fderiv_dot_apply hA (differentiableAt_const _),
    hsymm u v]
  simp


/-- The Jacobian matrix `(Dψ(y))ᵢⱼ = ∂ⱼψᵢ`. -/
noncomputable def jac (ψ : E3 → E3) (y : E3) : Matrix (Fin 3) (Fin 3) ℝ :=
  LinearMap.toMatrix' (fderiv ℝ ψ y : E3 →ₗ[ℝ] E3)

theorem fderiv_eq_jac_mulVec (ψ : E3 → E3) (y u : E3) : fderiv ℝ ψ y u = jac ψ y *ᵥ u :=
  (LinearMap.toMatrix'_mulVec _ u).symm

theorem det_jac (ψ : E3 → E3) (y : E3) : (jac ψ y).det = (fderiv ℝ ψ y).det :=
  LinearMap.det_toMatrix' _

/-- The cofactor identity `(M u) × (M v) = adj(M)ᵀ (u × v)`. -/
theorem mulVec_cross_mulVec (M : Matrix (Fin 3) (Fin 3) ℝ) (u v : E3) :
    (M *ᵥ u) ⨯₃ (M *ᵥ v) = M.adjugateᵀ *ᵥ (u ⨯₃ v) := by
  ext i; fin_cases i <;>
    simp [cross_apply, mulVec, dotProduct, Fin.sum_univ_three, adjugate_fin_three] <;> ring

theorem dot_mulVec_cross_mulVec (M : Matrix (Fin 3) (Fin 3) ℝ) (c u v : E3) :
    c ⬝ᵥ ((M *ᵥ u) ⨯₃ (M *ᵥ v)) = (M.adjugate *ᵥ c) ⬝ᵥ (u ⨯₃ v) := by
  rw [mulVec_cross_mulVec, dotProduct_mulVec, vecMul_transpose]

/-- **Curl naturality.** For `ψ` of class `C²` and `A` differentiable,
`curl(ψ^* A)(y) = adj(Dψ(y)) · curl A(ψ y)`. -/
theorem curl_pullCov {ψ A : E3 → E3} {y : E3} (hψ : ContDiffAt ℝ 2 ψ y)
    (hA : DifferentiableAt ℝ A (ψ y)) :
    curl (pullCov ψ A) y = (jac ψ y).adjugate *ᵥ curl A (ψ y) := by
  have key : ∀ u v : E3, dForm (pullCov ψ A) y u v =
      ((jac ψ y).adjugate *ᵥ curl A (ψ y)) ⬝ᵥ (u ⨯₃ v) := fun u v => by
    rw [dForm_pullCov hψ hA, dForm_eq_curl_dot_cross hA, fderiv_eq_jac_mulVec,
      fderiv_eq_jac_mulVec, dot_mulVec_cross_mulVec]
  ext i; fin_cases i <;> simp [curl, key, cross_apply, dotProduct, Fin.sum_univ_three, e]


/-- A volume-preserving `C²` diffeomorphism of `ℝ³`: a two-sided inverse pair of `C²` maps
whose Jacobian determinant is `1` everywhere. -/
structure VolDiffeo where
  /-- the map `φ` -/
  toFun : E3 → E3
  /-- its inverse `φ⁻¹` -/
  invFun : E3 → E3
  left_inv : ∀ x, invFun (toFun x) = x
  right_inv : ∀ y, toFun (invFun y) = y
  contDiff_toFun : ContDiff ℝ 2 toFun
  contDiff_invFun : ContDiff ℝ 2 invFun
  det_one : ∀ x, (fderiv ℝ toFun x).det = 1

namespace VolDiffeo

variable (φ : VolDiffeo)

theorem differentiable_toFun : Differentiable ℝ φ.toFun :=
  φ.contDiff_toFun.differentiable (by norm_num)

theorem differentiable_invFun : Differentiable ℝ φ.invFun :=
  φ.contDiff_invFun.differentiable (by norm_num)

theorem inv_comp (x : E3) :
    (fderiv ℝ φ.invFun (φ.toFun x)).comp (fderiv ℝ φ.toFun x) = ContinuousLinearMap.id ℝ E3 := by
  rw [← fderiv_comp x (φ.differentiable_invFun _) (φ.differentiable_toFun _),
    show φ.invFun ∘ φ.toFun = id from funext φ.left_inv, fderiv_id]

theorem comp_inv (y : E3) :
    (fderiv ℝ φ.toFun (φ.invFun y)).comp (fderiv ℝ φ.invFun y) = ContinuousLinearMap.id ℝ E3 := by
  rw [← fderiv_comp y (φ.differentiable_toFun _) (φ.differentiable_invFun _),
    show φ.toFun ∘ φ.invFun = id from funext φ.right_inv, fderiv_id]

/-- The push-forward `φ_* ξ = (Dφ · ξ) ∘ φ⁻¹` of a vector field. -/
noncomputable def pushVF (ξ : E3 → E3) (y : E3) : E3 :=
  fderiv ℝ φ.toFun (φ.invFun y) (ξ (φ.invFun y))

/-- The transported potential `(φ⁻¹)^* A`. -/
noncomputable def pullPot (A : E3 → E3) : E3 → E3 := pullCov φ.invFun A

theorem jac_mul_jac (y : E3) : jac φ.toFun (φ.invFun y) * jac φ.invFun y = 1 := by
  unfold jac
  rw [← LinearMap.toMatrix'_comp, ← ContinuousLinearMap.coe_comp, φ.comp_inv y,
    ContinuousLinearMap.coe_id, LinearMap.toMatrix'_id]

theorem adjugate_jac_invFun (y : E3) :
    (jac φ.invFun y).adjugate = jac φ.toFun (φ.invFun y) := by
  have h := φ.jac_mul_jac y
  have hdet : (jac φ.invFun y).det = 1 := by
    have := congrArg Matrix.det h
    rwa [Matrix.det_mul, Matrix.det_one, det_jac, φ.det_one, one_mul] at this
  rw [← Matrix.inv_eq_left_inv h, Matrix.inv_def, hdet]
  simp

/-- **Transported potential.** If `curl A = ξ` then `curl ((φ⁻¹)^* A) = φ_* ξ`. -/
theorem curl_pullPot {A ξ : E3 → E3} (hA : Differentiable ℝ A) (hcurl : ∀ x, curl A x = ξ x)
    (y : E3) : curl (φ.pullPot A) y = φ.pushVF ξ y := by
  rw [pullPot, curl_pullCov (φ.contDiff_invFun.contDiffAt) (hA _), φ.adjugate_jac_invFun,
    hcurl, pushVF, fderiv_eq_jac_mulVec]

/-- The helicity integrand is transported: `(φ_* ξ ⬝ᵥ (φ⁻¹)^* A)(y) = (ξ ⬝ᵥ A)(φ⁻¹ y)`. -/
theorem pushVF_dot_pullPot (ξ A : E3 → E3) (y : E3) :
    φ.pushVF ξ y ⬝ᵥ φ.pullPot A y = ξ (φ.invFun y) ⬝ᵥ A (φ.invFun y) := by
  rw [dotProduct_comm, pullPot, pullCov_dot, pushVF, dotProduct_comm]
  have h := congrArg (fun L => L (ξ (φ.invFun y))) (φ.inv_comp (φ.invFun y))
  simp only [ContinuousLinearMap.coe_comp', Function.comp_apply, φ.right_inv,
    ContinuousLinearMap.id_apply] at h
  rw [h]

end VolDiffeo

open MeasureTheory

/-- The helicity pairing `H(ξ, A) = ∫_{ℝ³} ξ ⬝ᵥ A`. When `curl A = ξ` this is Khesin's
`∫ ω_ξ ∧ d⁻¹ω_ξ` (Def. 2.1) in coordinates. -/
noncomputable def helicity (ξ A : E3 → E3) : ℝ := ∫ y, ξ y ⬝ᵥ A y

/-- **Helicity is invariant under volume-preserving diffeomorphisms**, with the potential
transported along: `H(φ_* ξ, (φ⁻¹)^* A) = H(ξ, A)`. No integrability hypothesis is needed (both
sides are Bochner integrals, related by the change-of-variables formula).

Cited result: helicity03mmj#theorem:2.2 (coordinate case, transported potential) -/
theorem helicity_pushVF_pullPot (φ : VolDiffeo) (ξ A : E3 → E3) :
    helicity (φ.pushVF ξ) (φ.pullPot A) = helicity ξ A := by
  unfold helicity
  simp_rw [φ.pushVF_dot_pullPot]
  have himg : φ.toFun '' Set.univ = Set.univ :=
    Set.image_univ_of_surjective fun y => ⟨φ.invFun y, φ.right_inv y⟩
  have hcv := integral_image_eq_integral_abs_det_fderiv_smul (volume : Measure E3)
    MeasurableSet.univ (f := φ.toFun) (f' := fderiv ℝ φ.toFun)
    (fun x _ => (φ.differentiable_toFun x).hasFDerivAt.hasFDerivWithinAt)
    (Function.LeftInverse.injective φ.left_inv).injOn
    (fun y => ξ (φ.invFun y) ⬝ᵥ A (φ.invFun y))
  rw [himg, Measure.restrict_univ] at hcv
  rw [hcv]
  simp [φ.det_one, φ.left_inv]


namespace VolDiffeo

variable (φ : VolDiffeo)

theorem contDiff_pullPot {A : E3 → E3} (hA : ContDiff ℝ 1 A) : ContDiff ℝ 1 (φ.pullPot A) := by
  have hψ1 : ContDiff ℝ 1 φ.invFun := φ.contDiff_invFun.of_le (by norm_num)
  have hDψ : ContDiff ℝ 1 (fderiv ℝ φ.invFun) := φ.contDiff_invFun.fderiv_right (by norm_num)
  refine contDiff_pi.2 fun k => ?_
  have hcol : ContDiff ℝ 1 (fun z => fderiv ℝ φ.invFun z (e k)) := hDψ.clm_apply contDiff_const
  simp only [pullPot, pullCov, dotProduct]
  exact ContDiff.sum fun i _ =>
    (contDiff_pi.1 (hA.comp hψ1) i).mul (contDiff_pi.1 hcol i)

theorem hasCompactSupport_pushVF {ξ : E3 → E3} (hξ : HasCompactSupport ξ) :
    HasCompactSupport (φ.pushVF ξ) := by
  have hK : IsCompact (φ.toFun '' tsupport ξ) :=
    hξ.isCompact.image φ.differentiable_toFun.continuous
  refine hK.of_isClosed_subset isClosed_closure (closure_minimal ?_ hK.isClosed)
  intro y hy
  refine ⟨φ.invFun y, subset_closure ?_, φ.right_inv y⟩
  intro h0
  exact hy (by simp [pushVF, h0])

end VolDiffeo

/-- **Gauge invariance of helicity** (named hypothesis). For a compactly supported field `ξ`
on `ℝ³` and any two `C¹` potentials with `curl A = curl A' = ξ`, `H(ξ, A) = H(ξ, A')`.

This is true: `A − A'` is curl-free on `ℝ³`, hence a gradient `∇f` (Poincaré lemma), and
`∫ ξ ⬝ᵥ ∇f = 0` by integration by parts against a cut-off of `f`, since `ξ = curl A` is
weakly divergence-free. Mathlib has neither the Poincaré lemma for `C¹` closed 1-forms on `ℝ³`
nor the integration by parts in this form, so it is carried as a hypothesis. It is the
"independent of the choice of primitive" clause of Khesin's Def. 2.1. -/
def HelicityGaugeInvariance : Prop :=
  ∀ ξ A A' : E3 → E3, HasCompactSupport ξ → ContDiff ℝ 1 A → ContDiff ℝ 1 A' →
    (∀ y, curl A y = ξ y) → (∀ y, curl A' y = ξ y) → helicity ξ A = helicity ξ A'

/-- **Khesin Thm. 2.2 on `ℝ³`**: for a volume-preserving `C²` diffeomorphism `φ` and a compactly
supported field `ξ = curl A`, the helicity of `φ_* ξ`, computed with *any* `C¹` potential, equals
the helicity of `ξ`.

Cited result: helicity03mmj#theorem:2.2 -/
def KhesinTheorem22 (φ : VolDiffeo) : Prop :=
  ∀ ξ A A' : E3 → E3, HasCompactSupport ξ → ContDiff ℝ 1 A → ContDiff ℝ 1 A' →
    (∀ y, curl A y = ξ y) → (∀ y, curl A' y = φ.pushVF ξ y) →
    helicity (φ.pushVF ξ) A' = helicity ξ A

/-- Thm. 2.2 on `ℝ³` follows from gauge invariance: the transported potential `(φ⁻¹)^* A` is a
`C¹` potential of `φ_* ξ` (`curl_pullPot`), with the same helicity (`helicity_pushVF_pullPot`). -/
theorem khesinTheorem22_of_gauge (hG : HelicityGaugeInvariance) (φ : VolDiffeo) :
    KhesinTheorem22 φ := by
  intro ξ A A' hξ hA hA' hcurl hcurl'
  rw [hG (φ.pushVF ξ) A' (φ.pullPot A) (φ.hasCompactSupport_pushVF hξ) hA'
      (φ.contDiff_pullPot hA) hcurl' (φ.curl_pullPot (hA.differentiable le_rfl) hcurl),
    helicity_pushVF_pullPot]

end QOU.FluidDynamics.KhesinHelicityR3
