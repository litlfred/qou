import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.QuotientVolumeEqSumD

/-!
# `HyperbolicManifoldVolume`, step 10 of 11: `isFundamentalDomain_slab`

Split from `QOU.Transcendental.MassTheory.HyperbolicManifoldVolume` so that each module carries one archimedean
step (strangler ratchet `transcendental-per-theorem`, `qou-lean-rules` §7e). The algebra (the
action of `SL(2, ℂ)`, the parabolic group) is in `QOU.Core.QuaternionPoincareExtension`;
the file's overview is in `HyperbolicManifoldVolume.lean`.

Archimedean step: T3 isFundamentalDomain_slab
-/

namespace QOU.Archimedean.HyperbolicManifoldVolume

open MeasureTheory Set
open scoped Pointwise
open QOU.Core.MobiusDivisionRing
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicMobius
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

attribute [local instance] mobiusAction

/-- **The unit slab `0 ≤ x < 1` is a fundamental domain for the parabolic group.** -/
theorem isFundamentalDomain_slab :
    IsFundamentalDomain parabolicGroup QOU.Archimedean.HyperbolicQuotient.slab hypVolume where
  nullMeasurableSet := QOU.Archimedean.HyperbolicQuotient.measurableSet_slab.nullMeasurableSet
  ae_covers := by
    have hae : ∀ᵐ x ∂hypVolume, x ∈ upperHalfSpace :=
      measure_eq_zero_iff_ae_notMem.mp hypVolume_compl_eq_zero |>.mono fun x hx => by
        simpa using hx
    filter_upwards [hae] with x hx
    refine ⟨⟨parabolicZ (Multiplicative.ofAdd (-⌊x 0⌋)), ⟨_, rfl⟩⟩, ?_⟩
    show (parabolicZ (Multiplicative.ofAdd (-⌊x 0⌋)) • x) 0 ∈ Set.Ico (0 : ℝ) 1
    rw [parabolicZ_smul_zero _ hx]
    simp only [toAdd_ofAdd, Int.cast_neg, Set.mem_Ico]
    constructor
    · linarith [Int.floor_le (x 0)]
    · linarith [Int.lt_floor_add_one (x 0)]
  aedisjoint := by
    rintro ⟨g, m, rfl⟩ ⟨h, n, rfl⟩ hgh
    refine measure_mono_null ?_ hypVolume_compl_eq_zero
    rintro q ⟨⟨p₁, hp₁, hq₁⟩, ⟨p₂, hp₂, hq₂⟩⟩ hq
    apply hgh
    have hq₁' : (parabolicZ m) • p₁ = q := hq₁
    have hq₂' : (parabolicZ n) • p₂ = q := hq₂
    have h₁ : p₁ ∈ upperHalfSpace := (mobiusSMul_mem_iff _ _).mp (hq₁' ▸ hq)
    have h₂ : p₂ ∈ upperHalfSpace := (mobiusSMul_mem_iff _ _).mp (hq₂' ▸ hq)
    have e₁ := parabolicZ_smul_zero m h₁
    have e₂ := parabolicZ_smul_zero n h₂
    rw [hq₁'] at e₁; rw [hq₂'] at e₂
    have s₁ : p₁ 0 ∈ Set.Ico (0 : ℝ) 1 := hp₁
    have s₂ : p₂ 0 ∈ Set.Ico (0 : ℝ) 1 := hp₂
    have hmn : (Multiplicative.toAdd m : ℤ) = Multiplicative.toAdd n := by
      have hlt : ((Multiplicative.toAdd m : ℤ) : ℝ) < (Multiplicative.toAdd n : ℤ) + 1 := by
        linarith [s₁.1, s₂.2]
      have hgt : ((Multiplicative.toAdd n : ℤ) : ℝ) < (Multiplicative.toAdd m : ℤ) + 1 := by
        linarith [s₁.2, s₂.1]
      have a : (Multiplicative.toAdd m : ℤ) < Multiplicative.toAdd n + 1 := by exact_mod_cast hlt
      have b : (Multiplicative.toAdd n : ℤ) < Multiplicative.toAdd m + 1 := by exact_mod_cast hgt
      omega
    have : m = n := hmn
    subst this; rfl

end QOU.Archimedean.HyperbolicManifoldVolume
