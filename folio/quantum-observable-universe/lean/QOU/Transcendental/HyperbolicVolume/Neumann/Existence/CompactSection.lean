import QOU.BraidsAndKnots.NeumannFrames.CuspFrame
import QOU.BraidsAndKnots.NeumannFrames.IsUnitaryInvMul
import QOU.Core.VectorAction
import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.EquivariantSection
import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.UnitaryOfVector
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.InvariantBump
import QOU.Transcendental.HyperbolicVolume.Neumann.SeparatedBalls
import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension
import Mathlib.Analysis.Calculus.ContDiff.FiniteDimension

/-!
# The frame field on the compact part

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Existence`.

Archimedean step: T3 CuspFrame.exists_section
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Metric Topology Filter
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.SlTwoEntries

attribute [local instance] mobiusAction

/-- **The frame field on the compact part.** There is a smooth frame field below the curves in the cusps that is equivariant with sign `+` and that
agrees with the given frame field near the curves. -/
theorem CuspFrame.exists_section {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) {C : CuspData Γ} (S : CuspFrame C) :
    ∃ R : (Fin 3 → ℝ) → SL2C, SmoothOn R {p | p ∈ upperHalfSpace ∧ S.H p < 5} ∧
      (∀ γ ∈ Γ, ∀ p ∈ upperHalfSpace, S.H p < 5 → R (γ • p) = γ * R p) ∧ (∀ p ∈ upperHalfSpace, S.H p < 5 → R p • origin = p) ∧
      ∀ p ∈ upperHalfSpace, 3 < S.H p → S.H p < 5 → R p = S.s p := by
  let U : Set (Fin 3 → ℝ) := {p | p ∈ upperHalfSpace ∧ S.H p < 5}
  have hU : IsOpen U := S.isOpen_lt
  have hUs : ∀ {γ p}, γ ∈ Γ → p ∈ U → γ • p ∈ U := fun {γ p} hγ hp => ⟨smul_mem_upper.2 hp.1, by rw [S.H_inv γ hγ p hp.1]; exact hp.2⟩
  -- a matrix as a continuous linear map
  have hA : ∀ g : SL2C, ∃ L : (Fin 2 → ℂ) →L[ℝ] (Fin 2 → ℂ), ∀ v i, L v i = g i 0 * v 0 + g i 1 * v 1 := fun g =>
    ⟨ContinuousLinearMap.pi fun i => (g i 0) • ((ContinuousLinearMap.proj (R := ℂ) (φ := fun _ : Fin 2 => ℂ) 0).restrictScalars ℝ) +
      (g i 1) • ((ContinuousLinearMap.proj (R := ℂ) (φ := fun _ : Fin 2 => ℂ) 1).restrictScalars ℝ), fun v i => rfl⟩
  choose L hL using hA
  have hLcol : ∀ g k, L g (firstCol k) = firstCol (g * k) := fun g k => funext fun i => by rw [hL]; exact (mul_entry g k i 0).symm
  have hLc : ∀ g (a : ℂ) v, L g (a • v) = a • L g v := fun g a v => funext fun i => by
    rw [hL, Pi.smul_apply, Pi.smul_apply, Pi.smul_apply, hL, smul_eq_mul, smul_eq_mul, smul_eq_mul]; ring
  let ψ : ℝ → ℝ := fun t => Real.smoothTransition ((t - 6 / 5) * 5)
  have hψ0 : ∀ t, t ≤ 6 / 5 → ψ t = 0 := fun t ht => Real.smoothTransition.zero_of_nonpos (by linarith)
  have hψ1 : ∀ t, 3 ≤ t → ψ t = 1 := fun t ht => Real.smoothTransition.one_of_one_le (by linarith)
  have hψp : ∀ t, 6 / 5 < t → 0 < ψ t := fun t ht => Real.smoothTransition.pos_of_pos (by linarith)
  let B : (Fin 3 → ℝ) → SL2C := fun p => (lin p)⁻¹ * S.s p
  have hBu : ∀ p ∈ upperHalfSpace, 1 < S.H p → IsUnitary (B p) := fun p hp h1 => isUnitary_inv_mul (lin_origin hp) (S.s_origin p hp h1)
  let c : Γ → (Fin 3 → ℝ) → SL2C := fun γ p => (lin (γ • p))⁻¹ * γ * lin p
  let r : (Fin 3 → ℝ) → Fin 2 → ℂ := fun p => ((ψ (S.H p) : ℝ) : ℂ) • firstCol (B p)
  have hlinv : ∀ i j, ContDiffOn ℝ (⊤ : ℕ∞) (fun p => (lin p)⁻¹ i j) upperHalfSpace := fun i j => by
    have he := fun p => inv_entries (lin p)
    fin_cases i <;> fin_cases j
    · exact (contDiffOn_lin 1 1).congr fun p _ => (he p).1
    · exact (contDiffOn_lin 0 1).neg.congr fun p _ => (he p).2.1
    · exact (contDiffOn_lin 1 0).neg.congr fun p _ => (he p).2.2.1
    · exact (contDiffOn_lin 0 0).congr fun p _ => (he p).2.2.2
  -- the height is smooth in the horoballs
  have hHs : ∀ p ∈ upperHalfSpace, 1 < S.H p → ContDiffAt ℝ (⊤ : ℕ∞) S.H p := fun p hp h1 => by
    obtain ⟨i, γ, hγ, q, hq, hT, rfl⟩ := S.H_ex p h1
    have h2 := (isOpen_carry (C := C) (i := i) γ).mem_nhds ((mem_carry (γ := γ) hq (U := {q | C.T i < q 2})).2 hT)
    have h3 : ContDiffAt ℝ (⊤ : ℕ∞) (fun P => ((γ * C.g i)⁻¹ • P) 2 / C.T i) (γ • C.g i • q) :=
      (contDiffAt_pi.1 (contDiffAt_translate (γ * C.g i)⁻¹ hp) 2).div_const _
    refine h3.congr_of_eventuallyEq ?_
    filter_upwards [h2] with P hP
    obtain ⟨q', hq', hq'U, e, rfl⟩ := exists_of_mem_carry hP
    rw [S.H_val i γ hγ q' hq' hq'U, ← e]
  have hr : ContDiffOn ℝ (⊤ : ℕ∞) r U := fun p hp => by
    rcases lt_or_ge 1 (S.H p) with h1 | h1
    · refine ContDiffAt.contDiffWithinAt (contDiffAt_pi.2 fun i => ?_)
      have h2 : ContDiffAt ℝ (⊤ : ℕ∞) (fun q => ((ψ (S.H q) : ℝ) : ℂ)) p :=
        Complex.ofRealCLM.contDiff.contDiffAt.comp p ((Real.smoothTransition.contDiff.contDiffAt.comp p
          (((hHs p hp.1 h1).sub contDiffAt_const).mul contDiffAt_const)))
      have h4 : {p | p ∈ upperHalfSpace ∧ 1 < S.H p ∧ S.H p < 5} ∈ 𝓝 p := by
        filter_upwards [S.isOpen_gt.mem_nhds ⟨hp.1, h1⟩, hU.mem_nhds hp] with q a b using ⟨a.1, a.2, b.2⟩
      have h3 : ContDiffAt ℝ (⊤ : ℕ∞) (fun q => B q i 0) p := by
        simp only [B, mul_entry]
        have hl := fun j => (hlinv i j).contDiffAt (isOpen_upperHalfSpace.mem_nhds hp.1)
        exact ((hl 0).mul ((S.s_smooth 0 0).contDiffAt h4)).add ((hl 1).mul ((S.s_smooth 1 0).contDiffAt h4))
      exact h2.mul h3
    · have h2 : ∀ᶠ q in 𝓝 p, r q = 0 := by
        filter_upwards [(S.isOpen_lt (a := 6 / 5)).mem_nhds ⟨hp.1, by linarith⟩] with q hq
        show ((ψ (S.H q) : ℝ) : ℂ) • _ = 0
        rw [hψ0 _ hq.2.le, Complex.ofReal_zero, zero_smul]
      exact (contDiffAt_const.congr_of_eventuallyEq h2).contDiffWithinAt
  have hcs : ∀ γ : Γ, ContDiffOn ℝ (⊤ : ℕ∞) (fun p => L (c γ p)) U := fun γ => by
    refine contDiffOn_clm_apply.2 fun v => contDiffOn_pi.2 fun i => ?_
    have h1 : ∀ i j, ContDiffOn ℝ (⊤ : ℕ∞) (fun p => c γ p i j) U := fun i j => by
      have hl : ∀ i j, ContDiffOn ℝ (⊤ : ℕ∞) (fun p : Fin 3 → ℝ => (lin (γ • p))⁻¹ i j) U := fun i j =>
        (hlinv i j).comp (fun p hp => (contDiffAt_translate (γ : SL2C) hp.1).contDiffWithinAt) fun p hp => smul_mem_upper.2 hp.1
      simp only [c, mul_entry]
      exact ((((hl i 0).mul contDiffOn_const).add ((hl i 1).mul contDiffOn_const)).mul ((contDiffOn_lin 0 j).mono fun p hp => hp.1)).add
        ((((hl i 0).mul contDiffOn_const).add ((hl i 1).mul contDiffOn_const)).mul ((contDiffOn_lin 1 j).mono fun p hp => hp.1))
    simp only [hL]
    exact ((h1 i 0).mul contDiffOn_const).add ((h1 i 1).mul contDiffOn_const)
  have hrq : ∀ γ : Γ, ∀ p ∈ U, r (γ • p) = L (c γ p) (r p) := fun γ p hp => by
    have hH : S.H (γ • p) = S.H p := S.H_inv γ γ.2 p hp.1
    show ((ψ (S.H (γ • p)) : ℝ) : ℂ) • firstCol (B (γ • p)) = L (c γ p) (((ψ (S.H p) : ℝ) : ℂ) • firstCol (B p))
    rw [hLc, hH, hLcol]
    rcases lt_or_ge 1 (S.H p) with h1 | h1
    · congr 2
      show (lin (γ • p))⁻¹ * S.s ((γ : SL2C) • p) = (lin (γ • p))⁻¹ * γ * lin p * ((lin p)⁻¹ * S.s p)
      rw [S.s_smul γ.2 h1 hp.2]; group
    · rw [hψ0 _ (by linarith), Complex.ofReal_zero, zero_smul, zero_smul]
  -- the charts
  let K : Set (Fin 3 → ℝ) := C.K ∩ S.H ⁻¹' Iic 2
  have hK : IsCompact K := C.compact.of_isClosed_subset ((S.H_cont.mono C.K_sub).preimage_isClosed_of_isClosed C.compact.isClosed isClosed_Iic)
    inter_subset_left
  have hKU : K ⊆ upperHalfSpace := fun p hp => C.K_sub hp.1
  have hρ : ∀ x : K, ∃ ρ : ℝ, 0 < ρ ∧ ball x.1 ρ ⊆ {p | p ∈ upperHalfSpace ∧ S.H p < 3} ∧ ∀ γ : Γ, ∀ p ∈ ball x.1 ρ, γ • p ∈ ball x.1 ρ → γ = 1 := fun x => by
    obtain ⟨R, hR, hR1, hR2⟩ := exists_separated h hfree (finite_singleton x.1) (singleton_subset_iff.2 (hKU x.2))
    have hxR : x.1 ∈ R := by
      obtain ⟨γ, hγ⟩ := hR1 x.1 rfl
      have h1 := hR hγ
      rwa [mem_singleton_iff.1 h1] at hγ
    obtain ⟨ρ₀, hρ₀, hb⟩ := Metric.isOpen_iff.1 (S.isOpen_lt (a := 3)) x.1 ⟨hKU x.2, lt_of_le_of_lt x.2.2 (by norm_num)⟩
    obtain ⟨ρ, h1, h2, h3⟩ := (hR2.and (Ioo_mem_nhdsGT hρ₀)).exists
    exact ⟨ρ, h2, (ball_subset_ball h3.le).trans hb, fun γ p hp hγ => (h1 _ hxR _ hxR γ p hp hγ).2⟩
  choose ρ hρ0 hρ1 hρ2 using hρ
  let f : ∀ x : K, ContDiffBump x.1 := fun x => ⟨ρ x / 4, ρ x / 2, by linarith [hρ0 x], by linarith [hρ0 x]⟩
  obtain ⟨I, hI⟩ := hK.elim_finite_subcover (fun x : K => ball x.1 (ρ x / 2)) (fun x => isOpen_ball) fun x hx =>
    mem_iUnion.2 ⟨⟨x, hx⟩, mem_ball_self (half_pos (hρ0 ⟨x, hx⟩))⟩
  have hfin : Module.finrank ℝ (Fin 3 → ℝ) < Module.finrank ℝ (Fin 2 → ℂ) := by
    rw [Module.finrank_fin_fun, Module.finrank_pi_fintype]
    simp [Complex.finrank_real_complex]
  have hAN : ∀ x : K, closedBall x.1 (ρ x / 2) ⊆ ball x.1 (ρ x) := fun x => closedBall_subset_ball (half_lt_self (hρ0 x))
  have hB0 : ∀ g : SL2C, firstCol g ≠ 0 := fun g e => by
    have h0 : g 0 0 = 0 := congrFun e 0
    have h1 : g 1 0 = 0 := congrFun e 1
    have := sl_det g
    rw [h0, h1, zero_mul, mul_zero, sub_zero] at this
    exact zero_ne_one this
  obtain ⟨r', hr's, hr'q, hr'0, hr'e⟩ := exists_equivariant_ne_zero hfin (G := Γ) hU
    (fun γ p hp => (contDiffAt_translate (γ : SL2C) hp.1).contDiffWithinAt) (c := fun γ p => L (c γ p)) hcs
    (fun p hp v => by
      show L ((lin ((1 : Γ) • p))⁻¹ * ((1 : Γ) : SL2C) * lin p) v = v
      rw [one_smul, Subgroup.coe_one, mul_one, inv_mul_cancel]
      funext i; rw [hL]
      fin_cases i
      · show (1 : ℂ) * v 0 + 0 * v 1 = v 0; ring
      · show (0 : ℂ) * v 0 + 1 * v 1 = v 1; ring)
    (fun γ δ p hp v => by
      show L ((lin ((γ * δ) • p))⁻¹ * ((γ * δ : Γ) : SL2C) * lin p) v = L ((lin (γ • δ • p))⁻¹ * γ * lin (δ • p)) (L ((lin (δ • p))⁻¹ * δ * lin p) v)
      have e : (lin ((γ * δ) • p))⁻¹ * ((γ * δ : Γ) : SL2C) * lin p = (lin (γ • δ • p))⁻¹ * γ * lin (δ • p) * ((lin (δ • p))⁻¹ * δ * lin p) := by
        rw [mul_smul, Subgroup.coe_mul]; group
      rw [e]
      funext i
      simp only [hL, mul_entry (_ * _ * lin (δ • p))]; ring)
    hr hrq I (A := fun x => closedBall x.1 (ρ x / 2)) (N := fun x => ball x.1 (ρ x)) hAN (fun x => isOpen_ball)
    (fun x p hp => ⟨(hρ1 x hp).1, (hρ1 x hp).2.trans (by norm_num)⟩) hρ2
    (fun x p hp hpA => eventually_smul_notMem h (isCompact_closedBall _ _) (fun q hq => (hρ1 x (hAN x hq)).1) hp.1 hpA)
    (f := fun x => f x) (fun x => (f x).contDiff)
    (fun x p hp => ball_subset_closedBall (by
      have h1 : p ∈ Function.support (f x) := hp
      rwa [(f x).support_eq] at h1))
    (fun p hp h0 => by
      have h1 : S.H p ≤ 6 / 5 := by
        by_contra hlt
        have h2 := (hψp _ (not_le.1 hlt)).ne'
        exact (smul_ne_zero (by exact_mod_cast h2) (hB0 (B p))) h0
      rcases C.cover p hp.1 with ⟨γ, hγ⟩ | ⟨i, γ, hγ, q, hq, hqT, e⟩
      · have h2 : γ • p ∈ K := ⟨hγ, by show S.H ((γ : SL2C) • p) ≤ 2; rw [S.H_inv γ γ.2 p hp.1]; linarith⟩
        obtain ⟨x, hx, hx'⟩ := mem_iUnion₂.1 (hI h2)
        exact ⟨x, hx, γ, ((f x).pos_of_mem_ball hx').ne'⟩
      · exfalso
        have h2 := S.H_val i γ⁻¹ (inv_mem hγ) q hq (by linarith [C.T_pos i])
        rw [← e, inv_smul_smul] at h2
        have h3 : 2 < q 2 / C.T i := (lt_div_iff₀ (C.T_pos i)).2 hqT
        linarith)
  -- the frame field
  obtain ⟨su, su1, su2, su3⟩ := exists_unitary_of_vector
  refine ⟨fun p => lin p * su (r' p), fun i j => ?_, fun γ hγ p hp h5 => ?_, fun p hp h5 => ?_, fun p hp h3 h5 => ?_⟩
  · have h1 : ∀ i j, ContDiffOn ℝ (⊤ : ℕ∞) (fun p => su (r' p) i j) U := fun i j => (su3 i j).comp hr's fun p hp => hr'0 p hp
    simp only [mul_entry]
    exact (((contDiffOn_lin i 0).mono fun p hp => hp.1).mul (h1 0 j)).add (((contDiffOn_lin i 1).mono fun p hp => hp.1).mul (h1 1 j))
  · obtain ⟨a, ha, e, hu⟩ := su1 (r' p) (hr'0 p ⟨hp, h5⟩)
    have h1 : r' (γ • p) = (a : ℂ) • firstCol ((lin (γ • p))⁻¹ * γ * lin p * su (r' p)) := by
      rw [← hLcol, ← hLc, ← e]; exact hr'q ⟨γ, hγ⟩ p ⟨hp, h5⟩
    have h2 : IsUnitary ((lin (γ • p))⁻¹ * γ * lin p) := by
      rw [mul_assoc]
      exact isUnitary_inv_mul (lin_origin (smul_mem_upper.2 hp)) (by rw [mul_smul, lin_origin hp])
    show lin (γ • p) * su (r' (γ • p)) = γ * (lin p * su (r' p))
    rw [h1, su2 a _ ha (h2.mul hu)]; group
  · obtain ⟨a, ha, e, hu⟩ := su1 (r' p) (hr'0 p ⟨hp, h5⟩)
    show (lin p * su (r' p)) • origin = p
    rw [mul_smul, hu.smul_origin, lin_origin hp]
  · have h1 : r' p = ((1 : ℝ) : ℂ) • firstCol (B p) := by
      rw [hr'e p ⟨hp, h5⟩ fun x _ γ => ?_]
      · show ((ψ (S.H p) : ℝ) : ℂ) • _ = _
        rw [hψ1 _ h3.le]
      · by_contra h0
        have h4 : γ • p ∈ Function.support (f x) := h0
        rw [(f x).support_eq] at h4
        have h6 := (hρ1 x (hAN x (ball_subset_closedBall h4))).2
        rw [show S.H (γ • p) = S.H p from S.H_inv γ γ.2 p hp] at h6
        linarith
    show lin p * su (r' p) = S.s p
    rw [h1, su2 1 _ one_pos (hBu p hp (by linarith))]
    exact mul_inv_cancel_left _ _

end QOU.HyperbolicVolume.Neumann
