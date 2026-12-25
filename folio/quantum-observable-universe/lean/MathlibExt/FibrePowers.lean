import MathlibExt.ResolutionHomology
import MathlibExt.SimplicialChains
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Module.BigOperators
import Mathlib.AlgebraicTopology.AlternatingFaceMapComplex

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Descent of homology along a surjective map of simplicial sets

Let `p : X ⟶ Y` be a map of simplicial sets that is surjective in each degree, and let `X_q` be the
fibre product of `q + 1` copies of `X` over `Y`. If each diagonal `X ⟶ X_q` induces isomorphisms on
homology with coefficients in the ring `k`, then so does `p` (`SSet.bijective_of_diagonal`).

The chains of `X_q` with the alternating sums of the maps that omit one factor are a resolution of the
chains of `Y`: in each degree there is a contraction from a section of `p`. Each map that omits a factor
is a left inverse of the diagonal, so all of them agree on homology, and an alternating sum of an odd
number of them is an isomorphism. The rest is `ChainComplex.Resolution.bijective_augmentation`.
-/

set_option autoImplicit false

open CategoryTheory Opposite Simplicial HomologicalComplex

universe u

namespace SSet

variable {X Y : SSet.{u}} (p : X ⟶ Y)

/-- The fibre product of `q + 1` copies of `X` over `Y`. -/
def fibrePower (q : ℕ) : SSet.{u} where
  obj Δ := {z : Fin (q + 1) → X.obj Δ // ∀ i j, p.app Δ (z i) = p.app Δ (z j)}
  map f := TypeCat.ofHom fun z => ⟨fun i => X.map f (z.1 i), fun i j =>
    (types_congr_hom (p.naturality f) _).trans ((congrArg (Y.map f) (z.2 i j)).trans
      (types_congr_hom (p.naturality f) _).symm)⟩
  map_id Δ := by
    ext; simp [TypeCat.ofHom_apply]
  map_comp f g := by
    ext; simp [TypeCat.ofHom_apply]

/-- The map that omits the factor `i`. -/
def omitFactor {q : ℕ} (i : Fin (q + 2)) : fibrePower p (q + 1) ⟶ fibrePower p q where
  app _ := TypeCat.ofHom fun z => ⟨fun j => z.1 (i.succAbove j), fun _ _ => z.2 _ _⟩

/-- The diagonal. -/
def diagonal (q : ℕ) : X ⟶ fibrePower p q where
  app _ := TypeCat.ofHom fun z => ⟨fun _ => z, fun _ _ => rfl⟩

/-- The projection to `Y`. -/
def fromFibrePower : fibrePower p 0 ⟶ Y where
  app Δ := TypeCat.ofHom fun z => p.app Δ (z.1 0)
  naturality _ _ f := by ext z; exact types_congr_hom (p.naturality f) (z.1 0)

theorem diagonal_omitFactor {q : ℕ} (i : Fin (q + 2)) :
    diagonal p (q + 1) ≫ omitFactor p i = diagonal p q := rfl

theorem omitFactor_omitFactor {q : ℕ} {i j : Fin (q + 2)} (h : i ≤ j) :
    omitFactor p j.succ ≫ omitFactor p i = omitFactor p i.castSucc ≫ omitFactor p j := by
  refine NatTrans.ext (funext fun Δ => ?_)
  ext z; apply Subtype.ext; funext l
  exact congrArg z.1 (congrArg (fun f : ⦋q⦌ ⟶ ⦋q + 2⦌ => f.toOrderHom l)
    (SimplexCategory.δ_comp_δ h))

variable (k : Type u) [Ring k]

/-- The boundary of the resolution. -/
noncomputable def powerBoundary (q : ℕ) :
    (chains k).obj (fibrePower p (q + 1)) ⟶ (chains k).obj (fibrePower p q) :=
  ∑ i : Fin (q + 2), (-1 : ℤ) ^ (i : ℕ) • (chains k).map (omitFactor p i)

theorem powerBoundary_single {q n : ℕ} (z : fibrePower p (q + 1) _⦋n⦌) :
    (powerBoundary p k q).f n (single z) =
      ∑ i : Fin (q + 2), (-1 : ℤ) ^ (i : ℕ) • single ((omitFactor p i).app _ z) := by
  let φ : ((chains k).obj (fibrePower p (q + 1)) ⟶ (chains k).obj (fibrePower p q)) →+
      ((chains k).obj (fibrePower p q)).X n :=
    { toFun := fun f => f.f n (single z), map_zero' := rfl, map_add' := fun _ _ => rfl }
  refine (map_sum φ _ _).trans (Finset.sum_congr rfl fun i _ => (map_zsmul φ _ _).trans ?_)
  exact congrArg _ (chains_map_single (omitFactor p i) z)

variable {p}

/-- Put a point in front, with a section of `p`. -/
noncomputable def consFactor (hp : ∀ Δ, Function.Surjective (p.app Δ)) {q n : ℕ} (z : fibrePower p q _⦋n⦌) :
    fibrePower p (q + 1) _⦋n⦌ :=
  ⟨Fin.cons (Function.surjInv (hp _) (p.app _ (z.1 0))) z.1, by
    have h : ∀ i, p.app _ ((Fin.cons (Function.surjInv (hp _) (p.app _ (z.1 0))) z.1 :
        Fin (q + 2) → X _⦋n⦌) i) = p.app _ (z.1 0) := fun i => by
      refine Fin.cases ?_ (fun i => ?_) i
      · exact Function.surjInv_eq (hp _) _
      · rw [Fin.cons_succ, z.2 i 0]
    exact fun i j => (h i).trans (h j).symm⟩

variable (hp : ∀ Δ, Function.Surjective (p.app Δ))

theorem omitFactor_consFactor_zero {q n : ℕ} (z : fibrePower p q _⦋n⦌) :
    (omitFactor p 0).app _ (consFactor hp z) = z :=
  Subtype.ext (funext fun j => by
    change (Fin.cons (Function.surjInv (hp _) (p.app _ (z.1 0))) z.1 : Fin (q + 2) → X _⦋n⦌) ((0 : Fin (q + 2)).succAbove j) = z.1 j
    rw [Fin.zero_succAbove, Fin.cons_succ])

theorem omitFactor_consFactor_succ {q n : ℕ} (i : Fin (q + 2)) (z : fibrePower p (q + 1) _⦋n⦌) :
    (omitFactor p i.succ).app _ (consFactor hp z) = consFactor hp ((omitFactor p i).app _ z) :=
  Subtype.ext (funext fun j => by
    change (Fin.cons (Function.surjInv (hp _) (p.app _ (z.1 0))) z.1 : Fin (q + 3) → X _⦋n⦌) (i.succ.succAbove j) =
      (Fin.cons (Function.surjInv (hp _) (p.app _ (z.1 (i.succAbove 0))))
        (fun l => z.1 (i.succAbove l)) : Fin (q + 2) → X _⦋n⦌) j
    refine Fin.cases ?_ (fun j => ?_) j
    · rw [Fin.succ_succAbove_zero, Fin.cons_zero, Fin.cons_zero, z.2 0 (i.succAbove 0)]
    · rw [Fin.succ_succAbove_succ, Fin.cons_succ, Fin.cons_succ])

/-- The contraction, on chains. -/
noncomputable def consChain (q n : ℕ) :
    ((chains k).obj (fibrePower p q)).X n →ₗ[k] ((chains k).obj (fibrePower p (q + 1))).X n :=
  (chainsBasis _ n).constr ℕ fun z => single (consFactor hp z)

theorem consChain_single {q n : ℕ} (z : fibrePower p q _⦋n⦌) :
    consChain k hp q n (single z) = single (consFactor hp z) := (chainsBasis _ n).constr_basis ℕ _ z

/-- The contraction in positive degrees. -/
theorem boundary_consChain (q n : ℕ) (x : ((chains k).obj (fibrePower p (q + 1))).X n) :
    (powerBoundary p k (q + 1)).f n (consChain k hp (q + 1) n x) +
      consChain k hp q n ((powerBoundary p k q).f n x) = x := by
  refine mem_of_single (LinearMap.eqLocus (((powerBoundary p k (q + 1)).f n).hom ∘ₗ
    consChain k hp (q + 1) n + consChain k hp q n ∘ₗ ((powerBoundary p k q).f n).hom) LinearMap.id)
      (fun z => ?_) x
  change (powerBoundary p k (q + 1)).f n (consChain k hp (q + 1) n (single z)) +
    consChain k hp q n ((powerBoundary p k q).f n (single z)) = single z
  rw [consChain_single, powerBoundary_single, powerBoundary_single, Fin.sum_univ_succ,
    omitFactor_consFactor_zero, map_sum, add_assoc, ← Finset.sum_add_distrib, Finset.sum_eq_zero,
    add_zero, Fin.val_zero, pow_zero, one_smul]
  intro i _
  rw [omitFactor_consFactor_succ, map_zsmul, consChain_single, Fin.val_succ, pow_succ, mul_neg_one,
    neg_smul, neg_add_cancel]

/-- The section, on chains. -/
noncomputable def sectionChain (n : ℕ) :
    ((chains k).obj Y).X n →ₗ[k] ((chains k).obj (fibrePower p 0)).X n :=
  (chainsBasis _ n).constr ℕ fun y =>
    single ⟨fun _ => Function.surjInv (hp _) y, fun _ _ => rfl⟩

theorem boundary_consChain_zero (n : ℕ) (x : ((chains k).obj (fibrePower p 0)).X n) :
    (powerBoundary p k 0).f n (consChain k hp 0 n x) +
      sectionChain k hp n (((chains k).map (fromFibrePower p)).f n x) = x := by
  refine mem_of_single (LinearMap.eqLocus (((powerBoundary p k 0).f n).hom ∘ₗ
    consChain k hp 0 n + sectionChain k hp n ∘ₗ (((chains k).map (fromFibrePower p)).f n).hom)
      LinearMap.id) (fun z => ?_) x
  change (powerBoundary p k 0).f n (consChain k hp 0 n (single z)) +
    sectionChain k hp n (((chains k).map (fromFibrePower p)).f n (single z)) = single z
  have h : sectionChain k hp n (((chains k).map (fromFibrePower p)).f n (single z)) =
      single ((omitFactor p 1).app _ (consFactor hp z)) := by
    refine (congrArg _ (chains_map_single (fromFibrePower p) z)).trans
      (((chainsBasis _ n).constr_basis ℕ _ _).trans (congrArg _ (Subtype.ext (funext fun j => ?_))))
    obtain rfl : j = 0 := Fin.fin_one_eq_zero j
    rfl
  rw [h, consChain_single, powerBoundary_single, Fin.sum_univ_two, omitFactor_consFactor_zero,
    Fin.val_zero, Fin.val_one, pow_zero, pow_one, one_smul, neg_one_smul, neg_add_cancel_right]

variable (p) in
/-- The fibre products, as a simplicial object. -/
def fibrePowers : SimplicialObject SSet.{u} where
  obj Δ := fibrePower p Δ.unop.len
  map f := { app := fun _ => TypeCat.ofHom fun z => ⟨fun j => z.1 (f.unop.toOrderHom j), fun _ _ => z.2 _ _⟩ }

variable (p) in
theorem powerBoundary_comp (q : ℕ) : powerBoundary p k (q + 1) ≫ powerBoundary p k q = 0 :=
  AlgebraicTopology.AlternatingFaceMapComplex.d_squared
    (((SimplicialObject.whiskering _ _).obj (chains k)).obj (fibrePowers p)) q

variable (p) in
theorem powerBoundary_zero_comp :
    powerBoundary p k 0 ≫ (chains k).map (fromFibrePower p) = 0 := by
  rw [powerBoundary, Fin.sum_univ_two, Fin.val_zero, Fin.val_one, pow_zero, pow_one, one_smul,
    neg_one_smul, Preadditive.add_comp, Preadditive.neg_comp, ← Functor.map_comp,
    ← Functor.map_comp, ← sub_eq_add_neg, sub_eq_zero]
  exact congrArg _ (NatTrans.ext (funext fun Δ => by ext z; exact z.2 _ _))

variable (h : ∀ q m, Function.Bijective (homologyMap ((chains k).map (diagonal p q)) m))

include h in
/-- The maps that omit one factor agree on homology, and they are isomorphisms. -/
theorem homologyMap_omitFactor (q m : ℕ) (i : Fin (q + 2)) :
    homologyMap ((chains k).map (omitFactor p i)) m = homologyMap ((chains k).map (omitFactor p 0)) m ∧
      Function.Bijective (homologyMap ((chains k).map (omitFactor p i)) m) := by
  have e (i : Fin (q + 2)) : homologyMap ((chains k).map (diagonal p (q + 1))) m ≫
      homologyMap ((chains k).map (omitFactor p i)) m = homologyMap ((chains k).map (diagonal p q)) m := by
    rw [← homologyMap_comp, ← Functor.map_comp, diagonal_omitFactor]
  have h₁ : IsIso (homologyMap ((chains k).map (diagonal p (q + 1))) m) :=
    (ConcreteCategory.isIso_iff_bijective _).mpr (h _ _)
  have h₂ : IsIso (homologyMap ((chains k).map (diagonal p q)) m) :=
    (ConcreteCategory.isIso_iff_bijective _).mpr (h _ _)
  refine ⟨(cancel_epi _).mp ((e i).trans (e 0).symm), (ConcreteCategory.isIso_iff_bijective _).mp ?_⟩
  exact IsIso.of_isIso_fac_left (e i)

include h in
theorem homologyMap_powerBoundary_bijective (q m : ℕ) :
    Function.Bijective (homologyMap (powerBoundary p k (2 * q + 1)) m) := by
  have : homologyMap (powerBoundary p k (2 * q + 1)) m =
      homologyMap ((chains k).map (omitFactor p 0)) m := by
    change (homologyFunctor _ _ m).map _ = _
    rw [powerBoundary, Functor.map_sum]
    simp only [Functor.map_zsmul]
    rw [Finset.sum_congr rfl fun i _ => congrArg _
      (show (homologyFunctor _ _ m).map ((chains k).map (omitFactor p i)) = _ from
        (homologyMap_omitFactor k h (2 * q + 1) m i).1), ← Finset.sum_smul, Fin.sum_neg_one_pow,
      if_neg (by rw [Nat.not_even_iff_odd]; exact ⟨q + 1, by ring⟩), one_smul]
  rw [this]
  exact (homologyMap_omitFactor k h (2 * q + 1) m 0).2

variable (p) in
include hp in
/-- The chains of the fibre powers are a resolution of the chains of `Y`. -/
noncomputable def powerResolution : ChainComplex.Resolution (fun q => (chains k).obj (fibrePower p q))
    (ChainComplex.Resolution.cyc (fun q => (chains k).obj (fibrePower p q)) ((chains k).obj Y)
      (powerBoundary p k) ((chains k).map (fromFibrePower p))) :=
  ChainComplex.Resolution.ofExact _ _ _ _
    (powerBoundary_zero_comp p k) (powerBoundary_comp p k)
    (fun n => fun y => by
      refine mem_of_single (LinearMap.range (((chains k).map (fromFibrePower p)).f n).hom)
        (fun y => ⟨sectionChain k hp n (single y), ?_⟩) y
      refine (congrArg _ ((chainsBasis _ n).constr_basis ℕ _ y)).trans
        ((chains_map_single (fromFibrePower p) _).trans ?_)
      exact congrArg _ (Function.surjInv_eq (hp _) y))
    (fun n x hx => ⟨consChain k hp 0 n x, by
      have := boundary_consChain_zero k hp n x
      rwa [hx, map_zero, add_zero] at this⟩)
    (fun q n x hx => ⟨consChain k hp (q + 1) n x, by
      have := boundary_consChain k hp q n x
      rwa [hx, map_zero, add_zero] at this⟩)

include hp h in
/-- **Descent of homology.** A map of simplicial sets that is surjective in each degree induces
isomorphisms on homology if the diagonals of `X` in its fibre powers over `Y` do. -/
theorem bijective_of_diagonal (m : ℕ) : Function.Bijective (homologyMap ((chains k).map p) m) := by
  have h₁ : Function.Bijective (homologyMap ((chains k).map (fromFibrePower p)) m) :=
    (powerResolution p k hp).bijective_augmentation (ChainComplex.Resolution.ofExact_isAlternating
      _ _ _ _ _ _ _ _ _ (homologyMap_powerBoundary_bijective k h)) m
  have h₂ : homologyMap ((chains k).map p) m = homologyMap ((chains k).map (diagonal p 0)) m ≫
      homologyMap ((chains k).map (fromFibrePower p)) m := by
    rw [← homologyMap_comp, ← Functor.map_comp]
    rfl
  rw [h₂]
  exact h₁.comp (h 0 m)

end SSet
