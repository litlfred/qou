import MathlibExt.Cellular.Split
import BraidKnotOctonion.MurphyCellularGramRef
import BraidKnotOctonion.HeckeSplitQuantumIntegers
import BraidKnotOctonion.HeckeSemisimpleCriterion
import BraidKnotOctonion.MurphyCellularSimple
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Murphy basis as a cellular datum, and its change of base ring

* `murphyDatum`: the Murphy basis of the Iwahori–Hecke algebra `H_{n+1}(Q)`, `Q` a unit of a
  commutative ring, as a `CellDatum`. The index set is the set of partitions of `n + 1`, and `λ < μ`
  when `μ` is lexicographically larger.
* `gram_eq_form`: the form of the datum is the Gram form of the cell module `S^λ`.
* `baseHom`: a ring homomorphism `ι : K → K'` gives a homomorphism `H(K, Q) → H(K', ι Q)`, which sends
  the Murphy basis to the Murphy basis (`baseHom_murphyBasis`).

-- Ref: [mathas1999] Mathas, Iwahori–Hecke algebras and Schur algebras, Theorem 3.20.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.HeckeCellDatum

open Equiv Finset
open QOU.Hecke.SymmetricCoxeter QOU.Hecke.TwBasis
open QOU.BraidKnot.TableauPerm QOU.BraidKnot.RowStandardTableau
open QOU.BraidKnot.SpechtStandardBasis
open QOU.BraidKnot.CompositionYoung
open QOU.BraidKnot.CompositionMurphy (xComp)
open QOU.BraidKnot.HeckeCellularYoungBridge
open QOU.BraidKnot.HeckeCellularCorollary38 (D)
open QOU.BraidKnot.PartitionLexWellFounded (PartOf lexGtOn)
open QOU.BraidKnot.HeckeStarRing (hstar hstar_Tw)
open QOU.BraidKnot.MurphySpanning (mStar idealAbove)
open QOU.BraidKnot.HeckeMurphyYoung (MurphyIndex)
open QOU.BraidKnot.MurphyBasis (murphyBasis murphyBasis_apply murphyStarFamily tableauToSYT
  sytToTableau_tableauToSYT)
open QOU.BraidKnot.MurphyCellular
open QOU.BraidKnot.MurphyGram
open QOU.Mathlib (partitionShape)

/-! ### The order on shapes -/

/-- Partitions of `n + 1`, ordered by `λ < μ` when `μ` is lexicographically larger. -/
def Shape (n : ℕ) : Type := Nat.Partition (n + 1)

noncomputable instance (n : ℕ) : Fintype (Shape n) := inferInstanceAs (Fintype (Nat.Partition (n + 1)))

instance (n : ℕ) : DecidableEq (Shape n) := inferInstanceAs (DecidableEq (Nat.Partition (n + 1)))

noncomputable instance (n : ℕ) : PartialOrder (Shape n) where
  le p p' := p = p' ∨ lexGtOn (n + 1) (shape (n := n) p') (shape (n := n) p)
  lt p p' := lexGtOn (n + 1) (shape (n := n) p') (shape (n := n) p)
  le_refl _ := Or.inl rfl
  le_trans a b c := by
    rintro (rfl | h) (rfl | h')
    · exact Or.inl rfl
    · exact Or.inr h'
    · exact Or.inr h
    · exact Or.inr ((QOU.BraidKnot.PartitionLexWellFounded.instIsTransLexGtOn (n + 1)).trans
        _ _ _ h' h)
  lt_iff_le_not_ge a b := by
    refine ⟨fun h => ⟨Or.inr h, ?_⟩, fun h => ?_⟩
    · rintro (rfl | h')
      · exact (QOU.BraidKnot.PartitionLexWellFounded.instIsIrreflLexGtOn (n + 1)).irrefl _ h
      · exact (QOU.BraidKnot.PartitionLexWellFounded.instIsIrreflLexGtOn (n + 1)).irrefl _
          ((QOU.BraidKnot.PartitionLexWellFounded.instIsTransLexGtOn (n + 1)).trans _ _ _ h h')
    · rcases h with ⟨rfl | h, h'⟩
      · exact absurd (Or.inl rfl) h'
      · exact h
  le_antisymm a b := by
    rintro (rfl | h) h'
    · rfl
    · rcases h' with rfl | h'
      · rfl
      · exact absurd ((QOU.BraidKnot.PartitionLexWellFounded.instIsTransLexGtOn (n + 1)).trans
          _ _ _ h h') ((QOU.BraidKnot.PartitionLexWellFounded.instIsIrreflLexGtOn (n + 1)).irrefl _)

/-- The standard tableaux of a shape. -/
abbrev Tab {n : ℕ} (p : Shape n) : Type := QOU.Mathlib.StandardYoungTableau (partitionShape (n := n + 1) p)

/-! ### The datum -/

section Datum

variable {n : ℕ} (K : Type*) [CommRing K] (Q : K) [Invertible Q]

/-- The tableau of a standard Young tableau. -/
noncomputable def tab {p : Shape n} (s : Tab p) :
    Specht.Tableau (partitionShape (n := n + 1) p) := sytToTableau (toBraidKnotSYT s)

theorem murphyBasis_mk (p : Shape n) (s t : Tab p) :
    murphyBasis (n := n) K Q ⟨p, (s, t)⟩
      = mStar K Q (shape (n := n) p).1 (shape (n := n) p).2 (tab s) (tab t) := by
  rw [murphyBasis_apply]; rfl

/-- Standard tableaux, as Young tableaux or as bijective fillings. -/
noncomputable def stdEquiv (p : Shape n) :
    Tab p ≃ {u : Specht.Tableau (shape (n := n) p).1 // IsStandard u} :=
  Equiv.ofBijective (fun s => ⟨tab s, isStandard_sytToTableau _⟩) <| by
    constructor
    · intro s t h
      letI : Invertible (1 : ℤ) := invertibleOne
      have h1 : murphyBasis (n := n) ℤ 1 ⟨p, (s, s)⟩ = murphyBasis (n := n) ℤ 1 ⟨p, (t, s)⟩ := by
        rw [murphyBasis_mk, murphyBasis_mk, show tab s = tab t from congrArg Subtype.val h]
      have h2 := (murphyBasis (n := n) ℤ 1).injective h1
      exact (Prod.mk.inj (eq_of_heq (Sigma.mk.inj_iff.1 h2).2)).1
    · rintro ⟨u, hu⟩
      refine ⟨sytEquiv _ (tableauToSYT u hu), Subtype.ext ?_⟩
      show sytToTableau (toBraidKnotSYT _) = u
      rw [show toBraidKnotSYT (sytEquiv _ (tableauToSYT u hu)) = tableauToSYT u hu from
        (sytEquiv _).symm_apply_apply _, sytToTableau_tableauToSYT]

theorem idealAbove_eq (l : Shape n) :
    idealAbove K Q (shape (n := n) l)
      = Submodule.span K ((murphyBasis (n := n) K Q) '' {x | l < (x.1 : Shape n)}) :=
  idealAbove_eq_span_image K Q _

/-- **The Murphy basis is a cellular datum.** -/
noncomputable def murphyDatum :
    CellDatum K (QOU.Hecke.IwahoriHecke K Q n) (Shape n) Tab where
  m := murphyBasis (n := n) K Q
  left l X s := by
    obtain ⟨r, hr⟩ := cellular_left K Q (shape (n := n) l) X (tab s)
    refine ⟨fun u => r (stdEquiv l u), fun t => ?_⟩
    have h := hr (tab t)
    rw [idealAbove_eq, ← (stdEquiv l).sum_comp] at h
    show _ - ∑ u, r (stdEquiv l u) • murphyBasis (n := n) K Q ⟨l, (u, t)⟩ ∈ _
    rw [show ∑ u, r (stdEquiv l u) • murphyBasis (n := n) K Q ⟨l, (u, t)⟩
        = ∑ u, r (stdEquiv l u) • mStar K Q (shape (n := n) l).1 (shape (n := n) l).2
          (stdEquiv l u).1 (tab t) from
      Finset.sum_congr rfl fun u _ => congrArg _ (murphyBasis_mk K Q l u t)]
    exact (congrArg (fun z => X * z - _ ∈ _) (murphyBasis_mk K Q l s t)).mpr h
  right l X t := by
    obtain ⟨r, hr⟩ := cellular_right K Q (shape (n := n) l) X (tab t)
    refine ⟨fun u => r (stdEquiv l u), fun s => ?_⟩
    have h := hr (tab s)
    rw [idealAbove_eq, ← (stdEquiv l).sum_comp] at h
    show _ - ∑ u, r (stdEquiv l u) • murphyBasis (n := n) K Q ⟨l, (s, u)⟩ ∈ _
    rw [show ∑ u, r (stdEquiv l u) • murphyBasis (n := n) K Q ⟨l, (s, u)⟩
        = ∑ u, r (stdEquiv l u) • mStar K Q (shape (n := n) l).1 (shape (n := n) l).2
          (tab s) (stdEquiv l u).1 from
      Finset.sum_congr rfl fun u _ => congrArg _ (murphyBasis_mk K Q l s u)]
    exact (congrArg (fun z => z * X - _ ∈ _) (murphyBasis_mk K Q l s t)).mpr h

/-- **The form of the datum is the Gram form of the cell module `S^λ`.** -/
theorem gram_eq_form (l : Shape n) (s t : Tab l) :
    gram K Q (n := n) l (cellBasis K Q l s) (cellBasis K Q l t)
      = (murphyDatum K Q).form l s t := by
  rw [gram_cellBasis, kappa, Module.Basis.coord_apply]
  have h := (murphyDatum (n := n) K Q).repr_congr
    ((murphyDatum (n := n) K Q).mul_mem l (refSYT (n := n) l) s t (refSYT (n := n) l))
    (refSYT (n := n) l) (refSYT (n := n) l)
  refine h.trans ?_
  rw [map_smul, Finsupp.smul_apply, Module.Basis.repr_self, Finsupp.single_eq_same, smul_eq_mul,
    mul_one]

theorem gram_sum (l : Shape n) (v : Tab l → K) (t : Tab l) :
    gram K Q (n := n) l (∑ s, v s • cellBasis K Q l s) (cellBasis K Q l t)
      = (murphyDatum K Q).formL l v t := by
  rw [map_sum, LinearMap.sum_apply]
  refine Finset.sum_congr rfl fun s _ => ?_
  rw [map_smul, LinearMap.smul_apply, gram_symm, gram_eq_form, smul_eq_mul, mul_comm]

/-- **The Gram form of `S^λ` is a perfect pairing exactly when the form of the datum is.** -/
theorem bijective_gram_iff (l : Shape n) :
    Function.Bijective (gram K Q (n := n) l)
      ↔ Function.Bijective ((murphyDatum (n := n) K Q).formL l) := by
  have e : (murphyDatum (n := n) K Q).formL l
      = ((cellBasis K Q (n := n) l).constr K).symm.toLinearMap ∘ₗ (gram K Q (n := n) l)
        ∘ₗ (cellBasis K Q (n := n) l).equivFun.symm.toLinearMap := by
    refine LinearMap.ext fun v => funext fun t => ?_
    rw [← gram_sum, LinearMap.comp_apply, LinearMap.comp_apply, LinearEquiv.coe_coe,
      LinearEquiv.coe_coe, Module.Basis.equivFun_symm_apply]
    rfl
  rw [e, LinearMap.coe_comp, LinearMap.coe_comp]
  exact (((cellBasis K Q (n := n) l).constr K).symm.bijective.of_comp_iff' _).trans
    (Function.Bijective.of_comp_iff _ (cellBasis K Q (n := n) l).equivFun.symm.bijective) |>.symm

/-- **The radical of `S^λ` is zero exactly when the form has no kernel.** -/
theorem radical_eq_bot_iff (l : Shape n) :
    radical K Q (n := n) l = ⊥ ↔ Function.Injective ((murphyDatum (n := n) K Q).formL l) := by
  have hmem : ∀ v : Tab l → K, (∑ s, v s • cellBasis K Q l s) ∈ radical K Q (n := n) l ↔
      (murphyDatum K Q).formL l v = 0 := by
    intro v
    rw [mem_radical]
    refine ⟨fun h => funext fun t => (gram_sum K Q l v t).symm.trans (h _), fun h y => ?_⟩
    rw [← (cellBasis K Q (n := n) l).sum_repr y, map_sum]
    refine Finset.sum_eq_zero fun t _ => ?_
    rw [map_smul, gram_sum, h, Pi.zero_apply, smul_zero]
  rw [injective_iff_map_eq_zero]
  constructor
  · intro h v hv
    have h1 := (hmem v).2 hv
    rw [h, Submodule.mem_bot] at h1
    exact funext fun s => (Fintype.linearIndependent_iff.1
      (cellBasis K Q (n := n) l).linearIndependent) v h1 s
  · intro h
    rw [Submodule.eq_bot_iff]
    intro x hx
    rw [← (cellBasis K Q (n := n) l).sum_repr x] at hx ⊢
    have h1 := h _ ((hmem _).1 hx)
    refine Finset.sum_eq_zero fun s _ => ?_
    rw [show (cellBasis K Q (n := n) l).repr x s = 0 from congrFun h1 s, zero_smul]

end Datum

/-! ### Change of base ring -/

section BaseChange

variable {n : ℕ} {K K' : Type*} [CommRing K] [CommRing K'] (ι : K →+* K') (Q : K) (Q' : K')

/-- The homomorphism `H(K, Q) → H(K', Q')` over `ι : K → K'` with `ι Q = Q'`, with `T_i ↦ T_i`. -/
noncomputable def baseHom (hQ : ι Q = Q') :
    QOU.Hecke.IwahoriHecke K Q n →+* QOU.Hecke.IwahoriHecke K' Q' n :=
  letI : Algebra K (QOU.Hecke.IwahoriHecke K' Q' n) :=
    ((algebraMap K' (QOU.Hecke.IwahoriHecke K' Q' n)).comp ι).toAlgebra'
      fun c x => Algebra.commutes (ι c) x
  have hs : ∀ (c : K) (x : QOU.Hecke.IwahoriHecke K' Q' n), c • x = ι c • x := fun c x =>
    (Algebra.smul_def (ι c) x).symm
  (RingQuot.liftAlgHom K ⟨FreeAlgebra.lift K (QOU.Hecke.IwahoriHecke.σ K' Q' n), by
    intro x y h
    induction h with
    | quadratic i =>
        simp only [map_mul, map_add, map_smul, map_one, FreeAlgebra.lift_ι_apply]
        rw [hs, hs, map_sub, map_one, hQ, QOU.Hecke.IwahoriHecke.σ_quadratic]
    | braid i hi =>
        simp only [map_mul, FreeAlgebra.lift_ι_apply]
        exact QOU.Hecke.IwahoriHecke.σ_braid K' Q' n i hi
    | commute i j h =>
        simp only [map_mul, FreeAlgebra.lift_ι_apply]
        exact QOU.Hecke.IwahoriHecke.σ_commute K' Q' n i j h⟩ :
    RingQuot (QOU.Hecke.HeckeRel K Q n) →ₐ[K] QOU.Hecke.IwahoriHecke K' Q' n).toRingHom

variable (hQ : ι Q = Q')

theorem baseHom_σ (i : Fin n) : baseHom ι Q Q' hQ (QOU.Hecke.IwahoriHecke.σ K Q n i)
    = QOU.Hecke.IwahoriHecke.σ K' Q' n i := by
  letI : Algebra K (QOU.Hecke.IwahoriHecke K' Q' n) :=
    ((algebraMap K' (QOU.Hecke.IwahoriHecke K' Q' n)).comp ι).toAlgebra'
      fun c x => Algebra.commutes (ι c) x
  exact (RingQuot.liftAlgHom_mkAlgHom_apply K _ _ _).trans (FreeAlgebra.lift_ι_apply _ _)

theorem baseHom_smul (c : K) (x : QOU.Hecke.IwahoriHecke K Q n) :
    baseHom ι Q Q' hQ (c • x) = ι c • baseHom ι Q Q' hQ x := by
  letI : Algebra K (QOU.Hecke.IwahoriHecke K' Q' n) :=
    ((algebraMap K' (QOU.Hecke.IwahoriHecke K' Q' n)).comp ι).toAlgebra'
      fun c x => Algebra.commutes (ι c) x
  rw [Algebra.smul_def (ι c)]
  rw [Algebra.smul_def c, map_mul]
  congr 1
  exact AlgHom.commutes (RingQuot.liftAlgHom K _ : RingQuot (QOU.Hecke.HeckeRel K Q n) →ₐ[K]
    QOU.Hecke.IwahoriHecke K' Q' n) c

theorem baseHom_Tw (w : Perm (Fin (n + 1))) : baseHom ι Q Q' hQ (Tw K Q n w) = Tw K' Q' n w := by
  have h : ∀ (ω : List (Fin n)) (x : QOU.Hecke.IwahoriHecke K Q n),
      baseHom ι Q Q' hQ (ω.foldl (fun h i => QOU.Hecke.IwahoriHecke.σ K Q n i * h) x)
        = ω.foldl (fun h i => QOU.Hecke.IwahoriHecke.σ K' Q' n i * h) (baseHom ι Q Q' hQ x) := by
    intro ω
    induction ω with
    | nil => exact fun _ => rfl
    | cons i ω ih => intro x; rw [List.foldl_cons, ih, map_mul, baseHom_σ, List.foldl_cons]
  rw [Tw, TwOf, h, map_one]
  rfl

/-- **The change of base ring sends the Murphy basis to the Murphy basis.** -/
theorem baseHom_murphyBasis [Invertible Q] [Invertible Q'] (x : MurphyIndex (n + 1)) :
    baseHom ι Q Q' hQ (murphyBasis (n := n) K Q x) = murphyBasis (n := n) K' Q' x := by
  rw [murphyBasis_apply, murphyBasis_apply, murphyStarFamily, murphyStarFamily, mStar, mStar,
    hstar_Tw, hstar_Tw, map_mul, map_mul, baseHom_Tw, baseHom_Tw]
  congr 2
  rw [xComp, xComp, QOU.BraidKnot.HeckeMurphy.murphySum, QOU.BraidKnot.HeckeMurphy.murphySum,
    map_sum]
  exact Finset.sum_congr rfl fun w _ => baseHom_Tw ι Q Q' hQ w

include hQ in
/-- **The form of a cell module is compatible with a change of base ring.** -/
theorem form_base [Invertible Q] [Invertible Q'] (l : Shape n) (t s : Tab l) :
    (murphyDatum K' Q').form l t s = ι ((murphyDatum K Q).form l t s) :=
  (murphyDatum K Q).form_map (murphyDatum K' Q') ι (baseHom ι Q Q' hQ) (baseHom_smul ι Q Q' hQ)
    (baseHom_murphyBasis ι Q Q' hQ) l t s

end BaseChange

end QOU.BraidKnot.HeckeCellDatum
