/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneTwo.IsMeroCocycleMapOne

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.2 (c), the extension: `CocycleExt.mul`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `CocycleExt.mul`
-/

open Filter Topology MatrixGroups Module.End

open QOU.QCalculus.GaroufalidisWheelerSlash (jfac nfac actT jfac_mul actT_mul entries_det)

namespace MeroRing

local notation "S" => (ModularGroup.S : SL(2, ℤ))

local notation "T" => (ModularGroup.T : SL(2, ℤ))

variable {r : ℕ}

section

variable {Ω : SL(2, ℤ) → (MatMero r offReal)ˣ}

/-- `Ω_γ` extends to `ℂ ∖ {x real : c x + d ≤ 0}`. -/
def CocycleExt (Ω : SL(2, ℤ) → (MatMero r offReal)ˣ) (γ : SL(2, ℤ)) : Prop := ExtTo (halfDom γ) (offReal_subset γ) (Ω γ).1

/-- **The inductive step**: the extensions of `Ω_g` and `Ω_h` give that of `Ω_{gh}`, when `c x + d > 0` for `gh` implies it for `h`. -/
theorem CocycleExt.mul (hΩ : IsMeroCocycle Ω) {g h : SL(2, ℤ)} (hg : CocycleExt Ω g) (hh : CocycleExt Ω h) (hs : halfDom (g * h) ⊆ halfDom h) : CocycleExt Ω (g * h) := by
  unfold CocycleExt; rw [hΩ g h]
  refine (hg.act _ h fun p hp => ⟨jfac_ne (hs hp), ?_⟩).mul (hh.mono _ hs)
  have hj := jfac_ne (hs hp)
  by_cases hi : p.2.im = 0
  · right
    have hp1 := hp.resolve_left (not_not.2 hi)
    have hp2 := (hs hp).resolve_left (not_not.2 hi)
    have e := jfac_mul g h hj
    have him : (actT h p.2).im = 0 := by
      have := im_actT h p.2
      rw [hi] at this; exact (mul_eq_zero.1 this).resolve_right (by simpa using hj)
    rw [jfac_real _ hi, jfac_real _ hi, jfac_real _ him] at e
    rw [← Complex.ofReal_mul] at e
    rw [Complex.ofReal_injective e] at hp1
    exact (pos_iff_pos_of_mul_pos hp1).2 hp2
  · exact Or.inl ((goodMapOn_moebius h p hi).1)

end

end MeroRing
