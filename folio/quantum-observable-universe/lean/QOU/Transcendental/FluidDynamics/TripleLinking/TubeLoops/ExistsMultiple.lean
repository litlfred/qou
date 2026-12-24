import QOU.Transcendental.FluidDynamics.TripleLinking.TubeLoops.ExistsTurn
import QOU.Transcendental.FluidDynamics.TripleLinking.TubeLoops.Structure2

/-!
# Small loops around a curve: `exists_multiple`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.TubeLoops`.

Archimedean step: T2 `exists_multiple`

-- Ref: [dgkmsv2009] §5; J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.FluidDynamics.KhesinHelicityR3

namespace QOU.TripleLinking

namespace Tube

variable {K : Set E3} {x₀ : E3} (t : Tube K x₀)

/-- **Small loops are multiples of the circle.** -/
theorem exists_multiple : ∃ ε > 0, ∀ (a : (Kᶜ : Set E3)) (γ : Path a a), (∀ s, (γ s : E3) ∈ Metric.ball x₀ ε) →
    ∃ n : ℤ, ∀ {A : Type} [AddCommGroup A] (F : PathHom (Kᶜ : Set E3) A) (ρ : Ioo 0 t.r₀), F.val γ = n • F.val (t.ringPath ρ) := by
  let d := det3 t.T t.N t.M
  have hd : d ≠ 0 := t.det
  let σ : E3 → ℝ := fun y => det3 (y - x₀) t.N t.M / d
  let z : E3 → ℂ := fun y => ⟨det3 (y - t.g (σ y)) t.M t.T / d, det3 (y - t.g (σ y)) t.T t.N / d⟩
  have cσ : Continuous σ := by simp only [σ, det3]; fun_prop
  have σ0 : σ x₀ = 0 := by simp [σ, det3]
  have z0 : z x₀ = 0 := by apply Complex.ext <;> simp [z, σ0, t.g_zero, det3]
  let S : Set E3 := σ ⁻¹' Ioo (-t.κ) t.κ
  have oS : IsOpen S := isOpen_Ioo.preimage cσ
  have x0S : x₀ ∈ S := by show σ x₀ ∈ Ioo (-t.κ) t.κ; rw [σ0]; exact ⟨by linarith [t.κ_pos], t.κ_pos⟩
  have cz : ContinuousOn z S := by
    have c1 : ContinuousOn (fun y => t.g (σ y)) S := t.cont.comp cσ.continuousOn fun _ h => h
    have c2 : ContinuousOn (fun y => (det3 (y - t.g (σ y)) t.M t.T / d, det3 (y - t.g (σ y)) t.T t.N / d)) S := by
      have c3 : ∀ i, ContinuousOn (fun y => (y - t.g (σ y)) i) S := fun i => (continuous_apply i).comp_continuousOn (continuousOn_id.sub c1)
      have := c3 0; have := c3 1; have := c3 2
      simp only [det3]
      fun_prop
    exact Complex.equivRealProdCLM.symm.continuous.comp_continuousOn c2
  have rc : ∀ y ∈ S, y = t.g (σ y) + (z y).re • t.N + (z y).im • t.M := fun y hy => by
    have h1 := t.height _ hy
    have h2 := det3_cramer (y - t.g (σ y)) t.T t.N t.M
    have h3 : det3 (y - t.g (σ y)) t.N t.M = 0 := by
      have : y - t.g (σ y) = (y - x₀) - (t.g (σ y) - x₀) := by abel
      rw [this, det3_sub, h1]; simp only [σ]; rw [div_mul_cancel₀ _ hd, sub_self]
    rw [h3, zero_smul, zero_add] at h2
    have h4 : (z y).re • t.N + (z y).im • t.M = y - t.g (σ y) := by
      have := congrArg (fun v => d⁻¹ • v) h2
      simp only [smul_add, smul_smul] at this
      rw [inv_mul_cancel₀ hd, one_smul] at this
      rw [← this]; simp only [z, div_eq_inv_mul]
    rw [add_assoc, h4]; abel
  have hn : S ∩ {y | ‖z y‖ < t.r₀} ∈ 𝓝 x₀ := by
    refine Filter.inter_mem (oS.mem_nhds x0S) ?_
    have := (cz.continuousAt (oS.mem_nhds x0S)).norm
    exact this.eventually (gt_mem_nhds (by show ‖z x₀‖ < _; rw [z0, norm_zero]; exact t.r₀_pos))
  obtain ⟨ε, hε, hb⟩ := Metric.mem_nhds_iff.1 hn
  refine ⟨ε, hε, fun a γ hγ => ?_⟩
  let y : ℝ → E3 := fun s => γ.extend (Int.fract s)
  have cy : Continuous y := by
    refine ContinuousOn.comp_fract'' (f := fun s => (γ.extend s : E3)) (continuous_subtype_val.comp γ.continuous_extend).continuousOn ?_
    simp
  have yb : ∀ s, y s ∈ S ∧ ‖z (y s)‖ < t.r₀ := fun s => by
    refine hb ?_
    show (γ.extend _ : E3) ∈ _
    rw [γ.extend_extends (t := Int.fract s) ⟨Int.fract_nonneg _, (Int.fract_lt_one _).le⟩]; exact hγ _
  have yK : ∀ s, z (y s) ≠ 0 := fun s e => by
    have h1 := rc _ (yb s).1
    rw [e] at h1
    simp only [Complex.zero_re, Complex.zero_im, zero_smul, add_zero] at h1
    have h2 : y s ∈ Kᶜ := (γ.extend (Int.fract s)).2
    rw [h1] at h2
    exact h2 (t.mem _ (yb s).1)
  have czy : Continuous fun s => z (y s) := cz.comp_continuous cy fun s => (yb s).1
  have czx : Continuous fun x : E3 => z (y (x 0)) := czy.comp (continuous_apply 0)
  have cn : Continuous fun x : E3 => ‖z (y (x 0))‖⁻¹ := czx.norm.inv₀ fun x => norm_ne_zero_iff.2 (yK _)
  have py : ∀ (x : E3) (i : Fin 3), y ((x + Pi.single i 1 : E3) 0) = y (x 0) := fun x i => by
    simp only [y, Pi.add_apply, Pi.single_apply]; split_ifs
    · rw [Int.fract_add_one]
    · rw [add_zero]
  obtain ⟨k, ψ, cψ, pψ, hψ⟩ := exists_angle (α := fun x => (z (y (x 0))).re * ‖z (y (x 0))‖⁻¹) (β := fun x => (z (y (x 0))).im * ‖z (y (x 0))‖⁻¹)
    ((Complex.continuous_re.comp czx).mul cn) ((Complex.continuous_im.comp czx).mul cn) (fun x i => by simp only [py]) (fun x i => by simp only [py])
    fun x => by
      have h1 : ‖z (y (x 0))‖ ≠ 0 := norm_ne_zero_iff.2 (yK _)
      have h2 := Complex.sq_norm (z (y (x 0)))
      rw [Complex.normSq_apply] at h2
      field_simp; linarith
  let e : ℝ → E3 := fun s => Pi.single 0 s
  have ce : Continuous e := continuous_pi fun i => by
    rcases eq_or_ne i 0 with rfl | h
    · simpa [e] using continuous_id
    · simpa [e, h] using continuous_const
  let θ : ℝ → ℝ := fun s => 2 * π * k 0 * s + ψ (e s)
  have cθ : Continuous θ := by have := cψ.comp ce; fun_prop
  have la : ∀ s, linAng k (e s) + ψ (e s) = θ s := fun s => by simp [linAng, Fin.sum_univ_three, e, θ]; ring
  have re : ∀ s, (z (y s)).re = ‖z (y s)‖ * cos (θ s) ∧ (z (y s)).im = ‖z (y s)‖ * sin (θ s) := fun s => by
    have h1 : ‖z (y s)‖ ≠ 0 := norm_ne_zero_iff.2 (yK _)
    have h2 := hψ (e s)
    rw [la] at h2
    simp only [e, Pi.single_eq_same] at h2
    rw [← h2.1, ← h2.2]
    constructor <;> field_simp
  have qm : ∀ s, (σ (y s), ‖z (y s)‖, θ s) ∈ t.Q := fun s => ⟨(yb s).1, ⟨norm_pos_iff.2 (yK s), (yb s).2⟩, mem_univ _⟩
  let q : ℝ → t.Q := fun s => ⟨_, qm s⟩
  have cq : Continuous q := ((cσ.comp cy).prodMk (czy.norm.prodMk cθ)).subtype_mk _
  have y1 : y 1 = y 0 := by simp [y]
  have θ1 : θ 1 = θ 0 + k 0 * (2 * π) := by
    have : ψ (e 1) = ψ (e 0) := by
      have := pψ (e 0) 0
      rwa [show e 0 + Pi.single 0 1 = e 1 by simp [e]] at this
    simp only [θ, this]; ring
  let δ : Path (q 0) (t.deckShift (k 0) (q 0)) := ⟨⟨fun s => q s, cq.comp continuous_subtype_val⟩, by simp, Subtype.ext (by
    show (σ (y ((1 : unitInterval) : ℝ)), ‖z (y ((1 : unitInterval) : ℝ))‖, θ ((1 : unitInterval) : ℝ)) = (σ (y 0), ‖z (y 0)‖, θ 0 + k 0 * (2 * π))
    rw [show ((1 : unitInterval) : ℝ) = 1 from rfl, y1, θ1])⟩
  refine ⟨k 0, fun {A} _ F ρ => ?_⟩
  rw [← t.exists_turn F ρ (k 0) (q 0) δ]
  refine F.congr fun s => Subtype.ext ?_
  show (γ s : E3) = t.polarPt (σ (y s), ‖z (y s)‖, θ s)
  have h1 : y s = γ s := by
    show (γ.extend (Int.fract (s : ℝ)) : E3) = _
    rcases eq_or_lt_of_le s.2.2 with h | h
    · have : s = 1 := Subtype.ext h
      subst this; simp
    · rw [Int.fract_eq_self.2 ⟨s.2.1, h⟩, γ.extend_extends']
  rw [← h1, polarPt, ← (re s).1, ← (re s).2]
  exact rc _ (yb s).1

end Tube

end QOU.TripleLinking
