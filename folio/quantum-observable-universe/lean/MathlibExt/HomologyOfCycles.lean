import Mathlib.Algebra.Category.ModuleCat.Abelian
import Mathlib.Algebra.Homology.ShortComplex.HomologicalComplex
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat

/-!
# The homology class of a cycle in a complex of modules

For a chain complex `C` of modules, `ChainComplex.homologyClass C m` is the linear map from the kernel
of `d : C (m + 1) → C m` to the homology of `C` in degree `m + 1`. It is surjective, its kernel is
the set of boundaries, and it is natural.
-/

set_option autoImplicit false

open CategoryTheory

universe u

namespace ChainComplex

variable {k : Type u} [Ring k] (C D : ChainComplex (ModuleCat.{u} k) ℕ) (m : ℕ)

/-- The inclusion of the cycles, with values in Mathlib's object of cycles. -/
noncomputable def cyclesOfKer : ModuleCat.of k (LinearMap.ker (C.d (m + 1) m).hom) ⟶ C.cycles (m + 1) :=
  C.liftCycles (ModuleCat.ofHom (LinearMap.ker (C.d (m + 1) m).hom).subtype) m (next_nat_succ m)
    (ModuleCat.hom_ext (LinearMap.ext fun z => z.2))

theorem iCycles_cyclesOfKer (z : LinearMap.ker (C.d (m + 1) m).hom) :
    C.iCycles (m + 1) (cyclesOfKer C m z) = z.1 :=
  congrArg (fun f => f.hom z) (C.liftCycles_i (ModuleCat.ofHom
    (LinearMap.ker (C.d (m + 1) m).hom).subtype) m (next_nat_succ m) _)

theorem iCycles_injective : Function.Injective (C.iCycles (m + 1)) :=
  (ModuleCat.mono_iff_injective _).mp inferInstance

/-- The homology class of a cycle. -/
noncomputable def homologyClass : LinearMap.ker (C.d (m + 1) m).hom →ₗ[k] C.homology (m + 1) :=
  (cyclesOfKer C m ≫ C.homologyπ (m + 1)).hom

theorem homologyClass_surjective : Function.Surjective (homologyClass C m) := fun c => by
  obtain ⟨y, rfl⟩ := (ModuleCat.epi_iff_surjective (C.homologyπ (m + 1))).mp inferInstance c
  have hy : C.iCycles (m + 1) y ∈ LinearMap.ker (C.d (m + 1) m).hom :=
    LinearMap.mem_ker.mpr
      (congrArg (fun f : C.cycles (m + 1) ⟶ C.X m => f.hom y) (C.iCycles_d (m + 1) m))
  exact ⟨⟨_, hy⟩, congrArg (C.homologyπ (m + 1)) (iCycles_injective C m
    (iCycles_cyclesOfKer C m ⟨_, hy⟩))⟩

theorem homologyClass_eq_zero_iff {z : LinearMap.ker (C.d (m + 1) m).hom} :
    homologyClass C m z = 0 ↔ z.1 ∈ LinearMap.range (C.d (m + 2) (m + 1)).hom := by
  have hi (b : C.X (m + 2)) : C.iCycles (m + 1) (C.toCycles (m + 2) (m + 1) b) =
      C.d (m + 2) (m + 1) b := congrArg (fun f => f.hom b) (C.toCycles_i (m + 2) (m + 1))
  constructor
  · intro h
    have hS := ShortComplex.exact_of_g_is_cokernel
      (ShortComplex.mk _ _ (C.toCycles_comp_homologyπ (m + 2) (m + 1)))
      (C.homologyIsCokernel (m + 2) (m + 1) (prev ℕ (m + 1)))
    obtain ⟨b, hb⟩ := (ShortComplex.moduleCat_exact_iff _).mp hS (cyclesOfKer C m z) h
    exact ⟨b, (hi b).symm.trans ((congrArg _ hb).trans (iCycles_cyclesOfKer C m z))⟩
  · rintro ⟨b, hb⟩
    have h : cyclesOfKer C m z = C.toCycles (m + 2) (m + 1) b := iCycles_injective C m
      ((iCycles_cyclesOfKer C m z).trans (hb.symm.trans (hi b).symm))
    change C.homologyπ (m + 1) (cyclesOfKer C m z) = 0
    rw [h]
    exact congrArg (fun f => f.hom b) (C.toCycles_comp_homologyπ (m + 2) (m + 1))

theorem homologyClass_eq_iff {z w : LinearMap.ker (C.d (m + 1) m).hom} :
    homologyClass C m z = homologyClass C m w ↔
      (LinearMap.range (C.d (m + 2) (m + 1)).hom).mkQ z.1 =
        (LinearMap.range (C.d (m + 2) (m + 1)).hom).mkQ w.1 := by
  rw [← sub_eq_zero, ← map_sub, homologyClass_eq_zero_iff]
  exact (Submodule.Quotient.eq _).symm

variable {C D}

theorem homologyMap_homologyClass (f : C ⟶ D) (z : LinearMap.ker (C.d (m + 1) m).hom)
    (w : LinearMap.ker (D.d (m + 1) m).hom) (h : f.f (m + 1) z.1 = w.1) :
    HomologicalComplex.homologyMap f (m + 1) (homologyClass C m z) = homologyClass D m w := by
  have h₁ : HomologicalComplex.cyclesMap f (m + 1) (cyclesOfKer C m z) = cyclesOfKer D m w := by
    refine iCycles_injective D m (Eq.trans ?_ (iCycles_cyclesOfKer D m w).symm)
    refine (congrArg (fun g => g.hom (cyclesOfKer C m z))
      (HomologicalComplex.cyclesMap_i f (m + 1))).trans ?_
    exact (congrArg (f.f (m + 1)) (iCycles_cyclesOfKer C m z)).trans h
  refine (congrArg (fun g => g.hom (cyclesOfKer C m z))
    (HomologicalComplex.homologyπ_naturality f (m + 1))).trans ?_
  exact congrArg (D.homologyπ (m + 1)) h₁

end ChainComplex
