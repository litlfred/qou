import BraidKnotOctonion.BringThetaCharacteristicsSymplectic

/-!
# The orbits of `S₅` on the model of the theta characteristics of Bring's curve

One theorem that states every item of the page on these orbits, from the orbit decompositions of
`BringThetaCharacteristicsSymplectic`.
-/

set_option autoImplicit false

namespace QOU.BringsSurface.ThetaOrbits

open Equiv Equiv.Perm QOU.BringsSurface.ThetaSymplectic

/-- **Every item of the page on the orbits of theta characteristics.** For the action `Φ` of `S₅`
on `H = V₄ × V₄` and `Q (u, v) = u · v`: (1) `Q = 1` on `120` elements, which form four orbits of
sizes `20, 20, 20, 60`, and no `5`-cycle fixes one of them; (2) `Q = 0` on `136` elements, which
form ten orbits of sizes `1, 5, 5, 5, 10, 10, 10, 30, 30, 30`, and each `5`-cycle fixes exactly one
of them, `0`, which all of `S₅` fixes; (3) the two counts of genus `g` add up to `2 ^ (2 g)`. -/
theorem theta_orbits_every_item :
    ({x : H8 | q0 x = 1}.ncard = 120 ∧
      (∃ r : Fin 4 → H8,
        (∀ i, {y | ∃ g : Equiv.Perm (Fin 5), Phi g (r i) = y}.ncard = ![20, 20, 20, 60] i) ∧
        (∀ i j, i ≠ j → Disjoint {y | ∃ g : Equiv.Perm (Fin 5), Phi g (r i) = y}
          {y | ∃ g : Equiv.Perm (Fin 5), Phi g (r j) = y}) ∧
        ⋃ i, {y | ∃ g : Equiv.Perm (Fin 5), Phi g (r i) = y} = {x | q0 x = 1}) ∧
      ∀ g : Equiv.Perm (Fin 5), g.IsCycle → g.support.card = 5 →
        ∀ x, q0 x = 1 → Phi g x ≠ x) ∧
    ({x : H8 | q0 x = 0}.ncard = 136 ∧
      (∃ r : Fin 10 → H8,
        (∀ i, {y | ∃ g : Equiv.Perm (Fin 5), Phi g (r i) = y}.ncard =
          ![1, 5, 5, 5, 10, 10, 10, 30, 30, 30] i) ∧
        (∀ i j, i ≠ j → Disjoint {y | ∃ g : Equiv.Perm (Fin 5), Phi g (r i) = y}
          {y | ∃ g : Equiv.Perm (Fin 5), Phi g (r j) = y}) ∧
        ⋃ i, {y | ∃ g : Equiv.Perm (Fin 5), Phi g (r i) = y} = {x | q0 x = 0}) ∧
      (∀ g : Equiv.Perm (Fin 5), g.IsCycle → g.support.card = 5 →
        ∀ x, q0 x = 0 ∧ Phi g x = x ↔ x = 0) ∧
      ∀ g : Equiv.Perm (Fin 5), Phi g 0 = 0) ∧
    (∀ g : ℕ, 1 ≤ g →
      2 ^ (g - 1) * (2 ^ g - 1) + 2 ^ (g - 1) * (2 ^ g + 1) = 2 ^ (2 * g)) ∧
    (2 ^ (4 - 1) * (2 ^ 4 - 1) = 120 ∧ 2 ^ (4 - 1) * (2 ^ 4 + 1) = 136) := by
  have h0 : ∀ g : Equiv.Perm (Fin 5), Phi g 0 = 0 := by
    intro g
    have h1 : Phi fiveCycle (0 : H8) = 0 := (Phi_fiveCycle_fixed_iff 0).2 rfl
    have hz : ∀ x : H8, omega (Phi g 0) x = 0 := by
      intro x
      have h2 := Phi_preserves_omega g 0 (Phi g⁻¹ x)
      rw [Phi_apply_inv] at h2
      rw [h2]
      simp [omega, dot4]
    exact omega_nondeg hz
  have hfix : ∀ g : Equiv.Perm (Fin 5), g.IsCycle → g.support.card = 5 →
      ∀ x, Phi g x = x ↔ x = 0 := by
    intro g hg hc x
    have hf : fiveCycle.IsCycle ∧ fiveCycle.support.card = 5 :=
      ⟨isCycle_finRotate, by rw [fiveCycle, support_finRotate]; rfl⟩
    obtain ⟨k, hk⟩ := isConj_iff.1 (hf.1.isConj hg (hf.2.trans hc.symm))
    rw [← hk, Phi_mul, Phi_mul]
    constructor
    · intro h
      have h1 := congrArg (Phi k⁻¹) h
      rw [Phi_inv_apply, Phi_fiveCycle_fixed_iff] at h1
      have h2 := congrArg (Phi k) h1
      rwa [Phi_apply_inv, h0] at h2
    · rintro rfl
      rw [h0, h0, h0]
  have hcount : ∀ (p : B8 → Bool) (P : H8 → Prop), (∀ x, p (toB8 x) = true ↔ P x) →
      {x | P x}.ncard = (allB8.filter p).length := by
    intro p P hp
    rw [← ncard_image_ofB8 ((noDupsB8_nodup _ noDupsB8_allB8).filter p)]
    congr 1
    ext x
    simp only [Set.mem_setOf_eq, Set.mem_image, List.mem_filter]
    constructor
    · intro hx
      exact ⟨toB8 x, ⟨List.contains_iff_mem.1 (mem_allB8 _), (hp x).2 hx⟩, ofB8_toB8 x⟩
    · rintro ⟨b, ⟨-, hb⟩, rfl⟩
      exact (hp _).1 (by rwa [toB8_ofB8])
  refine ⟨⟨?_, ⟨fun i => ofB8 (oddSeed i), bdh_odd_theta_orbit_decomposition⟩, ?_⟩,
    ⟨?_, ⟨fun i => ofB8 (evenSeed i), bdh_even_theta_orbit_decomposition⟩, ?_, h0⟩, ?_, ?_⟩
  · rw [hcount bArf _ bArf_toB8]
    exact even_and_odd_counts_bdh.2
  · intro g hg hc x hx h
    rw [(hfix g hg hc x).1 h] at hx
    exact absurd hx (by decide)
  · rw [hcount (fun b => !bArf b) (fun x => q0 x = 0) ?_]
    · exact even_and_odd_counts_bdh.1
    · intro x
      change (!bArf (toB8 x)) = true ↔ q0 x = 0
      rw [Bool.not_eq_true', ← Bool.not_eq_true, bArf_toB8]
      rcases q0_eq_zero_or_one x with h | h <;> rw [h] <;> decide
  · intro g hg hc x
    rw [hfix g hg hc]
    exact ⟨fun h => h.2, fun h => ⟨by rw [h]; rfl, h⟩⟩
  · intro g hg
    obtain ⟨m, rfl⟩ : ∃ m, g = m + 1 := ⟨g - 1, by omega⟩
    rw [Nat.add_sub_cancel, ← mul_add]
    have h1 : 1 ≤ 2 ^ (m + 1) := Nat.one_le_two_pow
    have h2 : 2 ^ (m + 1) - 1 + (2 ^ (m + 1) + 1) = 2 * 2 ^ (m + 1) := by omega
    rw [h2, ← mul_assoc, ← pow_succ, ← pow_add]
    congr 1
    omega
  · decide

end QOU.BringsSurface.ThetaOrbits
