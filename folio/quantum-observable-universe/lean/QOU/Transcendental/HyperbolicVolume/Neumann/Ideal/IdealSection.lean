import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.DeepHoroball
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.DiagPow
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AvoidIdeal
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.FrameSection
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffSmul

/-!
# A section that is good at finitely many ideal points

Archimedean step: T1 exists_ideal_section
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.Core.SlTwoEntries QOU.HyperbolicVolume

attribute [local instance] mobiusAction

/-- **The section.** Finitely many ideal points are given, each a cusp or an end of the axis of a loxodromic element. A frame field can be changed on
a compact part modulo `Γ` so that its singular curves miss the axes, so that the second column never points to the ideal point along
its axis, and so that it is still linear in small horoballs at the cusps. -/
theorem exists_ideal_section {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) (S₀ : FrameField Γ) {J : Type*} [Finite J] (H : J → SL2) {x : J → Fin 2 → ℂ}
    (hx : ∀ j, x j ≠ 0) :
    ∃ S : TurnSection Γ, (∃ K ⊆ upperHalfSpace, IsCompact K ∧ ∀ p ∈ upperHalfSpace, (∀ γ : Γ, γ • p ∉ K) → S.s p = S₀.s p) ∧
      (∃ A, IsCompact A ∧ (∀ p ∈ A, ∃ j, IsAxisCoord Γ (toSL2C (H j)) ∧ ∃ t : ℝ, 0 < t ∧ p = (toSL2C (H j))⁻¹ • ![0, 0, t]) ∧
        ∀ j, IsAxisCoord Γ (toSL2C (H j)) → ∀ t : ℝ, 0 < t → ∃ γ : Γ, γ • (toSL2C (H j))⁻¹ • ![0, 0, t] ∈ A) ∧
      (∀ j, IsAxisCoord Γ (toSL2C (H j)) → ∀ t : ℝ, 0 < t → (toSL2C (H j))⁻¹ • ![0, 0, t] ∉ S.link ∧
        x j 0 * S.s ((toSL2C (H j))⁻¹ • ![0, 0, t]) 0 1 + x j 1 * S.s ((toSL2C (H j))⁻¹ • ![0, 0, t]) 1 1 ≠ 0) ∧
      ∀ j, IsCuspCoord Γ (toSL2C (H j)) → ∃ T : ℝ, 0 < T ∧ ∃ ρ : Circle, ∀ (a b t : ℝ) (ht : 0 < t), T < t →
        (toSL2C (H j))⁻¹ • ![a, b, t] ∉ S.link ∧
        SameFrame (S.s ((toSL2C (H j))⁻¹ • ![a, b, t])) ((toSL2C (H j))⁻¹ * linearFrame a b t ht * rotation ρ) := by
  have hsu : ∀ g : SL2C, ∀ p ∈ upperHalfSpace, g • p ∈ upperHalfSpace := fun g p hp => (mobiusSMul_mem_iff g p).2 hp
  obtain ⟨R, hRs, -, -⟩ := S₀.exists_turnSection
  let J' := {j : J // IsAxisCoord Γ (toSL2C (H j))}
  haveI : Finite J' := Subtype.finite
  let q : ℝ → Fin 3 → ℝ := fun y => ![0, 0, Real.exp y]
  have hq : ∀ y, q y ∈ upperHalfSpace := fun y => Real.exp_pos y
  have hqs : ContDiff ℝ 1 q := contDiff_pi.2 fun k => by
    fin_cases k
    exacts [contDiff_const, contDiff_const, Real.contDiff_exp]
  have hqc : ∀ g : SL2C, ContDiff ℝ 1 fun y => g • q y := fun g => contDiff_iff_contDiffAt.2 fun y => by
    have h1 : ContDiffAt ℝ 1 (fun p : Fin 3 → ℝ => g • p) (q y) :=
      ((contDiffAt_poincareExt g _ (hq y)).1.of_le (WithTop.coe_le_coe.2 le_top)).congr_of_eventuallyEq
        ((isOpen_upperHalfSpace.eventually_mem (hq y)).mono fun r hr => mobiusSMul_of_mem hr)
    exact h1.comp y hqs.contDiffAt
  -- the axes and their translates
  let c : Γ × J' → ℝ → Fin 3 → ℝ := fun k y => (k.1 * (toSL2C (H k.2))⁻¹ : SL2C) • q y
  let x' : Γ × J' → Fin 2 → ℂ := fun k i => x k.2 0 * (k.1 : SL2C)⁻¹ 0 i + x k.2 1 * (k.1 : SL2C)⁻¹ 1 i
  -- a period of each axis
  have hper : ∀ j : J', ∃ r : ℝ, 0 < r ∧ ∀ y, ∃ γ ∈ Γ, ∃ y' ∈ Icc 0 r, γ • (toSL2C (H j))⁻¹ • q y = (toSL2C (H j))⁻¹ • q y' := fun j => by
    obtain ⟨γ, hγ, h10, h01, hl⟩ := j.2.lox
    set g := toSL2C (H j) * γ * (toSL2C (H j))⁻¹ with hg
    set r := Real.log (Complex.normSq (g 0 0)) with hr
    have hr0 : 0 < r := Real.log_pos hl
    have hstep : ∀ y, γ • (toSL2C (H j))⁻¹ • q y = (toSL2C (H j))⁻¹ • q (y + r) := fun y => by
      obtain ⟨e1, e2⟩ := smul_of_upper h10 (hq y)
      have e3 : g • q y = q (y + r) := by
        rw [h01, add_zero, show (⟨q y 0, q y 1⟩ : ℂ) = 0 from rfl, mul_zero, mul_zero] at e1
        funext k
        fin_cases k
        · exact congrArg Complex.re e1
        · exact congrArg Complex.im e1
        · refine e2.trans ?_
          show _ * Real.exp y = Real.exp (y + r)
          rw [Real.exp_add, hr, Real.exp_log (one_pos.trans hl), mul_comm]
      rw [← e3, ← mul_smul, ← mul_smul]; congr 1; rw [hg]; group
    have hzp : ∀ n : ℤ, ∀ y, γ ^ n • (toSL2C (H j))⁻¹ • q y = (toSL2C (H j))⁻¹ • q (y + n * r) := fun n => by
      induction n using Int.induction_on with
      | zero => intro y; simp
      | succ n ih =>
        intro y
        rw [zpow_add_one, mul_smul, hstep, ih]
        congr 2; push_cast; ring
      | pred n ih =>
        intro y
        have : (toSL2C (H j))⁻¹ • q y = γ • (toSL2C (H j))⁻¹ • q (y - r) := by rw [hstep, sub_add_cancel]
        rw [this, ← mul_smul, zpow_sub_one, inv_mul_cancel_right, ih]
        congr 2; push_cast; ring
    refine ⟨r, hr0, fun y => ?_⟩
    obtain ⟨n, hn, -⟩ := existsUnique_add_zsmul_mem_Ico hr0 y 0
    rw [zero_add, zsmul_eq_mul] at hn
    exact ⟨γ ^ n, Γ.zpow_mem hγ n, _, ⟨hn.1, hn.2.le⟩, hzp n y⟩
  choose r hr0 hr using hper
  obtain ⟨S, hS1, hS2, K, hK, hKc, hS3⟩ := R.exists_avoid h hfree (c := c) (x := x') (fun k => hqc _) (fun k y => hsu _ _ (hq y))
    (fun γ k y => ⟨(γ * k.1, k.2), y, by
      show (γ : SL2C) • (k.1 * (toSL2C (H k.2))⁻¹ : SL2C) • q y = ((γ * k.1 : Γ) * (toSL2C (H k.2))⁻¹ : SL2C) • q y
      rw [← mul_smul, Subgroup.coe_mul, mul_assoc]⟩)
    (A := ⋃ j : J', c (1, j) '' Icc 0 (r j)) (isCompact_iUnion fun j => isCompact_Icc.image (hqc _).continuous)
    (fun p hp => by
      obtain ⟨j, y, -, rfl⟩ := mem_iUnion.1 hp
      exact ⟨_, y, rfl⟩)
    (fun k y => by
      obtain ⟨γ, hγ, y', hy', e⟩ := hr k.2 y
      refine ⟨⟨γ, hγ⟩ * k.1⁻¹, mem_iUnion.2 ⟨k.2, y', hy', ?_⟩⟩
      show ((1 : Γ) * (toSL2C (H k.2))⁻¹ : SL2C) • q y' = ((⟨γ, hγ⟩ * k.1⁻¹ : Γ) : SL2C) • (k.1 * (toSL2C (H k.2))⁻¹ : SL2C) • q y
      rw [Subgroup.coe_one, one_mul, ← e, ← mul_smul, ← mul_smul]
      congr 1
      rw [Subgroup.coe_mul, Subgroup.coe_inv]; group)
    (fun k h0 => hx k.2 (by
      have e0 := congrFun h0 0
      have e1 := congrFun h0 1
      have hd := sl_det (k.1 : SL2C)⁻¹
      simp only [x', Pi.zero_apply] at e0 e1
      funext i
      fin_cases i
      · show x k.2 0 = 0
        linear_combination -x k.2 0 * hd + (k.1 : SL2C)⁻¹ 1 1 * e0 - (k.1 : SL2C)⁻¹ 1 0 * e1
      · show x k.2 1 = 0
        linear_combination -x k.2 1 * hd - (k.1 : SL2C)⁻¹ 0 1 * e0 + (k.1 : SL2C)⁻¹ 0 0 * e1))
  have hc1 : ∀ (j : J') y, c (1, j) y = (toSL2C (H j))⁻¹ • ![0, 0, Real.exp y] := fun j y => by
    show ((1 : Γ) * (toSL2C (H j))⁻¹ : SL2C) • ![0, 0, Real.exp y] = _
    rw [Subgroup.coe_one, one_mul]
  refine ⟨S, ⟨K, hK, hKc, fun p hp hpK => by rw [hS3 p hp hpK, hRs]⟩,
    ⟨⋃ j : J', c (1, j) '' Icc 0 (r j), isCompact_iUnion fun j => isCompact_Icc.image (hqc _).continuous, fun p hp => ?_, fun j hj t ht => ?_⟩, fun j hj t ht => ?_, fun j hj => ?_⟩
  · obtain ⟨j, y, -, rfl⟩ := mem_iUnion.1 hp
    exact ⟨j, j.2, _, Real.exp_pos y, hc1 j y⟩
  · obtain ⟨γ, hγ, y', hy', e⟩ := hr ⟨j, hj⟩ (Real.log t)
    refine ⟨⟨γ, hγ⟩, mem_iUnion.2 ⟨⟨j, hj⟩, y', hy', ?_⟩⟩
    have e' : γ • (toSL2C (H j))⁻¹ • (![0, 0, Real.exp (Real.log t)] : Fin 3 → ℝ) = (toSL2C (H j))⁻¹ • ![0, 0, Real.exp y'] := e
    rw [Real.exp_log ht] at e'
    exact (hc1 _ _).trans e'.symm
  · have e : c (1, ⟨j, hj⟩) (Real.log t) = (toSL2C (H j))⁻¹ • ![0, 0, t] := by
      show ((1 : Γ) * (toSL2C (H j))⁻¹ : SL2C) • ![0, 0, Real.exp (Real.log t)] = _
      rw [Subgroup.coe_one, one_mul, Real.exp_log ht]
    rw [← e]
    refine ⟨hS1 _ _, ?_⟩
    have h1 := hS2 (1, ⟨j, hj⟩) (Real.log t)
    have h2 : ∀ i, x' (1, ⟨j, hj⟩) i = x j i := fun i => by
      show x j 0 * ((1 : Γ) : SL2C)⁻¹ 0 i + x j 1 * ((1 : Γ) : SL2C)⁻¹ 1 i = _
      rw [Subgroup.coe_one, inv_one]
      have a0 : (1 : SL2C) 0 0 = 1 := rfl
      have a1 : (1 : SL2C) 0 1 = 0 := rfl
      have a2 : (1 : SL2C) 1 0 = 0 := rfl
      have a3 : (1 : SL2C) 1 1 = 1 := rfl
      fin_cases i
      · show x j 0 * (1 : SL2C) 0 0 + x j 1 * (1 : SL2C) 1 0 = x j 0
        rw [a0, a2]; ring
      · show x j 0 * (1 : SL2C) 0 1 + x j 1 * (1 : SL2C) 1 1 = x j 1
        rw [a1, a3]; ring
    rwa [h2, h2] at h1
  · obtain ⟨b, hb, γ, hγ, e⟩ := hj.par
    obtain ⟨T, ρ, hT⟩ := S₀.cusp (toSL2C (H j))⁻¹ ⟨b, hb, γ, hγ, by rwa [inv_inv]⟩
    obtain ⟨T', hT', hT''⟩ := exists_deep_horoball h (hKc.union S.isCompact_arcs) (union_subset hK S.arcs_subset) hj.par
    refine ⟨max T T', lt_max_of_lt_right hT', ρ, fun a b t ht hlt => ?_⟩
    have hp : (![a, b, t] : Fin 3 → ℝ) ∈ upperHalfSpace := ht
    have h1 := hT'' ((toSL2C (H j))⁻¹ • ![a, b, t]) (hsu _ _ hp) (by rw [smul_inv_smul]; exact (le_max_right _ _).trans_lt hlt)
    refine ⟨fun hl => ?_, ?_⟩
    · obtain ⟨γ, hγ⟩ := (S.mem_link_iff _).1 hl
      exact h1 γ (.inr hγ)
    · rw [hS3 _ (hsu _ _ hp) fun γ hγ => h1 γ (.inl hγ), hRs]
      exact (hT a b t ht ((le_max_left _ _).trans_lt hlt)).2

end QOU.HyperbolicVolume.Neumann
