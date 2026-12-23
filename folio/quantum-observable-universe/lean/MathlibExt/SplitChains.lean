import MathlibExt.ChainKunneth
import MathlibExt.SimplicialChains

/-!
# Change of coefficients, and rings over which the chains split

* `SSet.coef`: an additive map `φ : k → l` induces `H_n(K; k) → H_n(K; l)`, naturally in `K`.
* `SSet.SplitChains k`: the chains of every simplicial set over `k` split. This holds for every
  commutative algebra over a semisimple ring (`SSet.SplitChains.of_algebra`), so for every
  commutative `ℚ`-algebra. It fails for `ℤ`.
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open ChainTensor

section Coefficients

variable {k l : Type u} [CommRing k] [CommRing l] (φ : k →+ l) {K L : SSet.{u}}

variable (K) in
/-- An additive map of the coefficients, on chains. -/
noncomputable def chainCoef (n : ℕ) : ((chains k).obj K).X n →+ ((chains l).obj K).X n :=
  Finsupp.mapRange.addMonoidHom (α := K _⦋n⦌) φ

theorem chainCoef_smul_single {n : ℕ} (c : k) (x : K _⦋n⦌) :
    chainCoef φ K n (c • single x) = φ c • single x := by
  refine (congrArg (chainCoef φ K n) (Finsupp.smul_single_one x c)).trans ?_
  exact (Finsupp.mapRange_single (hf := φ.map_zero)).trans (Finsupp.smul_single_one x (φ c)).symm

/-- Additive maps of chains agree if they agree on the multiples of simplices. -/
theorem chains_addHom_ext {M : Type*} [AddCommGroup M] {n : ℕ}
    {f g : ((chains k).obj K).X n →+ M} (h : ∀ (c : k) (x : K _⦋n⦌), f (c • single x) = g (c • single x)) :
    f = g :=
  Finsupp.addHom_ext fun x c => by
    have := h c x
    rwa [show c • single x = (Finsupp.single x c : K _⦋n⦌ →₀ k) from Finsupp.smul_single_one x c] at this

theorem chains_d_smul_single (c : k) {n : ℕ} (x : K _⦋n + 1⦌) :
    ((chains k).obj K).d (n + 1) n (c • single x) =
      ∑ i : Fin (n + 2), (-1 : ℤ) ^ (i : ℕ) • c • single (K.δ i x) := by
  rw [map_smul, chains_d_single, Finset.smul_sum]
  exact Finset.sum_congr rfl fun i _ => smul_comm _ _ _

theorem chainCoef_d {n : ℕ} (z : ((chains k).obj K).X (n + 1)) :
    chainCoef φ K n (((chains k).obj K).d (n + 1) n z) =
      ((chains l).obj K).d (n + 1) n (chainCoef φ K (n + 1) z) := by
  refine DFunLike.congr_fun (f := (chainCoef φ K n).comp (((chains k).obj K).d (n + 1) n).hom.toAddMonoidHom)
    (g := (((chains l).obj K).d (n + 1) n).hom.toAddMonoidHom.comp (chainCoef φ K (n + 1)))
    (chains_addHom_ext fun c x => ?_) z
  change chainCoef φ K n (((chains k).obj K).d (n + 1) n (c • single x)) =
    ((chains l).obj K).d (n + 1) n (chainCoef φ K (n + 1) (c • single x))
  rw [chainCoef_smul_single, chains_d_smul_single, chains_d_smul_single, map_sum]
  exact Finset.sum_congr rfl fun i _ => by rw [map_zsmul, chainCoef_smul_single]

theorem chainCoef_map (f : K ⟶ L) {n : ℕ} (z : ((chains k).obj K).X n) :
    chainCoef φ L n (((chains k).map f).f n z) = ((chains l).map f).f n (chainCoef φ K n z) := by
  refine DFunLike.congr_fun (f := (chainCoef φ L n).comp (((chains k).map f).f n).hom.toAddMonoidHom)
    (g := (((chains l).map f).f n).hom.toAddMonoidHom.comp (chainCoef φ K n))
    (chains_addHom_ext fun c x => ?_) z
  change chainCoef φ L n (((chains k).map f).f n (c • single x)) =
    ((chains l).map f).f n (chainCoef φ K n (c • single x))
  have e (k : Type u) [CommRing k] (c : k) :
      ((chains k).map f).f n (c • single x) = c • single (f.app _ x) :=
    (map_smul _ _ _).trans (congrArg _ (chains_map_single f x))
  rw [chainCoef_smul_single, e, e, chainCoef_smul_single]

end Coefficients

/-- The chains of every simplicial set over `k` split. -/
class SplitChains (k : Type u) [CommRing k] : Prop where
  isSplit (K : SSet.{u}) : IsSplit ((chains k).obj K)

attribute [instance] SplitChains.isSplit

instance (k : Type u) [CommRing k] [IsSemisimpleRing k] : SplitChains k := ⟨fun _ => inferInstance⟩

/-- Splittings pass to algebras. -/
theorem SplitChains.of_algebra (k₀ k : Type u) [CommRing k₀] [CommRing k] [Algebra k₀ k]
    [SplitChains k₀] : SplitChains k where
  isSplit K := ⟨fun n => by
    let φ : k₀ →+ k := (algebraMap k₀ k).toAddMonoidHom
    obtain ⟨s, hs⟩ := (SplitChains.isSplit (k := k₀) K).exists_section n
    let t : ((chains k).obj K).X n →ₗ[k] ((chains k).obj K).X (n + 1) :=
      (chainsBasis K n).constr k fun x => chainCoef φ K (n + 1) (s (single x))
    have hφ (c : k₀) {m : ℕ} (z : ((chains k₀).obj K).X m) :
        chainCoef φ K m (c • z) = algebraMap k₀ k c • chainCoef φ K m z := by
      refine DFunLike.congr_fun (f := (chainCoef φ K m).comp (DistribMulAction.toAddMonoidHom _ c))
        (g := (DistribMulAction.toAddMonoidHom _ (algebraMap k₀ k c)).comp (chainCoef φ K m))
        (chains_addHom_ext fun a x => ?_) z
      change chainCoef φ K m (c • a • single x) = algebraMap k₀ k c • chainCoef φ K m (a • single x)
      rw [smul_smul, chainCoef_smul_single, chainCoef_smul_single, smul_smul]
      exact congrArg (· • single x) (map_mul (algebraMap k₀ k) c a)
    have hsingle {m : ℕ} (x : K _⦋m⦌) : chainCoef φ K m (single x) = single x := by
      have := chainCoef_smul_single φ 1 x
      rwa [one_smul, show φ 1 = 1 from map_one (algebraMap k₀ k), one_smul] at this
    have ht (z : ((chains k₀).obj K).X n) : t (chainCoef φ K n z) = chainCoef φ K (n + 1) (s z) := by
      refine DFunLike.congr_fun (f := t.toAddMonoidHom.comp (chainCoef φ K n))
        (g := (chainCoef φ K (n + 1)).comp s.toAddMonoidHom)
        (chains_addHom_ext fun a x => ?_) z
      change t (chainCoef φ K n (a • single x)) = chainCoef φ K (n + 1) (s (a • single x))
      rw [chainCoef_smul_single, t.map_smul, s.map_smul, hφ]
      refine congrArg (algebraMap k₀ k a • ·) ?_
      rw [← chainsBasis_apply]
      exact (chainsBasis K n).constr_basis k _ x
    refine ⟨t, fun z => ?_⟩
    refine LinearMap.congr_fun (f := dl _ n ∘ₗ t ∘ₗ dl _ n) (g := dl ((chains k).obj K) n)
      ((chainsBasis K (n + 1)).ext fun x => ?_) z
    rw [chainsBasis_apply]
    change ((chains k).obj K).d (n + 1) n (t (((chains k).obj K).d (n + 1) n (single x))) =
      ((chains k).obj K).d (n + 1) n (single x)
    rw [← hsingle x, ← chainCoef_d, ht, ← chainCoef_d]
    exact congrArg (chainCoef φ K n) (hs (single x))⟩

/-- The chains split over every commutative `ℚ`-algebra. -/
instance (priority := 900) (k : Type u) [CommRing k] [Algebra ℚ k] : SplitChains k :=
  haveI : IsSemisimpleRing (ULift.{u} ℚ) := (ULift.ringEquiv (R := ℚ)).symm.isSemisimpleRing
  letI : Algebra (ULift.{u} ℚ) k := ((algebraMap ℚ k).comp ULift.ringEquiv.toRingHom).toAlgebra
  SplitChains.of_algebra (ULift.{u} ℚ) k

/-- The homology of a simplicial set is projective, if the chains split. -/
instance (k : Type u) [CommRing k] [SplitChains k] (K : SSet.{u}) (n : ℕ) :
    Module.Projective k (((chains k).obj K).homology n) :=
  haveI : Module.Projective k (((chains k).obj K).X n) := .of_basis (chainsBasis K n)
  projective_homology _ n

end SSet
