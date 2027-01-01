import MathlibExt.DualQuasiBialgebra.IndependentSectors
import MathlibExt.DualQuasiBialgebra.LineStrand
import MathlibExt.DualQuasiBialgebra.DualComodule

/-!
# Degrees of comodules along a map to a commutative quotient

`p : H → A` is a map of bialgebras. A comodule of `H` has degree `a ∈ A` along `p` if, seen over `A`, every vector `v` has the
coaction `v ⊗ a`. For `a = 1` this is `TrivialAlong p`. If `p` is the quotient that belongs to a central subgroup, the degree is
the character by which that subgroup acts.

* `DegreeAlong.unit`, `DegreeAlong.tensor`, `DegreeAlong.dual`, `DegreeAlong.of_iso`, `degree_along`, `degree_line`: degrees of
  the unit object, of products, duals, isomorphic comodules, comodules of a factor, and lines.
* `DegreeAlong.hom_eq_zero`: there is no map but zero between comodules whose degrees are told apart by a linear functional.
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory DualQuasiBialgebra.DualComodule

namespace DualQuasiBialgebra.Comod

universe u w w' x

variable {R : Type u} {H : Type w} [CommRing R] [Ring H] [Bialgebra R H] {A : Type w'} [Ring A] [Bialgebra R A]

/-- Every vector of `X` has the coaction `v ⊗ a` along `p`. -/
def DegreeAlong (p : H →ₐc[R] A) (a : A) (X : Comod (ofBialgebra R H)) : Prop :=
  ∀ v, TensorProduct.map .id (p : H →ₗ[R] A) (X.coaction.ρ v) = v ⊗ₜ[R] a

variable {p : H →ₐc[R] A} {a b : A} {X Y : Comod (ofBialgebra R H)}

theorem DegreeAlong.unit (p : H →ₐc[R] A) : DegreeAlong p 1 (𝟙_ (Comod (ofBialgebra R H))) := trivialAlong_unit p

theorem DegreeAlong.tensor (hX : DegreeAlong p a X) (hY : DegreeAlong p b Y) : DegreeAlong p (a * b) (X ⊗ Y) := by
  have key : ∀ (s : X.carrier ⊗[R] H) (t : Y.carrier ⊗[R] H),
      TensorProduct.map .id (p : H →ₗ[R] A) (TensorProduct.map .id (LinearMap.mul' R H)
        (TensorProduct.tensorTensorTensorComm R X.carrier H Y.carrier H (s ⊗ₜ[R] t))) =
      TensorProduct.map .id (LinearMap.mul' R A) (TensorProduct.tensorTensorTensorComm R X.carrier A Y.carrier A
        (TensorProduct.map .id (p : H →ₗ[R] A) s ⊗ₜ[R] TensorProduct.map .id (p : H →ₗ[R] A) t)) := by
    intro s t
    induction s with
    | add a b ha hb => simp only [map_add, TensorProduct.add_tmul, ha, hb]
    | tmul x h =>
      induction t with
      | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, ha, hb]
      | tmul y k => exact congrArg ((x ⊗ₜ[R] y) ⊗ₜ[R] ·) (map_mul p h k)
  intro v
  refine LinearMap.congr_fun (f := TensorProduct.map .id (p : H →ₗ[R] A) ∘ₗ (X ⊗ Y).coaction.ρ)
    (g := (TensorProduct.mk R (X.carrier ⊗[R] Y.carrier) A).flip (a * b)) (TensorProduct.ext' fun x y => ?_) v
  refine (key (X.coaction.ρ x) (Y.coaction.ρ y)).trans ?_
  rw [hX x, hY y]
  rfl

/-- The image of a comodule of degree `a` has degree `a`. -/
theorem DegreeAlong.map (hX : DegreeAlong p a X) (f : X ⟶ Y) (x : X.carrier) :
    TensorProduct.map .id (p : H →ₗ[R] A) (Y.coaction.ρ (f.lin x)) = f.lin x ⊗ₜ[R] a := by
  have h : Y.coaction.ρ (f.lin x) = TensorProduct.map f.lin .id (X.coaction.ρ x) := LinearMap.congr_fun (hom_comm f) x
  have h1 := congrArg (TensorProduct.map f.lin .id) (hX x)
  rw [map_map_apply] at h1
  rw [h, map_map_apply]
  exact h1

theorem DegreeAlong.of_iso (hX : DegreeAlong p a X) (i : X ≅ Y) : DegreeAlong p a Y := fun y => by
  have h := hX.map i.hom (i.inv.lin y)
  have e : i.hom.lin (i.inv.lin y) = y := LinearMap.congr_fun (congrArg Hom.lin i.inv_hom_id) y
  rwa [e] at h

/-- **There is no map between comodules of different degrees**, if a linear functional tells the degrees apart. -/
theorem DegreeAlong.hom_eq_zero (hX : DegreeAlong p a X) (hY : DegreeAlong p b Y) (φ : A →ₗ[R] R) (ha : φ a = 1)
    (hb : φ b = 0) (f : X ⟶ Y) : f = 0 := by
  refine Hom.ext (LinearMap.ext fun x => ?_)
  have h := congrArg (fun t => TensorProduct.rid R Y.carrier (TensorProduct.map .id φ t)) ((hX.map f x).symm.trans (hY _))
  simp only [TensorProduct.map_tmul, LinearMap.id_apply, TensorProduct.rid_tmul, ha, hb, one_smul, zero_smul] at h
  exact h

/-- The degree of a comodule of a factor. -/
theorem degree_along {K : Type x} [Ring K] [Bialgebra R K] (i : K →ₐc[R] H) (c : K →ₐc[R] A) (h : ∀ k, p (i k) = c k)
    {Z : Comod (ofBialgebra R K)} (hZ : DegreeAlong c a Z) : DegreeAlong p a (along i Z) := fun v => by
  refine .trans ?_ (hZ v)
  change TensorProduct.map .id (p : H →ₗ[R] A) (TensorProduct.map .id (i : K →ₗ[R] H) (Z.coaction.ρ v)) = _
  rw [map_map_apply]
  exact congrArg (fun g => TensorProduct.map .id g (Z.coaction.ρ v)) (LinearMap.ext h)

/-- The degree along a composition. -/
theorem DegreeAlong.comp {A' : Type*} [Ring A'] [Bialgebra R A'] (hX : DegreeAlong p a X) (m : A →ₐc[R] A') :
    DegreeAlong (m.comp p) (m a) X := fun v => by
  have h := congrArg (TensorProduct.map .id (m : A →ₗ[R] A')) (hX v)
  rw [map_map_apply] at h
  exact h

/-- The degree of a line. -/
theorem degree_line {g : H} (hg : IsGroupLikeElem R g) (h : p g = a) : DegreeAlong p a (lineOf hg) := fun v =>
  congrArg (v ⊗ₜ[R] ·) h

/-- **The degree of a dual is the inverse.** -/
theorem DegreeAlong.dual (hX : DegreeAlong p a X) {S : H →ₗ[R] H} (hS : IsAntipode R S) {n : ℕ} (e : Fin n → X.carrier)
    (e' : Fin n → X.carrier →ₗ[R] R) (he : ∀ v, ∑ k, e' k v • e k = v) (hb : b * a = 1) :
    DegreeAlong p b (Comod.dual hS X e e' he) := by
  intro (f : X.carrier →ₗ[R] R)
  have key : ∀ v, p (pairS S f (X.coaction.ρ v)) = f v • b := by
    intro v
    let Φ : X.carrier ⊗[R] (H ⊗[R] H) →ₗ[R] A := TensorProduct.lift ((LinearMap.lsmul R A ∘ₗ f).compr₂ .id) ∘ₗ
      TensorProduct.map .id (LinearMap.mul' R A ∘ₗ TensorProduct.map (p : H →ₗ[R] A) ((p : H →ₗ[R] A) ∘ₗ S))
    have hl : ∀ t : X.carrier ⊗[R] H, Φ (TensorProduct.assoc R _ _ _ (TensorProduct.map X.coaction.ρ .id t)) =
        a * p (pairS S f t) := by
      intro t
      induction t with
      | add s t hs ht => simp only [map_add, hs, ht, mul_add]
      | tmul w k =>
        have h1 : ∀ s : X.carrier ⊗[R] H, Φ (TensorProduct.assoc R _ _ _ (s ⊗ₜ[R] k)) =
            TensorProduct.lift ((LinearMap.lsmul R A ∘ₗ f).compr₂ .id) (TensorProduct.map .id (p : H →ₗ[R] A) s) * p (S k) := by
          intro s
          induction s with
          | add s t hs ht => simp only [map_add, TensorProduct.add_tmul, add_mul, hs, ht]
          | tmul x h => exact (smul_mul_assoc (f x) (p h) (p (S k))).symm
        refine (h1 (X.coaction.ρ w)).trans ?_
        rw [hX w, pairS_tmul, map_smul, mul_smul_comm]
        exact smul_mul_assoc (f w) a (p (S k))
    have hr : ∀ t : X.carrier ⊗[R] H, Φ (TensorProduct.map .id Coalgebra.comul t) =
        algebraMap R A (f (TensorProduct.rid R X.carrier (TensorProduct.map .id Coalgebra.counit t))) := by
      intro t
      induction t with
      | add s t hs ht => simp only [map_add, hs, ht]
      | tmul w k =>
        have h2 : ∀ s : H ⊗[R] H, LinearMap.mul' R A (TensorProduct.map (p : H →ₗ[R] A) ((p : H →ₗ[R] A) ∘ₗ S) s) =
            p (LinearMap.mul' R H (TensorProduct.map .id S s)) := by
          intro s
          induction s with
          | add s t hs ht => simp only [map_add, hs, ht]
          | tmul h k => exact (map_mul p h (S k)).symm
        change f w • LinearMap.mul' R A (TensorProduct.map (p : H →ₗ[R] A) ((p : H →ₗ[R] A) ∘ₗ S) (Coalgebra.comul k)) = _
        rw [h2, hS.right, AlgHomClass.commutes, TensorProduct.map_tmul, TensorProduct.rid_tmul, map_smul, smul_eq_mul,
          mul_comm, map_mul, ← Algebra.smul_def]
        rfl
    have h := (hl (X.coaction.ρ v)).symm.trans ((congrArg Φ (X.coaction.coassoc v)).trans (hr _))
    rw [X.coaction.rid_counit v] at h
    have h3 := congrArg (b * ·) h
    simp only [← mul_assoc, hb, _root_.one_mul] at h3
    rw [h3, Algebra.smul_def, Algebra.commutes]
  change TensorProduct.map .id (p : H →ₗ[R] A) (dualρ S e e' X.coaction f) = f ⊗ₜ[R] b
  rw [dualρ, LinearMap.sum_apply, map_sum]
  have h4 : ∀ k, TensorProduct.map .id (p : H →ₗ[R] A) ((TensorProduct.mk R (X.carrier →ₗ[R] R) H (e' k) ∘ₗ
      (pairS S).flip (X.coaction.ρ (e k))) f) = (f (e k) • e' k) ⊗ₜ[R] b := fun k =>
    (congrArg (e' k ⊗ₜ[R] ·) (key (e k))).trans (TensorProduct.smul_tmul _ _ _).symm
  rw [Finset.sum_congr rfl fun k _ => h4 k, ← TensorProduct.sum_tmul]
  refine congrArg (· ⊗ₜ[R] b) (LinearMap.ext fun v => ?_)
  rw [LinearMap.sum_apply]
  conv_rhs => rw [← he v]
  rw [map_sum]
  exact Finset.sum_congr rfl fun k _ => by rw [LinearMap.smul_apply, map_smul, smul_eq_mul, smul_eq_mul, mul_comm]

end DualQuasiBialgebra.Comod
