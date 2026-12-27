import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.AxisValue
import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.TurnLift
import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.GaugeDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnBound
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnChart
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnLimit
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Edge.TurnLocal
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Flux.WedgeMap

/-!
# The pole of the 2-form that compares the section with the frame of the tube

Archimedean step: T3 exists_tubePole
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set MeasureTheory
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

/-- **The pole.** The section `s` turns around the curve, and the frame `σ` is smooth there, with the same first vector. The 2-form `h_s ∧ h_σ`
has a pole along the curve with the residue `π i h`. -/
theorem exists_tubePole {s : (Fin 3 → ℝ) → SL2C} {Λ : Set (Fin 3 → ℝ)} {E : ℝ → SL2C} {x₀ : ℝ} (C : TurnChart s Λ E x₀)
    (hs : ∀ p ∈ upperHalfSpace \ Λ, ∃ β, IsLift s p β) {O : Set (Fin 3 → ℝ)} (hO : IsOpen O) (hE0 : C.Ψ ![x₀, 0, 0] ∈ O)
    {σ : (Fin 3 → ℝ) → SL2C} (hσ : ∀ i j, ContDiffOn ℝ 2 (fun q => σ q i j) O) (hturn : ∀ p ∈ O, p ∉ Λ → ∃ u : Circle, SameFrame (s p) (σ p * rotation u))
    {W : (Fin 3 → ℝ) → Fin 3 → ℂ} (hW : ∀ p ∈ O, p ∈ upperHalfSpace \ Λ → ∀ β, IsLift s p β → ∀ᶠ q in 𝓝 p, W q = wedge (diagForm β q) (diagForm σ q))
    (hE : ∀ i j, Continuous fun x => E x i j) (hEσ : ∀ x, E x • origin ∈ O → SameFrame (E x) (σ (E x • origin))) :
    Nonempty (PoleChart W Λ (fun x => E x • origin) (fun x => Real.pi * Complex.I * formH (E x) (pathDeriv E x)) x₀) := by
  obtain ⟨C, hCO⟩ := C.restr hO hE0 fun p _ => Iff.rfl
  let Ψ := C.Ψ
  let b := C.b
  let τ : (Fin 3 → ℝ) → SL2C := fun y => σ (Ψ y)
  have hSo : IsOpen Ψ.source := Ψ.open_source
  have hax : IsOpen {y : Fin 3 → ℝ | axisSq y ≠ 0} := isOpen_ne_fun continuous_axisSq continuous_const
  have hΨd : ∀ y ∈ Ψ.source, ContDiffAt ℝ 2 Ψ y := fun y hy => C.smooth.contDiffAt (hSo.mem_nhds hy)
  have hΨf : ∀ y ∈ Ψ.source, HasFDerivAt Ψ (fderiv ℝ Ψ y) y := fun y hy => ((hΨd y hy).differentiableAt (by norm_num)).hasFDerivAt
  have hΨU : ∀ y ∈ Ψ.source, Ψ y ∈ upperHalfSpace := fun y hy => C.target (Ψ.map_source hy)
  have hσA : ∀ p ∈ O, ∀ i j, ContDiffAt ℝ 2 (fun q => σ q i j) p := fun p hp i j => (hσ i j).contDiffAt (hO.mem_nhds hp)
  have hbA : ∀ y ∈ Ψ.source, ∀ i j, ContDiffAt ℝ 2 (fun q => b q i j) y := fun y hy i j => (C.b_smooth i j).contDiffAt (hSo.mem_nhds hy)
  have hτA : ∀ y ∈ Ψ.source, ∀ i j, ContDiffAt ℝ 2 (fun q => τ q i j) y := fun y hy i j =>
    (hσA _ (hCO y hy) i j).comp y (hΨd y hy)
  have hself : ∀ {β : (Fin 3 → ℝ) → SL2C} {y}, (∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) y) → IsLift β y β := fun h =>
    ⟨h, Eventually.of_forall fun _ => Or.inl rfl⟩
  have hdf : ∀ {β : (Fin 3 → ℝ) → SL2C} {y}, (∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) y) → ∀ i j, DifferentiableAt ℝ (fun q => β q i j) y :=
    fun h i j => (h i j).differentiableAt (by norm_num)
  let t : (Fin 3 → ℝ) → SL2C := fun y => s (Ψ y)
  let V : (Fin 3 → ℝ) → Fin 3 → ℂ := fun y => wedge (fun k => diagForm b y k + Complex.I / 2 * angleForm y k) (diagForm τ y)
  -- the lifts on both sides
  have hoff : ∀ y ∈ Ψ.source, axisSq y ≠ 0 → Ψ y ∈ upperHalfSpace \ Λ := fun y hy h => ⟨hΨU y hy, fun h1 => h ((C.axis y hy).1 h1)⟩
  have hup : ∀ y ∈ Ψ.source, axisSq y ≠ 0 → ∃ β', IsLift s (Ψ y) β' ∧ IsLift t y fun q => β' (Ψ q) := fun y hy h => by
    obtain ⟨β', hβ'⟩ := hs (Ψ y) (hoff y hy h)
    exact ⟨β', hβ', fun i j => (hβ'.contDiffAt i j).comp y (hΨd y hy), (hΨd y hy).continuousAt.eventually hβ'.same⟩
  have hVe : ∀ y ∈ Ψ.source, axisSq y ≠ 0 → ∀ β, IsLift t y β → ∀ᶠ q in 𝓝 y, V q = wedge (diagForm β q) (diagForm τ q) := fun y hy h β hβ => by
    obtain ⟨ε, -, -, h1⟩ := exists_turnLift hSo C.b_smooth C.turn hy h
    filter_upwards [h1 β hβ] with q hq
    rw [hq]
  have hdiveq : ∀ {A B : (Fin 3 → ℝ) → Fin 3 → ℂ} {y : Fin 3 → ℝ}, (∀ᶠ q in 𝓝 y, A q = B q) → div A y = div B y := fun h =>
    Finset.sum_congr rfl fun i _ => by rw [Filter.EventuallyEq.fderiv_eq (h.mono fun q hq => congrFun hq i)]
  -- the two frames differ by a rotation
  have hrot : ∀ y ∈ Ψ.source, axisSq y ≠ 0 → ∀ β', IsLift s (Ψ y) β' → ∀ᶠ p in 𝓝 (Ψ y), ∃ u : Circle, SameFrame (β' p) (σ p * rotation u) :=
    fun y hy h β' hβ' => by
      obtain ⟨β₁, h1⟩ := hs (Ψ y) (hoff y hy h)
      have h2 : ∀ᶠ q in 𝓝 y, Ψ q ∉ Λ := by
        filter_upwards [(hSo.inter hax).mem_nhds ⟨hy, h⟩] with q hq using (hoff q hq.1 hq.2).2
      have h3 : ∀ᶠ p in 𝓝 (Ψ y), p ∉ Λ := by
        have := (Ψ.continuousAt_symm (Ψ.map_source hy)).eventually (by rwa [Ψ.left_inv hy] : ∀ᶠ q in 𝓝 (Ψ.symm (Ψ y)), Ψ q ∉ Λ)
        filter_upwards [this, Ψ.open_target.mem_nhds (Ψ.map_source hy)] with p a b
        rwa [Ψ.right_inv b] at a
      filter_upwards [h3, hO.mem_nhds (hCO y hy), hβ'.same] with p a b c
      obtain ⟨u, hu⟩ := hturn p b a
      exact ⟨u, c.symm.trans hu⟩
  have hpull : ∀ y ∈ Ψ.source, axisSq y ≠ 0 → ∀ i, ((fderiv ℝ Ψ y).det : ℂ) * W (Ψ y) i = ∑ j, (fderiv ℝ Ψ y (Pi.single j 1) i : ℂ) * V y j :=
    fun y hy h i => by
      obtain ⟨β', hβ', hβ⟩ := hup y hy h
      rw [(hW _ (hCO y hy) (hoff y hy h) β' hβ').self_of_nhds, (hVe y hy h _ hβ).self_of_nhds]
      have e : ∀ {B : (Fin 3 → ℝ) → SL2C}, (∀ i j, ContDiffAt ℝ 2 (fun q => B q i j) (Ψ y)) → ∀ j, diagForm (fun q => B (Ψ q)) y j =
          ∑ i, diagForm B (Ψ y) i * (fderiv ℝ Ψ y (Pi.single j 1) i : ℂ) := fun hB j => by
        rw [← diagAt_eq_sum, ← diagAt_comp (hΨf y hy) (hdf hB)]; rfl
      exact wedge_map _ (e hβ'.contDiffAt) (e (hσA _ (hCO y hy))) i
  have hdivV : ∀ y ∈ Ψ.source, axisSq y ≠ 0 → ∀ β, IsLift t y β → (∀ᶠ q in 𝓝 y, ∃ u : Circle, SameFrame (β q) (τ q * rotation u)) →
      div V y = density β y - density τ y := fun y hy h β hβ hu => by
    rw [hdiveq (hVe y hy h β hβ), (density_turn (hτA y hy) hβ.contDiffAt hu).2.2]; ring
  have hrot' : ∀ y ∈ Ψ.source, axisSq y ≠ 0 → ∀ β, IsLift t y β → ∀ᶠ q in 𝓝 y, ∃ u : Circle, SameFrame (β q) (τ q * rotation u) := fun y hy h β hβ => by
    filter_upwards [(hSo.inter hax).mem_nhds ⟨hy, h⟩, hβ.same] with q hq h1
    obtain ⟨u, hu⟩ := hturn _ (hCO q hq.1) (hoff q hq.1 hq.2).2
    exact ⟨u, h1.symm.trans hu⟩
  have hdivp : ∀ y ∈ Ψ.source, axisSq y ≠ 0 → ((fderiv ℝ Ψ y).det : ℂ) * div W (Ψ y) = div V y := fun y hy h => by
    obtain ⟨β', hβ', hβ⟩ := hup y hy h
    have hc : ∀ {B : (Fin 3 → ℝ) → SL2C}, (∀ i j, ContDiffAt ℝ 2 (fun q => B q i j) (Ψ y)) →
        density (fun q => B (Ψ q)) y = (fderiv ℝ Ψ y).det * density B (Ψ y) := fun h1 =>
      density_of_comp 1 (hΨf y hy) (hdf h1) (hdf fun i j => (h1 i j).comp y (hΨd y hy)) (Eventually.of_forall fun q => (one_mul _).symm)
    rw [hdiveq (hW _ (hCO y hy) (hoff y hy h) β' hβ'), hdivV y hy h _ hβ (hrot' y hy h _ hβ), hc hβ'.contDiffAt,
      show density τ y = _ from hc (hσA _ (hCO y hy)), (density_turn (hσA _ (hCO y hy)) hβ'.contDiffAt (hrot y hy h β' hβ')).2.2]
    ring
  have hdiff : ∀ y ∈ Ψ.source, axisSq y ≠ 0 → ∀ i, DifferentiableAt ℝ (fun q => W q i) (Ψ y) := fun y hy h i => by
    obtain ⟨β', hβ', -⟩ := hup y hy h
    exact ((density_turn (hσA _ (hCO y hy)) hβ'.contDiffAt (hrot y hy h β' hβ')).2.1 i).congr_of_eventuallyEq
      ((hW _ (hCO y hy) (hoff y hy h) β' hβ').mono fun q hq => congrFun hq i)
  have hEb : ∀ x, ![x, 0, 0] ∈ Ψ.source → E x • origin = Ψ ![x, 0, 0] := fun x hx => by
    rcases C.curve x hx with e | e
    · rw [← C.base _ hx, ← e]
    · rw [← C.base _ hx, show C.b ![x, 0, 0] = -E x from e]; exact (neg_smul_origin (E x)).symm
  have hwc : ∀ {a c : (Fin 3 → ℝ) → Fin 3 → ℂ} {y}, (∀ i, ContDiffAt ℝ 1 (fun q => a q i) y) → (∀ i, ContDiffAt ℝ 1 (fun q => c q i) y) →
      ∀ i, ContDiffAt ℝ 1 (fun q => wedge (a q) (c q) i) y := fun ha hc i => by
    fin_cases i
    exacts [((ha 1).mul (hc 2)).sub ((ha 2).mul (hc 1)), ((ha 2).mul (hc 0)).sub ((ha 0).mul (hc 2)), ((ha 0).mul (hc 1)).sub ((ha 1).mul (hc 0))]
  refine ⟨⟨Ψ, C.mem, C.smooth, C.det_pos, C.target, C.axis, fun x hx => (hEb x hx).symm, V, fun i y hy => ?_, hpull, hdiff, hdivp,
    fun K hK hKS => ?_, fun x _ => Complex.I / 2 * diagForm τ ![x, 0, 0] 0, ?_, fun x θ hx => ?_, fun x hx => ?_⟩⟩
  · obtain ⟨ε, -, h1, -⟩ := exists_turnLift hSo C.b_smooth C.turn hy.1 hy.2
    exact ((hwc (fun k => h1.contDiffAt_logDeriv k 0) (fun k => (hself (hτA y hy.1)).contDiffAt_logDeriv k 0) i).congr_of_eventuallyEq
      ((hVe y hy.1 hy.2 _ h1).mono fun q hq => congrFun hq i)).contDiffWithinAt
  · obtain ⟨-, -, b3, -⟩ := bd_smooth hK fun y hy => hbA y (hKS hy)
    obtain ⟨-, -, t3, t4⟩ := bd_smooth hK fun y hy => hτA y (hKS hy)
    have p1 : ∀ k, Po K fun y => diagForm b y k + Complex.I / 2 * angleForm y k := fun k =>
      ((b3 k 0).po hK).add ((Bd.const (Complex.I / 2)).mul_po (po_angleForm K k).ofReal)
    have p2 : ∀ i, Po K fun y => V y i := fun i => by
      fin_cases i
      exacts [((p1 1).mul_bd (t3 2 0)).sub ((p1 2).mul_bd (t3 1 0)), ((p1 2).mul_bd (t3 0 0)).sub ((p1 0).mul_bd (t3 2 0)),
        ((p1 0).mul_bd (t3 1 0)).sub ((p1 1).mul_bd (t3 0 0))]
    have hex : ∀ y, ∃ ε : (Fin 3 → ℝ) → Circle, y ∈ K → axisSq y ≠ 0 → HasHalfAngle ε y (angleForm y) ∧ IsLift t y (fun q => b q * rotation (ε q)) :=
      fun y => by
        by_cases h : y ∈ K ∧ axisSq y ≠ 0
        · obtain ⟨ε, h1, h2, -⟩ := exists_turnLift hSo C.b_smooth C.turn (hKS h.1) h.2
          exact ⟨ε, fun _ _ => ⟨h1, h2⟩⟩
        · exact ⟨fun _ => 1, fun h1 h2 => absurd ⟨h1, h2⟩ h⟩
    choose ε hε using hex
    obtain ⟨M, hM0, hM⟩ := (po_density hK (fun y hy => hbA y (hKS hy)) (ε := ε) fun y hy h => (hε y hy h).1).sub (t4.po hK)
    choose M' hM0' hM' using p2
    refine ⟨M + ∑ i, M' i, fun y hy h => ?_⟩
    have h0 : 0 ≤ (√(axisSq y))⁻¹ := by positivity
    constructor
    · intro i
      refine (hM' i y hy h).trans (mul_le_mul_of_nonneg_right ?_ h0)
      exact (Finset.single_le_sum (fun i _ => hM0' i) (Finset.mem_univ i)).trans (le_add_of_nonneg_left hM0)
    · have h1 := (hε y hy h).2
      rw [hdivV y (hKS hy) h _ h1 (hrot' y (hKS hy) h _ h1)]
      exact (hM y hy h).trans (mul_le_mul_of_nonneg_right (le_add_of_nonneg_right (Finset.sum_nonneg fun i _ => hM0' i)) h0)
  · rintro ⟨x, θ⟩ hx
    have h1 : ContinuousAt (fun q => diagForm τ q 0) ![x, 0, 0] := ((hself (hτA _ hx)).contDiffAt_logDeriv 0 0).continuousAt
    have h2 : ContinuousAt (fun z : ℝ × ℝ => (![z.1, 0, 0] : Fin 3 → ℝ)) (x, θ) := (continuous_axis.comp continuous_fst).continuousAt
    exact (continuousAt_const.mul (ContinuousAt.comp_of_eq h1 h2 rfl)).continuousWithinAt
  · -- the limit of the radial component
    let c : ℝ → Fin 3 → ℝ := fun r => ![x, r * Real.cos θ, r * Real.sin θ]
    have hc : Continuous c := continuous_pi fun i => by fin_cases i <;> simp [c] <;> fun_prop
    have hc0 : c 0 = ![x, 0, 0] := by simp [c]
    have hD : ∀ {β : (Fin 3 → ℝ) → SL2C}, (∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) ![x, 0, 0]) → ∀ k,
        Tendsto (fun r => diagForm β (c r) k) (𝓝[>] 0) (𝓝 (diagForm β ![x, 0, 0] k)) := fun {β} hβ k => by
      have h1 : ContinuousAt (fun q => diagForm β q k) ![x, 0, 0] := ((hself hβ).contDiffAt_logDeriv k 0).continuousAt
      have h2 := (ContinuousAt.comp_of_eq h1 hc.continuousAt hc0).tendsto
      rw [show ((fun q => diagForm β q k) ∘ c) 0 = _ from congrArg (fun q => diagForm β q k) hc0] at h2
      exact h2.mono_left nhdsWithin_le_nhds
    have hr0 : Tendsto (fun r : ℝ => (r : ℂ)) (𝓝[>] 0) (𝓝 0) := by
      have := (Complex.continuous_ofReal.tendsto 0).mono_left (nhdsWithin_le_nhds (s := Ioi 0))
      rwa [Complex.ofReal_zero] at this
    have hB := hD (hbA _ hx)
    have hT := hD (hτA _ hx)
    have lim := (hr0.mul (((((hB 2).mul (hT 0)).sub ((hB 0).mul (hT 2))).mul_const (Real.cos θ : ℂ)).add
      ((((hB 0).mul (hT 1)).sub ((hB 1).mul (hT 0))).mul_const (Real.sin θ : ℂ)))).add ((hT 0).const_mul (Complex.I / 2))
    rw [zero_mul, zero_add] at lim
    refine lim.congr' ?_
    filter_upwards [self_mem_nhdsWithin] with r hr
    have hr' : (r : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 (ne_of_gt hr)
    have e1 := (polar_axis x hr θ).1
    have e2 : (angleForm (c r) 0 : ℂ) = 0 := by simp [angleForm]
    have e3 : (angleForm (c r) 1 : ℂ) = -Real.sin θ / r := by
      show ((-(r * Real.sin θ) / axisSq (c r) : ℝ) : ℂ) = _
      rw [show axisSq (c r) = _ from e1]; push_cast; field_simp
    have e4 : (angleForm (c r) 2 : ℂ) = Real.cos θ / r := by
      show (((r * Real.cos θ) / axisSq (c r) : ℝ) : ℂ) = _
      rw [show axisSq (c r) = _ from e1]; push_cast; field_simp
    have e5 : (Real.cos θ : ℂ) ^ 2 + (Real.sin θ : ℂ) ^ 2 = 1 := by exact_mod_cast Real.cos_sq_add_sin_sq θ
    have k1 : V (c r) 1 = (diagForm b (c r) 2 + Complex.I / 2 * angleForm (c r) 2) * diagForm τ (c r) 0 -
      (diagForm b (c r) 0 + Complex.I / 2 * angleForm (c r) 0) * diagForm τ (c r) 2 := rfl
    have k2 : V (c r) 2 = (diagForm b (c r) 0 + Complex.I / 2 * angleForm (c r) 0) * diagForm τ (c r) 1 -
      (diagForm b (c r) 1 + Complex.I / 2 * angleForm (c r) 1) * diagForm τ (c r) 0 := rfl
    show _ = (r : ℂ) * (V (c r) 1 * _ + V (c r) 2 * _)
    rw [k1, k2, e2, e3, e4]
    push_cast at e5 ⊢
    field_simp
    linear_combination (-Complex.I * diagForm τ (c r) 0) * e5
  · rw [setIntegral_const]
    have h1 : ∀ᶠ z in 𝓝 x, SameFrame (E z) (τ ![z, 0, 0]) := by
      filter_upwards [continuous_axis.continuousAt.eventually (hSo.mem_nhds hx)] with z hz
      have h2 := hEσ z (by rw [hEb z hz]; exact hCO _ hz)
      rwa [hEb z hz] at h2
    rw [← diagForm_axis (hτA _ hx) (fun i j => (hE i j).continuousAt) h1, Measure.real, Real.volume_Ioo,
      ENNReal.toReal_ofReal (by linarith [Real.pi_pos]), Complex.real_smul]
    push_cast; ring

end QOU.HyperbolicVolume.Neumann
