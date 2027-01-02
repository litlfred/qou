import QOU.Core.QFaithfulObservableUniverseWitness
import QOU.Core.GroupAlgebraQuantumUniverse
import QOU.Core.UniverseFromStrands
import Mathlib.CategoryTheory.Action.Monoidal
import Mathlib.GroupTheory.SpecificGroups.Dihedral

set_option autoImplicit false

/-!
# A quantum observable universe with an invariant Haar integral

For a commutative Noetherian ring `R` and a unit `q` of `R` with `q² ≠ 1`, `exists_qouModel` gives a
quantum observable universe with a chosen frame, `QOU.Core.FunctorialModels.QOUModel`: the Hopf–Haar
object carries a two-sided invariant integral with value `1` at the unit.

* The category is `Action (CartanCat R q) G`: finite free modules graded by weights, braided by
  `q ^ B(a, b)`, with an action of a finite group `G` that preserves the weights.
* The Hopf–Haar object is the group algebra `R[G]` in weight `0`, with `G` acting by conjugation.  Its
  integral is the coefficient of `1 ∈ G`.
* The adjoint object consists of the combinations `∑ x_k k` over one conjugacy class of `G` with
  `∑ x_k = 0`.  An invariant one has all `x_k` equal, so it vanishes when the size of the class is not
  a zero divisor in `R` (`fixed_eq_zero`).
* The fundamental object is the doublet in weights `(±1, 0)`, with trivial action.

Axiom N1 of the paper speaks of each fundamental strand, and this doublet fails it: `diag(1, -1)` keeps
the weights and has loop value `0`.  So the model is the example of what N1 rules out.  The adjoint
fields here state the former N1, on the aether.

`GoodClass` records what is needed of the group and the class.  The reflections of the dihedral group
of order `2p`, `p` an odd prime that is not a zero divisor in `R`, have it (`reflections`), and a
Noetherian ring has such a prime (`exists_odd_prime`).

The matrix algebra `M₂(R)` of `QOU.QFaithfulWitness.unitQOU` cannot be used here: its trace is a
Frobenius form, but not an invariant integral.

LaTeX: `prop:weight-model`.

## References

- [leitner2026] prop:weight-model
- [kassel1995] Quantum Groups (Springer GTM 155)
-/

open CategoryTheory MonoidalCategory TensorProduct

-- Lean v4.35 port (as in `QFaithfulObservableUniverseWitness`): the full-subcategory carriers
-- `(X ⊗ Y).V` and `X.V ⊗ Y.V` agree only past instance transparency.
set_option backward.isDefEq.respectTransparency false

universe w

namespace QOU.GroupAlgebraObservableUniverse

open QOU.QFaithfulWitness QOU.QFaithfulWitness.CartanCat QOU.FreeFin
open QOU.Core.FunctorialModels
open QOU.GroupAlgebraQuantumUniverse (Ob A e mulM unitM comulM counitM antipodeM haarM hopfHaar
  lift_e hom_ext₁ hom_ext₂ mor_ext₁ mor_ext₂ mulM_e unitM_one comulM_e counitM_e
  antipodeM_e haarM_e coevM_one coevM frobComulM_e frobComulM dual_sum_left constVacuum lift)

/-! ### Free modules in weight zero -/

section WeightZero

variable {R : Type w} [CommRing R] {u : Rˣ}

/-- All of `X` has weight `0`. -/
def IsWtZero (X : CartanCat R u) : Prop := ∀ g, X.wtProj g = if g = 0 then 𝟙 X.V else 0

/-- A free finite module, placed in weight `0`. -/
def wtZero (u : Rˣ) (V : FreeFinModuleCat.{w} R) : CartanCat R u where
  V := V
  supp := {(0 : Wt)}
  wtProj g := if g = 0 then 𝟙 _ else 0
  wtProj_outside g hg := if_neg fun h => hg (Finset.mem_singleton.2 h)
  wtProj_mul g h := by
    rcases eq_or_ne g 0 with rfl | hg <;> rcases eq_or_ne h 0 with rfl | hh
    · simp
    · simp [hh, hh.symm]
    · simp [hg]
    · simp [hg]
  wtProj_sum := by simp

/-- `wtZero u V` has weight `0`. -/
theorem isWtZero_wtZero (V : FreeFinModuleCat.{w} R) : IsWtZero (wtZero u V) := fun _ => rfl

/-- The unit object has weight `0`. -/
theorem isWtZero_unit : IsWtZero (𝟙_ (CartanCat R u)) := fun _ => rfl

/-- Weight `0` is preserved by tensor products. -/
theorem isWtZero_tensor {X Y : CartanCat R u} (hX : IsWtZero X) (hY : IsWtZero Y) :
    IsWtZero (X ⊗ Y) := by
  intro g
  change tensorProj X Y g = _
  have h0 : ∀ Z : CartanCat R u, IsWtZero Z → ∀ a ∉ ({0} : Finset Wt), Z.wtProj a = 0 :=
    fun Z hZ a ha => (hZ a).trans (if_neg fun h => ha (Finset.mem_singleton.2 h))
  have hs := tensorProj_superset X Y (X.supp ∪ {0}) (Y.supp ∪ {0})
    Finset.subset_union_left Finset.subset_union_left g
  rw [hs]
  rw [Finset.sum_eq_single (0 : Wt), Finset.sum_eq_single (0 : Wt)]
  · rw [hX, hY, if_pos rfl, if_pos rfl, zero_add]
    by_cases hg : g = 0
    · subst hg; rw [if_pos rfl, if_pos rfl, id_tensorHom_id]; rfl
    · rw [if_neg hg, if_neg (Ne.symm hg)]
  · intro b _ hb
    rw [hY b, if_neg hb, tensorHom_zero_right, ite_self]
  · intro h; exact absurd (Finset.mem_union_right _ (Finset.mem_singleton_self _)) h
  · intro a _ ha
    refine Finset.sum_eq_zero fun b _ => ?_
    rw [hX a, if_neg ha, tensorHom_zero_left, ite_self]
  · intro h; exact absurd (Finset.mem_union_right _ (Finset.mem_singleton_self _)) h

/-- Between objects of weight `0` every linear map is a morphism. -/
def up {X Y : CartanCat R u} (hX : IsWtZero X) (hY : IsWtZero Y) (f : X.V ⟶ Y.V) : X ⟶ Y where
  hom := f
  comm g := by
    rw [hX g, hY g]
    split_ifs
    · rw [Category.id_comp, Category.comp_id]
    · rw [Limits.zero_comp, Limits.comp_zero]

/-- On objects of weight `0` the braiding is the flip. -/
theorem braidRaw_of_isWtZero {X Y : CartanCat R u} (hX : IsWtZero X) (hY : IsWtZero Y) :
    braidRaw u X Y = (β_ X.V Y.V).hom := by
  have h := braidRaw_on_proj u X Y 0 0
  rw [hX, hY, if_pos rfl, if_pos rfl] at h
  simpa [lorentzForm] using h

end WeightZero

/-! ### The twist on objects with a group action -/

section ActionTwist

variable {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C]
  [MathlibExt.BalancedCategory C] (Γ : Type*) [Monoid Γ]

/-- The twist of the underlying objects is a twist on objects with an action. -/
instance actionBalanced : MathlibExt.BalancedCategory (Action C Γ) where
  twist X := ⟨MathlibExt.BalancedCategory.twist X.V, fun g =>
    (MathlibExt.BalancedCategory.twist_naturality (X.ρ g).asHom).symm⟩
  twist_isIso X := by
    have hc : ∀ g, (X.ρ g).asHom ≫ inv (MathlibExt.BalancedCategory.twist X.V) =
        inv (MathlibExt.BalancedCategory.twist X.V) ≫ (X.ρ g).asHom := fun g => by
      rw [IsIso.comp_inv_eq, Category.assoc, ← MathlibExt.BalancedCategory.twist_naturality,
        IsIso.inv_hom_id_assoc]
    exact ⟨⟨inv (MathlibExt.BalancedCategory.twist X.V), hc⟩,
      Action.Hom.ext (IsIso.hom_inv_id _), Action.Hom.ext (IsIso.inv_hom_id _)⟩
  twist_unit := by
    apply Action.Hom.ext
    exact MathlibExt.BalancedCategory.twist_unit
  twist_naturality f := by
    apply Action.Hom.ext
    exact MathlibExt.BalancedCategory.twist_naturality f.hom
  twist_tensor X Y := by
    apply Action.Hom.ext
    exact MathlibExt.BalancedCategory.twist_tensor X.V Y.V

/-- If a turn moves across every pairing of the underlying objects, it does so for objects with an action. -/
theorem timeMoves_action (h : TimeMoves C) : TimeMoves (Action C Γ) := fun {X Y} e => Action.Hom.ext (by
  have h1 := h (X := X.V) (Y := Y.V) e.hom
  exact h1)

end ActionTwist

/-- **One turn moves across every pairing of weight-graded modules.** A pairing is zero on weights `a` and `b` unless
`a + b = 0`, and then the turns of the two are the same power of `q`. -/
theorem timeMoves_cartan {R : Type w} [CommRing R] (u : Rˣ) : TimeMoves (CartanCat R u) := fun {X Y} e => by
  apply Hom.ext
  change (twistRaw u X ⊗ₘ 𝟙 Y.V) ≫ e.hom = (𝟙 X.V ⊗ₘ twistRaw u Y) ≫ e.hom
  apply eq_of_pair_proj; intro a _ b _
  have h0 : a + b ≠ 0 → (X.wtProj a ⊗ₘ Y.wtProj b) ≫ e.hom = 0 := fun hab => by
    have h1 : X.wtProj a ⊗ₘ Y.wtProj b = (X.wtProj a ⊗ₘ Y.wtProj b) ≫ (X ⊗ Y).wtProj (a + b) := by
      rw [proj_pair_comp_tensorProj, if_pos rfl]
    have h2 : (X ⊗ Y).wtProj (a + b) ≫ e.hom = 0 := by
      rw [e.comm (a + b), isWtZero_unit (a + b), if_neg hab, Limits.comp_zero]
    rw [h1, Category.assoc, h2, Limits.comp_zero]
  rw [← Category.assoc, ← Category.assoc, tensorHom_comp_tensorHom, tensorHom_comp_tensorHom, Category.comp_id,
    Category.comp_id, twistRaw_on_proj, twistRaw_on_proj, tensorHom_smul_left, tensorHom_smul_right,
    Linear.smul_comp, Linear.smul_comp]
  by_cases hab : a + b = 0
  · rw [eq_neg_of_add_eq_zero_left hab, show quadForm (-b) = quadForm b by simp [quadForm, lorentzForm]]
  · rw [h0 hab, smul_zero, smul_zero]

/-! ### Kernels of maps between permutation modules -/

section Kernel

variable (R : Type w) [CommRing R] {ι κ : Type} [DecidableEq ι] [DecidableEq κ]

/-- The kernel of the map `R^ι → R^κ` induced by a map `π : ι → κ` with a section `s` is free, with
basis `e_i - e_{s(π i)}` for the `i` with `s (π i) ≠ i`. -/
theorem ker_lmapDomain_free (π : ι → κ) (s : κ → ι) (hs : ∀ k, π (s k) = k) :
    Module.Free R (LinearMap.ker (Finsupp.lmapDomain R R π)) := by
  let J := {i : ι // s (π i) ≠ i}
  let toF : (J →₀ R) →ₗ[R] (ι →₀ R) := Finsupp.lsum R fun j : J =>
    LinearMap.toSpanSingleton R _ (Finsupp.single j.1 1 - Finsupp.single (s (π j.1)) 1)
  have hπ : ∀ y, Finsupp.lmapDomain R R π (toF y) = 0 := by
    intro y
    rw [← LinearMap.comp_apply]
    have : Finsupp.lmapDomain R R π ∘ₗ toF = 0 := by
      refine Finsupp.lhom_ext' fun j => LinearMap.ext_ring ?_
      have h1 : toF (Finsupp.single j 1) =
          Finsupp.single j.1 1 - Finsupp.single (s (π j.1)) 1 := by
        simp [toF]
      change Finsupp.lmapDomain R R π (toF (Finsupp.single j 1)) = 0
      rw [h1, map_sub, Finsupp.lmapDomain_apply, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single,
        Finsupp.mapDomain_single, hs, sub_self]
    rw [this, LinearMap.zero_apply]
  let res : (ι →₀ R) →ₗ[R] (J →₀ R) := Finsupp.lcomapDomain Subtype.val Subtype.val_injective
  have h1 : ∀ y, res (toF y) = y := by
    intro y
    rw [← LinearMap.comp_apply]
    have : res ∘ₗ toF = LinearMap.id := by
      refine Finsupp.lhom_ext' fun j => LinearMap.ext_ring ?_
      ext k
      have hk : s (π j.1) ≠ k.1 := fun h => k.2 (by rw [← h, hs])
      simp only [toF, res]
      simp only [LinearMap.comp_apply]
      simp [Finsupp.single_apply, hk]
      exact if_congr Subtype.ext_iff.symm rfl rfl
    rw [this, LinearMap.id_apply]
  have h2 : ∀ x, Finsupp.lmapDomain R R π x = 0 → res x = 0 → x = 0 := by
    intro x hx hr
    have hv : ∀ i, s (π i) ≠ i → x i = 0 := fun i hi => DFunLike.congr_fun hr (⟨i, hi⟩ : J)
    ext i
    by_cases hi : s (π i) = i
    · have hk := DFunLike.congr_fun hx (π i)
      rw [Finsupp.lmapDomain_apply, Finsupp.mapDomain, Finsupp.sum_apply, Finsupp.sum,
        Finset.sum_eq_single i] at hk
      · simpa using hk
      · intro j _ hj
        by_cases hjs : s (π j) = j
        · refine Finsupp.single_eq_of_ne fun h => hj ?_
          rw [← hjs, ← hi]; first | rw [h] | rw [← h]
        · rw [hv j hjs]; simp
      · intro h; rw [Finsupp.notMem_support_iff.1 h]; simp
    · exact hv i hi
  let E : (J →₀ R) ≃ₗ[R] LinearMap.ker (Finsupp.lmapDomain R R π) :=
    LinearEquiv.ofBijective (toF.codRestrict _ hπ)
      ⟨fun a b h => by
          rw [← h1 a, ← h1 b]; exact congrArg res (congrArg Subtype.val h),
        fun x => ⟨res x.1, Subtype.ext <| by
          have := h2 (toF (res x.1) - x.1) (by rw [map_sub, hπ, x.2, sub_zero])
            (by rw [map_sub, h1, sub_self])
          exact sub_eq_zero.1 this⟩⟩
  exact Module.Free.of_equiv E

end Kernel

/-! ### The Hopf–Haar object -/

section Hopf

variable (R : Type w) [CommRing R] (u : Rˣ) (G : Type) [Group G] [DecidableEq G] [Fintype G]

/-- `R[G]` is free. -/
instance : Module.Free R (A R G) := Module.Free.of_equiv (MonoidAlgebra.coeffLinearEquiv R).symm
/-- `R[G]` is finite. -/
instance : Module.Finite R (A R G) := Module.Finite.equiv (MonoidAlgebra.coeffLinearEquiv R).symm

/-- `R[G]` in weight `0`. -/
noncomputable abbrev Aw : CartanCat R u := wtZero u (ff (A R G))

variable {G} in
/-- Conjugation `e_h ↦ e_{g h g⁻¹}`. -/
noncomputable def conjL (g : G) : A R G →ₗ[R] A R G :=
  lift R G fun h => e (g * h * g⁻¹)

omit [DecidableEq G] [Fintype G] in
variable {G} in
/-- Conjugation on basis elements. -/
theorem conjL_e (g h : G) : conjL R g (e h) = e (g * h * g⁻¹) :=
  lift_e _ h

/-- `R[G]` with `G` acting by conjugation. -/
noncomputable def objA : Action (CartanCat R u) G where
  V := Aw R u G
  ρ :=
    { toFun := fun g => .of (up (isWtZero_wtZero _) (isWtZero_wtZero _) (fh (conjL R g)))
      map_one' := by
        apply End.ext
        apply CartanCat.Hom.ext
        refine ObjectProperty.hom_ext _ (ModuleCat.hom_ext (hom_ext₁ fun h => ?_))
        exact (conjL_e R 1 h).trans (by rw [one_mul, inv_one, mul_one]; rfl)
      map_mul' := fun a b => by
        apply End.ext
        apply CartanCat.Hom.ext
        refine ObjectProperty.hom_ext _ (ModuleCat.hom_ext (hom_ext₁ fun h => ?_))
        change conjL R (a * b) (e h) = conjL R a (conjL R b (e h))
        rw [conjL_e, conjL_e, conjL_e, mul_inv_rev]; simp only [mul_assoc] }

variable {R u G}

/-- A morphism of `Action (CartanCat R u) G` from a linear map, both sides of weight `0`. -/
noncomputable def ofLin {X Y : Action (CartanCat R u) G} (hX : IsWtZero X.V) (hY : IsWtZero Y.V)
    (f : X.V.V.obj ⟶ Y.V.V.obj)
    (h : ∀ g, (X.ρ g).asHom.hom.hom ≫ f = f ≫ (Y.ρ g).asHom.hom.hom) : X ⟶ Y :=
  ⟨up hX hY (ObjectProperty.homMk f), fun g =>
    CartanCat.Hom.ext (ObjectProperty.hom_ext _ (h g))⟩

/-- Morphisms with the same underlying linear map are equal. -/
theorem ext₂ {X Y : Action (CartanCat R u) G} {f f' : X ⟶ Y}
    (h : f.hom.hom.hom = f'.hom.hom.hom) : f = f' :=
  Action.Hom.ext (CartanCat.Hom.ext (ObjectProperty.hom_ext _ h))

/-- `R[G]` has weight `0`. -/
theorem wA : IsWtZero (objA R u G).V := isWtZero_wtZero _
/-- The unit has weight `0`. -/
theorem w1 : IsWtZero (𝟙_ (Action (CartanCat R u) G)).V := isWtZero_unit
/-- `R[G] ⊗ R[G]` has weight `0`. -/
theorem wAA : IsWtZero (objA R u G ⊗ objA R u G).V := isWtZero_tensor wA wA

variable (R u G)

/-- The product of `R[G]`. -/
noncomputable def mulA : objA R u G ⊗ objA R u G ⟶ objA R u G :=
  ofLin wAA wA (mulM R G) fun g => mor_ext₂ fun h k => by
    change (mulM R G).hom (conjL R g (e h) ⊗ₜ[R] conjL R g (e k)) =
      conjL R g ((mulM R G).hom (e h ⊗ₜ[R] e k))
    rw [mulM_e, conjL_e, conjL_e, conjL_e, mulM_e]
    congr 1; group

/-- The unit of `R[G]`. -/
noncomputable def unitA : 𝟙_ (Action (CartanCat R u) G) ⟶ objA R u G :=
  ofLin w1 wA (unitM R G) fun g => ModuleCat.hom_ext <| LinearMap.ext_ring <| by
    change (unitM R G).hom (1 : R) = conjL R g ((unitM R G).hom (1 : R))
    rw [unitM_one, conjL_e, mul_one, mul_inv_cancel]

/-- The coproduct `g ↦ g ⊗ g`. -/
noncomputable def comulA : objA R u G ⟶ objA R u G ⊗ objA R u G :=
  ofLin wA wAA (comulM R G) fun g => mor_ext₁ fun h => by
    change (comulM R G).hom (conjL R g (e h)) =
      TensorProduct.map (conjL R g) (conjL R g) ((comulM R G).hom (e h))
    rw [comulM_e, conjL_e, comulM_e,
      TensorProduct.map_tmul, conjL_e]

/-- The counit `g ↦ 1`. -/
noncomputable def counitA : objA R u G ⟶ 𝟙_ (Action (CartanCat R u) G) :=
  ofLin wA w1 (counitM R G) fun g => mor_ext₁ fun h => by
    change (counitM R G).hom (conjL R g (e h)) = (counitM R G).hom (e h)
    rw [conjL_e, counitM_e, counitM_e]

/-- The antipode `g ↦ g⁻¹`. -/
noncomputable def antipodeA : objA R u G ⟶ objA R u G :=
  ofLin wA wA (antipodeM R G) fun g => mor_ext₁ fun h => by
    change (antipodeM R G).hom (conjL R g (e h)) = conjL R g ((antipodeM R G).hom (e h))
    rw [conjL_e, antipodeM_e, antipodeM_e, conjL_e]
    congr 1; group

/-- The integral: the coefficient of `1`. -/
noncomputable def haarA : objA R u G ⟶ 𝟙_ (Action (CartanCat R u) G) :=
  ofLin wA w1 (haarM R G) fun g => mor_ext₁ fun h => by
    change (haarM R G).hom (conjL R g (e h)) = (haarM R G).hom (e h)
    rw [conjL_e, haarM_e, haarM_e]
    simp only [conj_eq_one_iff]

/-- The braiding of `R[G]` with itself is the flip. -/
theorem braid_objA : (β_ (objA R u G) (objA R u G)).hom.hom.hom.hom =
    (β_ (Ob R G) (Ob R G)).hom :=
  congrArg (fun f => f.hom)
    (braidRaw_of_isWtZero (wA (R := R) (u := u) (G := G)) (wA (R := R) (u := u) (G := G)))

omit [DecidableEq G] [Fintype G] in
/-- The left unitor on underlying modules. -/
theorem lamHH (X : Action (CartanCat R u) G) : (λ_ X).hom.hom.hom.hom = (λ_ X.V.V.obj).hom := by
  rw [Action.leftUnitor_hom_hom]; rfl
omit [DecidableEq G] [Fintype G] in
/-- The right unitor on underlying modules. -/
theorem rhoHH (X : Action (CartanCat R u) G) : (ρ_ X).hom.hom.hom.hom = (ρ_ X.V.V.obj).hom := by
  rw [Action.rightUnitor_hom_hom]; rfl
omit [DecidableEq G] [Fintype G] in
/-- The associator on underlying modules. -/
theorem assocHH (X Y Z : Action (CartanCat R u) G) :
    (α_ X Y Z).hom.hom.hom.hom = (α_ X.V.V.obj Y.V.V.obj Z.V.V.obj).hom := by
  rw [Action.associator_hom_hom]; rfl

/-- `R[G]` as a Hopf object with an invariant Haar integral. -/
noncomputable def hopfHaarA : HopfHaarData (Action (CartanCat R u) G) where
  obj := objA R u G
  mul := mulA R u G
  unit := unitA R u G
  comul := comulA R u G
  counit := counitA R u G
  antipode := antipodeA R u G
  haarIntegral := haarA R u G
  one_mul := ext₂ <| by
    change _ = (λ_ (objA R u G)).hom.hom.hom.hom
    rw [lamHH]
    exact (hopfHaar (R := R) (G := G)).one_mul
  mul_one := ext₂ <| by
    change _ = (ρ_ (objA R u G)).hom.hom.hom.hom
    rw [rhoHH]
    exact (hopfHaar (R := R) (G := G)).mul_one
  mul_assoc := ext₂ <| by
    change _ = (α_ (objA R u G) (objA R u G) (objA R u G)).hom.hom.hom.hom ≫ _
    rw [assocHH]
    exact (hopfHaar (R := R) (G := G)).mul_assoc
  counit_comul := ext₂ (hopfHaar (R := R) (G := G)).counit_comul
  comul_counit := ext₂ (hopfHaar (R := R) (G := G)).comul_counit
  comul_assoc := ext₂ <| by
    change _ = _ ≫ _ ≫ (α_ (objA R u G) (objA R u G) (objA R u G)).hom.hom.hom.hom
    rw [assocHH]
    exact (hopfHaar (R := R) (G := G)).comul_assoc
  antipode_anti_mul := ext₂ <| by
    change _ = _ ≫ (β_ (objA R u G) (objA R u G)).hom.hom.hom.hom ≫ _
    rw [braid_objA]
    exact (hopfHaar (R := R) (G := G)).antipode_anti_mul
  antipode_anti_comul := ext₂ <| by
    change _ = _ ≫ (β_ (objA R u G) (objA R u G)).hom.hom.hom.hom ≫ _
    rw [braid_objA]
    exact (hopfHaar (R := R) (G := G)).antipode_anti_comul
  antipode_unit := ext₂ (hopfHaar (R := R) (G := G)).antipode_unit
  antipode_counit := ext₂ (hopfHaar (R := R) (G := G)).antipode_counit
  antipode_haarIntegral := ext₂ (hopfHaar (R := R) (G := G)).antipode_haarIntegral
  haar_left_invariant := ext₂ <| by
    change _ ≫ _ ≫ (ρ_ (objA R u G)).hom.hom.hom.hom = _
    rw [rhoHH]
    exact (hopfHaar (R := R) (G := G)).haar_left_invariant
  haar_right_invariant := ext₂ <| by
    change _ ≫ _ ≫ (λ_ (objA R u G)).hom.hom.hom.hom = _
    rw [lamHH]
    exact (hopfHaar (R := R) (G := G)).haar_right_invariant
  haar_normalisable := by
    have : unitA R u G ≫ haarA R u G = 𝟙 _ := ext₂ <| ModuleCat.hom_ext <| LinearMap.ext_ring <| by
      change (haarM R G).hom ((unitM R G).hom (1 : R)) = (1 : R)
      rw [unitM_one, haarM_e, if_pos rfl]
    rw [this]; infer_instance

/-! ### Ω¹(A) = ker μ -/

/-- `ker μ` is free. -/
theorem free_kerMul : Module.Free R (LinearMap.ker (mulM R G).hom) := by
  have h := ker_lmapDomain_free R (fun p : G × G => p.1 * p.2) (fun g => (g, 1)) (fun g => mul_one g)
  let E : A R G ⊗[R] A R G ≃ₗ[R] (G × G →₀ R) :=
    (TensorProduct.congr (MonoidAlgebra.coeffLinearEquiv R) (MonoidAlgebra.coeffLinearEquiv R)).trans
      (finsuppTensorFinsupp' R G G)
  have hE : (mulM R G).hom =
      (MonoidAlgebra.coeffLinearEquiv R).symm.toLinearMap ∘ₗ
        Finsupp.lmapDomain R R (fun p : G × G => p.1 * p.2) ∘ₗ E.toLinearMap := by
    refine hom_ext₂ fun g k => ?_
    refine (mulM_e g k).trans ?_
    have h1 : E (e g ⊗ₜ[R] e k) = Finsupp.single (g, k) (1 : R) :=
      (finsuppTensorFinsupp'_single_tmul_single (R := R) (a := g) (b := k) (r₁ := 1)
        (r₂ := 1)).trans (by rw [mul_one])
    change _ = (MonoidAlgebra.coeffLinearEquiv R).symm (Finsupp.mapDomain _ (E (e g ⊗ₜ[R] e k)))
    rw [h1, Finsupp.mapDomain_single]
    rfl
  rw [hE, LinearEquiv.ker_comp, LinearMap.ker_comp]
  exact Module.Free.of_equiv (E.ofSubmodule' _).symm

/-- `ker μ` is finite. -/
instance finite_kerMul [IsNoetherianRing R] : Module.Finite R (LinearMap.ker (mulM R G).hom) :=
  Module.Finite.iff_fg.2
    ((inferInstance : IsNoetherian R (A R G ⊗[R] A R G)).noetherian (LinearMap.ker (mulM R G).hom))

end Hopf

/-! ### The scalars, the forms and the adjoint object -/

section Pieces

variable (R : Type w) [CommRing R] (u : Rˣ) (G : Type) [Group G] [DecidableEq G] [Fintype G]

/-- `End(𝟙) = R`. -/
noncomputable def unitEnd : R ≃+* End (𝟙_ (Action (CartanCat R u) G)) where
  toFun r := .of (r • 𝟙 (𝟙_ (Action (CartanCat R u) G)))
  invFun f := (unitEndEquivC R u).symm (.of f.asHom.hom)
  left_inv r := (unitEndEquivC R u).symm_apply_apply r
  right_inv f := End.ext (Action.Hom.ext
    (congrArg End.asHom ((unitEndEquivC R u).apply_symm_apply (.of f.asHom.hom))))
  map_mul' a b := End.ext <| by
    rw [End.mul_asHom, mul_smul, Linear.smul_comp, Linear.comp_smul, Category.id_comp,
      smul_smul, smul_smul, mul_comm]
  map_add' a b := End.ext (add_smul a b _)

variable {R G}

/-- `G` acts on a submodule that conjugation preserves. -/
noncomputable def subObj (S : Submodule R (A R G)) [Module.Free R S] [Module.Finite R S]
    (hS : ∀ g : G, ∀ x ∈ S, conjL R g x ∈ S) : Action (CartanCat R u) G where
  V := wtZero u (ff S)
  ρ :=
    { toFun := fun g => .of (up (isWtZero_wtZero _) (isWtZero_wtZero _)
        (fh ((conjL R g).restrict (hS g))))
      map_one' := by
        apply End.ext
        apply CartanCat.Hom.ext
        refine ObjectProperty.hom_ext _ (ModuleCat.hom_ext (LinearMap.ext fun x => Subtype.ext ?_))
        have h : ((objA R u G).ρ 1).asHom.hom = 𝟙 _ := by rw [map_one]; rfl
        exact congrArg (fun f => f.hom x.1) h
      map_mul' := fun a b => by
        apply End.ext
        apply CartanCat.Hom.ext
        refine ObjectProperty.hom_ext _ (ModuleCat.hom_ext (LinearMap.ext fun x => Subtype.ext ?_))
        have h : ((objA R u G).ρ (a * b)).asHom.hom =
            ((objA R u G).ρ b).asHom.hom ≫ ((objA R u G).ρ a).asHom.hom := by
          rw [map_mul]; rfl
        exact congrArg (fun f => f.hom x.1) h }

/-- The coefficients of a conjugate. -/
theorem conjL_apply (g : G) (x : A R G) (k : G) : (conjL R g x).coeff k = x.coeff (g⁻¹ * k * g) := by
  have h : (Finsupp.lapply k ∘ₗ (MonoidAlgebra.coeffLinearEquiv R).toLinearMap) ∘ₗ conjL R g =
      (Finsupp.lapply (g⁻¹ * k * g) ∘ₗ (MonoidAlgebra.coeffLinearEquiv R).toLinearMap : A R G →ₗ[R] R) := by
    refine hom_ext₁ fun h => ?_
    change (conjL R g (e h)).coeff k = (e h : A R G).coeff (g⁻¹ * k * g)
    rw [conjL_e]
    change (Finsupp.single _ (1 : R)) k = (Finsupp.single h (1 : R)) _
    rw [Finsupp.single_apply, Finsupp.single_apply]
    refine if_congr ⟨fun h' => ?_, fun h' => ?_⟩ rfl rfl
    · rw [← h']; group
    · rw [h']; group
  exact LinearMap.congr_fun h x

/-- The counit is the sum of the coefficients. -/
theorem counit_apply (x : A R G) : (counitM R G).hom x = ∑ g, x.coeff g := by
  have h : (counitM R G).hom =
      ∑ g, (Finsupp.lapply g ∘ₗ (MonoidAlgebra.coeffLinearEquiv R).toLinearMap : A R G →ₗ[R] R) := by
    refine hom_ext₁ fun h => ?_
    refine (counitM_e h).trans (Eq.symm ?_)
    refine (LinearMap.sum_apply _ _ (e h : A R G)).trans ?_
    change ∑ g, (Finsupp.single h (1 : R)) g = 1
    simp [Finsupp.single_apply]
  rw [h]; exact LinearMap.sum_apply _ _ x

variable (R)

/-- Combinations of the elements with `P`, with coefficients of sum zero. -/
noncomputable def adS (P : G → Bool) : Submodule R (A R G) where
  carrier := {x | (∀ k, P k = false → x.coeff k = 0) ∧ (counitM R G).hom x = (0 : R)}
  zero_mem' := ⟨fun _ _ => rfl, map_zero _⟩
  add_mem' := fun {x y} hx hy => ⟨fun k hk => by
      change x.coeff k + y.coeff k = 0
      rw [hx.1 k hk, hy.1 k hk, add_zero],
    (map_add _ x y).trans (by rw [hx.2, hy.2]; exact add_zero (0 : R))⟩
  smul_mem' := fun r x hx => ⟨fun k hk => by
      change r * x.coeff k = 0
      rw [hx.1 k hk, mul_zero],
    (map_smul _ r x).trans (by rw [hx.2]; exact smul_zero r)⟩

variable {R} in
/-- Conjugation preserves `adS R P`. -/
theorem conjL_mem_adS {P : G → Bool} (hP : ∀ g k, P (g * k * g⁻¹) = P k) (g : G) (x : A R G)
    (hx : x ∈ adS R P) : conjL R g x ∈ adS R P := by
  refine ⟨fun k hk => ?_, ?_⟩
  · rw [conjL_apply]
    refine hx.1 _ ?_
    have := hP g⁻¹ k
    rw [inv_inv] at this
    rw [this, hk]
  · have h : (counitM R G).hom ∘ₗ conjL R g = (counitM R G).hom :=
      hom_ext₁ fun h => by
        rw [LinearMap.comp_apply, conjL_e, counitM_e,
          counitM_e]
    exact (LinearMap.congr_fun h x).trans hx.2

/-- `adS R P` is free. -/
theorem free_adS (P : G → Bool) (k₀ : G) (h₀ : P k₀ = true) : Module.Free R (adS R P) := by
  let K := {k : G // P k = true}
  have h := ker_lmapDomain_free R (fun _ : K => ()) (fun _ => ⟨k₀, h₀⟩) (fun _ => rfl)
  let m : (K →₀ R) →ₗ[R] A R G :=
    (MonoidAlgebra.coeffLinearEquiv R).symm.toLinearMap ∘ₗ Finsupp.lmapDomain R R Subtype.val
  have hc : ∀ y : K →₀ R, (counitM R G).hom (m y) =
      (Finsupp.lmapDomain R R (fun _ : K => ()) y) () := by
    intro y
    have : (counitM R G).hom ∘ₗ m =
        (Finsupp.lapply () : (Unit →₀ R) →ₗ[R] R) ∘ₗ Finsupp.lmapDomain R R (fun _ : K => ()) := by
      refine Finsupp.lhom_ext' fun k => LinearMap.ext_ring ?_
      change (counitM R G).hom ((MonoidAlgebra.coeffLinearEquiv R).symm
          (Finsupp.mapDomain Subtype.val (Finsupp.single k 1))) =
        (Finsupp.mapDomain _ (Finsupp.single k (1 : R))) ()
      rw [Finsupp.mapDomain_single, Finsupp.mapDomain_single, Finsupp.single_eq_same]
      exact counitM_e k.1
    exact LinearMap.congr_fun this y
  have hm : ∀ y ∈ LinearMap.ker (Finsupp.lmapDomain R R (fun _ : K => ())), m y ∈ adS R P := by
    intro y hy
    refine ⟨fun k hk => Finsupp.mapDomain_notin_range _ _ ?_, ?_⟩
    · rintro ⟨k', rfl⟩; rw [k'.2] at hk; exact Bool.noConfusion hk
    · rw [hc, LinearMap.mem_ker.1 hy]; rfl
  refine Module.Free.of_equiv (LinearEquiv.ofBijective (m.restrict hm) ⟨fun a b h' => ?_, fun x => ?_⟩)
  · exact Subtype.ext (Finsupp.mapDomain_injective Subtype.val_injective
      (congrArg (fun z => z.1.coeff) h'))
  · have hx : m (Finsupp.comapDomain Subtype.val x.1.coeff Subtype.val_injective.injOn) = x.1 := by
      refine (MonoidAlgebra.coeffLinearEquiv R).injective <|
        Finsupp.mapDomain_comapDomain _ Subtype.val_injective _ fun k hk => ?_
      rcases hPk : P k with _ | _
      · exact absurd (x.2.1 k hPk) (Finsupp.mem_support_iff.1 hk)
      · exact ⟨⟨k, hPk⟩, rfl⟩
    refine ⟨⟨_, LinearMap.mem_ker.2 (Finsupp.ext fun _ => ?_)⟩, Subtype.ext hx⟩
    exact ((hc _).symm.trans (congrArg _ hx)).trans x.2.2

variable {R} in
/-- A fixed vector of `adS R P` is zero, if `P` is one conjugacy class whose size is not a zero
divisor in `R`. -/
theorem fixed_eq_zero {P : G → Bool} (hT : ∀ k l, P k = true → P l = true → ∃ g, g * k * g⁻¹ = l)
    (hn : ∀ r : R, (Fintype.card {k // P k = true} : R) * r = 0 → r = 0)
    (x : A R G) (hx : x ∈ adS R P) (hfix : ∀ g, conjL R g x = x) : x = 0 := by
  have hc : ∀ k l, P k = true → P l = true → x.coeff k = x.coeff l := by
    intro k l hk hl
    obtain ⟨g, hg⟩ := hT k l hk hl
    have h := congrArg (fun y : A R G => y.coeff l) (hfix g)
    change (conjL R g x).coeff l = x.coeff l at h
    rw [conjL_apply, ← hg] at h
    rw [← hg, ← h]; congr 1; group
  refine (MonoidAlgebra.coeffLinearEquiv R).injective (Finsupp.ext fun k => ?_)
  rcases hk : P k with _ | _
  · exact hx.1 k hk
  · refine hn _ ?_
    have h := hx.2
    rw [counit_apply] at h
    calc (Fintype.card {k // P k = true} : R) * x.coeff k
        = ∑ l : {k // P k = true}, x.coeff l.1 := by
          rw [Finset.sum_congr rfl fun l _ => hc l.1 k l.2 hk, Finset.sum_const, nsmul_eq_mul]; rfl
      _ = ∑ l, x.coeff l := by
          rw [← Finset.sum_subtype (Finset.univ.filter fun k => P k = true) (by simp) (fun l => x.coeff l)]
          refine Finset.sum_filter_of_ne fun l _ hl => ?_
          rcases hPl : P l with _ | _
          · exact absurd (hx.1 l hPl) hl
          · rfl
      _ = 0 := h

end Pieces

/-! ### The model -/

section Model

variable (R : Type w) [CommRing R] [IsNoetherianRing R] (u : Rˣ)
variable (G : Type) [Group G] [DecidableEq G] [Fintype G]

/-- The object `ker μ`. -/
noncomputable def kerObj : Action (CartanCat R u) G :=
  letI := free_kerMul R G
  { V := wtZero u (ff (LinearMap.ker (mulM R G).hom))
    ρ :=
      { toFun := fun g => .of (up (isWtZero_wtZero _) (isWtZero_wtZero _)
          (fh ((((objA R u G ⊗ objA R u G).ρ g).asHom.hom.hom.hom).restrict fun x hx => by
            have h := congrArg (fun f => f.hom.hom.hom x) ((mulA R u G).comm g)
            exact h.trans ((congrArg (conjL R g) hx).trans (map_zero _)))))
        map_one' := by
          apply End.ext
          apply CartanCat.Hom.ext
          refine ObjectProperty.hom_ext _ (ModuleCat.hom_ext (LinearMap.ext fun x => Subtype.ext ?_))
          have h : ((objA R u G ⊗ objA R u G).ρ 1).asHom.hom = 𝟙 _ := by rw [map_one]; rfl
          exact congrArg (fun f => f.hom.hom x.1) h
        map_mul' := fun a b => by
          apply End.ext
          apply CartanCat.Hom.ext
          refine ObjectProperty.hom_ext _ (ModuleCat.hom_ext (LinearMap.ext fun x => Subtype.ext ?_))
          have h : ((objA R u G ⊗ objA R u G).ρ (a * b)).asHom.hom =
              ((objA R u G ⊗ objA R u G).ρ b).asHom.hom ≫ ((objA R u G ⊗ objA R u G).ρ a).asHom.hom := by
            rw [map_mul]; rfl
          exact congrArg (fun f => f.hom.hom x.1) h } }

/-- `ker μ` has weight `0`. -/
theorem wK : IsWtZero (kerObj R u G).V := isWtZero_wtZero _

/-- The inclusion of `ker μ`. -/
noncomputable def kerIncl : kerObj R u G ⟶ objA R u G ⊗ objA R u G :=
  ofLin (wK R u G) wAA (ModuleCat.ofHom (LinearMap.ker (mulM R G).hom).subtype) fun _ => rfl

/-- The product vanishes on `ker μ`. -/
theorem kerIncl_mul : kerIncl R u G ≫ mulA R u G = 0 :=
  ext₂ <| ModuleCat.hom_ext <| LinearMap.ext fun x => x.2

/-- `ker μ` as a fork. -/
noncomputable def kerFork : Limits.KernelFork (hopfHaarA R u G).mul :=
  Limits.KernelFork.ofι (kerIncl R u G) (kerIncl_mul R u G)

/-- The factorisation of a morphism killed by `μ`. -/
noncomputable def kerLift {W : Action (CartanCat R u) G} (g : W ⟶ objA R u G ⊗ objA R u G)
    (hg : g ≫ mulA R u G = 0) : W ⟶ kerObj R u G where
  hom :=
    { hom := fh (g.hom.hom.hom.hom.codRestrict (LinearMap.ker (mulM R G).hom) fun x =>
        congrArg (fun f : W ⟶ objA R u G => f.hom.hom.hom.hom x) hg)
      comm := fun k => by
        refine ObjectProperty.hom_ext _ (ModuleCat.hom_ext (LinearMap.ext fun x => Subtype.ext ?_))
        have h := congrArg (fun f => f.hom.hom x) (g.hom.comm k)
        refine h.trans ?_
        rw [wAA k, wK R u G k]
        by_cases hk : k = 0
        · rw [if_pos hk, if_pos hk]; rfl
        · rw [if_neg hk, if_neg hk]; rfl }
  comm k := by
    refine CartanCat.Hom.ext (ObjectProperty.hom_ext _
      (ModuleCat.hom_ext (LinearMap.ext fun x => Subtype.ext ?_)))
    exact congrArg (fun f => f.hom.hom.hom x) (g.comm k)

/-- `ker μ` is the kernel of the product in the category. -/
noncomputable def kerFork_isLimit : Limits.IsLimit (kerFork R u G) :=
  Limits.KernelFork.IsLimit.ofι _ (kerIncl_mul R u G)
    (fun g hg => kerLift R u G g hg)
    (fun g hg => ext₂ rfl)
    (fun g hg m hm => ext₂ <| ModuleCat.hom_ext <| LinearMap.ext fun x => Subtype.ext <|
      congrArg (fun f => f.hom.hom.hom.hom x) hm)

/-- The underlying module. -/
noncomputable abbrev fibreA : Action (CartanCat R u) G ⥤ ModuleCat.{w} R :=
  Action.forget _ G ⋙ fibreFunctorC R u

/-- The coaction `x ↦ 1 ⊗ x` on underlying modules. -/
theorem unitCoaction_hom (X : Action (CartanCat R u) G) :
    ((RingFreeQuantumUniverse.unitCoaction (objA R u G) (unitA R u G)).app X).hom.hom.hom =
      (RingFreeQuantumUniverse.unitCoaction (Ob R G) (unitM R G)).app X.V.V.obj := by
  change (λ_ X).inv.hom.hom.hom ≫ _ = _
  rw [Action.leftUnitor_inv_hom]; rfl

/-- `R[G]` in weight-graded modules with an action of `G`, as a quantum universe. -/
noncomputable def base : RingFreeQuantumUniverse.{w + 1, w} :=
  letI : QOU.BraidKnot.Balanced.BalancedCategory (Action (CartanCat R u) G) := actionBalanced G
  { C := Action (CartanCat R u) G
    hopfHaar := hopfHaarA R u G
    aetherCoaction := RingFreeQuantumUniverse.unitCoaction (objA R u G) (unitA R u G)
    coaction_coassoc := fun X => ext₂ <| by
      change ((RingFreeQuantumUniverse.unitCoaction (objA R u G) (unitA R u G)).app X).hom.hom.hom ≫
          (𝟙 _ ⊗ₘ ((RingFreeQuantumUniverse.unitCoaction (objA R u G) (unitA R u G)).app X).hom.hom.hom) =
        ((RingFreeQuantumUniverse.unitCoaction (objA R u G) (unitA R u G)).app X).hom.hom.hom ≫ _ ≫
          (α_ (objA R u G) (objA R u G) X).hom.hom.hom.hom
      rw [assocHH, unitCoaction_hom]
      exact (GroupAlgebraQuantumUniverse.base R G).coaction_coassoc X.V.V.obj
    coaction_counit := fun X => ext₂ <| by
      change ((RingFreeQuantumUniverse.unitCoaction (objA R u G) (unitA R u G)).app X).hom.hom.hom ≫ _ ≫
          (λ_ X).hom.hom.hom.hom = _
      rw [lamHH, unitCoaction_hom]
      exact (GroupAlgebraQuantumUniverse.base R G).coaction_counit X.V.V.obj }

/-- The model of a quantum universe, with the identity as transcription functor. -/
noncomputable def quModel : QUModel.{w + 1, w, w + 1, w, w} R :=
  letI : QOU.BraidKnot.Balanced.BalancedCategory (Action (CartanCat R u) G) := actionBalanced G
  { base := base R u G
    D := Action (CartanCat R u) G
    transcribe := 𝟭 (Action (CartanCat R u) G)
    transcribeMonoidal := inferInstanceAs (𝟭 (Action (CartanCat R u) G)).Monoidal
    fibre := fibreA R u G
    fibreMonoidal := inferInstanceAs (Action.forget _ G ⋙ fibreFunctorC R u).Monoidal
    fibreFaithful := inferInstanceAs (Action.forget _ G ⋙ fibreFunctorC R u).Faithful
    fibreAdditive := inferInstanceAs (Action.forget _ G ⋙ fibreFunctorC R u).Additive
    fibreLinear := inferInstanceAs ((Action.forget _ G ⋙ fibreFunctorC R u).Linear R)
    transcribedHopfHaar := hopfHaarA R u G
    transcribedObjIso := Iso.refl (objA R u G)
    unitEndEquiv := unitEnd R u G
    differentialForms := kerFork R u G
    differentialForms_isLimit := kerFork_isLimit R u G }

/-- The doublet in weights `(±1, 0)`, with trivial action. -/
noncomputable def objV : Action (CartanCat R u) G := ⟨objVf u, 1⟩

variable {R G} in
/-- A morphism from a tensor square of objects with trivial action. -/
noncomputable def ofV (f : objVf (R := R) u ⊗ objVf u ⟶ 𝟙_ (CartanCat R u)) :
    objV R u G ⊗ objV R u G ⟶ 𝟙_ (Action (CartanCat R u) G) :=
  ⟨f, fun g => by
    change (𝟙 (objVf u) ⊗ₘ 𝟙 (objVf u)) ≫ f = f ≫ 𝟙 _
    rw [id_tensorHom_id, Category.id_comp, Category.comp_id]⟩

variable {R G} in
/-- A morphism to a tensor square of objects with trivial action. -/
noncomputable def toV (f : 𝟙_ (CartanCat R u) ⟶ objVf (R := R) u ⊗ objVf u) :
    𝟙_ (Action (CartanCat R u) G) ⟶ objV R u G ⊗ objV R u G :=
  ⟨f, fun g => by
    change 𝟙 _ ≫ f = f ≫ (𝟙 (objVf u) ⊗ₘ 𝟙 (objVf u))
    rw [id_tensorHom_id, Category.id_comp, Category.comp_id]⟩

/-- First snake identity of the doublet. -/
theorem objV_snake_left :
    (λ_ (objV R u G)).inv ≫ toV u (coformVC u) ▷ objV R u G ≫ (α_ _ _ _).hom ≫
      objV R u G ◁ (ofV u (detVC u) ≫ 𝟙 _) ≫ (ρ_ (objV R u G)).hom = 𝟙 (objV R u G) :=
  Action.Hom.ext <| by
    simp only [Action.comp_hom, Action.leftUnitor_inv_hom, Action.associator_hom_hom,
      Action.rightUnitor_hom_hom]
    exact coformVC_snake_left u

/-- Second snake identity of the doublet. -/
theorem objV_snake_right :
    (ρ_ (objV R u G)).inv ≫ objV R u G ◁ toV u (coformVC u) ≫ (α_ _ _ _).inv ≫
      (ofV u (detVC u) ≫ 𝟙 _) ▷ objV R u G ≫ (λ_ (objV R u G)).hom = 𝟙 (objV R u G) :=
  Action.Hom.ext <| by
    simp only [Action.comp_hom, Action.leftUnitor_hom_hom, Action.associator_inv_hom,
      Action.rightUnitor_inv_hom]
    exact coformVC_snake_right u

/-- The data that the adjoint object needs: a conjugacy class of at least two elements, whose size
is not a zero divisor in `R`. -/
structure GoodClass where
  P : G → Bool
  conj : ∀ g k, P (g * k * g⁻¹) = P k
  trans : ∀ k l, P k = true → P l = true → ∃ g, g * k * g⁻¹ = l
  card : ∀ r : R, (Fintype.card {k // P k = true} : R) * r = 0 → r = 0
  k₀ : G
  k₁ : G
  h₀ : P k₀ = true
  h₁ : P k₁ = true
  ne : k₁ ≠ k₀

variable {R G}

/-- The adjoint module is finite. -/
theorem GoodClass.finite (c : GoodClass R G) : Module.Finite R (adS R c.P) :=
  Module.Finite.iff_fg.2 ((inferInstance : IsNoetherian R (A R G)).noetherian (adS R c.P))

/-- The adjoint object. -/
noncomputable def GoodClass.ad (c : GoodClass R G) : Action (CartanCat R u) G :=
  letI := free_adS R c.P c.k₀ c.h₀
  letI := c.finite
  subObj u (adS R c.P) (conjL_mem_adS c.conj)

/-- The inclusion of the adjoint object in `R[G]`. -/
noncomputable def GoodClass.incl (c : GoodClass R G) : c.ad u ⟶ objA R u G :=
  ofLin (isWtZero_wtZero _) wA (ModuleCat.ofHom (adS R c.P).subtype) fun _ => rfl

/-- **A quantum observable universe with an invariant Haar integral**, for a finite group with a
`GoodClass` and a unit `u` with `u² ≠ 1`. -/
noncomputable def qouModel (c : GoodClass R G) (hu : (u : R) ^ 2 ≠ 1) :
    QOUModel.{w + 1, w, w + 1, w, w} R :=
  { quModel R u G with
    rigid := fun W _ _ =>
      ⟨⟨BraidedCategory.hasLeftDualOfHasRightDual (X := (show Action (CartanCat R u) G from W))⟩,
        ⟨inferInstanceAs (HasRightDual (show Action (CartanCat R u) G from W))⟩⟩
    haarPairing_nondeg := by
      refine (injective_iff_map_eq_zero _).2 fun (a : A R G) ha => ?_
      have hz : ∀ b : A R G, (haarM R G).hom ((mulM R G).hom (a ⊗ₜ[R] b)) = (0 : R) := fun b =>
        LinearMap.congr_fun ha b
      have hs : (∑ h : G, (LinearMap.toSpanSingleton R (A R G) (e h⁻¹)) ∘ₗ (haarM R G).hom ∘ₗ
          (mulM R G).hom ∘ₗ (TensorProduct.mk R (A R G) (A R G)).flip (e h)) = LinearMap.id := by
        refine hom_ext₁ fun x => ?_
        refine (LinearMap.sum_apply _ _ (e x : A R G)).trans ?_
        exact dual_sum_left R G x
      have := (LinearMap.congr_fun hs a).symm.trans (LinearMap.sum_apply _ _ a)
      refine this.trans (Finset.sum_eq_zero fun h _ => ?_)
      change ((haarM R G).hom ((mulM R G).hom (a ⊗ₜ[R] e h)) : R) • (e h⁻¹ : A R G) = 0
      rw [hz, zero_smul]
    adjointObj := c.ad u
    adjointIncl := c.incl u
    adjoint_mono := ⟨fun {Z} g h hgh => ext₂ <| ModuleCat.hom_ext <| LinearMap.ext fun x =>
      Subtype.ext <| congrArg (fun f => f.hom.hom.hom.hom x) hgh⟩
    adjoint_augmented := ext₂ <| ModuleCat.hom_ext <| LinearMap.ext fun x => x.2.2
    adjoint_nontrivial := fun h => by
      have hm : (e c.k₁ - e c.k₀ : A R G) ∈ adS R c.P := by
        refine ⟨fun k hk => ?_, ?_⟩
        · change (Finsupp.single c.k₁ (1 : R)) k - (Finsupp.single c.k₀ (1 : R)) k = 0
          rw [Finsupp.single_eq_of_ne, Finsupp.single_eq_of_ne, sub_zero]
          · rintro rfl; rw [c.h₀] at hk; exact Bool.noConfusion hk
          · rintro rfl; rw [c.h₁] at hk; exact Bool.noConfusion hk
        · rw [map_sub, counitM_e, counitM_e]
          exact sub_self (1 : R)
      have h' : (e c.k₁ - e c.k₀ : A R G) = 0 :=
        congrArg (fun f => f.hom.hom.hom.hom (⟨_, hm⟩ : adS R c.P)) h
      have h1 : (Finsupp.single c.k₁ (1 : R)) c.k₁ - (Finsupp.single c.k₀ (1 : R)) c.k₁ = 0 :=
        congrArg (fun y : A R G => y.coeff c.k₁) h'
      rw [Finsupp.single_eq_same, Finsupp.single_eq_of_ne c.ne, sub_zero] at h1
      exact hu (by rw [← one_mul ((u : R) ^ 2), h1, zero_mul])
    adjoint_vanishing := ⟨fun f f' => by
      have hz : ∀ φ : 𝟙_ (Action (CartanCat R u) G) ⟶ c.ad u, φ = 0 := fun φ =>
        ext₂ <| ModuleCat.hom_ext <| LinearMap.ext_ring <| Subtype.ext <| by
          refine fixed_eq_zero c.trans c.card (φ.hom.hom.hom.hom (1 : R)).1
            (φ.hom.hom.hom.hom (1 : R)).2 fun g => ?_
          have h := congrArg (fun f => (f.hom.hom.hom (1 : R)).1) (φ.comm g)
          exact h.symm
      exact (hz f).trans (hz f').symm⟩
    fundamentalSource := objV R u G
    exteriorSquare := 𝟙_ (Action (CartanCat R u) G)
    exteriorSquareProj := ofV u (detVC u)
    exteriorSquare_epi := ⟨fun {Z} g h hgh => Action.Hom.ext <| by
      have := detVC_epi (R := R) u
      exact (cancel_epi (detVC (R := R) u)).1 (congrArg Action.Hom.hom hgh)⟩
    volumeIso := Iso.refl _
    twistScalar := (u : R)
    twistScalarInv := ((u⁻¹ : Rˣ) : R)
    twistScalar_mul_inv := u.mul_inv
    twist_fundamental := Action.Hom.ext (twist_objVf u)
    exteriorSquare_antisym := Action.Hom.ext (detVC_antisym u)
    coform := toV u (coformVC u)
    coform_snake_left := objV_snake_left R u G
    coform_snake_right := objV_snake_right R u G
    vacuumNoetherian := by
      change MathlibExt.VacuumAlgebra.IsNoetherianAlg (MathlibExt.VacuumAlgebra.Vac R
        (MathlibExt.VacuumAlgebra.transcribedCoform (CartanCat.fibreFunctorC R u)
          (coformVC (R := R) u)))
      rw [transcribedCoformC_eq]
      exact MathlibExt.VacuumAlgebra.isNoetherianAlg_det R
    two_strand_chirality := fun h => by
      have h' : (β_ (objVf (R := R) u) (objVf u)).hom = (β_ (objVf u) (objVf u)).inv :=
        (fibreFunctorC R u).map_injective h
      refine braiding_not_symmetric_on_Vf u hu ?_
      nth_rewrite 2 [h']
      exact Iso.hom_inv_id _ }

end Model

/-! ### The dihedral group of order `2n`, `n` odd -/

section Dihedral

/-- `true` on the reflections. -/
def isRefl {n : ℕ} : DihedralGroup n → Bool
  | .r _ => false
  | .sr _ => true

/-- `isRefl` is a homomorphism to `ℤ/2`. -/
theorem isRefl_mul {n : ℕ} (g k : DihedralGroup n) : isRefl (g * k) = (isRefl g ^^ isRefl k) := by
  cases g <;> cases k <;> rfl

/-- The inverse of a reflection is a reflection. -/
theorem isRefl_inv {n : ℕ} (g : DihedralGroup n) : isRefl g⁻¹ = isRefl g := by
  cases g <;> rfl

/-- There are `n` reflections. -/
theorem card_isRefl (n : ℕ) [NeZero n] :
    Fintype.card {k : DihedralGroup n // isRefl k = true} = n := by
  have E : ZMod n ≃ {k : DihedralGroup n // isRefl k = true} :=
    { toFun := fun i => ⟨.sr i, rfl⟩
      invFun := fun k => match k with
        | ⟨.sr i, _⟩ => i
        | ⟨.r _, h⟩ => Bool.noConfusion h
      left_inv := fun _ => rfl
      right_inv := fun k => match k with
        | ⟨.sr i, _⟩ => rfl
        | ⟨.r _, h⟩ => Bool.noConfusion h }
  rw [← Fintype.card_congr E, ZMod.card]

variable {R : Type w} [CommRing R]

/-- The reflections of the dihedral group of order `2n` form one conjugacy class of `n` elements, for
`n` odd. -/
def reflections (n : ℕ) [NeZero n] [Fact (1 < n)] (hn : Odd n)
    (hR : ∀ r : R, (n : R) * r = 0 → r = 0) :
    GoodClass R (DihedralGroup n) where
  P := isRefl
  conj g k := by rw [isRefl_mul, isRefl_mul, isRefl_inv]; cases isRefl g <;> cases isRefl k <;> rfl
  trans k l hk hl := by
    match k, l with
    | .r _, _ => exact Bool.noConfusion hk
    | .sr _, .r _ => exact Bool.noConfusion hl
    | .sr i, .sr j =>
      obtain ⟨m, hm⟩ := hn
      have h2 : (2 * (m : ZMod n) + 1) = 0 := by
        have := ZMod.natCast_self n
        rw [hm] at this ⊢
        exact_mod_cast this
      refine ⟨.r ((m + 1) * (i - j)), ?_⟩
      rw [DihedralGroup.r_mul_sr, DihedralGroup.inv_r, DihedralGroup.sr_mul_r]
      congr 1
      linear_combination (j - i) * h2
  card r h := hR r (by rwa [card_isRefl] at h)
  k₀ := .sr 0
  k₁ := .sr 1
  h₀ := rfl
  h₁ := rfl
  ne h := one_ne_zero (DihedralGroup.sr.inj h)

/-- In a Noetherian ring every large enough prime number is not a zero divisor.  The annihilators of
`1!, 2!, 3!, …` increase, so they agree from some `N` on.  If `p > N` is prime and `p r = 0`, then
`p! r = 0`, so `N! r = 0`, and `r = 0` because `p` and `N!` are coprime. -/
theorem exists_odd_prime (R : Type w) [CommRing R] [IsNoetherianRing R] :
    ∃ p : ℕ, p.Prime ∧ Odd p ∧ ∀ r : R, (p : R) * r = 0 → r = 0 := by
  let f : ℕ →o Submodule R R :=
    { toFun := fun n => LinearMap.ker (LinearMap.mulLeft R (n.factorial : R))
      monotone' := fun m n hmn r hr => by
        obtain ⟨c, hc⟩ := Nat.factorial_dvd_factorial hmn
        change (n.factorial : R) * r = 0
        have hr' : (m.factorial : R) * r = 0 := hr
        rw [hc, Nat.cast_mul, mul_comm (m.factorial : R), mul_assoc, hr', mul_zero] }
  obtain ⟨N, hN⟩ := monotone_stabilizes_iff_noetherian.2 (inferInstanceAs (IsNoetherian R R)) f
  obtain ⟨p, hpN, hp⟩ := Nat.exists_infinite_primes (N + 3)
  refine ⟨p, hp, hp.odd_of_ne_two (by omega), fun r hr => ?_⟩
  have h1 : r ∈ f p := by
    obtain ⟨c, hc⟩ := Nat.dvd_factorial hp.pos le_rfl
    change (p.factorial : R) * r = 0
    rw [hc, Nat.cast_mul, mul_comm (p : R), mul_assoc, hr, mul_zero]
  rw [← hN p (by omega)] at h1
  have h2 : (N.factorial : R) * r = 0 := h1
  obtain ⟨a, b, hab⟩ := Nat.isCoprime_iff_coprime.2
    ((hp.coprime_iff_not_dvd (n := N.factorial)).2 fun h => by
      have := (hp.dvd_factorial).1 h
      omega)
  have h3 : (a : R) * p + b * (N.factorial : R) = 1 := by
    exact_mod_cast congrArg (Int.cast : ℤ → R) hab
  calc r = ((a : R) * p + b * (N.factorial : R)) * r := by rw [h3, one_mul]
    _ = a * (p * r) + b * (N.factorial * r) := by ring
    _ = 0 := by rw [hr, h2, mul_zero, mul_zero, add_zero]

end Dihedral

/-! ### Truncation and causal axioms -/

section Extra

variable (R : Type w) [CommRing R] [IsNoetherianRing R] (u : Rˣ)
variable (G : Type) [Group G] [DecidableEq G] [Fintype G]

omit [DecidableEq G] [Fintype G] [IsNoetherianRing R] in
/-- The inverse left unitor on underlying modules. -/
theorem lamInvHH (X : Action (CartanCat R u) G) : (λ_ X).inv.hom.hom.hom = (λ_ X.V.V.obj).inv := by
  rw [Action.leftUnitor_inv_hom]; rfl

omit [DecidableEq G] [Fintype G] [IsNoetherianRing R] in
/-- The inverse right unitor on underlying modules. -/
theorem rhoInvHH (X : Action (CartanCat R u) G) : (ρ_ X).inv.hom.hom.hom = (ρ_ X.V.V.obj).inv := by
  rw [Action.rightUnitor_inv_hom]; rfl

omit [DecidableEq G] [Fintype G] [IsNoetherianRing R] in
/-- The inverse associator on underlying modules. -/
theorem assocInvHH (X Y Z : Action (CartanCat R u) G) :
    (α_ X Y Z).inv.hom.hom.hom = (α_ X.V.V.obj Y.V.V.obj Z.V.V.obj).inv := by
  rw [Action.associator_inv_hom]; rfl

omit [IsNoetherianRing R] in
/-- The Frobenius comultiplication and the coevaluation commute with conjugation. -/
theorem conj_coevM (g : G) :
    TensorProduct.map (conjL R g) (conjL R g) ((coevM R G).hom (1 : R)) =
      (coevM R G).hom (1 : R) := by
  rw [coevM_one, map_sum]
  refine Fintype.sum_equiv (MulAut.conj g).toEquiv _ _ fun h => ?_
  rw [TensorProduct.map_tmul, conjL_e, conjL_e]
  change _ = (e (g * h * g⁻¹) : A R G) ⊗ₜ[R] (e (g * h * g⁻¹)⁻¹ : A R G)
  rw [conj_inv]

omit [IsNoetherianRing R] in
theorem conj_frobComulM (g x : G) :
    TensorProduct.map (conjL R g) (conjL R g)
        ((frobComulM R G).hom (e x)) =
      (frobComulM R G).hom (conjL R g (e x)) := by
  rw [frobComulM_e, conjL_e, frobComulM_e,
    map_sum]
  refine Fintype.sum_equiv (MulAut.conj g).toEquiv _ _ fun h => ?_
  rw [TensorProduct.map_tmul, conjL_e, conjL_e]
  change _ = (e (g * x * g⁻¹ * (g * h * g⁻¹)) : A R G) ⊗ₜ[R] (e (g * h * g⁻¹)⁻¹ : A R G)
  rw [conj_inv, conj_mul]

/-- `R[G]` with conjugation, as a Frobenius object. -/
noncomputable def frobA : QOU.FrobeniusHopfData (Action (CartanCat R u) G) where
  obj := objA R u G
  mul := mulA R u G
  unit := unitA R u G
  comul := ofLin wA wAA (frobComulM R G) fun g =>
    mor_ext₁ fun x => (conj_frobComulM R G g x).symm
  counit := haarA R u G
  antipode := antipodeA R u G
  frobeniusForm := haarA R u G
  coevaluation := ofLin w1 wAA (coevM R G) fun g =>
    ModuleCat.hom_ext <| LinearMap.ext_ring (conj_coevM R G g).symm
  pairing_snake_left := ext₂ <| by
    change (ρ_ (objA R u G)).inv.hom.hom.hom ≫ _ ≫
      (α_ (objA R u G) (objA R u G) (objA R u G)).inv.hom.hom.hom ≫ _ ≫
      (λ_ (objA R u G)).hom.hom.hom.hom = _
    rw [rhoInvHH, assocInvHH, lamHH]
    exact (GroupAlgebraQuantumUniverse.frob R G).pairing_snake_left
  pairing_snake_right := ext₂ <| by
    change (λ_ (objA R u G)).inv.hom.hom.hom ≫ _ ≫
      (α_ (objA R u G) (objA R u G) (objA R u G)).hom.hom.hom.hom ≫ _ ≫
      (ρ_ (objA R u G)).hom.hom.hom.hom = _
    rw [lamInvHH, assocHH, rhoHH]
    exact (GroupAlgebraQuantumUniverse.frob R G).pairing_snake_right
  frobenius_relation := ext₂ <| by
    change _ = _ ≫ (α_ (objA R u G) (objA R u G) (objA R u G)).hom.hom.hom.hom ≫ _
    rw [assocHH]
    exact (GroupAlgebraQuantumUniverse.frob R G).frobenius_relation
  one_mul := (hopfHaarA R u G).one_mul
  mul_one := (hopfHaarA R u G).mul_one
  mul_assoc := (hopfHaarA R u G).mul_assoc
  counit_comul := ext₂ (GroupAlgebraQuantumUniverse.frob R G).counit_comul
  comul_counit := ext₂ (GroupAlgebraQuantumUniverse.frob R G).comul_counit
  comul_assoc := ext₂ <| by
    change _ = _ ≫ _ ≫ (α_ (objA R u G) (objA R u G) (objA R u G)).hom.hom.hom.hom
    rw [assocHH]
    exact (GroupAlgebraQuantumUniverse.frob R G).comul_assoc
  antipode_anti_mul := (hopfHaarA R u G).antipode_anti_mul
  antipode_anti_comul := ext₂ <| by
    change _ = _ ≫ (β_ (objA R u G) (objA R u G)).hom.hom.hom.hom ≫ _
    rw [braid_objA]
    exact (GroupAlgebraQuantumUniverse.frob R G).antipode_anti_comul
  antipode_unit := (hopfHaarA R u G).antipode_unit
  antipode_counit := (hopfHaarA R u G).antipode_haarIntegral
  antipode_frobeniusForm := (hopfHaarA R u G).antipode_haarIntegral

variable {R G}

/-- The whole of `R[G]` is a Frobenius truncation of itself, on which the two traces agree. -/
noncomputable def truncation (c : GoodClass R G) (hu : (u : R) ^ 2 ≠ 1) :
    PeterWeylFrobeniusTruncation (qouModel u c hu).transcribedHopfHaar where
  truncFrob := frobA R u G
  incl := 𝟙 (objA R u G)
  incl_mono := inferInstanceAs (Mono (𝟙 (objA R u G)))
  frobenius_symmetric f := ext₂ <| GroupAlgebraQuantumUniverse.frob_symmetric R G f.hom.hom.hom
  ev_compat := by
    change (𝟙 (objA R u G) ⊗ₘ 𝟙 (objA R u G)) ≫ mulA R u G ≫ haarA R u G = mulA R u G ≫ haarA R u G
    rw [MonoidalCategory.id_tensorHom_id, Category.id_comp]

/-- The model with the constant vacuum presheaf satisfies the causal axioms on every causal prefix
lattice. -/
noncomputable def causal (c : GoodClass R G) (hu : (u : R) ^ 2 ≠ 1) (α : Type) [DistribLattice α] [OrderBot α]
    (δ : R) : QUModel.CausalChirality.{w + 1, w, w + 1, w, w, 0, w} (qouModel u c hu).toQUModel α :=
  .ofRingGluing _ (constVacuum R α δ) fun _ _ _ _ xa _ hab =>
    ⟨xa, ⟨rfl, hab⟩, fun _ hy => hy.1⟩

/-- **Quantum observable universes with an invariant Haar integral exist.**  Let `R` be a commutative
Noetherian ring and `q` a unit of `R` with `q² ≠ 1`.  There is a prime `p ≥ 3` for which the group
algebra of the dihedral group of order `2p`, with the group acting by conjugation, is the Hopf–Haar
object of a quantum observable universe with twist `q`.  It is a finite Frobenius truncation of itself,
and it satisfies the causal axioms on every causal prefix lattice. -/
theorem exists_qouModel (R : Type w) [CommRing R] [IsNoetherianRing R] (q : Rˣ)
    (hq : (q : R) ^ 2 ≠ 1) :
    ∃ M : QOUModel.{w + 1, w, w + 1, w, w} R, M.twistScalar = (q : R) ∧
      Nonempty (PeterWeylFrobeniusTruncation M.transcribedHopfHaar) ∧
      ∀ (α : Type) [DistribLattice α] [OrderBot α],
        Nonempty (QUModel.CausalChirality.{w + 1, w, w + 1, w, w, 0, w} M.toQUModel α) := by
  obtain ⟨p, hp, hodd, hR⟩ := exists_odd_prime R
  haveI : NeZero p := ⟨hp.ne_zero⟩
  haveI : Fact (1 < p) := ⟨hp.one_lt⟩
  let c : GoodClass R (DihedralGroup p) := reflections p hodd hR
  exact ⟨qouModel q c hq, rfl, ⟨truncation q c hq⟩, fun α _ _ => ⟨causal q c hq α 0⟩⟩

/-- **The finite model.** The model of `exists_qouModel`, with one more property: one turn moves across every pairing of its
category, so an antiparticle keeps the time of its particle. -/
theorem exists_qouModel_timeMoves (R : Type w) [CommRing R] [IsNoetherianRing R] (q : Rˣ)
    (hq : (q : R) ^ 2 ≠ 1) :
    ∃ M : QOUModel.{w + 1, w, w + 1, w, w} R, M.twistScalar = (q : R) ∧ TimeMoves M.base.C ∧
      Nonempty (PeterWeylFrobeniusTruncation M.transcribedHopfHaar) ∧
      ∀ (α : Type) [DistribLattice α] [OrderBot α],
        Nonempty (QUModel.CausalChirality.{w + 1, w, w + 1, w, w, 0, w} M.toQUModel α) := by
  obtain ⟨p, hp, hodd, hR⟩ := exists_odd_prime R
  haveI : NeZero p := ⟨hp.ne_zero⟩
  haveI : Fact (1 < p) := ⟨hp.one_lt⟩
  let c : GoodClass R (DihedralGroup p) := reflections p hodd hR
  exact ⟨qouModel q c hq, rfl, timeMoves_action _ (timeMoves_cartan q), ⟨truncation q c hq⟩,
    fun α _ _ => ⟨causal q c hq α 0⟩⟩

end Extra

end QOU.GroupAlgebraObservableUniverse
