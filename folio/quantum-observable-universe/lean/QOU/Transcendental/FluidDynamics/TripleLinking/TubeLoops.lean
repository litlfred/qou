import QOU.Core.TripleLinking.FrameCoordinates
import QOU.Transcendental.FluidDynamics.TripleLinking.LoopLift
import QOU.Transcendental.FluidDynamics.TripleLinking.PathHom

/-!
# Small loops around a curve

Near a point of a curve that is a graph over a line, the complement of the curve has polar coordinates. A small loop is homotopic to a multiple of
the circle around the curve, so an additive function of paths takes a multiple of its value on the circle (`Tube.exists_multiple`).

-- Ref: [dgkmsv2009] §5; J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.FluidDynamics.KhesinHelicityR3

namespace QOU.TripleLinking

/-- A closed set `K` is near `x₀` the graph of `g`, in the coordinates of the vectors `T`, `N`, `M`. -/
structure Tube (K : Set E3) (x₀ : E3) where
  T : E3
  N : E3
  M : E3
  det : det3 T N M ≠ 0
  g : ℝ → E3
  κ : ℝ
  κ_pos : 0 < κ
  r₀ : ℝ
  r₀_pos : 0 < r₀
  cont : ContinuousOn g (Ioo (-κ) κ)
  g_zero : g 0 = x₀
  height : ∀ σ ∈ Ioo (-κ) κ, det3 (g σ - x₀) N M = σ * det3 T N M
  mem : ∀ σ ∈ Ioo (-κ) κ, g σ ∈ K
  off : ∀ σ ∈ Ioo (-κ) κ, ∀ z : ℂ, z ≠ 0 → ‖z‖ < r₀ → g σ + z.re • N + z.im • M ∉ K

namespace Tube

variable {K : Set E3} {x₀ : E3} (t : Tube K x₀)

/-- The domain of the polar coordinates. -/
def Q : Set (ℝ × ℝ × ℝ) := Ioo (-t.κ) t.κ ×ˢ (Ioo 0 t.r₀ ×ˢ univ)

lemma convex_Q : Convex ℝ t.Q := (convex_Ioo _ _).prod ((convex_Ioo _ _).prod convex_univ)

/-- The polar coordinates. -/
noncomputable def P (q : ℝ × ℝ × ℝ) : E3 := t.g q.1 + (q.2.1 * cos q.2.2) • t.N + (q.2.1 * sin q.2.2) • t.M

lemma P_mem (q : t.Q) : t.P q ∈ Kᶜ := by
  obtain ⟨⟨σ, ρ, θ⟩, h1, h2, -⟩ := q
  have h := t.off σ h1 (ρ * Complex.exp (θ * Complex.I)) (mul_ne_zero (by exact_mod_cast h2.1.ne') (Complex.exp_ne_zero _))
    (by rw [norm_mul, Complex.norm_exp_ofReal_mul_I, mul_one, Complex.norm_real, Real.norm_of_nonneg h2.1.le]; exact h2.2)
  have e : Complex.exp (θ * Complex.I) = ⟨cos θ, sin θ⟩ := Complex.ext (Complex.exp_ofReal_mul_I_re θ) (Complex.exp_ofReal_mul_I_im θ)
  rw [e] at h
  simpa [P] using h

/-- The polar coordinates as a continuous map into the complement of `K`. -/
noncomputable def PQ (q : t.Q) : (Kᶜ : Set E3) := ⟨t.P q, t.P_mem q⟩

lemma continuous_PQ : Continuous t.PQ := by
  refine Continuous.subtype_mk ?_ _
  have h1 : Continuous fun q : t.Q => t.g q.1.1 := t.cont.comp_continuous (by fun_prop) fun q => q.2.1
  unfold P
  fun_prop

/-- The rotation of the angle by `2 π n`. -/
noncomputable def turn (n : ℤ) (q : t.Q) : t.Q := ⟨(q.1.1, q.1.2.1, q.1.2.2 + n * (2 * π)), q.2.1, q.2.2.1, mem_univ _⟩

lemma PQ_turn (n : ℤ) (q : t.Q) : t.PQ (t.turn n q) = t.PQ q := Subtype.ext (by
  show t.P _ = t.P _
  simp only [P, turn, cos_add_int_mul_two_pi, sin_add_int_mul_two_pi])

lemma continuous_turn (n : ℤ) : Continuous (t.turn n) := by
  refine Continuous.subtype_mk ?_ _
  fun_prop

/-- The point on the circle of radius `ρ`. -/
noncomputable def pt (ρ : Ioo 0 t.r₀) (θ : ℝ) : t.Q := ⟨(0, ρ, θ), ⟨by linarith [t.κ_pos], t.κ_pos⟩, ρ.2, mem_univ _⟩

/-- The circle of radius `ρ` around the curve. -/
noncomputable def circle (ρ : Ioo 0 t.r₀) : Path (t.PQ (t.pt ρ π)) (t.PQ (t.pt ρ π)) where
  toFun s := t.PQ (t.pt ρ (π + 2 * π * s))
  continuous_toFun := t.continuous_PQ.comp (Continuous.subtype_mk (by fun_prop) _)
  source' := by simp
  target' := by
    have : t.pt ρ (π + 2 * π * (1 : unitInterval)) = t.turn 1 (t.pt ρ π) := Subtype.ext (by simp [pt, turn])
    rw [this, PQ_turn]

lemma circle_apply (ρ : Ioo 0 t.r₀) (s : unitInterval) :
    (t.circle ρ s : E3) = x₀ + (ρ * cos (π + 2 * π * s)) • t.N + (ρ * sin (π + 2 * π * s)) • t.M := by
  show t.g 0 + _ + _ = _
  rw [t.g_zero]; rfl

/-- The values on paths in the polar coordinates. -/
lemma exists_turn {A : Type*} [AddCommGroup A] (F : PathHom (Kᶜ : Set E3) A) (ρ : Ioo 0 t.r₀) (n : ℤ) (q : t.Q) (γ : Path q (t.turn n q)) :
    F.val (γ.map t.continuous_PQ) = n • F.val (t.circle ρ) := by
  haveI : ContractibleSpace t.Q := t.convex_Q.contractibleSpace ⟨_, q.2⟩
  obtain ⟨h, hh⟩ := (F.comap t.continuous_PQ).exists_potential
  have hs : ∀ (m : ℤ) (p p' : t.Q), h (t.turn m p) - h p = h (t.turn m p') - h p' := fun m p p' => by
    let δ : Path p p' := PathConnectedSpace.somePath p p'
    have e1 := hh δ
    have e2 := hh (δ.map (t.continuous_turn m))
    have e3 : (F.comap t.continuous_PQ).val (δ.map (t.continuous_turn m)) = (F.comap t.continuous_PQ).val δ := F.congr fun u => t.PQ_turn m _
    rw [e3, e1] at e2
    rw [sub_eq_sub_iff_sub_eq_sub, ← neg_sub (h p'), ← neg_sub (h (t.turn m p')), ← e2]
  let w := F.val (t.circle ρ)
  have hw : ∀ p, h (t.turn 1 p) - h p = w := fun p => by
    let δ : Path (t.pt ρ π) (t.turn 1 (t.pt ρ π)) := ⟨⟨fun s => t.pt ρ (π + 2 * π * s), Continuous.subtype_mk (by fun_prop) _⟩,
      by simp, Subtype.ext (by simp [pt, turn])⟩
    rw [hs 1 p (t.pt ρ π), ← hh δ]
    exact F.congr fun u => rfl
  have ht : ∀ (m : ℤ) p, t.turn (m + 1) p = t.turn 1 (t.turn m p) := fun m p => Subtype.ext (by simp [turn]; ring)
  have h0 : ∀ p, t.turn 0 p = p := fun p => Subtype.ext (by simp [turn])
  have key : ∀ (m : ℤ) p, h (t.turn m p) - h p = m • w := fun m p => by
    induction m using Int.induction_on with
    | zero => rw [h0, sub_self, zero_smul]
    | succ m ih => rw [ht, add_smul, one_smul, ← ih, ← hw (t.turn m p)]; abel
    | pred m ih =>
      have := hw (t.turn (-m - 1) p)
      rw [← ht, sub_add_cancel] at this
      rw [sub_smul, one_smul, ← ih, ← this]; abel
  exact (hh γ).trans (key n q)

/-- **Small loops are multiples of the circle.** -/
theorem exists_multiple : ∃ ε > 0, ∀ (a : (Kᶜ : Set E3)) (γ : Path a a), (∀ s, (γ s : E3) ∈ Metric.ball x₀ ε) →
    ∃ n : ℤ, ∀ {A : Type} [AddCommGroup A] (F : PathHom (Kᶜ : Set E3) A) (ρ : Ioo 0 t.r₀), F.val γ = n • F.val (t.circle ρ) := by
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
  let δ : Path (q 0) (t.turn (k 0) (q 0)) := ⟨⟨fun s => q s, cq.comp continuous_subtype_val⟩, by simp, Subtype.ext (by
    show (σ (y ((1 : unitInterval) : ℝ)), ‖z (y ((1 : unitInterval) : ℝ))‖, θ ((1 : unitInterval) : ℝ)) = (σ (y 0), ‖z (y 0)‖, θ 0 + k 0 * (2 * π))
    rw [show ((1 : unitInterval) : ℝ) = 1 from rfl, y1, θ1])⟩
  refine ⟨k 0, fun {A} _ F ρ => ?_⟩
  rw [← t.exists_turn F ρ (k 0) (q 0) δ]
  refine F.congr fun s => Subtype.ext ?_
  show (γ s : E3) = t.P (σ (y s), ‖z (y s)‖, θ s)
  have h1 : y s = γ s := by
    show (γ.extend (Int.fract (s : ℝ)) : E3) = _
    rcases eq_or_lt_of_le s.2.2 with h | h
    · have : s = 1 := Subtype.ext h
      subst this; simp
    · rw [Int.fract_eq_self.2 ⟨s.2.1, h⟩, γ.extend_extends']
  rw [← h1, P, ← (re s).1, ← (re s).2]
  exact rc _ (yb s).1

end Tube

end QOU.TripleLinking
