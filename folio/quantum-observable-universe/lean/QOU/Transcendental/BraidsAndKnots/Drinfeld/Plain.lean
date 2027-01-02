import QOU.BraidsAndKnots.AssociatorLaws.Twist
import QOU.Transcendental.BraidsAndKnots.AssociatorLaws.TranscendentalScale
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Linear

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The plain tensor structure on the category under `D_ℏ`

Bean `qou-tnz5`. The category `Obj` of `sl₂`-equivariant matrices between tensor words in `V = ℂ²`
carries, besides the structure `DH` built from an associator, the plain one: associativity and
symmetry are the relabellings of the tensor legs. `Plain` is `Obj` with that structure, a `ℂ`-linear
symmetric monoidal category with finite-dimensional spaces of morphisms.

* `infBraiding`: the `sl₂` block Casimir `t_{X,Y}` is an infinitesimal braiding of `Plain`.
* `infTwist`: the Casimir `Ω_X` is an infinitesimal twist of it.
* `rationalFamily`: the equivariant endomorphisms defined over `ℚ` form an `AlgebraicFamily ℚ`.

`Deformation.lean` shows that `D_ℏ` is the deformation of `Plain` along `ℏ t`.

-- Ref: [drinfeld1990] Leningrad Math. J. 1 (1990) 1419–1457, §2
-/

noncomputable section

namespace QOU.KZ.Drinfeld

open CategoryTheory MonoidalCategory Finset Obj QOU.KZ.AssociatorLaws QOU.KZ.BlockResidues

/-- The category `Obj` with the plain tensor structure. -/
def Plain : Type := Obj

namespace Plain

/-- Decides whether a leg `k` lies in a block and its relabelling lies in the relabelled block. -/
macro "legs" k:ident : tactic => `(tactic| first
  | exact iff_of_true (Finset.mem_map.2 ⟨$k, Finset.mem_univ _, rfl⟩)
      (Finset.mem_map.2 ⟨$k, Finset.mem_univ _, rfl⟩)
  | exact iff_of_true (Finset.mem_map.2 ⟨$k, Finset.mem_univ _, rfl⟩)
      (Finset.mem_map.2 ⟨Sum.inl $k, Finset.mem_univ _, rfl⟩)
  | exact iff_of_true (Finset.mem_map.2 ⟨$k, Finset.mem_univ _, rfl⟩)
      (Finset.mem_map.2 ⟨Sum.inr $k, Finset.mem_univ _, rfl⟩)
  | exact iff_of_true (Finset.mem_map.2 ⟨$k, Finset.mem_univ _, rfl⟩)
      (Finset.mem_map.2 ⟨Sum.inl $k, Finset.mem_map.2 ⟨$k, Finset.mem_univ _, rfl⟩, rfl⟩)
  | exact iff_of_true (Finset.mem_map.2 ⟨$k, Finset.mem_univ _, rfl⟩)
      (Finset.mem_map.2 ⟨Sum.inr $k, Finset.mem_map.2 ⟨$k, Finset.mem_univ _, rfl⟩, rfl⟩)
  | (refine iff_of_false (fun h => ?_) (fun h => ?_) <;>
      (obtain ⟨_, m, h⟩ := Finset.mem_map.1 h
       first
        | exact Sum.inl_ne_inr h
        | exact Sum.inr_ne_inl h
        | exact Sum.inl_ne_inr (Sum.inl.inj h)
        | exact Sum.inr_ne_inl (Sum.inl.inj h)
        | (obtain ⟨_, _, e⟩ := Finset.mem_map.1 m
           first
            | exact Sum.inl_ne_inr (Sum.inr.inj ((congrArg Sum.inr e).trans h))
            | exact Sum.inr_ne_inl (Sum.inr.inj ((congrArg Sum.inr e).trans h))))))

instance : Category Plain := inferInstanceAs (Category Obj)
instance : Preadditive Plain := inferInstanceAs (Preadditive Obj)
instance : Linear ℂ Plain := inferInstanceAs (Linear ℂ Obj)

instance (X Y : Plain) : Module.Finite ℂ (X ⟶ Y) :=
  inferInstanceAs (Module.Finite ℂ (equivSub X Y))

instance : MonoidalCategoryStruct Plain where
  tensorObj X Y := Obj.tensor X Y
  whiskerLeft X _ _ f := tensHom (𝟙 (X : Obj)) f
  whiskerRight f Y := tensHom f (𝟙 (Y : Obj))
  tensorHom f g := tensHom f g
  tensorUnit := Obj.unit
  associator X Y Z := reidxIso (assocLegs X Y Z)
  leftUnitor X := reidxIso (leftLegs X)
  rightUnitor X := reidxIso (rightLegs X)

instance : MonoidalCategory Plain :=
  MonoidalCategory.ofTensorHom
    (id_tensorHom_id := fun X Y => hom_ext (kron_one (α := Leaves X) (α' := Leaves Y)))
    (id_tensorHom := fun _ _ _ _ => rfl)
    (tensorHom_id := fun _ _ => rfl)
    (tensorHom_comp_tensorHom := fun f₁ f₂ g₁ g₂ => hom_ext (kron_mul g₁.1 g₂.1 f₁.1 f₂.1))
    (associator_naturality := fun f₁ f₂ f₃ => hom_ext (reidx_T3 f₁ f₂ f₃))
    (leftUnitor_naturality := fun f => hom_ext (leftUnitor_natural f))
    (rightUnitor_naturality := fun f => hom_ext (rightUnitor_natural f))
    (pentagon := fun W X Y Z => hom_ext (by
      change (kron (1 : EndL (Leaves W)) (reidx (assocLegs X Y Z)) *
        reidx (assocLegs W (tensor X Y) Z)) * kron (reidx (assocLegs W X Y))
          (1 : EndL (Leaves Z)) =
        reidx (assocLegs W X (tensor Y Z)) * reidx (assocLegs (tensor W X) Y Z)
      rw [one_kron_reidx, kron_reidx_one, reidx_mul, reidx_mul, reidx_mul]
      congr 1
      ext k; rcases k with ((k | k) | k) | k <;> rfl))
    (triangle := fun X Y => hom_ext (by
      change kron (1 : EndL (Leaves X)) (reidx (leftLegs Y)) * reidx (assocLegs X unit Y) =
        kron (reidx (rightLegs X)) (1 : EndL (Leaves Y))
      rw [one_kron_reidx, kron_reidx_one, reidx_mul]
      congr 1
      ext k; rcases k with (k | k) | k
      · rfl
      · exact k.elim
      · rfl))

instance : SymmetricCategory Plain where
  braiding X Y := reidxIso (swapLegs X Y)
  braiding_naturality_right X Y Z f := hom_ext (reidx_swap_kron (𝟙 (X : Obj)) f)
  braiding_naturality_left f Z := hom_ext (reidx_swap_kron f (𝟙 (Z : Obj)))
  hexagon_forward X Y Z := hom_ext (by
    change (reidx (assocLegs Y Z X) * reidx (swapLegs X (tensor Y Z))) * reidx (assocLegs X Y Z) =
      (kron (1 : EndL (Leaves Y)) (reidx (swapLegs X Z)) * reidx (assocLegs Y X Z)) *
        kron (reidx (swapLegs X Y)) (1 : EndL (Leaves Z))
    rw [one_kron_reidx, kron_reidx_one, reidx_mul, reidx_mul, reidx_mul, reidx_mul]
    congr 1
    ext k; rcases k with (k | k) | k <;> rfl)
  hexagon_reverse X Y Z := hom_ext (by
    change (reidx (assocLegs Z X Y).symm * reidx (swapLegs (tensor X Y) Z)) *
        reidx (assocLegs X Y Z).symm =
      (kron (reidx (swapLegs X Z)) (1 : EndL (Leaves Y)) * reidx (assocLegs X Z Y).symm) *
        kron (1 : EndL (Leaves X)) (reidx (swapLegs Y Z))
    rw [one_kron_reidx, kron_reidx_one, reidx_mul, reidx_mul, reidx_mul, reidx_mul]
    congr 1
    ext k; rcases k with k | (k | k) <;> rfl)
  symmetry X Y := hom_ext (by
    change reidx (swapLegs Y X) * reidx (swapLegs X Y) = 1
    rw [reidx_mul, ← reidx_refl]
    congr 1
    ext k; rcases k with k | k <;> rfl)

instance : MonoidalPreadditive Plain where
  whiskerLeft_zero := hom_ext (by
    ext y x; exact mul_zero _)
  zero_whiskerRight := hom_ext (by
    ext y x; exact zero_mul _)
  whiskerLeft_add f g := hom_ext (kron_add_right _ f.1 g.1)
  add_whiskerRight f g := hom_ext (kron_add_left f.1 g.1 _)

instance : MonoidalLinear ℂ Plain where
  whiskerLeft_smul _ _ _ r f := hom_ext (kron_smul_right r _ f.1)
  smul_whiskerRight r _ _ f _ := hom_ext (kron_smul_left r f.1 _)

/-- A block Casimir as an endomorphism. -/
def cas (X : Plain) (S T : Finset (Leaves X)) (h : Disjoint S T) : X ⟶ X :=
  ⟨tsl S T, fun a _ => by rw [ρ_eq_diag]; exact (commute_diag_tsl h a).eq⟩

/-- **The infinitesimal braiding of `Plain`**: the `sl₂` block Casimir `t_{X,Y}`. -/
def infBraiding : InfBraiding Plain where
  t X Y := End.of (cas (X ⊗ Y) (bL X Y) (bR X Y) (disj_bLR X Y))
  natural f g := hom_ext (intertwine_tsl (kron f.1 g.1)
    (fun a ha => by
      rw [blk_bL, blk_bL, kron_mul, kron_mul, f.2 a ha]
      exact congrArg (kron _) (congrArg Subtype.val
        ((Category.id_comp g).trans (Category.comp_id g).symm)))
    (fun a ha => by
      rw [blk_bR, blk_bR, kron_mul, kron_mul, g.2 a ha]
      exact congrArg (kron · _) (congrArg Subtype.val
        ((Category.id_comp f).trans (Category.comp_id f).symm)))).symm
  symm X Y := ((conj_eq_iff _ _ _).2 (hom_ext (by
    change reidx (swapLegs X Y) * tsl (bL X Y) (bR X Y) =
      tsl (bL Y X) (bR Y X) * reidx (swapLegs X Y)
    rw [tsl_comm (disj_bLR Y X)]
    exact reidx_tsl_of_mem _ (by rintro (k | k) <;> legs k) (by rintro (k | k) <;> legs k)))).symm
  tensor_left X Y Z := by
    have h13 : End.of (cas ((X ⊗ Y) ⊗ Z) _ _ (disj_blkXZ X Y Z)) = conj (whiskerRightIso (β_ X Y) Z ≪≫ α_ Y X Z)
        (End.of (Y ◁ (cas (X ⊗ Z) (bL X Z) (bR X Z) (disj_bLR X Z)))) :=
      (conj_eq_iff _ _ _).2 (hom_ext (by
        change (reidx (assocLegs Y X Z) * kron (reidx (swapLegs X Y)) (1 : EndL (Leaves Z))) *
            tsl (blkX X Y Z) (blkZ X Y Z) = kron (1 : EndL (Leaves Y)) (tsl (bL X Z) (bR X Z)) *
              (reidx (assocLegs Y X Z) * kron (reidx (swapLegs X Y)) (1 : EndL (Leaves Z)))
        rw [kron_reidx_one, reidx_mul, one_kron_tsl]
        exact reidx_tsl_of_mem _ (by rintro ((k | k) | k) <;> legs k)
          (by rintro ((k | k) | k) <;> legs k)))
    have h23 : End.of (cas ((X ⊗ Y) ⊗ Z) _ _ (disj_blkYZ X Y Z)) = conj (α_ X Y Z)
        (End.of (X ◁ (cas (Y ⊗ Z) (bL Y Z) (bR Y Z) (disj_bLR Y Z)))) :=
      (conj_eq_iff _ _ _).2 (hom_ext (by
        change reidx (assocLegs X Y Z) * tsl (blkY X Y Z) (blkZ X Y Z) =
          kron (1 : EndL (Leaves X)) (tsl (bL Y Z) (bR Y Z)) * reidx (assocLegs X Y Z)
        rw [one_kron_tsl]
        exact reidx_tsl_of_mem _ (by rintro ((k | k) | k) <;> legs k)
          (by rintro ((k | k) | k) <;> legs k)))
    refine Eq.trans (End.ext (hom_ext ?_)) (congrArg₂ (· + ·) h13 h23)
    change tsl (bL (tensor X Y) Z) (bR (tensor X Y) Z) =
      tsl (blkX X Y Z) (blkZ X Y Z) + tsl (blkY X Y Z) (blkZ X Y Z)
    rw [← tsl_union_left (disj_blkXY X Y Z)]
    congr 1
    ext k; rcases k with (k | k) | k <;> simp [bL, blkX, blkY]

/-- **The infinitesimal twist of `Plain`**: the Casimir `Ω_X` of the diagonal action. -/
def infTwist : InfTwist infBraiding where
  c X := End.of (⟨tsl (univ : Finset (Leaves X)) univ, fun a ha => by
    rw [ρ_eq_diag]; exact (tsl_univ_comm_diag a ha).symm.eq⟩ : X ⟶ X)
  natural f := hom_ext (intertwine_tsl f.1
    (fun a ha => by rw [blk_univ, blk_univ, ← ρ_eq_diag, ← ρ_eq_diag, f.2 a ha])
    (fun a ha => by rw [blk_univ, blk_univ, ← ρ_eq_diag, ← ρ_eq_diag, f.2 a ha]))
  tensor X Y := End.ext (hom_ext (by
    have h : (univ : Finset (Leaves (tensor X Y))) = bL X Y ∪ bR X Y := by
      ext k; rcases k with k | k <;> simp [bL, bR]
    change tsl (univ : Finset (Leaves (tensor X Y))) univ =
      kron (tsl univ univ) (1 : EndL (Leaves Y)) + kron (1 : EndL (Leaves X)) (tsl univ univ) +
        (tsl (bL X Y) (bR X Y) + tsl (bL X Y) (bR X Y))
    rw [h, tsl_union_self (disj_bLR X Y), kron_tsl_one, one_kron_tsl]
    rfl))

/-- The underlying matrix, as a map of algebras. -/
def val (X : Plain) : End X →ₐ[ℂ] EndL (Leaves X) where
  toFun f := f.asHom.1
  map_one' := rfl
  map_mul' _ _ := rfl
  map_zero' := rfl
  map_add' _ _ := rfl
  commutes' r := (Algebra.algebraMap_eq_smul_one r).symm

open Polynomial in
/-- The equivariant endomorphisms defined over `ℚ`. -/
def rationalFamily : AlgebraicFamily ℚ infBraiding where
  S X :=
    { carrier := {f | ∃ M, f.asHom.1 = (Algebra.ofId ℚ ℂ).mapMatrix M}
      add_mem' := by
        rintro f g ⟨M, hM⟩ ⟨N, hN⟩
        exact ⟨M + N, (congrArg₂ (· + ·) hM hN).trans (map_add _ M N).symm⟩
      zero_mem' := ⟨0, (map_zero _).symm⟩
      neg_mem' := by
        rintro f ⟨M, hM⟩
        exact ⟨-M, (congrArg (-·) hM).trans (map_neg _ M).symm⟩ }
  algebraic := by
    rintro X f ⟨M, hM⟩
    obtain ⟨p, hp, h⟩ := Algebra.IsAlgebraic.isAlgebraic (R := ℚ) M
    refine ⟨p, hp, End.ext (Subtype.val_injective ?_)⟩
    change val X (aeval f _) = val X 0
    rw [← aeval_algHom_apply, map_zero, aeval_map_algebraMap]
    rw [show val X f = (Algebra.ofId ℚ ℂ).mapMatrix M from hM, aeval_algHom_apply, h, map_zero]
  t_mem X Y := by
    refine ⟨(1 / 2 : ℚ) • ((2 : ℤ) • tBZ 2 (bL X Y) (bR X Y) -
      (((bL X Y).card * (bR X Y).card : ℕ) : ℤ) • 1).map (Int.cast : ℤ → ℚ), ?_⟩
    change tsl (bL X Y) (bR X Y) = _
    have h := smul_tsl_eq (c := 1) (disj_bLR X Y)
    rw [one_smul] at h
    rw [h]
    ext y x
    simp [RingHom.mapMatrix_apply, Rat.smul_def]
  right_mem := by
    rintro X Z f ⟨M, hM⟩
    refine ⟨kron M 1, ?_⟩
    change kron f.asHom.1 (1 : EndL (Leaves Z)) = _
    rw [hM, ← map_one (Algebra.ofId ℚ ℂ).mapMatrix]
    ext y x
    exact (map_mul (Algebra.ofId ℚ ℂ) _ _).symm
  left_mem := by
    rintro W X f ⟨M, hM⟩
    refine ⟨kron 1 M, ?_⟩
    change kron (1 : EndL (Leaves W)) f.asHom.1 = _
    rw [hM, ← map_one (Algebra.ofId ℚ ℂ).mapMatrix]
    ext y x
    exact (map_mul (Algebra.ofId ℚ ℂ) _ _).symm
  assoc_mem := by
    rintro X Y Z f ⟨M, hM⟩
    refine ⟨M.submatrix (· ∘ (assocLegs X Y Z).symm) (· ∘ (assocLegs X Y Z).symm), ?_⟩
    change (reidx (assocLegs X Y Z).symm * f.asHom.1) * reidx (assocLegs X Y Z) = _
    rw [hM]; ext y x
    rw [mul_reidx_apply, reidx_mul_apply]; rfl

end Plain

end QOU.KZ.Drinfeld
