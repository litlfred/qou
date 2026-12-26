/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneTwo.CocycleExtOfPos

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.2 (c), the extension: `extends_of_S`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `extends_of_S`
-/

open Filter Topology MatrixGroups Module.End

open QOU.QCalculus.GaroufalidisWheelerSlash (jfac nfac actT jfac_mul actT_mul entries_det)

namespace MeroRing

local notation "S" => (ModularGroup.S : SL(2, ℤ))

local notation "T" => (ModularGroup.T : SL(2, ℤ))

variable {r : ℕ}

section

variable {Ω : SL(2, ℤ) → (MatMero r offReal)ˣ}

/-- **Garoufalidis–Wheeler, Theorem 1.2 (c).** If `Ω` is a cocycle with `Ω_T = 1` and `Ω_S` extends to a meromorphic function on
`ℂ × C_S`, then every `Ω_γ` extends to a meromorphic function on `ℂ × C_γ`. The extension is unique, and it is invertible. -/
theorem extends_of_S (hΩ : IsMeroCocycle Ω) (hT : Ω T = 1) (hS : ExtTo (cutDom S) (offReal_subset_cut S) (Ω S).1) (γ : SL(2, ℤ)) :
    ∃! F : MatMero r (cutDom γ), mapEnd (meroRes (offReal_subset_cut γ)) F = (Ω γ).1 := by
  have hS' : CocycleExt Ω S := hS.mono _ fun p hp => by
    have e : cutDom S = {p | ¬ (p.2.im = 0 ∧ p.2.re ≤ -((0 : ℤ) : ℝ) / ((1 : ℤ) : ℝ))} := by unfold cutDom; exact if_pos (by decide)
    rw [e]
    rintro ⟨h1, h2⟩
    have h3 := hp.resolve_left (not_not.2 h1)
    rw [show S 1 0 = 1 from rfl, show S 1 1 = 0 from rfl] at h3
    norm_num at h2 h3; linarith
  have key : ExtTo (cutDom γ) (offReal_subset_cut γ) (Ω γ).1 := by
    rcases lt_trichotomy (γ 1 0) 0 with hc | hc | hc
    · have hi : (γ⁻¹) 1 0 = -γ 1 0 := by
        have e0 := SL2ZPresentation.mul_entries γ⁻¹ γ 1 0
        have e1 := SL2ZPresentation.mul_entries γ⁻¹ γ 1 1
        rw [inv_mul_cancel, show (1 : SL(2, ℤ)) 1 0 = 0 from rfl] at e0
        rw [inv_mul_cancel, show (1 : SL(2, ℤ)) 1 1 = 1 from rfl] at e1
        linear_combination γ 1 0 * e1 - γ 1 1 * e0 - (γ⁻¹) 1 0 * entries_det γ
      have h1 := cocycleExt_of_pos hΩ hT hS' (γ := γ⁻¹) (by rw [hi]; omega)
      let u : (MatMero r offReal)ˣ := Units.map (mapEnd (slashAct γ) : MatMero r offReal →+* MatMero r offReal).toMonoidHom (Ω γ⁻¹)
      have hu : u⁻¹ = Ω γ := by
        refine inv_eq_of_mul_eq_one_right (Units.ext ?_)
        have := hΩ γ⁻¹ γ
        rw [inv_mul_cancel, hΩ.map_one] at this
        exact this.symm
      rw [← hu]
      refine (ExtTo.act (offReal_subset γ) γ (fun p hp => ⟨jfac_ne hp, ?_⟩) h1 : ExtTo _ _ u.1).inv.mono _ (cutDom_subset γ)
      by_cases hr : p.2.im = 0
      · right
        have hj := jfac_ne hp
        have hp2 := hp.resolve_left (not_not.2 hr)
        have e := jfac_inv_moebius γ hj
        have him : (actT γ p.2).im = 0 := by
          have := im_actT γ p.2
          rw [hr] at this; exact (mul_eq_zero.1 this).resolve_right (by simpa using hj)
        rw [jfac_real _ hr, jfac_real _ him, ← Complex.ofReal_mul] at e
        exact (pos_iff_pos_of_mul_pos ((Complex.ofReal_eq_one.1 e).symm ▸ one_pos : (0 : ℝ) < ((γ⁻¹) 1 0 * (actT γ p.2).re + (γ⁻¹) 1 1) * (γ 1 0 * p.2.re + γ 1 1))).2 hp2
      · exact Or.inl ((goodMapOn_moebius γ p hr).1)
    · have hsub : cutDom γ ⊆ offReal := fun p hp => by
        unfold cutDom at hp
        rwa [if_neg (by rw [hc]; exact lt_irrefl _), if_neg (by rw [hc]; exact lt_irrefl _)] at hp
      refine ExtTo.mono (W := offReal) (h := subset_rfl) _ hsub ⟨(Ω γ).1, ?_⟩
      exact (mapEnd_congr (ψ := RingHom.id _) comap_id _).trans (mapEnd_id _)
    · exact (cocycleExt_of_pos hΩ hT hS' hc).mono _ (cutDom_subset γ)
  obtain ⟨F, hF⟩ := key
  refine ⟨F, hF, fun G hG => ext_entry fun i j => meroRes_injective (offReal_subset_cut γ) (subset_closure _) ?_⟩
  rw [← entry_mapEnd, ← entry_mapEnd, hF, hG]

end

end MeroRing
