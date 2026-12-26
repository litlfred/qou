import QOU.MathlibExt.BringGenus.AutomorphismGroup

/-!
# `Aut(F/k) ≅ S₅` for Bring's curve, with no root of unity in `k`

`IsBring.autEquivPerm'`: for `IsBring k z` with `30 ≠ 0` in `k`, there is a group isomorphism
`S₅ ≃* Aut(F/k)` sending `π` to the automorphism with `zᵢ / zⱼ ↦ z_{π i} / z_{π j}`.

Each `σ ∈ Aut(F/k)` permutes the coordinates: over `K = k(ζ₅)`, in the compositum `L = K · F`,
both `z` and `σ ∘ z` are Bring coordinates (`IsBring.baseChange`), so some `ψ ∈ Aut(L/K)` takes
`zᵢ / zⱼ` to `σ(zᵢ) / σ(zⱼ)` (`IsBring.exists_equiv`). Over `K`, `ψ` permutes the coordinates
(`IsBring.automorphism`), and `F → L` is injective. The rest is
`IsBring.exists_mulEquiv` (`PermutationAutomorphisms`).
-/

set_option autoImplicit false

namespace RiemannRoch

namespace Hyperelliptic

/-- Bring coordinates move along a field isomorphism. -/
theorem IsBring.map {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F]
    {z : Fin 5 → F} (h : IsBring k z) {F₂ : Type*} [Field F₂] [Algebra k F₂]
    (σ : F ≃ₐ[k] F₂) : IsBring k fun i => σ (z i) where
  eqs := h.eqs.map σ.toRingEquiv.toRingHom
  gen := by
    have e := IntermediateField.adjoin_map k
      (Set.range fun p : Fin 5 × Fin 5 => z p.1 / z p.2) σ.toAlgHom
    rw [h.gen] at e
    have hr : (σ.toAlgHom : F → F₂) '' Set.range (fun p : Fin 5 × Fin 5 => z p.1 / z p.2) =
        Set.range fun p : Fin 5 × Fin 5 => σ (z p.1) / σ (z p.2) := by
      rw [← Set.range_comp]
      congr 1
      ext p
      simp [map_div₀]
    rw [← hr, ← e, eq_top_iff]
    intro y _
    exact ⟨σ.symm y, IntermediateField.mem_top, by simp⟩
  trans := by
    obtain ⟨i, j, hij⟩ := h.trans
    refine ⟨i, j, fun hc => hij ?_⟩
    rw [← map_div₀] at hc
    exact (isAlgebraic_algHom_iff σ.toAlgHom σ.injective).1 hc

/-- **Every automorphism of a Bring field permutes the coordinates** (`30 ≠ 0`, no root of
unity in `k`). -/
theorem IsBring.automorphism' {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F]
    {z : Fin 5 → F} (h : IsBring k z) (h30 : (30 : k) ≠ 0) (σ : F ≃ₐ[k] F) :
    ∃ π : Equiv.Perm (Fin 5), ∀ i j, σ (z i / z j) = z (π i) / z (π j) := by
  have h2 : (2 : k) ≠ 0 := fun h => h30 (by linear_combination 15 * h)
  have h5 : (5 : k) ≠ 0 := fun h => h30 (by linear_combination 6 * h)
  obtain ⟨K, _, _, _, _, ζ, hζ⟩ := exists_galois_zeta k h5
  haveI : Algebra.IsAlgebraic k K := Algebra.IsAlgebraic.of_finite k K
  obtain ⟨L, _, _, _, _, _, _, hL⟩ := exists_compositum k F K
  have hB : IsBring K fun i => algebraMap F L (z i) := h.baseChange hL
  have hB' : IsBring K fun i => algebraMap F L (σ (z i)) := (IsBring.map h σ).baseChange hL
  obtain ⟨ψ, hψ⟩ := hB.exists_equiv hB' hζ (ofNat_ne_zero_of h2) (ofNat_ne_zero_of h5)
  obtain ⟨π, hπ⟩ := RiemannRoch.IsBring.automorphism hB hζ (ofNat_ne_zero_of h30) ψ
  refine ⟨π, fun i j => (algebraMap F L).injective ?_⟩
  rw [map_div₀, map_div₀, map_div₀, ← hψ i j, hπ i j]

/-- **The automorphism group of Bring's curve is `S₅`**, over any field with `30 ≠ 0`. -/
theorem IsBring.autEquivPerm' {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F]
    {z : Fin 5 → F} (h : IsBring k z) (h30 : (30 : k) ≠ 0) :
    ∃ φ : Equiv.Perm (Fin 5) ≃* (F ≃ₐ[k] F), ∀ π i j, φ π (z i / z j) = z (π i) / z (π j) := by
  have h2 : (2 : k) ≠ 0 := fun h => h30 (by linear_combination 15 * h)
  have h5 : (5 : k) ≠ 0 := fun h => h30 (by linear_combination 6 * h)
  exact IsBring.exists_mulEquiv h h2 h5 fun σ => IsBring.automorphism' h h30 σ

end Hyperelliptic

end RiemannRoch
