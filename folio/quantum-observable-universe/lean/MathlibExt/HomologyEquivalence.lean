import MathlibExt.HurewiczPrimitive

/-!
# Maps that are isomorphisms on homology

A map of simplicial sets that is an isomorphism on homology gives an isomorphism of coalgebras
(`SSet.HTcoalgEquiv`), and it respects the primitive classes (`SSet.mem_primH_map`).
-/

open CategoryTheory Opposite Simplicial TensorProduct

universe u

namespace SSet

variable {k : Type u} [CommRing k] {X Y : SSet.{u}}

theorem HTmap_bijective (g : X ⟶ Y) (h : ∀ n, Function.Bijective (Hmap k g n)) :
    Function.Bijective (HTmap k g) := by
  constructor
  · refine (injective_iff_map_eq_zero _).2 fun x hx => HT_ext fun n => (h n).1 ?_
    rw [← π_HTmap, hx, map_zero, map_zero, map_zero]
  · intro y
    induction y using HT_induction with
    | h0 => exact ⟨0, map_zero _⟩
    | ha a b ha hb =>
      obtain ⟨a, rfl⟩ := ha
      obtain ⟨b, rfl⟩ := hb
      exact ⟨a + b, map_add _ _ _⟩
    | hι n y =>
      obtain ⟨x, rfl⟩ := (h n).2 y
      exact ⟨ι k X n x, HTmap_ι g n x⟩

variable [IsSemisimpleRing k] (g : X ⟶ Y) (h : ∀ n, Function.Bijective (Hmap k g n))

/-- A map that is an isomorphism on homology gives an isomorphism of coalgebras. -/
noncomputable def HTcoalgEquiv : HT k X ≃ₗc[k] HT k Y :=
  { HTcoalgHom k g, LinearEquiv.ofBijective (HTmap k g) (HTmap_bijective g h) with }

theorem HTcoalgEquiv_symm_ι (n : ℕ) (x : H k X n) :
    (HTcoalgEquiv g h).symm (ι k Y n (Hmap k g n x)) = ι k X n x := by
  exact (LinearEquiv.symm_apply_eq (LinearEquiv.ofBijective (HTmap k g) (HTmap_bijective g h))).2
    (HTmap_ι g n x).symm

include h in
/-- A map that is an isomorphism on homology and that respects the classes of the vertices respects
the primitive classes. -/
theorem mem_primH_map {x : X _⦋0⦌} {y : Y _⦋0⦌} (hxy : Hmap k g 0 (point k x) = point k y) (n : ℕ)
    (z : H k X n) : Hmap k g n z ∈ primH k y n ↔ z ∈ primH k x n := by
  let G := HTmap k g
  have hG : Function.Injective (TensorProduct.map G G) := by
    let e := LinearEquiv.ofBijective G (HTmap_bijective g h)
    exact (TensorProduct.congr e e).injective
  have hc : ∀ w, Coalgebra.comul (R := k) (G w) = TensorProduct.map G G (Coalgebra.comul w) := fun w =>
    (LinearMap.congr_fun (HTcoalgHom k g).map_comp_comul w).symm
  rw [← isPrimitive_ι_iff, ← isPrimitive_ι_iff, ← HTmap_ι, ← hxy, ← HTmap_ι, Coalgebra.IsPrimitive,
    Coalgebra.IsPrimitive, hc, ← hG.eq_iff, map_add]
  rfl

end SSet
