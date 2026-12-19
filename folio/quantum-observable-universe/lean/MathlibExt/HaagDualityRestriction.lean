import Mathlib.CategoryTheory.Monoidal.Braided.Basic

/-!
# Presheaf restriction from Haag duality in a braided monoidal category

Attack E2 of the structural-gaps synthesis (litlfred/qou PR #14200, gap E, §6 and §11).
Preregistered in `computations/probes/haag_duality_restriction/PREREGISTRATION.md`.

PR #14208 (`MathlibExt/MugerCentre.lean`, `comm_of_restriction`) showed that a multiplicative
restriction defined on **all** of `End(X ⊗ X)` forces `End X` to be commutative, so
transparency (the Müger centre) cannot supply restriction. Algebraic QFT obtains restriction
differently: from **Haag duality**, the statement that the algebra of a region is the commutant
of the algebra of its causal complement (Haag, *Local Quantum Physics*, III.4; Vasselli,
arXiv:1211.1812, §3, "punctured Haag duality"). This file states that axiom in a monoidal
category and derives restriction from it.

## Setting

A region is an object `X`, its causal complement an object `Y`, the joint system `X ⊗ Y`. The
region's algebra is the image of `End X` under `f ↦ f ▷ Y`; the complement's algebra is the image
of `End Y` under `g ↦ X ◁ g`.

## Results

* `whiskerRight_commutesWithComplement` (P1): locality is free. Every `f ▷ Y` commutes with
  every `X ◁ g` (interchange law), in any monoidal category. So `HaagDual X Y` is exactly the
  reverse inclusion: the commutant of the complement contains nothing else.
* `restrict`, `restrict_whiskerRight`, `restrict_comp`, `restrict_id` (P2): under Haag duality and
  faithfulness of whiskering, restriction `A(Y)' → End X` exists on the relative commutant
  `A(Y)'`, is unique, retracts whiskering, and is a unital monoid homomorphism.
* `whiskerFaithful_of_splitVacuum`: a split vacuum `η ≫ ε = 𝟙` on `Y` gives faithfulness.
* `restrict_eq_vacuumRestrict`, `haagDual_iff_vacuumRestrict` (P3): on `A(Y)'` the restriction
  is the vacuum conditional expectation `F ↦ ι ≫ F ≫ π` of PR #14208, and Haag duality holds iff
  that expectation reconstructs every element of `A(Y)'`.
* `restrict_trans` (P5, presheaf law): restricting `(X ⊗ Y) ⊗ Z → X ⊗ Y → X` in two steps gives
  a one-step restriction to `X` with complement `Y ⊗ Z`, up to the associator.
* `haagDual_iff_left_over`, `haagDual_iff_left_under` (P6, braided form): Haag duality on
  `X ⊗ Y` is equivalent to Haag duality on `Y ⊗ X` with the complement moved across by the over
  crossing, and equally by the under crossing. So the axiom does not depend on a choice of
  crossing: it is braided-invariant, with no symmetry assumed.
* `haagDual_unit` (P7): a region with empty complement satisfies Haag duality.

The no-go of PR #14208 does not apply (P4): `restrict` is defined only on `A(Y)'`, and the
braiding `β_{X,X}` used in that proof need not lie in `A(X)'` (this is not proved here).

Only P6 uses the braiding; P1–P5 and P7 hold in any monoidal category. No linear structure,
ring, ribbon structure or measured value enters.
-/

namespace MathlibExt.HaagDualityRestriction

open CategoryTheory MonoidalCategory BraidedCategory

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

/-- `F` lies in the relative commutant `A(Y)'`: it commutes with the complement's algebra. -/
def CommutesWithComplement {X Y : C} (F : X ⊗ Y ⟶ X ⊗ Y) : Prop :=
  ∀ g : Y ⟶ Y, F ≫ (X ◁ g) = (X ◁ g) ≫ F

/-- **Haag duality** for the region `X` with causal complement `Y`: the commutant of the
complement's algebra is the region's algebra. -/
def HaagDual (X Y : C) : Prop :=
  ∀ F : X ⊗ Y ⟶ X ⊗ Y, CommutesWithComplement F → ∃ f : X ⟶ X, F = f ▷ Y

/-- Whiskering by the complement is faithful on `End X`. -/
def WhiskerFaithful (X Y : C) : Prop :=
  ∀ f f' : X ⟶ X, f ▷ Y = f' ▷ Y → f = f'

/-! ## P1: locality is free -/

theorem whiskerRight_commutesWithComplement {X Y : C} (f : X ⟶ X) :
    CommutesWithComplement (f ▷ Y) := fun g => (whisker_exchange f g).symm

theorem commutesWithComplement_id (X Y : C) : CommutesWithComplement (𝟙 (X ⊗ Y)) := by
  intro g; simp

theorem commutesWithComplement_comp {X Y : C} {F G : X ⊗ Y ⟶ X ⊗ Y}
    (hF : CommutesWithComplement F) (hG : CommutesWithComplement G) :
    CommutesWithComplement (F ≫ G) := by
  intro g
  rw [Category.assoc, hG g, ← Category.assoc, hF g, Category.assoc]

/-! ## P2: restriction on the relative commutant -/

section Restrict

variable {X Y : C}

/-- The restriction of an element of `A(Y)'` to the region `X`. -/
noncomputable def restrict (hH : HaagDual X Y) (F : X ⊗ Y ⟶ X ⊗ Y)
    (hF : CommutesWithComplement F) : X ⟶ X :=
  (hH F hF).choose

theorem restrict_spec (hH : HaagDual X Y) (F : X ⊗ Y ⟶ X ⊗ Y)
    (hF : CommutesWithComplement F) : F = restrict hH F hF ▷ Y :=
  (hH F hF).choose_spec

theorem restrict_eq_of (hH : HaagDual X Y) (hfaith : WhiskerFaithful X Y)
    {F : X ⊗ Y ⟶ X ⊗ Y} (hF : CommutesWithComplement F) {f : X ⟶ X} (h : F = f ▷ Y) :
    restrict hH F hF = f :=
  hfaith _ _ ((restrict_spec hH F hF).symm.trans h)

/-- Restriction retracts whiskering. -/
theorem restrict_whiskerRight (hH : HaagDual X Y) (hfaith : WhiskerFaithful X Y)
    (f : X ⟶ X) : restrict hH (f ▷ Y) (whiskerRight_commutesWithComplement f) = f :=
  restrict_eq_of hH hfaith _ rfl

/-- Restriction is multiplicative on `A(Y)'`. -/
theorem restrict_comp (hH : HaagDual X Y) (hfaith : WhiskerFaithful X Y)
    {F G : X ⊗ Y ⟶ X ⊗ Y} (hF : CommutesWithComplement F) (hG : CommutesWithComplement G) :
    restrict hH (F ≫ G) (commutesWithComplement_comp hF hG) =
      restrict hH F hF ≫ restrict hH G hG := by
  apply restrict_eq_of hH hfaith
  rw [comp_whiskerRight, ← restrict_spec, ← restrict_spec]

/-- Restriction is unital. -/
theorem restrict_id (hH : HaagDual X Y) (hfaith : WhiskerFaithful X Y) :
    restrict hH (𝟙 (X ⊗ Y)) (commutesWithComplement_id X Y) = 𝟙 X :=
  restrict_eq_of hH hfaith _ (id_whiskerRight X Y).symm

/-- Restriction is the unique map on `A(Y)'` that inverts whiskering. -/
theorem restrict_unique (hH : HaagDual X Y) (hfaith : WhiskerFaithful X Y)
    (r : ∀ F : X ⊗ Y ⟶ X ⊗ Y, CommutesWithComplement F → (X ⟶ X))
    (hr : ∀ F hF, F = r F hF ▷ Y) (F : X ⊗ Y ⟶ X ⊗ Y) (hF : CommutesWithComplement F) :
    r F hF = restrict hH F hF :=
  (restrict_eq_of hH hfaith hF (hr F hF)).symm

end Restrict

/-! ## P3: the split vacuum and the vacuum conditional expectation -/

section Vacuum

variable {X Y : C} (η : 𝟙_ C ⟶ Y) (ε : Y ⟶ 𝟙_ C)

/-- Inclusion of `X` as the vacuum sector of `X ⊗ Y` (as in PR #14208). -/
def vacIn : X ⟶ X ⊗ Y := (ρ_ X).inv ≫ X ◁ η

/-- Projection of `X ⊗ Y` onto the vacuum sector. -/
def vacOut : X ⊗ Y ⟶ X := X ◁ ε ≫ (ρ_ X).hom

/-- The vacuum conditional expectation `End(X ⊗ Y) → End X`. -/
def vacuumRestrict (F : X ⊗ Y ⟶ X ⊗ Y) : X ⟶ X := vacIn (X := X) η ≫ F ≫ vacOut (X := X) ε

variable {η ε}

theorem vacuumRestrict_whiskerRight (hv : η ≫ ε = 𝟙 _) (f : X ⟶ X) :
    vacuumRestrict η ε (f ▷ Y) = f := by
  unfold vacuumRestrict vacIn vacOut
  simp only [Category.assoc]
  rw [whisker_exchange_assoc, ← whiskerLeft_comp_assoc, hv]
  simp

/-- A split vacuum makes whiskering faithful. -/
theorem whiskerFaithful_of_splitVacuum (hv : η ≫ ε = 𝟙 _) : WhiskerFaithful X Y := by
  intro f f' h
  rw [← vacuumRestrict_whiskerRight hv f, ← vacuumRestrict_whiskerRight hv f', h]

/-- Under Haag duality the restriction is the vacuum conditional expectation on `A(Y)'`. -/
theorem restrict_eq_vacuumRestrict (hv : η ≫ ε = 𝟙 _) (hH : HaagDual X Y)
    (F : X ⊗ Y ⟶ X ⊗ Y) (hF : CommutesWithComplement F) :
    restrict hH F hF = vacuumRestrict η ε F := by
  conv_rhs => rw [restrict_spec hH F hF]
  rw [vacuumRestrict_whiskerRight hv]

/-- With a split vacuum, Haag duality holds iff the vacuum expectation reconstructs every
element of `A(Y)'`. -/
theorem haagDual_iff_vacuumRestrict (hv : η ≫ ε = 𝟙 _) :
    HaagDual X Y ↔
      ∀ F : X ⊗ Y ⟶ X ⊗ Y, CommutesWithComplement F → vacuumRestrict η ε F ▷ Y = F := by
  constructor
  · intro hH F hF
    rw [← restrict_eq_vacuumRestrict hv hH F hF, ← restrict_spec]
  · intro h F hF
    exact ⟨_, (h F hF).symm⟩

end Vacuum

/-! ## Factor condition: what Haag duality forces on the complement -/

section Factor

variable {X Y : C}

/-- A central element of `End Y`, whiskered onto `X`, commutes with the complement's algebra. -/
theorem whiskerLeft_central_commutes {z : Y ⟶ Y} (hz : ∀ g : Y ⟶ Y, z ≫ g = g ≫ z) :
    CommutesWithComplement (X ◁ z) := by
  intro g
  rw [← whiskerLeft_comp, ← whiskerLeft_comp, hz g]

/-- Under Haag duality every central element of `End Y` acts on `X ⊗ Y` as an operator on `X`. -/
theorem haagDual_central (hH : HaagDual X Y) {z : Y ⟶ Y}
    (hz : ∀ g : Y ⟶ Y, z ≫ g = g ≫ z) : ∃ f : X ⟶ X, X ◁ z = f ▷ Y :=
  hH _ (whiskerLeft_central_commutes hz)

/-- The vacuum expectation of `X ◁ z` is `X` whiskered with the vacuum scalar `η ≫ z ≫ ε`. -/
theorem vacuumRestrict_whiskerLeft (η : 𝟙_ C ⟶ Y) (ε : Y ⟶ 𝟙_ C) (z : Y ⟶ Y) :
    vacuumRestrict η ε (X ◁ z) = (ρ_ X).inv ≫ X ◁ (η ≫ z ≫ ε) ≫ (ρ_ X).hom := by
  unfold vacuumRestrict vacIn vacOut
  simp only [Category.assoc, whiskerLeft_comp]

/-- **Factor condition.** Under Haag duality with a split vacuum, every central `z ∈ End Y` acts
on `X ⊗ Y` as the vacuum scalar `η ≫ z ≫ ε ∈ End 𝟙`, whiskered onto `X`. So a complement whose
endomorphism algebra has a central element that is not a vacuum scalar on `X ⊗ Y` (for example
a degree projection on a graded object with two inequivalent summands) violates Haag duality:
the complement must be a factor, as local algebras are in algebraic QFT. -/
theorem haagDual_factor {η : 𝟙_ C ⟶ Y} {ε : Y ⟶ 𝟙_ C} (hv : η ≫ ε = 𝟙 _) (hH : HaagDual X Y)
    {z : Y ⟶ Y} (hz : ∀ g : Y ⟶ Y, z ≫ g = g ≫ z) :
    X ◁ z = ((ρ_ X).inv ≫ X ◁ (η ≫ z ≫ ε) ≫ (ρ_ X).hom) ▷ Y := by
  have h := (haagDual_iff_vacuumRestrict hv).mp hH (X ◁ z) (whiskerLeft_central_commutes hz)
  rw [vacuumRestrict_whiskerLeft] at h
  exact h.symm

/-- **Vacuum region.** Haag duality for the empty region `𝟙` with complement `Y` is exactly the
factor condition: every central `z ∈ End Y` is a scalar from `End 𝟙`. -/
theorem haagDual_unit_left_iff_factor (Y : C) :
    HaagDual (𝟙_ C) Y ↔
      ∀ z : Y ⟶ Y, (∀ g : Y ⟶ Y, z ≫ g = g ≫ z) → ∃ c : 𝟙_ C ⟶ 𝟙_ C, 𝟙_ C ◁ z = c ▷ Y := by
  constructor
  · intro hH z hz
    exact haagDual_central hH hz
  · intro h F hF
    set z := (λ_ Y).inv ≫ F ≫ (λ_ Y).hom with hzdef
    have hFz : F = 𝟙_ C ◁ z := by rw [id_whiskerLeft, hzdef]; simp
    have hz : ∀ g : Y ⟶ Y, z ≫ g = g ≫ z := by
      intro g
      have e := hF g
      rw [id_whiskerLeft] at e
      have e2 := congrArg (fun k => (λ_ Y).inv ≫ k ≫ (λ_ Y).hom) e
      simpa [hzdef, Category.assoc] using e2
    obtain ⟨c, hc⟩ := h z hz
    exact ⟨c, hFz.trans hc⟩

end Factor

/-! ## P5: the presheaf law -/

/-- Restricting `(X ⊗ Y) ⊗ Z → X ⊗ Y → X` in two steps gives a restriction to `X` with complement
`Y ⊗ Z`: the associator carries `F` to the whiskering of the two-step restriction. -/
theorem restrict_trans {X Y Z : C} (hXY : HaagDual X Y) (hXYZ : HaagDual (X ⊗ Y) Z)
    (F : (X ⊗ Y) ⊗ Z ⟶ (X ⊗ Y) ⊗ Z) (hF : CommutesWithComplement F)
    (hG : CommutesWithComplement (restrict hXYZ F hF)) :
    (α_ X Y Z).inv ≫ F ≫ (α_ X Y Z).hom = restrict hXY (restrict hXYZ F hF) hG ▷ (Y ⊗ Z) := by
  rw [whiskerRight_tensor, ← restrict_spec hXY _ hG, ← restrict_spec hXYZ F hF]

/-- The transported element lies in the relative commutant of the complement `Y ⊗ Z`. -/
theorem restrict_trans_commutes {X Y Z : C} (hXY : HaagDual X Y) (hXYZ : HaagDual (X ⊗ Y) Z)
    (F : (X ⊗ Y) ⊗ Z ⟶ (X ⊗ Y) ⊗ Z) (hF : CommutesWithComplement F)
    (hG : CommutesWithComplement (restrict hXYZ F hF)) :
    CommutesWithComplement ((α_ X Y Z).inv ≫ F ≫ (α_ X Y Z).hom) := by
  rw [restrict_trans hXY hXYZ F hF hG]
  exact whiskerRight_commutesWithComplement _

/-- With faithfulness for `X` and `Y ⊗ Z` and Haag duality there, the two-step restriction is
the one-step restriction. -/
theorem restrict_trans_eq {X Y Z : C} (hXY : HaagDual X Y) (hXYZ : HaagDual (X ⊗ Y) Z)
    (hX : HaagDual X (Y ⊗ Z)) (hfaith : WhiskerFaithful X (Y ⊗ Z))
    (F : (X ⊗ Y) ⊗ Z ⟶ (X ⊗ Y) ⊗ Z) (hF : CommutesWithComplement F)
    (hG : CommutesWithComplement (restrict hXYZ F hF)) :
    restrict hX _ (restrict_trans_commutes hXY hXYZ F hF hG) =
      restrict hXY (restrict hXYZ F hF) hG :=
  restrict_eq_of hX hfaith _ (restrict_trans hXY hXYZ F hF hG)

/-! ## P7: empty complement -/

theorem haagDual_unit (X : C) : HaagDual X (𝟙_ C) := by
  intro F _
  refine ⟨(ρ_ X).inv ≫ F ≫ (ρ_ X).hom, ?_⟩
  rw [whiskerRight_id]
  simp

/-! ## P6: the braided form -/

section Transport

omit [MonoidalCategory C] in
/-- Transport of a commutant-equals-image statement along an isomorphism that intertwines the
two families on both sides. -/
theorem commutant_image_transport {P Q : C} (e : P ≅ Q) {S T : Type*}
    (a : S → (P ⟶ P)) (b : S → (Q ⟶ Q)) (c : T → (P ⟶ P)) (d : T → (Q ⟶ Q))
    (hab : ∀ s, a s ≫ e.hom = e.hom ≫ b s) (hcd : ∀ t, c t ≫ e.hom = e.hom ≫ d t)
    (hP : ∀ F : P ⟶ P, (∀ s, F ≫ a s = a s ≫ F) → ∃ t, F = c t) :
    ∀ G : Q ⟶ Q, (∀ s, G ≫ b s = b s ≫ G) → ∃ t, G = d t := by
  have hba : ∀ s, e.inv ≫ a s = b s ≫ e.inv := by
    intro s
    rw [← cancel_mono e.hom]
    simp [hab s]
  intro G hG
  obtain ⟨t, ht⟩ := hP (e.hom ≫ G ≫ e.inv) (by
    intro s
    simp only [Category.assoc]
    rw [hba s, ← Category.assoc G, hG s, reassoc_of% (hab s)]
    simp only [Category.assoc])
  refine ⟨t, ?_⟩
  have : G = e.inv ≫ (e.hom ≫ G ≫ e.inv) ≫ e.hom := by simp
  rw [this, ht, hcd t]
  simp

omit [MonoidalCategory C] in
theorem commutant_image_transport_iff {P Q : C} (e : P ≅ Q) {S T : Type*}
    (a : S → (P ⟶ P)) (b : S → (Q ⟶ Q)) (c : T → (P ⟶ P)) (d : T → (Q ⟶ Q))
    (hab : ∀ s, a s ≫ e.hom = e.hom ≫ b s) (hcd : ∀ t, c t ≫ e.hom = e.hom ≫ d t) :
    (∀ F : P ⟶ P, (∀ s, F ≫ a s = a s ≫ F) → ∃ t, F = c t) ↔
      (∀ G : Q ⟶ Q, (∀ s, G ≫ b s = b s ≫ G) → ∃ t, G = d t) := by
  have flip : ∀ {u : P ⟶ P} {w : Q ⟶ Q}, u ≫ e.hom = e.hom ≫ w → w ≫ e.symm.hom = e.symm.hom ≫ u := by
    intro u w h
    simp only [Iso.symm_hom]
    rw [← cancel_mono e.hom]
    simp [h]
  exact ⟨commutant_image_transport e a b c d hab hcd,
    commutant_image_transport e.symm b a d c (fun s => flip (hab s)) (fun t => flip (hcd t))⟩

end Transport

section Braided

variable [BraidedCategory C]

/-- Haag duality with the complement on the left: the commutant of `{g ▷ X}` in `End(Y ⊗ X)` is
`{Y ◁ f}`. -/
def HaagDualLeft (Y X : C) : Prop :=
  ∀ G : Y ⊗ X ⟶ Y ⊗ X, (∀ g : Y ⟶ Y, G ≫ (g ▷ X) = (g ▷ X) ≫ G) → ∃ f : X ⟶ X, G = Y ◁ f

/-- P6, over crossing: Haag duality is unchanged when the complement is moved to the other side
by `β_{X,Y}`. -/
theorem haagDual_iff_left_over (X Y : C) : HaagDual X Y ↔ HaagDualLeft Y X :=
  commutant_image_transport_iff (β_ X Y) (fun g : Y ⟶ Y => X ◁ g) (fun g => g ▷ X)
    (fun f : X ⟶ X => f ▷ Y) (fun f => Y ◁ f)
    (fun g => braiding_naturality_right X g) (fun f => braiding_naturality_left f Y)

/-- P6, under crossing: the same holds when the complement is moved by `β_{Y,X}⁻¹`. -/
theorem haagDual_iff_left_under (X Y : C) : HaagDual X Y ↔ HaagDualLeft Y X :=
  commutant_image_transport_iff (β_ Y X).symm (fun g : Y ⟶ Y => X ◁ g) (fun g => g ▷ X)
    (fun f : X ⟶ X => f ▷ Y) (fun f => Y ◁ f)
    (fun g => by
      simp only [Iso.symm_hom]
      rw [← cancel_mono (β_ Y X).hom]
      simp [braiding_naturality_left])
    (fun f => by
      simp only [Iso.symm_hom]
      rw [← cancel_mono (β_ Y X).hom]
      simp [braiding_naturality_right])

/-- **The braiding lies in the commutant of the complement** when `X`'s endomorphisms whisker the
same on both sides (for example when `End X` consists of scalars from `End 𝟙`, as for a simple
object over an algebraically closed field). -/
theorem braiding_commutesWithComplement {X : C} (hsc : ∀ g : X ⟶ X, X ◁ g = g ▷ X) :
    CommutesWithComplement (β_ X X).hom := by
  intro g
  rw [braiding_naturality_right, hsc g]

/-- **Haag duality makes the self-braiding local.** If `X ⊗ X` satisfies Haag duality and
`End X` whiskers the same on both sides, the braiding `β_{X,X}` is an operator on the first factor
alone: `β_{X,X} = f ▷ X`. In a Hecke-type model, where `β` on `V ⊗ V` has two distinct
eigenvalues `q` and `-q⁻¹` while `f ▷ V` is a scalar for simple `V`, this is impossible, so Haag
duality fails there. -/
theorem haagDual_self_braiding_local {X : C} (hH : HaagDual X X)
    (hsc : ∀ g : X ⟶ X, X ◁ g = g ▷ X) : ∃ f : X ⟶ X, (β_ X X).hom = f ▷ X :=
  hH _ (braiding_commutesWithComplement hsc)

end Braided

end MathlibExt.HaagDualityRestriction
