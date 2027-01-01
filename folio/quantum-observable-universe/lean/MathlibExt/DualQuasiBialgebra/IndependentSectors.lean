import MathlibExt.DualQuasiBialgebra.LinearTensor
import MathlibExt.StrandsSplit
import Mathlib.LinearAlgebra.FreeModule.PID
import Mathlib.LinearAlgebra.TensorProduct.Basis
import Mathlib.RingTheory.Bialgebra.TensorProduct
import Mathlib.RingTheory.Flat.Basic

/-!
# Sectors of a bialgebra with several quotients

`H` is a bialgebra over a commutative ring `R`, with a family of maps of bialgebras `p i : H → A i`. A comodule of `H` is
trivial along `p i` if it becomes a trivial comodule of `A i`.

* `Independent p`: a vector of a comodule that is invariant along every `p i` is invariant. The projections of a product
  of bialgebras to its factors are independent (`Independent.prod`).
* `Sector p I`: the finite free comodules that are trivial along `p i` for every `i` outside the set `I`.
* `separated_of_independent`: if `I` and `J` have no common element, then `R` a principal ideal domain and `H` flat give
  that strands of the sector of `I` are separated from strands of the sector of `J`: every map between words passes through
  the unit object, in one way.
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory MathlibExt.StrandsSplit

namespace DualQuasiBialgebra

/-! ### Invariant vectors -/

section Trivial

variable {R H A V W : Type*} [CommRing R] [Ring H] [Bialgebra R H] [Ring A] [Bialgebra R A] [AddCommGroup V] [Module R V]
  [AddCommGroup W] [Module R W]

/-- The vector `v` is invariant along `p`. -/
def Coaction.InvariantAlong (X : Coaction R H V) (p : H →ₐc[R] A) (v : V) : Prop :=
  TensorProduct.map .id (p : H →ₗ[R] A) (X.ρ v) = v ⊗ₜ[R] (1 : A)

end Trivial

namespace Comod

universe u w w' x

variable {R : Type u} {H : Type w} [CommRing R] [Ring H] [Bialgebra R H] {A : Type w'} [Ring A] [Bialgebra R A]

/-- Every vector of `X` is invariant along `p`. -/
def TrivialAlong (p : H →ₐc[R] A) (X : Comod (ofBialgebra R H)) : Prop := ∀ v, X.coaction.InvariantAlong p v

theorem trivialAlong_unit (p : H →ₐc[R] A) : TrivialAlong p (𝟙_ (Comod (ofBialgebra R H))) := fun r =>
  (TensorProduct.map_tmul _ _ r (1 : H)).trans (congrArg (r ⊗ₜ[R] ·) (map_one p))

theorem TrivialAlong.tensor {p : H →ₐc[R] A} {X Y : Comod (ofBialgebra R H)} (hX : TrivialAlong p X)
    (hY : TrivialAlong p Y) : TrivialAlong p (X ⊗ Y) := by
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
    (g := (TensorProduct.mk R (X.carrier ⊗[R] Y.carrier) A).flip 1) (TensorProduct.ext' fun x y => ?_) v
  refine (key (X.coaction.ρ x) (Y.coaction.ρ y)).trans ?_
  rw [hX x, hY y]
  exact congrArg ((x ⊗ₜ[R] y) ⊗ₜ[R] ·) (_root_.mul_one (1 : A))

/-- A map out of a comodule that is trivial along `p` has values that are invariant along `p`. -/
theorem TrivialAlong.map {p : H →ₐc[R] A} {X Y : Comod (ofBialgebra R H)} (hX : TrivialAlong p X) (f : X ⟶ Y)
    (x : X.carrier) : Y.coaction.InvariantAlong p (f.lin x) := by
  have h : Y.coaction.ρ (f.lin x) = TensorProduct.map f.lin .id (X.coaction.ρ x) := LinearMap.congr_fun (hom_comm f) x
  have h1 := congrArg (TensorProduct.map f.lin .id) (hX x)
  rw [map_map_apply] at h1
  rw [Coaction.InvariantAlong, h, map_map_apply]
  exact h1

variable (R H) in
/-- A bialgebra with a map of bialgebras from `H`. -/
structure Quotient where
  /-- The bialgebra. -/
  carrier : Type x
  [ring : Ring carrier]
  [bialgebra : Bialgebra R carrier]
  /-- The map. -/
  map : H →ₐc[R] carrier

attribute [instance] Quotient.ring Quotient.bialgebra

section Sectors

variable {ι : Type*} (p : ι → Quotient.{u, w, x} R H)

/-- The maps `p i` are independent: a vector of a comodule that is invariant along each of them is invariant. -/
def Independent : Prop := ∀ (X : Comod (ofBialgebra R H)) (v : X.carrier),
  (∀ i, X.coaction.InvariantAlong (p i).map v) → X.coaction.ρ v = v ⊗ₜ[R] (1 : H)

/-- **The sector of a set `I` of factors**: finite free comodules that are trivial along every factor outside `I`. -/
structure Sector (I : Set ι) (X : Comod (ofBialgebra R H)) : Prop where
  finite : Module.Finite R X.carrier
  free : Module.Free R X.carrier
  trivial : ∀ i, i ∉ I → TrivialAlong (p i).map X

variable {p}

theorem Sector.words {I : Set ι} {S : Comod (ofBialgebra R H) → Prop} (hS : ∀ X, S X → Sector p I X)
    {X : Comod (ofBialgebra R H)} (h : Words S X) : Sector p I X := by
  induction h with
  | vacuum => exact ⟨inferInstanceAs (Module.Finite R R), inferInstanceAs (Module.Free R R), fun i _ => trivialAlong_unit (p i).map⟩
  | gen h => exact hS _ h
  | @tensor X Y _ _ hX hY =>
    have := hX.finite; have := hY.finite; have := hX.free; have := hY.free
    exact ⟨inferInstanceAs (Module.Finite R (X.carrier ⊗[R] Y.carrier)),
      inferInstanceAs (Module.Free R (X.carrier ⊗[R] Y.carrier)), fun i hi => (hX.trivial i hi).tensor (hY.trivial i hi)⟩

/-- The invariant vectors of `Y`. -/
def invariants (Y : Comod (ofBialgebra R H)) : Submodule R Y.carrier :=
  LinearMap.eqLocus Y.coaction.ρ ((TensorProduct.mk R Y.carrier H).flip 1)

/-- An invariant vector is a map from the unit object. -/
noncomputable def invariantsEquiv (Y : Comod (ofBialgebra R H)) :
    invariants Y ≃ₗ[R] (𝟙_ (Comod (ofBialgebra R H)) ⟶ Y) where
  toFun y := homMk (LinearMap.toSpanSingleton R Y.carrier y.1) (LinearMap.ext_ring (by
    refine (congrArg Y.coaction.ρ (one_smul R y.1)).trans ((show Y.coaction.ρ y.1 = y.1 ⊗ₜ[R] (1 : H) from y.2).trans ?_)
    exact (congrArg (· ⊗ₜ[R] (1 : H)) (one_smul R y.1)).symm))
  invFun f := ⟨f.lin (1 : R), LinearMap.congr_fun (hom_comm f) (1 : R)⟩
  map_add' y y' := Hom.ext (LinearMap.ext_ring (smul_add (1 : R) y.1 y'.1))
  map_smul' c y := Hom.ext (LinearMap.ext_ring (smul_comm (1 : R) c y.1))
  left_inv y := Subtype.ext (one_smul R y.1)
  right_inv f := Hom.ext (LinearMap.ext_ring (one_smul R (f.lin (1 : R))))

/-- **Separated sectors.** If every map `X ⟶ Y` has invariant values, `Y` is finite free, `R` is a principal ideal domain
and `H` is flat, then every map `X ⟶ Y` passes through the unit object, in one way. -/
theorem throughVacuum_bijective [IsDomain R] [IsPrincipalIdealRing R] [Module.Flat R H] {X Y : Comod (ofBialgebra R H)}
    [Module.Finite R Y.carrier] [Module.Free R Y.carrier]
    (h : ∀ (f : X ⟶ Y) (x : X.carrier), Y.coaction.ρ (f.lin x) = f.lin x ⊗ₜ[R] (1 : H)) :
    Function.Bijective (throughVacuum R X Y) := by
  let b := Module.Free.chooseBasis R (invariants Y)
  let c := b.map (invariantsEquiv Y)
  have hc : ∀ (k) (r : R), (c k).lin r = r • (b k).1 := fun k r => by rw [Module.Basis.map_apply]; rfl
  constructor
  · refine (injective_iff_map_eq_zero _).2 fun t ht => ?_
    obtain ⟨g, rfl⟩ := TensorProduct.eq_repr_basis_right c t
    have hg : ∀ x, ∑ k, (g k).lin x • b k = 0 := fun x => by
      refine Subtype.ext ?_
      have h1 := LinearMap.congr_fun (congrArg Hom.lin ht) x
      rw [Finsupp.sum_fintype g (fun k m => m ⊗ₜ[R] c k) (fun k => TensorProduct.zero_tmul _ _), map_sum] at h1
      refine .trans ?_ h1
      rw [Submodule.coe_sum]
      refine .trans (Finset.sum_congr rfl fun k _ => (hc k _).symm) ?_
      exact ((congrArg (fun z : X.carrier →ₗ[R] Y.carrier => z x) (map_sum (linHom X Y)
        (fun k => throughVacuum R X Y (g k ⊗ₜ[R] c k)) Finset.univ)).trans (LinearMap.sum_apply _ _ _)).symm
    have h0 : g = 0 := Finsupp.ext fun k => Hom.ext (LinearMap.ext fun x =>
      Fintype.linearIndependent_iff.1 b.linearIndependent _ (hg x) k)
    rw [h0, Finsupp.sum_zero_index]
  · intro f
    let f' : X.carrier →ₗ[R] invariants Y := f.lin.codRestrict _ (h f)
    have hinj : Function.Injective (TensorProduct.map (invariants Y).subtype (.id : H →ₗ[R] H)) :=
      Module.Flat.rTensor_preserves_injective_linearMap (M := H) _ (Submodule.subtype_injective _)
    have hf' : ∀ x, TensorProduct.map f' .id (X.coaction.ρ x) = f' x ⊗ₜ[R] (1 : H) := fun x => hinj (by
      rw [map_map_apply]
      exact (LinearMap.congr_fun (hom_comm f) x).symm.trans (h f x))
    let g : ∀ k, X ⟶ 𝟙_ (Comod (ofBialgebra R H)) := fun k => homMk (b.coord k ∘ₗ f') (LinearMap.ext fun x => by
      have h1 := congrArg (TensorProduct.map (b.coord k) (.id : H →ₗ[R] H)) (hf' x)
      rw [map_map_apply] at h1
      exact h1.symm)
    refine ⟨∑ k, g k ⊗ₜ[R] c k, Hom.ext (LinearMap.ext fun x => ?_)⟩
    rw [map_sum]
    refine (congrArg (fun z : X.carrier →ₗ[R] Y.carrier => z x) (map_sum (linHom X Y) _ _)).trans
      ((LinearMap.sum_apply _ _ _).trans ?_)
    refine (Finset.sum_congr rfl fun k _ => hc k _).trans ?_
    have h2 := congrArg Subtype.val (b.sum_repr (f' x))
    rw [Submodule.coe_sum] at h2
    exact h2

/-- **Strands of different sectors are separated by the unit object.** -/
theorem separated_of_independent [IsDomain R] [IsPrincipalIdealRing R] [Module.Flat R H] (hp : Independent p)
    {I J : Set ι} (hIJ : Disjoint I J) {S T : Comod (ofBialgebra R H) → Prop} (hS : ∀ X, S X → Sector p I X)
    (hT : ∀ X, T X → Sector p J X) : Separated R S T := by
  intro X Y hX hY
  have hX := Sector.words hS hX
  have hY := Sector.words hT hY
  have := hY.finite; have := hY.free
  refine throughVacuum_bijective fun f x => hp Y _ fun i => ?_
  by_cases hi : i ∈ I
  · exact hY.trivial i (fun hj => Set.disjoint_left.1 hIJ hi hj) _
  · exact (hX.trivial i hi).map f x

end Sectors

/-! ### Products -/

section Product

variable {K : Type w'} [Ring K] [Bialgebra R K] {P : Type*} [Ring P] [Bialgebra R P]

/-- The comodule `X` of `H`, seen over `A` along `p`. -/
noncomputable def along (p : H →ₐc[R] A) (X : Comod (ofBialgebra R H)) : Comod (ofBialgebra R A) where
  carrier := X.carrier
  coaction := X.coaction.push (p : H →ₗc[R] A)

/-- A quotient of a quotient. -/
def Quotient.comp (p : Quotient.{u, w', x} R K) (q : H →ₐc[R] K) : Quotient.{u, w, x} R H := ⟨p.carrier, p.map.comp q⟩

/-- **Independent families of two quotients are independent together**, if the two quotients determine the coproduct: a
linear map `s` recovers `z` from `q₁ z₁ ⊗ q₂ z₂`. -/
theorem Independent.sum {ι κ : Type*} {p : ι → Quotient.{u, w, x} R H} {p' : κ → Quotient.{u, w', x} R K}
    (hp : Independent p) (hp' : Independent p') (q : P →ₐc[R] H) (q' : P →ₐc[R] K) (s : H ⊗[R] K →ₗ[R] P)
    (hs : ∀ z, s (TensorProduct.map (q : P →ₗ[R] H) (q' : P →ₗ[R] K) (Coalgebra.comul z)) = z) :
    Independent (Sum.elim (fun i => (p i).comp q) (fun j => (p' j).comp q')) := by
  intro X v hv
  have h1 : TensorProduct.map .id (q : P →ₗ[R] H) (X.coaction.ρ v) = v ⊗ₜ[R] (1 : H) :=
    hp (along q X) v fun i => (map_map_apply _ _ _ _ _).trans (hv (.inl i))
  have h2 : TensorProduct.map .id (q' : P →ₗ[R] K) (X.coaction.ρ v) = v ⊗ₜ[R] (1 : K) :=
    hp' (along q' X) v fun j => (map_map_apply _ _ _ _ _).trans (hv (.inr j))
  have h3 : ∀ t : X.carrier ⊗[R] P, TensorProduct.assoc R X.carrier H K (TensorProduct.map
      (TensorProduct.map .id (q : P →ₗ[R] H) ∘ₗ X.coaction.ρ) .id (TensorProduct.map .id (q' : P →ₗ[R] K) t)) =
        TensorProduct.map .id (TensorProduct.map (q : P →ₗ[R] H) (q' : P →ₗ[R] K))
          (TensorProduct.assoc R X.carrier P P (TensorProduct.map X.coaction.ρ .id t)) := fun t => by
    induction t with
    | add a b ha hb => simp only [map_add, ha, hb]
    | tmul x z =>
      change TensorProduct.assoc R X.carrier H K (TensorProduct.map .id (q : P →ₗ[R] H) (X.coaction.ρ x) ⊗ₜ[R] q' z) =
        TensorProduct.map .id (TensorProduct.map (q : P →ₗ[R] H) (q' : P →ₗ[R] K))
          (TensorProduct.assoc R X.carrier P P (X.coaction.ρ x ⊗ₜ[R] z))
      generalize X.coaction.ρ x = y
      induction y with
      | add a b ha hb => simp only [map_add, TensorProduct.add_tmul, ha, hb]
      | tmul x y => rfl
  have h4 := h3 (X.coaction.ρ v)
  rw [h2, X.coaction.coassoc, map_map_apply] at h4
  have h5 : TensorProduct.map .id s (TensorProduct.assoc R X.carrier H K (TensorProduct.map
      (TensorProduct.map .id (q : P →ₗ[R] H) ∘ₗ X.coaction.ρ) .id (v ⊗ₜ[R] (1 : K)))) = v ⊗ₜ[R] (1 : P) := by
    rw [TensorProduct.map_tmul, LinearMap.comp_apply, h1, LinearMap.id_apply, TensorProduct.assoc_tmul,
      TensorProduct.map_tmul, LinearMap.id_apply]
    refine congrArg (v ⊗ₜ[R] ·) (.trans ?_ (hs 1))
    rw [Bialgebra.comul_one]
    exact congrArg s (congrArg₂ (· ⊗ₜ[R] ·) (map_one q).symm (map_one q').symm)
  rw [h4, map_map_apply] at h5
  refine .trans ?_ h5
  have h6 : s ∘ₗ TensorProduct.map (q : P →ₗ[R] H) (q' : P →ₗ[R] K) ∘ₗ Coalgebra.comul = .id := LinearMap.ext hs
  exact ((LinearMap.congr_fun (congrArg (fun z => TensorProduct.map .id z) h6) _).trans
    (LinearMap.congr_fun TensorProduct.map_id _)).symm

/-- The identity is an independent family with one member. -/
theorem independent_id : Independent fun _ : Unit => (⟨H, BialgHom.id R H⟩ : Quotient.{u, w, w} R H) := fun _ _ h =>
  (LinearMap.congr_fun TensorProduct.map_id _).symm.trans (h ())

variable (R H K)

/-- The projection of `H ⊗ K` to `H`. -/
noncomputable def projL : H ⊗[R] K →ₐc[R] H :=
  ((Bialgebra.TensorProduct.rid R R H : H ⊗[R] R →ₐc[R] H)).comp
    (Bialgebra.TensorProduct.map (BialgHom.id R H) (Bialgebra.counitBialgHom R K))

/-- The projection of `H ⊗ K` to `K`. -/
noncomputable def projR : H ⊗[R] K →ₐc[R] K :=
  ((Bialgebra.TensorProduct.lid R K : R ⊗[R] K →ₐc[R] K)).comp
    (Bialgebra.TensorProduct.map (Bialgebra.counitBialgHom R H) (BialgHom.id R K))

variable {R H K}

theorem projL_tmul (h : H) (k : K) : projL R H K (h ⊗ₜ k) = Coalgebra.counit (R := R) k • h := rfl
theorem projR_tmul (h : H) (k : K) : projR R H K (h ⊗ₜ k) = Coalgebra.counit (R := R) h • k := rfl

/-- **The factors of a product are independent**: independent families on `H` and on `K` give one on `H ⊗ K`. -/
theorem Independent.prod {ι κ : Type*} {p : ι → Quotient.{u, w, x} R H} {p' : κ → Quotient.{u, w', x} R K}
    (hp : Independent p) (hp' : Independent p') :
    Independent (Sum.elim (fun i => (p i).comp (projL R H K)) (fun j => (p' j).comp (projR R H K))) :=
  hp.sum hp' _ _ .id fun z => by
    induction z with
    | add a b ha hb => simp only [map_add, ha, hb]
    | tmul h k =>
      have key : ∀ (x : H ⊗[R] H) (y : K ⊗[R] K), TensorProduct.map (projL R H K : H ⊗[R] K →ₗ[R] H)
          (projR R H K : H ⊗[R] K →ₗ[R] K)
          (TensorProduct.AlgebraTensorModule.tensorTensorTensorComm R R R R H H K K (x ⊗ₜ y)) =
            TensorProduct.rid R H (TensorProduct.map .id Coalgebra.counit x) ⊗ₜ[R]
              TensorProduct.lid R K (TensorProduct.map Coalgebra.counit .id y) := by
        intro x y
        induction x with
        | add _ _ h h' => simp only [map_add, TensorProduct.add_tmul, h, h']
        | tmul x x' =>
          induction y with
          | add _ _ h h' => simp only [map_add, TensorProduct.tmul_add, h, h']
          | tmul y y' =>
            refine (congrArg₂ (· ⊗ₜ[R] ·) (projL_tmul x y) (projR_tmul x' y')).trans ?_
            change (Coalgebra.counit (R := R) y • x) ⊗ₜ[R] (Coalgebra.counit (R := R) x' • y') =
              (Coalgebra.counit (R := R) x' • x) ⊗ₜ[R] (Coalgebra.counit (R := R) y • y')
            rw [TensorProduct.smul_tmul_smul, TensorProduct.smul_tmul_smul, mul_comm]
      have h1 : TensorProduct.map .id Coalgebra.counit (Coalgebra.comul (R := R) h) = h ⊗ₜ[R] (1 : R) :=
        Coalgebra.lTensor_counit_comul h
      have h2 : TensorProduct.map Coalgebra.counit .id (Coalgebra.comul (R := R) k) = (1 : R) ⊗ₜ[R] k :=
        Coalgebra.rTensor_counit_comul k
      rw [TensorProduct.comul_tmul]
      refine (key _ _).trans ?_
      rw [h1, h2, TensorProduct.rid_tmul, TensorProduct.lid_tmul, one_smul, one_smul]

end Product

end Comod

end DualQuasiBialgebra
