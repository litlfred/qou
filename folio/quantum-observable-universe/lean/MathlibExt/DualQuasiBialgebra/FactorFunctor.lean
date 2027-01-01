import MathlibExt.DualQuasiBialgebra.FactorStrand
import MathlibExt.DualQuasiBialgebra.Balanced
import MathlibExt.StrandTransport
import Mathlib.Algebra.Category.ModuleCat.EpiMono

/-!
# The comodules of a factor are a full subcategory

`i : K → P` is a map of bialgebras over a commutative ring. `alongFunctor i` sees a comodule of `K` as a comodule of `P`,
with the same module. It is a faithful linear monoidal functor, and it is full if `i` has a retraction `p : P → K`, as the
inclusion of a factor in a product has.

`alongStrand`: if the crossing and the time of `P` restrict to those of `K`, a fundamental strand of the comodules of `K` is a
fundamental strand of the comodules of `P`.
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory MathlibExt.Noether

namespace DualQuasiBialgebra.Comod

universe u w w'

variable {R : Type u} {K : Type w} {P : Type w'} [CommRing R] [Ring K] [Bialgebra R K] [Ring P] [Bialgebra R P]
  (i : K →ₐc[R] P)

/-- **A comodule of `K`, seen over `P`.** -/
noncomputable def alongFunctor : Comod (ofBialgebra R K) ⥤ Comod (ofBialgebra R P) where
  obj Y := along i Y
  map f := homMk f.lin (lift_covariant (i := i) (fun _ => rfl) (fun _ => rfl) (hom_comm f))
  map_id _ := Hom.ext rfl
  map_comp _ _ := Hom.ext rfl

instance : (alongFunctor i).Faithful where
  map_injective {X Y f g} h := by
    have h1 : ((alongFunctor i).map f).lin = ((alongFunctor i).map g).lin := congrArg Hom.lin h
    exact Hom.ext h1

instance : (alongFunctor i).Additive where
  map_add := Hom.ext rfl

instance : (alongFunctor i).Linear R where
  map_smul _ _ := Hom.ext rfl

omit [Bialgebra R P] in
theorem id_covariant {V : Type*} [AddCommGroup V] [Module R V] [Algebra R P] {ρ ρ' : V →ₗ[R] V ⊗[R] P}
    (h : ∀ v, ρ' v = ρ v) : ρ' ∘ₗ .id = TensorProduct.map .id .id ∘ₗ ρ := by
  rw [TensorProduct.map_id]; exact LinearMap.ext h

noncomputable instance alongMonoidal : (alongFunctor i).Monoidal :=
  Functor.CoreMonoidal.toMonoidal
    { εIso :=
        { hom := homMk (X := 𝟙_ _) (Y := along i (𝟙_ _)) LinearMap.id (id_covariant fun t => (along_unit i t).symm)
          inv := homMk (X := along i (𝟙_ _)) (Y := 𝟙_ _) LinearMap.id (id_covariant fun t => along_unit i t)
          hom_inv_id := Hom.ext rfl
          inv_hom_id := Hom.ext rfl }
      μIso := fun X Y =>
        { hom := homMk (X := along i X ⊗ along i Y) (Y := along i (X ⊗ Y)) LinearMap.id (id_covariant fun t => (along_tensor i X Y t).symm)
          inv := homMk (X := along i (X ⊗ Y)) (Y := along i X ⊗ along i Y) LinearMap.id (id_covariant fun t => along_tensor i X Y t)
          hom_inv_id := Hom.ext rfl
          inv_hom_id := Hom.ext rfl }
      μIso_hom_natural_left := fun _ _ => Hom.ext rfl
      μIso_hom_natural_right := fun _ _ => Hom.ext rfl
      associativity := fun X Y Z => Hom.ext (TensorProduct.ext_threefold fun x y z => by
        have h := assoc_hom_lin_apply X Y Z ((x ⊗ₜ[R] y) ⊗ₜ[R] z)
        have h' := assoc_hom_lin_apply (along i X) (along i Y) (along i Z) ((x ⊗ₜ[R] y) ⊗ₜ[R] z)
        have e : ∀ t : X.carrier ⊗[R] (Y.carrier ⊗[R] Z.carrier), TensorProduct.map .id .id t = t :=
          LinearMap.congr_fun TensorProduct.map_id
        exact h.trans (h'.symm.trans (e _).symm))
      left_unitality := fun X => Hom.ext (TensorProduct.ext' fun _ _ => rfl)
      right_unitality := fun X => Hom.ext (TensorProduct.ext' fun _ _ => rfl) }

section Full

variable {V W : Type*} [AddCommGroup V] [Module R V] [AddCommGroup W] [Module R W] {i} {p : P →ₐc[R] K}

theorem retract_map (h : ∀ k, p (i k) = k) (t : V ⊗[R] K) :
    TensorProduct.map .id (p : P →ₗ[R] K) (TensorProduct.map .id (i : K →ₗ[R] P) t) = t := by
  have h1 : (p : P →ₗ[R] K) ∘ₗ (i : K →ₗ[R] P) = .id := LinearMap.ext h
  rw [map_map_apply, h1, LinearMap.id_comp, TensorProduct.map_id, LinearMap.id_apply]

theorem retract_comm (f : V →ₗ[R] W) (t : V ⊗[R] P) : TensorProduct.map .id (p : P →ₗ[R] K) (TensorProduct.map f .id t) =
    TensorProduct.map f .id (TensorProduct.map .id (p : P →ₗ[R] K) t) := by
  rw [map_map_apply, map_map_apply, LinearMap.id_comp, LinearMap.comp_id, LinearMap.id_comp, LinearMap.comp_id]

/-- **The functor is full**, if `i` has a retraction. -/
theorem alongFunctor_full (h : ∀ k, p (i k) = k) : (alongFunctor i).Full where
  map_surjective {X Y} f := by
    refine ⟨homMk (X := X) (Y := Y) f.lin (LinearMap.ext fun x => ?_), Hom.ext rfl⟩
    have h3 := congrArg (TensorProduct.map .id (p : P →ₗ[R] K)) (LinearMap.congr_fun (hom_comm f) x)
    refine (retract_map h (Y.coaction.ρ (f.lin x))).symm.trans (h3.trans ?_)
    exact (retract_comm f.lin _).trans (congrArg (TensorProduct.map f.lin .id) (retract_map h (X.coaction.ρ x)))

end Full

/-! ### Fundamental strands -/

section Strand

/-- The module of a comodule does not change. -/
theorem coeffRev_along {κ : Type u} [CommRing κ] [Algebra R κ] {A : Type*} (Y : Comod (ofBialgebra R K))
    (φ : A → (Y.carrier →ₗ[R] κ)) : ∀ (m : ℕ) (w : List A) (z : (MathlibExt.CriticalPoint.pow Y m).carrier),
      coeffRev (alongFunctor i ⋙ forget (ofBialgebra R P)) Y φ m w z = coeffRev (forget (ofBialgebra R K)) Y φ m w z
  | 0, [], _ => rfl
  | 0, [_], _ => rfl
  | 0, _ :: _ :: _, _ => rfl
  | _ + 1, [], _ => rfl
  | m + 1, a :: w, z => by
    have h : coeffRev (alongFunctor i ⋙ forget (ofBialgebra R P)) Y φ m w =
        coeffRev (forget (ofBialgebra R K)) Y φ m w := LinearMap.ext (coeffRev_along Y φ m w)
    exact congrArg (fun f : (MathlibExt.CriticalPoint.pow Y m).carrier →ₗ[R] κ =>
      TensorProduct.lift ((LinearMap.mul R κ).compl₁₂ f (φ a)) z) h

/-- N0 and N2 see only the module. -/
theorem noetherAxioms_along {Y : Comod (ofBialgebra R K)} {S : MathlibExt.VolumeForm Y}
    (h : NoetherAxioms (forget (ofBialgebra R K)) S) : NoetherAxioms (alongFunctor i ⋙ forget (ofBialgebra R P)) S :=
  fun q => by
    obtain ⟨n, b, h⟩ := h q
    have e : ∀ {m : ℕ} (ω : 𝟙_ (Comod (ofBialgebra R K)) ⟶ MathlibExt.CriticalPoint.pow Y m),
        coefficients (alongFunctor i ⋙ forget (ofBialgebra R P)) Y b ω = coefficients (forget (ofBialgebra R K)) Y b ω :=
      fun ω => funext fun w => coeffRev_along i Y _ _ w.reverse _
    refine ⟨n, b, ?_, fun e' c hs => ?_, ?_⟩
    · exact (congrArg (fun f => (MathlibExt.RegularRank.formChain f S.degree).Continuum) (e S.coform)).mpr h.continuum
    · exact (congrArg (fun f => (MathlibExt.RegularRank.formChain f 2).Continuum) (e (m := 1) c)).mpr
        (h.continuum_pairing e' c hs)
    · exact (congrArg (fun f => (MathlibExt.RegularRank.formChain f S.degree).Exact S.degree) (e S.coform)).mpr h.exact

variable {i} {T : Quasitriangular (ofBialgebra R K)} {T' : Quasitriangular (ofBialgebra R P)} (Θ : Balancing T)
  (Θ' : Balancing T')

/-- **A fundamental strand of a factor is a fundamental strand of the whole**, if the crossing and the time of the whole
restrict to those of the factor. -/
noncomputable def alongStrand (hT : ∀ a b, T'.r.1 (i a ⊗ₜ[R] i b) = T.r.1 (a ⊗ₜ[R] b)) (hΘ : ∀ a, Θ'.θ.1 (i a) = Θ.θ.1 a)
    {p : P →ₐc[R] K} (hp : ∀ k, p (i k) = k) {Y : Comod (ofBialgebra R K)}
    (S : letI := braided T; letI := balanced Θ; FundamentalStrand (𝟭 (Comod (ofBialgebra R K))) (forget (ofBialgebra R K)) Y)
    (hS : letI := braided T; letI := balanced Θ; Function.Surjective S.form.topProj.lin) :
    letI := braided T'
    letI := balanced Θ'
    FundamentalStrand (𝟭 (Comod (ofBialgebra R P))) (forget (ofBialgebra R P)) (along i Y) :=
  letI := braided T
  letI := balanced Θ
  letI := braided T'
  letI := balanced Θ'
  have := alongFunctor_full hp
  have hE : Epi ((alongFunctor i).map S.form.topProj) :=
    (forget (ofBialgebra R P)).epi_of_epi_map ((ModuleCat.epi_iff_surjective _).2 hS)
  FundamentalStrand.transport (alongFunctor i) (forget (ofBialgebra R P)) (Y := Y)
    (Hom.ext (LinearMap.ext fun t => (along_braid hT Y Y t).symm))
    (Hom.ext ((Coaction.act_push Y.coaction (i : K →ₗc[R] P) Θ'.θ.1).trans
      (congrArg Y.coaction.act (Convolution.ext hΘ))).symm)
    { form := S.form
      turn := S.turn
      crossing := S.crossing
      noether := noetherAxioms_along i S.noether
      hidden := S.hidden
      antisymmetric := S.antisymmetric
      chirality := S.chirality } hE

end Strand

end DualQuasiBialgebra.Comod
