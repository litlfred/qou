import QOU.Transcendental.HyperbolicVolume.Cusped.CuspSystem
import QOU.Transcendental.HyperbolicVolume.Cusped.GeodesicPaths
import QOU.Transcendental.HyperbolicVolume.Smearing.StraightSystem

/-!
# Shrinking the horoballs of a hyperbolic 3-manifold

Let `M = Γ\H³` have a system of cusps. For `r ≥ 0` move the horoballs a distance `r` towards the cusps. These are
again horoballs permuted by `Γ`, they cover the complement of a set `cuspCore r` of `M`, and they contain the
geodesics between their points (`CuspSystem.exists_levels`).

Archimedean step: T3 CuspSystem.exists_levels
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Set QOU.FluidDynamics MathlibExt.CuspChains MathlibExt.Smearing

variable {Γ S M : Type} [Group Γ] [MulAction Γ S] [MulAction Γ H3] [TopologicalSpace M] {φ : Γ → SL2}
  {pt : S → Option ℂ} {κ : S → ℝ}

/-- The part of `M` outside the horoballs shrunk by `r`. -/
def cuspCore (p : H3 → M) (pt : S → Option ℂ) (κ : S → ℝ) (r : ℝ) : Set M :=
  p '' {y | ∀ c, -r ≤ horo (cuspVec pt κ c) y}

/-- **The shrunk horoballs.** -/
theorem CuspSystem.exists_levels (h : CuspSystem φ pt κ) (hfree : ∀ (γ : Γ) (y : H3), γ • y = y → γ = 1)
    {p : C(H3, M)} (hc : IsCoveringMap p) (hs : Function.Surjective p)
    (hp : ∀ y y', p y = p y' ↔ ∃ γ : Γ, γ • y = y') {k : H3 → S} (hk : ∀ (γ : Γ) y, k (γ • y) = γ • k y)
    (hkB : ∀ c y, horo (cuspVec pt κ c) y < 0 → k y = c) :
    ∃ H : ℕ → Cusps Γ S H3, (∀ r, (H r).κ = k) ∧
      (∀ r, (H r).B = fun c => {y | horo (cuspVec pt κ c) y < -(r : ℝ)}) ∧
      (∀ r, (H r).Quot (straightH3 fun γ => ⟨φ γ, h.act γ⟩) p (cuspCore p pt κ r) (H r).B) ∧
      ∀ r, Nonempty (Paths Γ (H r).B) := by
  have hcau : ∀ c, Causal (cuspVec pt κ c) := fun c => (causal_liftB _).smul (h.pos c).le
  have hne : ∀ c, cuspVec pt κ c ≠ 0 := fun c => smul_ne_zero (h.pos c).ne' (liftB_ne_zero _)
  have hinv : ∀ (γ : Γ) y, p (γ • y) = p y := fun γ y => ((hp y _).2 ⟨γ, rfl⟩).symm
  have hle : ∀ (r : ℕ), -(r : ℝ) ≤ 0 := fun r => neg_nonpos.2 (Nat.cast_nonneg r)
  obtain ⟨hH, -, hf⟩ := h.toHoro
  choose q hq using fun (r : ℕ) c => hH.ray c basePt (-(r : ℝ) - 1 - horo (cuspVec pt κ c) basePt)
  let H : ℕ → Cusps Γ S H3 := fun r =>
    { B := fun c => {y | horo (cuspVec pt κ c) y < -(r : ℝ)}
      κ := k
      q := q r
      smul_B := fun γ c y hy => by
        show horo (cuspVec pt κ (γ • c)) (γ • y) < _
        rw [hH.inv γ c y]; exact hy
      κ_smul := hk
      κ_B := fun c y hy => hkB c y (lt_of_lt_of_le hy (hle r))
      q_mem := fun c => by
        show horo (cuspVec pt κ c) (q r c) < _
        rw [(hq r c).2]; linarith
      free := hf hfree }
  have hmem : ∀ (r : ℝ) y, p y ∈ cuspCore p pt κ r ↔ ∀ c, -r ≤ horo (cuspVec pt κ c) y := fun r y => by
    refine ⟨?_, fun h => ⟨y, h, rfl⟩⟩
    rintro ⟨y', hy', e⟩ c
    obtain ⟨γ, rfl⟩ := (hp y' y).1 e
    have := hH.inv γ (γ⁻¹ • c) y'
    rw [smul_inv_smul] at this
    rw [this]; exact hy' _
  refine ⟨H, fun _ => rfl, fun _ => rfl, fun r => ?_, fun r =>
    ⟨geodPaths (fun γ => ⟨φ γ, h.act γ⟩) hcau hne _⟩⟩
  haveI : IsIsometricSMul Γ H3 := ⟨fun γ => Isometry.of_dist_eq fun y y' => by
    rw [← h.act, ← h.act, dist_smulH]⟩
  exact
    { cov := hc, surj := hs, inv := hinv
      deck := fun y y' he => by
        obtain ⟨γ, hγ⟩ := (hp y y').1 he
        exact ⟨γ, (IsometryEquiv.constSMul γ).toHomeomorph, fun _ => rfl, hγ⟩
      isOpen := fun c => by
        have : LipschitzWith 1 (horo (cuspVec pt κ c)) := LipschitzWith.of_le_add fun y y' => hH.lip c y y'
        exact isOpen_lt this.continuous continuous_const
      κ_U := (H r).κ_B
      cover := fun y hy => by
        rw [hmem] at hy; push_neg at hy; exact hy
      off := fun c y hy hy' => absurd ((hmem _ _).1 hy' c) (not_le.2 hy)
      conv := fun c n v hv t => horo_straight_lt (hcau c) (hne c) hv t }

end QOU.HyperbolicVolume
