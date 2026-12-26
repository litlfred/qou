import QOU.BraidsAndKnots.NeumannFrames.SmulOrigin
import QOU.BraidsAndKnots.NeumannFrames.Stabilizer
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnBound
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnChart
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnForm
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnResidue

/-!
# The 2-form has a pole along a curve around which the section turns

Archimedean step: T3 exists_poleChart
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set MeasureTheory
open QOU.Core.PoincareOrigin QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

theorem isUnitary_inv_mul {g h : SL2C} {p : Fin 3 → ℝ} (hg : g • origin = p) (hh : h • origin = p) : IsUnitary (g⁻¹ * h) :=
  isUnitary_of_smul_origin (by rw [mul_smul, hh, ← hg, inv_smul_smul])

theorem neg_smul_origin (g : SL2C) : (-g) • origin = g • origin := by
  have h : (g⁻¹ * -g) • origin = origin := by
    rw [mul_neg, inv_mul_cancel, smul_origin]
    funext i
    fin_cases i <;> simp [rowNorm, originNum, origin]
  calc (-g) • origin = g • ((g⁻¹ * -g) • origin) := by rw [← mul_smul, mul_inv_cancel_left]
    _ = _ := by rw [h]

theorem logDeriv_mul_left (k : SL2C) {g : (Fin 3 → ℝ) → SL2C} {y : Fin 3 → ℝ} (hg : ∀ i j, DifferentiableAt ℝ (fun q => g q i j) y)
    (hkg : ∀ i j, DifferentiableAt ℝ (fun q => (k * g q) i j) y) (m i : Fin 3) : logDeriv (fun q => k * g q) y m i = logDeriv g y m i := by
  rw [logDeriv_of_comp (β' := fun q => k * g q) (β := g) (φ := fun q => q) k (hasFDerivAt_id y) hkg hg (Eventually.of_forall fun q => rfl) m]
  fin_cases m <;> simp

/-- **The pole.** The field `W` compares the section `s`, which turns around the curve, with a section `σ` that is smooth there. -/
theorem exists_poleChart {ψ : ℝ → ℝ} (hψ : ContDiff ℝ 1 ψ) (hodd : ∀ t, ψ (-t) = -ψ t) {k : SL2C} (hk : IsUnitary k)
    {s : (Fin 3 → ℝ) → SL2C} {Λ : Set (Fin 3 → ℝ)} {E : ℝ → SL2C} {x₀ : ℝ} (C : TurnChart s Λ E x₀)
    (hsb : ∀ p ∈ upperHalfSpace, s p • origin = p) (hs : ∀ p ∈ upperHalfSpace \ Λ, ∃ β, IsLift s p β) {O : Set (Fin 3 → ℝ)} (hO : IsOpen O)
    (hE0 : C.Ψ ![x₀, 0, 0] ∈ O) {σ : (Fin 3 → ℝ) → SL2C} (hσ : ∀ i j, ContDiffOn ℝ 2 (fun q => σ q i j) O) (hσb : ∀ p ∈ O, σ p • origin = p)
    {W : (Fin 3 → ℝ) → Fin 3 → ℂ} (hW : ∀ p ∈ O, p ∈ upperHalfSpace \ Λ → ∀ β, IsLift s p β → ∀ᶠ q in 𝓝 p, W q = poleField ψ k β σ q)
    (hE : ∀ i j, Continuous fun x => E x i j) {G : ℝ → SL2C} (hG : ∀ i j, Continuous fun x => G x i j)
    (hGE : ∀ x, E x • origin ∈ O → SameFrame (G x) (k * ((σ (E x • origin))⁻¹ * E x))) :
    Nonempty (PoleChart W Λ (fun x => E x • origin) (pathResidue ψ E G) x₀) := by
  obtain ⟨C, hCO⟩ := C.restr hO hE0
  let Ψ := C.Ψ
  let b := C.b
  let τ : (Fin 3 → ℝ) → SL2C := fun y => σ (Ψ y)
  let g : (Fin 3 → ℝ) → SL2C := fun q => (τ q)⁻¹ * b q
  have hSo : IsOpen Ψ.source := Ψ.open_source
  have hax : IsOpen {y : Fin 3 → ℝ | axisSq y ≠ 0} := isOpen_ne_fun continuous_axisSq continuous_const
  have hΨd : ∀ y ∈ Ψ.source, ContDiffAt ℝ 2 Ψ y := fun y hy => C.smooth.contDiffAt (hSo.mem_nhds hy)
  have hΨf : ∀ y ∈ Ψ.source, HasFDerivAt Ψ (fderiv ℝ Ψ y) y := fun y hy => ((hΨd y hy).differentiableAt (by norm_num)).hasFDerivAt
  have hΨU : ∀ y ∈ Ψ.source, Ψ y ∈ upperHalfSpace := fun y hy => C.target (Ψ.map_source hy)
  have hσl : ∀ p ∈ O, IsLift σ p σ := fun p hp => ⟨fun i j => (hσ i j).contDiffAt (hO.mem_nhds hp), Eventually.of_forall fun _ => Or.inl rfl⟩
  have hbA : ∀ y ∈ Ψ.source, ∀ i j, ContDiffAt ℝ 2 (fun q => b q i j) y := fun y hy i j => (C.b_smooth i j).contDiffAt (hSo.mem_nhds hy)
  have hτA : ∀ y ∈ Ψ.source, ∀ i j, ContDiffAt ℝ 2 (fun q => τ q i j) y := fun y hy i j =>
    ((hσl _ (hCO y hy)).contDiffAt i j).comp y (hΨd y hy)
  have hself : ∀ {β : (Fin 3 → ℝ) → SL2C} {y}, (∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) y) → IsLift β y β := fun h =>
    ⟨h, Eventually.of_forall fun _ => Or.inl rfl⟩
  have hgA : ∀ y ∈ Ψ.source, ∀ i j, ContDiffAt ℝ 2 (fun q => g q i j) y := fun y hy =>
    ((hself (hbA y hy)).inv_mul (hself (hτA y hy))).contDiffAt
  have hkgA : ∀ y ∈ Ψ.source, ∀ i j, ContDiffAt ℝ 2 (fun q => (k * g q) i j) y := fun y hy => ((hself (hgA y hy)).mul_left k).contDiffAt
  have hdf : ∀ {β : (Fin 3 → ℝ) → SL2C} {y}, (∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) y) → ∀ i j, DifferentiableAt ℝ (fun q => β q i j) y :=
    fun h i j => (h i j).differentiableAt (by norm_num)
  have hgu : ∀ y ∈ Ψ.source, IsUnitary (g y) := fun y hy => isUnitary_inv_mul (hσb _ (hCO y hy)) (C.base y hy)
  obtain ⟨V, v1, v2, v3, v4⟩ := exists_turnForm (t := fun y => s (Ψ y)) hψ hodd hk hSo C.b_smooth
    (fun i j y hy => (hτA y hy i j).contDiffWithinAt) hgu C.turn
  have hτl : ∀ y ∈ Ψ.source, IsLift τ y τ := fun y hy => hself (hτA y hy)
  have hv1 : ∀ y ∈ Ψ.source, axisSq y ≠ 0 → ∀ β, IsLift (fun y => s (Ψ y)) y β → ∀ᶠ q in 𝓝 y, V q = poleField ψ k β τ q :=
    fun y hy h β hβ => v1 y hy h τ (Eventually.of_forall fun _ => Or.inl rfl) β τ hβ (hτl y hy)
  -- the lifts on both sides
  have hup : ∀ y ∈ Ψ.source, axisSq y ≠ 0 → ∃ β', IsLift s (Ψ y) β' ∧ IsLift (fun y => s (Ψ y)) y fun q => β' (Ψ q) := fun y hy h => by
    obtain ⟨β', hβ'⟩ := hs (Ψ y) ⟨hΨU y hy, fun h1 => h ((C.axis y hy).1 h1)⟩
    exact ⟨β', hβ', fun i j => (hβ'.contDiffAt i j).comp y (hΨd y hy), (hΨd y hy).continuousAt.eventually hβ'.same⟩
  have hWe : ∀ y ∈ Ψ.source, axisSq y ≠ 0 → ∀ β', IsLift s (Ψ y) β' → ∀ᶠ q in 𝓝 (Ψ y), W q = poleField ψ k β' σ q := fun y hy h β' hβ' =>
    hW _ (hCO y hy) ⟨hΨU y hy, fun h1 => h ((C.axis y hy).1 h1)⟩ β' hβ'
  have hdiveq : ∀ {A B : (Fin 3 → ℝ) → Fin 3 → ℂ} {y : Fin 3 → ℝ}, (∀ᶠ q in 𝓝 y, A q = B q) → div A y = div B y := fun h =>
    Finset.sum_congr rfl fun i _ => by rw [Filter.EventuallyEq.fderiv_eq (h.mono fun q hq => congrFun hq i)]
  have hdiff : ∀ y ∈ Ψ.source, axisSq y ≠ 0 → ∀ i, DifferentiableAt ℝ (fun q => W q i) (Ψ y) := fun y hy h i => by
    obtain ⟨β', hβ', -⟩ := hup y hy h
    exact (((contDiffAt_poleField hψ k hβ' (hσl _ (hCO y hy)) i).differentiableAt le_rfl)).congr_of_eventuallyEq
      ((hWe y hy h β' hβ').mono fun q hq => congrFun hq i)
  have hpull : ∀ y ∈ Ψ.source, axisSq y ≠ 0 → ∀ i, ((fderiv ℝ Ψ y).det : ℂ) * W (Ψ y) i = ∑ j, (fderiv ℝ Ψ y (Pi.single j 1) i : ℂ) * V y j :=
    fun y hy h i => by
      obtain ⟨β', hβ', hβ⟩ := hup y hy h
      rw [(hWe y hy h β' hβ').self_of_nhds, (hv1 y hy h _ hβ).self_of_nhds]
      exact poleField_of_comp k 1 (hΨf y hy) hβ' (hσl _ (hCO y hy)) hβ (hτl y hy) (Eventually.of_forall fun q => (one_mul _).symm)
        (Eventually.of_forall fun q => (one_mul _).symm) i
  have hdivp : ∀ y ∈ Ψ.source, axisSq y ≠ 0 → ((fderiv ℝ Ψ y).det : ℂ) * div W (Ψ y) = div V y := fun y hy h => by
    obtain ⟨β', hβ', hβ⟩ := hup y hy h
    have hcu : ∀ᶠ q in 𝓝 (Ψ y), IsUnitary ((σ q)⁻¹ * β' q) := by
      filter_upwards [hβ'.same, hO.mem_nhds (hCO y hy), (isOpen_lt continuous_const (continuous_apply 2)).mem_nhds (hΨU y hy)] with q h1 h2 h3
      exact (isUnitary_inv_mul (hσb q h2) (hsb q h3)).of_sameFrame (h1.symm.mul_left _)
    have hσy := hσl _ (hCO y hy)
    have hc : ∀ {β β' : (Fin 3 → ℝ) → SL2C}, (∀ i j, ContDiffAt ℝ 2 (fun q => β' q i j) (Ψ y)) → (∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) y) →
        (∀ q, β' (Ψ q) = β q) → density β y = (fderiv ℝ Ψ y).det * density β' (Ψ y) := fun h1 h2 h3 =>
      density_of_comp 1 (hΨf y hy) (hdf h1) (hdf h2) (Eventually.of_forall fun q => (h3 q).trans (one_mul _).symm)
    rw [hdiveq (hWe y hy h β' hβ'), hdiveq (hv1 y hy h _ hβ), div_poleField hψ hk hβ' hσy hcu, div_poleField hψ hk hβ (hτl y hy)
      ((hΨd y hy).continuousAt.eventually hcu), hc hσy.contDiffAt (hτA y hy) (fun q => rfl), hc hβ'.contDiffAt hβ.contDiffAt (fun q => rfl),
      hc (hβ'.inv_mul hσy).contDiffAt (hβ.inv_mul (hτl y hy)).contDiffAt (fun q => rfl)]
    ring
  choose! ε hε1 hε2 using v4
  choose u hu using fun y => exists_half (axisCoord y)
  have hc1 : Continuous fun x : ℝ => (![x, 0, 0] : Fin 3 → ℝ) := continuous_axis
  have hEb : ∀ x, ![x, 0, 0] ∈ Ψ.source → E x • origin = Ψ ![x, 0, 0] := fun x hx => by
    rcases C.curve x hx with e | e
    · rw [← C.base _ hx, ← e]
    · rw [← C.base _ hx, show C.b ![x, 0, 0] = -E x from e]; exact (neg_smul_origin (E x)).symm
  refine ⟨⟨Ψ, C.mem, C.smooth, C.det_pos, C.target, C.axis, fun x hx => (hEb x hx).symm, V, fun i y hy => ?_, hpull, hdiff, hdivp,
    fun K hK hKS => ?_, fun x θ => -turnPart ψ k b g (halfCircle θ) 0 ![x, 0, 0], ?_, fun x θ hx => ?_, fun x hx => ?_⟩⟩
  · obtain ⟨β, hβ⟩ := v2 y hy.1 hy.2
    exact ((contDiffAt_poleField hψ k hβ (hτl y hy.1) i).congr_of_eventuallyEq ((hv1 y hy.1 hy.2 β hβ).mono fun q hq => congrFun hq i)).contDiffWithinAt
  · have p1 := fun i => po_turnField hK hψ.continuous k (fun y hy => hbA y (hKS hy)) (fun y hy => hgA y (hKS hy)) (fun y hy => hkgA y (hKS hy)) u i
    obtain ⟨M, hM0, hM⟩ := po_turnDiv hK hψ k (fun y hy => hbA y (hKS hy)) (fun y hy => hτA y (hKS hy)) (fun y hy => hgA y (hKS hy))
      (fun y hy => hkgA y (hKS hy)) (ε := ε) fun y hy h => hε1 y (hKS hy) h
    choose M' hM0' hM' using p1
    refine ⟨M + ∑ i, M' i, fun y hy h => ?_⟩
    have h0 : 0 ≤ (√(axisSq y))⁻¹ := by positivity
    constructor
    · intro i
      rw [v3 y (hKS hy) h (u y) (hu y)]
      refine (hM' i y hy h).trans (mul_le_mul_of_nonneg_right ?_ h0)
      exact (Finset.single_le_sum (fun i _ => hM0' i) (Finset.mem_univ i)).trans (le_add_of_nonneg_left hM0)
    · rw [hε2 y (hKS hy) h]
      exact (hM y hy h).trans (mul_le_mul_of_nonneg_right (le_add_of_nonneg_right (Finset.sum_nonneg fun i _ => hM0' i)) h0)
  · rintro ⟨x, θ⟩ hx
    have h1 := (continuousAt_turn hψ.continuous k (y := ![x, 0, 0]) θ (hbA _ hx) (hgA _ hx) (hkgA _ hx)).1 0
    have h2 : ContinuousAt (fun z : ℝ × ℝ => ((![z.1, 0, 0] : Fin 3 → ℝ), z.2)) (x, θ) :=
      ((hc1.comp continuous_fst).prodMk continuous_snd).continuousAt
    exact (ContinuousAt.comp_of_eq h1 h2 rfl).neg.continuousWithinAt
  · refine (tendsto_turnField hψ.continuous k θ (hbA _ hx) (hgA _ hx) (hkgA _ hx)).congr' ?_
    have h1 : Continuous fun r : ℝ => (![x, r * Real.cos θ, r * Real.sin θ] : Fin 3 → ℝ) :=
      continuous_pi fun i => by fin_cases i <;> simp <;> fun_prop
    have h2 : ∀ᶠ r in 𝓝[>] (0 : ℝ), ![x, r * Real.cos θ, r * Real.sin θ] ∈ Ψ.source :=
      (h1.continuousAt.eventually (hSo.mem_nhds (by simpa using hx))).filter_mono nhdsWithin_le_nhds
    filter_upwards [h2, self_mem_nhdsWithin] with r hr hr0
    obtain ⟨e1, e2⟩ := polar_axis x hr0 θ
    rw [v3 _ hr (by rw [e1]; exact (pow_pos hr0 2).ne') (halfCircle θ) e2]
  · rw [integral_turnPart hψ.continuous k (hdf (hbA _ hx)) (hdf (hkgA _ hx)) (logDeriv_mul_left k (hdf (hgA _ hx)) (hdf (hkgA _ hx)) 0 0)]
    have h1 : ∀ᶠ z in 𝓝 x, ![z, 0, 0] ∈ Ψ.source := hc1.continuousAt.eventually (hSo.mem_nhds hx)
    refine pathResidue_congr hodd (fun i j => ContinuousAt.comp_of_eq (hbA _ hx i j).continuousAt hc1.continuousAt rfl) (fun i j => (hE i j).continuousAt)
      (h1.mono fun z hz => C.curve z hz) (fun i j => ContinuousAt.comp_of_eq (hkgA _ hx i j).continuousAt hc1.continuousAt rfl)
        (fun i j => (hG i j).continuousAt) (h1.mono fun z hz => ?_)
    have h2 := hGE z (by rw [hEb z hz]; exact hCO _ hz)
    rw [hEb z hz] at h2
    exact (((C.curve z hz).mul_left _).mul_left k).trans h2.symm

end QOU.HyperbolicVolume.Neumann
