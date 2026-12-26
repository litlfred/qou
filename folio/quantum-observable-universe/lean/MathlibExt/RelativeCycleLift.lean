import MathlibExt.RelativeMayerVietoris

/-!
# A relative class lives on a smaller complement

Let `P ≤ T` be subcomplexes of the chains of an affine simplicial set. A class of `H_i(T/P)` is
represented by a chain `y` of `T` with `∂y ∈ P`. If `P₀ ≤ P` still contains the one chain `∂y`, then
`y` also represents a class of `H_i(T/P₀)`, which maps to the given one (`exists_lift`). For a space,
the finitely many simplices of `∂y` avoid a neighbourhood of the set they are required to avoid, and
this is how a class relative to the complement of a compact set extends to a neighbourhood.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.RelativeCycleLift

open CategoryTheory MathlibExt.SingularSubdivision MathlibExt.MayerVietorisChains
  MathlibExt.RelativeChains MathlibExt.TripleChains MathlibExt.RelativeMayerVietoris

universe u

variable {k : Type u} [CommRing k]

/-- An element killed by the differential comes from a cycle. -/
theorem exists_cycle (K : ChainComplex (ModuleCat.{u} k) ℕ) {i j : ℕ}
    (hij : (ComplexShape.down ℕ).next i = j) (y : K.X i) (hy : K.d i j y = 0) :
    ∃ z : K.cycles i, K.iCycles i z = y := by
  let f : ModuleCat.of k k ⟶ K.X i := ModuleCat.ofHom (LinearMap.toSpanSingleton k _ y)
  have hf : f ≫ K.d i j = 0 := ModuleCat.hom_ext (LinearMap.ext_ring (by
    change K.d i j ((1 : k) • y) = 0
    rw [one_smul, hy]))
  refine ⟨K.liftCycles f j hij hf (1 : k), ?_⟩
  rw [← ConcreteCategory.comp_apply, K.liftCycles_i]
  exact one_smul k y

variable {Y : AffineSimplicial.{u}} {P T : SubCpx k Y}

theorem relCpx_d_mk (P T : SubCpx k Y) (j : ℕ) (y : T.N (j + 1)) :
    (relCpx P T).d (j + 1) j (Submodule.Quotient.mk (p := relN P T (j + 1)) y) =
      Submodule.Quotient.mk (p := relN P T j) (restr T j y) :=
  ConcreteCategory.congr_hom (ChainComplex.of_d (fun n => ModuleCat.of k (T.N n ⧸ relN P T n))
    (fun n => ModuleCat.ofHom (relD P T n)) _ j) (Submodule.Quotient.mk (p := relN P T (j + 1)) y)

/-- If `y` represents a relative cycle over `P₀ ≤ P`, the class it gives over `P` lifts. -/
theorem lift_of_mk {P₀ : SubCpx k Y} (h₀ : Le P₀ P) {i j : ℕ}
    (hij : (ComplexShape.down ℕ).next i = j) (z : (relCpx P T).cycles i) (y : T.N i)
    (hy : (relCpx P T).iCycles i z = Submodule.Quotient.mk (p := relN P T i) y)
    (hd : (relCpx P₀ T).d i j (Submodule.Quotient.mk (p := relN P₀ T i) y) = 0) :
    ∃ β, relH h₀ (le_refl' T) i β = (relCpx P T).homologyπ i z := by
  obtain ⟨z₀, hz₀⟩ := exists_cycle (relCpx P₀ T) hij _ hd
  refine ⟨(relCpx P₀ T).homologyπ i z₀, ?_⟩
  rw [relH, ← ConcreteCategory.comp_apply, HomologicalComplex.homologyπ_naturality,
    ConcreteCategory.comp_apply]
  congr 1
  refine (ModuleCat.mono_iff_injective ((relCpx P T).iCycles i)).1 inferInstance ?_
  rw [← ConcreteCategory.comp_apply, HomologicalComplex.cyclesMap_i, ConcreteCategory.comp_apply,
    hz₀, hy, relMap, ChainComplex.ofHom_f]
  rfl

/-- **A relative class lifts to any smaller subcomplex containing its boundary.** For a class `α` of
`H_i(T/P)` there is a chain `b` of `P` such that `α` comes from `H_i(T/P₀)` for every `P₀ ≤ P`
containing `b`. -/
theorem exists_lift {i : ℕ} (α : (relCpx P T).homology i) :
    ∃ (m : ℕ) (b : SC Y k m), b ∈ P.N m ∧ ∀ (P₀ : SubCpx k Y) (h₀ : Le P₀ P), b ∈ P₀.N m →
      ∃ β, relH h₀ (le_refl' T) i β = α := by
  obtain ⟨z, rfl⟩ := (ModuleCat.epi_iff_surjective ((relCpx P T).homologyπ i)).1 inferInstance α
  obtain ⟨y, hy⟩ := Submodule.Quotient.mk_surjective (relN P T i) ((relCpx P T).iCycles i z)
  rcases i with _ | j
  · exact ⟨0, 0, Submodule.zero_mem _, fun P₀ h₀ _ => lift_of_mk h₀ rfl z y hy.symm (by
      rw [(relCpx P₀ T).shape _ _ (by simp)]; rfl)⟩
  · have hz : (relCpx P T).d (j + 1) j (Submodule.Quotient.mk (p := relN P T (j + 1)) y) = 0 := by
      rw [show Submodule.Quotient.mk (p := relN P T (j + 1)) y = _ from hy,
        ← ConcreteCategory.comp_apply, HomologicalComplex.iCycles_d]
      rfl
    rw [relCpx_d_mk] at hz
    refine ⟨j, sbd j y.1, (Submodule.Quotient.mk_eq_zero (relN P T j)).1 hz, fun P₀ h₀ hb =>
      lift_of_mk h₀ (ChainComplex.next_nat_succ j) z y hy.symm ?_⟩
    rw [relCpx_d_mk]
    exact (Submodule.Quotient.mk_eq_zero (relN P₀ T j)).2 hb

end MathlibExt.RelativeCycleLift

end
