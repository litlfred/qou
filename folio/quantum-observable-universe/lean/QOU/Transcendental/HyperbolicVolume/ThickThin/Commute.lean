import QOU.Transcendental.HyperbolicVolume.ThickThin.Commutator
import QOU.Transcendental.HyperbolicVolume.ThickThin.Frame
import QOU.Transcendental.HyperbolicVolume.ThickThin.DistOfDev
import QOU.Transcendental.HyperbolicVolume.ThickThin.Kleinian

/-!
# The lemma of Margulis in `SL₂(ℂ)`

Let `Γ` be discrete and act freely on `H³`. Two elements of `Γ` that are both near the identity at the same point
`y` commute.

**Why.** Finitely many elements of `Γ` are near the identity at `y`. Let `g ≠ 1` be the nearest. The commutator of
`g` with any other one is nearer than `g` (`devE_commutator_lt`), so it is `1`. So all of them commute with `g`, and
commuting is transitive.

Archimedean step: T3 Kleinian.commute_of_dev_le
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics

/-- **Elements near the identity at the same point commute.** -/
theorem Kleinian.commute_of_dev_le {Γ : Type*} [Group Γ] {φ : Γ →* SL2} (h : Kleinian φ) {y : H3}
    {γ γ' : Γ} (hγ : dev (φ γ) y ≤ 1 / 100) (hγ' : dev (φ γ') y ≤ 1 / 100) :
    φ γ * φ γ' = φ γ' * φ γ := by
  rcases eq_or_ne γ 1 with rfl | hne
  · rw [map_one, one_mul, mul_one]
  obtain ⟨k, -, hk⟩ := exists_frame y
  have hinj : ∀ γ, φ γ = 1 → γ = 1 := fun γ e => h.free γ basePt (by rw [e, smulH_one])
  let N : Set Γ := {γ | γ ≠ 1 ∧ dev (φ γ) y ≤ 1 / 100}
  have hN : N.Finite := (h.finite_dist_le (Bornology.isBounded_singleton (x := y)) 4).subset fun γ hγ =>
    ⟨y, rfl, dist_le_of_dev_le (hγ.2.trans (by norm_num))⟩
  obtain ⟨g, hg, hmin⟩ := N.exists_min_image (fun γ => dev (φ γ) y) hN ⟨γ, hne, hγ⟩
  have hc : ∀ δ, dev (φ δ) y ≤ 1 / 100 → φ g * φ δ = φ δ * φ g := fun δ hδ => by
    have h1 : k⁻¹ * φ g * k ≠ 1 := fun e => hg.1 (hinj g (by
      have : φ g = k * (k⁻¹ * φ g * k) * k⁻¹ := by group
      rw [this, e]; group))
    have h2 := devE_commutator_lt h1 ((hk _).symm.trans_le hg.2) ((hk _).symm.trans_le hδ)
    have h3 : k⁻¹ * φ g * k * (k⁻¹ * φ δ * k) * (k⁻¹ * φ g * k)⁻¹ * (k⁻¹ * φ δ * k)⁻¹ =
        k⁻¹ * φ (g * δ * g⁻¹ * δ⁻¹) * k := by
      simp only [map_mul, map_inv]; group
    rw [h3, ← hk, ← hk] at h2
    have h4 : g * δ * g⁻¹ * δ⁻¹ = 1 := by
      by_contra hn
      exact absurd (hmin _ ⟨hn, h2.le.trans hg.2⟩) (not_le.2 h2)
    rw [← map_mul, ← map_mul, mul_inv_eq_one.1 h4 |> mul_inv_eq_iff_eq_mul.1]
  refine mul_comm_of_mul_comm (g := φ g) (fun e => hg.1 (hinj g e)) (fun hn => hg.1 ?_) (hc γ hγ) (hc γ' hγ')
  -- the element `-1` acts trivially
  refine h.free g basePt (smulH_eq_of (r := 1) ?_)
  have e : ent (φ g) = ofE (-1) 0 0 (-1) := Mat2.ext hn.1 hn.2.1 hn.2.2.1 hn.2.2.2
  rw [e, one_smul]
  simp [hermAct, A00, A01, A11, liftH, basePt]

end QOU.HyperbolicVolume
