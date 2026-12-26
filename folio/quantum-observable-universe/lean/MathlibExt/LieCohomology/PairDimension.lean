import Mathlib.Algebra.Homology.Linear
import Mathlib.Algebra.Homology.ShortComplex.Linear
import Mathlib.LinearAlgebra.Dimension.Free
import Mathlib.LinearAlgebra.FreeModule.PID
import MathlibExt.LieCohomology.UnimodularPair

/-!
# Dimensions of relative cohomology

The dimension formulas that follow from a count of invariant forms. Dimensions are ranks of free
modules, over a principal ideal domain where submodules have to be free; a field is a special case.

* `HasCount.finrank_relCohomology`: `dim Hⁿ(L, K; M) = c n · dim M`.
* `IsTraceForm.finrank_relCohomology_ker`: if the count of `(L, K)` is `(1 + X) ψ`, the count of the
  kernel of a trace form is `ψ`, that is `dim Hⁿ(L¹, K; M) = ψ n · dim M`.
* `finrank_of_finrank_base`: the same formulas over a finite extension that acts on the coefficients.
  For coefficients in a complex vector space this gives dimensions over `ℂ`. The action on
  cohomology is constructed in `relCohomologyModule`.
-/

set_option autoImplicit false

namespace LieCohomology

open CategoryTheory

universe u

/-! ## Scalars -/

section Scalars

variable {R S : Type*} {L M : Type*} [CommRing R] [CommRing S] [Algebra R S] [LieRing L]
variable [LieAlgebra R L] [AddCommGroup M] [Module R M] [Module S M] [IsScalarTower R S M]
variable [LieRingModule L M] [LieModule R L M] {G : Type*} (K : LieSubalgebra R L)
variable (T : Symmetries R L M G)

variable {T} in
/-- Multiplication of the coefficients by a scalar, as a morphism. -/
def scalarHom (hL : ∀ (s : S) (x : L) (m : M), ⁅x, s • m⁆ = s • ⁅x, m⁆)
    (hT : ∀ (s : S) (g : G) (m : M), T.onMod g (s • m) = s • T.onMod g m) (s : S) :
    RelHom K T K T where
  φ := LieHom.id
  ψ := Algebra.lsmul R R M s
  compat x m := (hL s x m).symm
  map_mem _ h := h
  symm g := ⟨g, fun _ => rfl, fun m => hT s g m⟩

theorem homologyMap_smul {C D : CochainComplex (ModuleCat R) ℕ} (f : C ⟶ D) (r : R) (n : ℕ) :
    HomologicalComplex.homologyMap (r • f) n = r • HomologicalComplex.homologyMap f n :=
  ShortComplex.homologyMap_smul ((HomologicalComplex.shortComplexFunctor _ _ n).map f) r

/-- The action of `S` on relative cohomology, for coefficients in an `S`-module. -/
noncomputable def scalarAction (hL : ∀ (s : S) (x : L) (m : M), ⁅x, s • m⁆ = s • ⁅x, m⁆)
    (hT : ∀ (s : S) (g : G) (m : M), T.onMod g (s • m) = s • T.onMod g m) (n : ℕ) :
    S →ₐ[R] Module.End R (relCohomology K T n) :=
  AlgHom.ofLinearMap
    { toFun := fun s => (relMap (scalarHom K hL hT s) n).hom
      map_add' := fun s t => by
        have : (scalarHom K hL hT (s + t)).onComplex =
            (scalarHom K hL hT s).onComplex + (scalarHom K hL hT t).onComplex := by
          ext i f; exact Subtype.ext (AlternatingMap.ext fun v => add_smul s t _)
        rw [relMap, this, HomologicalComplex.homologyMap_add]; rfl
      map_smul' := fun r s => by
        have : (scalarHom K hL hT (r • s)).onComplex = r • (scalarHom K hL hT s).onComplex := by
          ext i f; exact Subtype.ext (AlternatingMap.ext fun v => smul_assoc r s _)
        rw [relMap, this]
        exact congrArg ModuleCat.Hom.hom (homologyMap_smul _ r n) }
    (by
      have : (scalarHom K hL hT 1).onComplex = 𝟙 _ := by
        ext i f; exact Subtype.ext (AlternatingMap.ext fun v => one_smul S _)
      change (relMap (scalarHom K hL hT 1) n).hom = _
      rw [relMap, this, HomologicalComplex.homologyMap_id]; rfl)
    fun s t => by
      have : (scalarHom K hL hT (s * t)).onComplex =
          (scalarHom K hL hT t).onComplex ≫ (scalarHom K hL hT s).onComplex := by
        ext i f; exact Subtype.ext (AlternatingMap.ext fun v => mul_smul s t _)
      change (relMap (scalarHom K hL hT (s * t)) n).hom = _
      rw [relMap, this, HomologicalComplex.homologyMap_comp]; rfl

/-- Relative cohomology with coefficients in an `S`-module is an `S`-module. -/
noncomputable abbrev relCohomologyModule
    (hL : ∀ (s : S) (x : L) (m : M), ⁅x, s • m⁆ = s • ⁅x, m⁆)
    (hT : ∀ (s : S) (g : G) (m : M), T.onMod g (s • m) = s • T.onMod g m) (n : ℕ) :
    Module S (relCohomology K T n) :=
  Module.compHom _ (scalarAction K T hL hT n).toRingHom

theorem relCohomologyModule_isScalarTower
    (hL : ∀ (s : S) (x : L) (m : M), ⁅x, s • m⁆ = s • ⁅x, m⁆)
    (hT : ∀ (s : S) (g : G) (m : M), T.onMod g (s • m) = s • T.onMod g m) (n : ℕ) :
    letI := relCohomologyModule K T hL hT n
    IsScalarTower R S (relCohomology K T n) :=
  letI := relCohomologyModule K T hL hT n
  ⟨fun r s x => LinearMap.congr_fun (map_smul (scalarAction K T hL hT n) r s) x⟩

end Scalars

/-! ## Dimensions -/

section Dimension

/-- Dimensions over a finite free extension `F` of `k`, from dimensions over `k`. -/
theorem finrank_of_finrank_base {k : Type*} [CommRing k] [StrongRankCondition k]
    (F : Type*) [CommRing F] [StrongRankCondition F] [Algebra k F] [Module.Free k F]
    (hF : 0 < Module.finrank k F)
    {H M : Type*} [AddCommGroup H] [Module k H] [Module F H] [IsScalarTower k F H]
    [Module.Free F H] [AddCommGroup M] [Module k M] [Module F M] [IsScalarTower k F M]
    [Module.Free F M] {c : ℕ} (h : Module.finrank k H = c * Module.finrank k M) :
    Module.finrank F H = c * Module.finrank F M := by
  rw [← Module.finrank_mul_finrank k F H, ← Module.finrank_mul_finrank k F M,
    Nat.mul_left_comm] at h
  exact Nat.eq_of_mul_eq_mul_left hF h

variable {k : Type*} [CommRing k]
variable {L : Type u} [LieRing L] [LieAlgebra k L] {G : Type*} {K : LieSubalgebra k L}
variable {P : Submodule k L} {M : Type u} [AddCommGroup M] [Module k M] [LieRingModule L M]
variable [LieModule k L M] [LieModule.IsTrivial L M] {T : Symmetries k L M G}
variable {S : Type*} [CommRing S] [Algebra k S] [Module S M] [IsScalarTower k S M] {N : ℕ}

/-- The dimension of relative cohomology, from the count. -/
theorem HasCount.finrank_relCohomology [StrongRankCondition k] [Module.Free k M] {φ : PowerSeries ℕ}
    (hc : HasCount S (pairDer K P) (pairSubst T.onLie P) N φ)
    (h : IsSymmetricPair K P T) (hT : ∀ g m, T.onMod g m = m) {n : ℕ} (hn : n ≤ N) :
    Module.finrank k (LieCohomology.relCohomology K T n) = PowerSeries.coeff n φ * Module.finrank k M := by
  obtain ⟨e⟩ := hc.relCohomology h hT hn
  rw [e.finrank_eq, Module.finrank, rank_fun_eq_lift_mul, Cardinal.toNat_mul,
    Cardinal.toNat_natCast, Fintype.card_fin, Cardinal.toNat_lift, Module.finrank]

/-- Cancelling the factor `1 + X` from dimensions. -/
theorem finrank_of_antidiagonal [IsDomain k] [IsPrincipalIdealRing k] {W V : ℕ → Type*} [∀ n, AddCommGroup (W n)] [∀ n, Module k (W n)]
    [∀ n, AddCommGroup (V n)] [∀ n, Module k (V n)] {ψ : PowerSeries ℕ} {m : ℕ}
    (e : ∀ n, Nonempty (W n ≃ₗ[k] ((a : Finset.antidiagonal n) →
      Fin (PowerSeries.coeff a.1.1 (1 + PowerSeries.X)) → V a.1.2)))
    (hf : ∀ n ≤ N, Module.Finite k (W n) ∧ NoZeroSMulDivisors k (W n))
    (hW : ∀ n ≤ N, Module.finrank k (W n) =
      PowerSeries.coeff n ((1 + PowerSeries.X) * ψ) * m) {n : ℕ} (hn : n ≤ N) :
    Module.Finite k (V n) ∧ Module.finrank k (V n) = PowerSeries.coeff n ψ * m := by
  have h1 : PowerSeries.coeff 0 (1 + PowerSeries.X : PowerSeries ℕ) = 1 := by simp
  have fin : ∀ n ≤ N, Module.Finite k (V n) := fun n hn => by
    obtain ⟨e⟩ := e n
    have := (hf n hn).1
    have := Module.Finite.equiv e
    let a : Finset.antidiagonal n := ⟨(0, n), by simp⟩
    let i : Fin (PowerSeries.coeff a.1.1 (1 + PowerSeries.X)) := ⟨0, by
      change 0 < PowerSeries.coeff 0 (1 + PowerSeries.X : PowerSeries ℕ)
      rw [h1]; exact Nat.one_pos⟩
    have := Module.Finite.of_surjective _ (LinearMap.proj_surjective (R := k)
      (φ := fun a : Finset.antidiagonal n =>
        Fin (PowerSeries.coeff a.1.1 (1 + PowerSeries.X)) → V a.1.2) a)
    exact Module.Finite.of_surjective _ (LinearMap.proj_surjective (R := k)
      (φ := fun _ : Fin (PowerSeries.coeff a.1.1 (1 + PowerSeries.X)) => V n) i)
  have free : ∀ n ≤ N, Module.Free k (V n) := fun n hn => by
    obtain ⟨e⟩ := e n
    have := (hf n hn).2
    have := fin n hn
    let a : Finset.antidiagonal n := ⟨(0, n), by simp⟩
    let i : Fin (PowerSeries.coeff a.1.1 (1 + PowerSeries.X)) := ⟨0, by
      change 0 < PowerSeries.coeff 0 (1 + PowerSeries.X : PowerSeries ℕ)
      rw [h1]; exact Nat.one_pos⟩
    let j : V n →ₗ[k] W n := e.symm.toLinearMap ∘ₗ LinearMap.single k (fun a : Finset.antidiagonal n =>
        Fin (PowerSeries.coeff a.1.1 (1 + PowerSeries.X)) → V a.1.2) a ∘ₗ
      LinearMap.single k (fun _ => V n) i
    have hj : Function.Injective j := e.symm.injective.comp
      ((LinearMap.ker_eq_bot.mp (LinearMap.ker_single k (fun a : Finset.antidiagonal n =>
        Fin (PowerSeries.coeff a.1.1 (1 + PowerSeries.X)) → V a.1.2) a)).comp
          (LinearMap.ker_eq_bot.mp (LinearMap.ker_single k (fun _ => V n) i)))
    have : NoZeroSMulDivisors k (V n) := by
      haveI := hj.moduleIsTorsionFree j (map_smul j); exact ⟨fun h => smul_eq_zero.mp h⟩
    infer_instance
  refine ⟨fin n hn, ?_⟩
  have key : ∀ n ≤ N, ∑ a ∈ Finset.antidiagonal n, PowerSeries.coeff a.1 (1 + PowerSeries.X) *
      Module.finrank k (V a.2) = ∑ a ∈ Finset.antidiagonal n,
        PowerSeries.coeff a.1 (1 + PowerSeries.X) * (PowerSeries.coeff a.2 ψ * m) := by
    intro n hn
    obtain ⟨e⟩ := e n
    have hfa : ∀ a : Finset.antidiagonal n, Module.Finite k (V a.1.2) := fun a =>
      fin _ (by have := Finset.mem_antidiagonal.mp a.2; omega)
    have hfr : ∀ a : Finset.antidiagonal n, Module.Free k (V a.1.2) := fun a =>
      free _ (by have := Finset.mem_antidiagonal.mp a.2; omega)
    have h := hW n hn
    rw [e.finrank_eq, Module.finrank_pi_fintype, PowerSeries.coeff_mul, Finset.sum_mul] at h
    simp only [Module.finrank_pi_fintype, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
      smul_eq_mul, mul_assoc] at h
    rw [← h, ← Finset.sum_coe_sort]
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    have h := key n hn
    rcases n with _ | n
    · simpa [h1] using h
    · rw [Finset.Nat.sum_antidiagonal_succ, Finset.Nat.sum_antidiagonal_succ, h1, one_mul,
        one_mul] at h
      refine Nat.add_right_cancel (h.trans (congrArg _ (Finset.sum_congr rfl fun a ha => ?_)))
      have := Finset.mem_antidiagonal.mp ha
      rw [ih a.2 (by omega) (by omega)]

variable {τ : L →ₗ[k] k} {z : L}

/-- **Dimensions for the kernel of a trace form.** If the count for `(L, K)` is `(1 + X) ψ`, then
`dim Hⁿ(L¹, K; M) = ψ n · dim M`. -/
theorem IsTraceForm.finrank_relCohomology_ker [IsDomain k] [IsPrincipalIdealRing k]
    [Module.Finite k M] [Module.Free k M]
    (h : IsTraceForm K T.onLie τ) (hP : IsSymmetricPair K P T)
    (hz : z ∈ P) (hτ : τ z = 1) (hm : ∀ g m, T.onMod g m = m) (hK : ∀ x ∈ K, ⁅x, z⁆ = 0)
    (hσ : ∀ g, T.onLie g z = z) (hone : ∃ g, ∀ x, T.onLie g x = x) {ψ : PowerSeries ℕ}
    (hc : HasCount S (pairDer K P) (pairSubst T.onLie P) N ((1 + PowerSeries.X) * ψ))
    {n : ℕ} (hn : n ≤ N) :
    Module.Finite k (relCohomology h.kerK h.kerSymmetries n) ∧
      Module.finrank k (relCohomology h.kerK h.kerSymmetries n) =
        PowerSeries.coeff n ψ * Module.finrank k M :=
  finrank_of_antidiagonal (W := fun n => relCohomology K T n)
    (V := fun n => relCohomology h.kerK h.kerSymmetries n)
    (h.nonempty_relCohomology_equiv hz hτ hP hm hK hσ hone)
    (fun n hn => by
      obtain ⟨e⟩ := hc.relCohomology hP hm hn
      exact ⟨Module.Finite.equiv e.symm,
        by haveI := e.injective.moduleIsTorsionFree e (map_smul e)
           exact ⟨fun h => smul_eq_zero.mp h⟩⟩)
    (fun n hn => hc.finrank_relCohomology hP hm hn) hn

end Dimension

end LieCohomology
