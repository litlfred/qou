import CompactQuantumMetrics.DatumCharges
import CompactQuantumMetrics.DatumSector
import MathlibExt.StrandsSplitSimple
import MathlibExt.ChargeOfADual
import QOU.StandardModel.StandardModelObjects

/-!
# The generation as the even exterior object of two charged strands

`D` is a datum, `W = D.Y j` and `V = D.Y i` are two of its strands, of degrees `k` and `l`, and `L` is a line. The charged
strands are `W ⊗ L^x` and `V ⊗ L^y`.

* `levelStates`: the exterior states of `(W ⊗ L^x) ⊕ (V ⊗ L^y)` at the levels `n` with `P n` are the finite sum of the
  states `Λᵃ W ⊗ Λᵇ V ⊗ L^(a x + b y)` with `P (a + b)`. So `evenSum` is the even exterior object and `oddSum` the odd one,
  in the sense of `def:exterior-states-of-a-sum`.
* `exterior_dual_iff`: for `k + l` odd, the odd exterior object is a dual of the even one exactly if `k x + l y = 0`. This is
  the equivalence under "Immediate consequences" of `def:standard-model`, for all degrees with an odd sum. The direction from
  the duality to the charges needs that the square `u` of the crossing of `L` with itself has `u ^ m - 1` a unit for every
  `m ≠ 0`. Over a field this says that `u` is not a root of unity, which is the clause on lines of `def:elementary-strand`.
* `det_unit_iff`: under the same condition, the top exterior object is the unit object exactly if `k x + l y = 0`.
* `exists_standardModel_exterior`: **S1** and **S2** for the explicit Standard Model, with the exterior objects themselves, and
  the last clause of **S0**: every object with a dual is built from `V`, `W`, `L` and the dual of `L`.
-/

set_option backward.isDefEq.respectTransparency false
set_option autoImplicit false

open CategoryTheory MonoidalCategory Limits MathlibExt.ForceOfAStrand MathlibExt.MugerCentre
open QOU.QuantumUniverse QOU.Core.FunctorialModels QOU.AlgebraicSubstrate.OqMat

universe u v w

namespace QOU.StandardModel

open StrandGrid

section Charge

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C] [Preadditive C] [MonoidalPreadditive C]
variable {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C]

theorem turn_copies {L A : C} {u : Rˣ} (h : doubleBraiding L A = (u : R) • 𝟙 _) :
    ∀ n : ℕ, doubleBraiding L (copies A n) = ((u ^ n : Rˣ) : R) • 𝟙 _
  | 0 => by rw [pow_zero, Units.val_one, one_smul]; exact doubleBraiding_unit L
  | n + 1 => by rw [pow_succ', Units.val_mul]; exact scalar_tensor h (turn_copies h n)

/-- **The charge of a power of a line.** -/
theorem turn_linePower {L L' : C} [ExactPairing L L'] {u : Rˣ} (h : doubleBraiding L L = (u : R) • 𝟙 _) :
    ∀ z : ℤ, doubleBraiding L (linePower L L' z) = ((u ^ z : Rˣ) : R) • 𝟙 _
  | Int.ofNat n => by rw [Int.ofNat_eq_natCast, zpow_natCast]; exact turn_copies h n
  | Int.negSucc n => by rw [zpow_negSucc, ← inv_pow]; exact turn_copies (turn_dual h) (n + 1)

variable {k l : ℕ} {EW : Fin (k + 1) → C} {EV : Fin (l + 1) → C} {L L' : C} {x y : ℤ} [ExactPairing L L']

/-- **The charge of a state.** -/
theorem turn_state {u : Rˣ} (h : doubleBraiding L L = (u : R) • 𝟙 _) (hW : ∀ a, Transparent L (EW a))
    (hV : ∀ b, Transparent L (EV b)) (p : Fin (k + 1) × Fin (l + 1)) :
    doubleBraiding L (state EW EV L L' x y p) = ((u ^ (p.1.val * x + p.2.val * y) : Rˣ) : R) • 𝟙 _ := by
  have h1 : doubleBraiding L (EW p.1 ⊗ EV p.2) = (1 : R) • 𝟙 _ :=
    (show doubleBraiding L _ = 𝟙 _ from transparent_tensor_right (hW _) (hV _)).trans (one_smul R _).symm
  exact (scalar_tensor h1 (turn_linePower h _)).trans (by rw [one_mul]; rfl)

/-- **The duality gives the charges.** If the odd sum is a dual of the even sum, `k + l` is odd, and no state is zero, then
`k x + l y = 0`. -/
theorem charges_of_dual [HasFiniteBiproducts C] [ExactPairing (evenSum EW EV L L' x y) (oddSum EW EV L L' x y)]
    (hkl : Odd (k + l)) (hL : IsLine L) {u : Rˣ} (h : doubleBraiding L L = (u : R) • 𝟙 _)
    (hu : ∀ m : ℤ, m ≠ 0 → IsUnit (((u ^ m : Rˣ) : R) - 1)) (hW : ∀ a, Transparent L (EW a))
    (hV : ∀ b, Transparent L (EV b)) (hne : ∀ p, 𝟙 (state EW EV L L' x y p) ≠ 0) : k * x + l * y = 0 := by
  let c : Fin (k + 1) × Fin (l + 1) → ℤ := fun p => p.1.val * x + p.2.val * y
  have hc : ∀ p, c (opposite p) = (k * x + l * y) - c p := fun p => by
    have h1 : ((p.1.rev.val : ℕ) : ℤ) = k - p.1.val := by rw [Fin.val_rev]; omega
    have h2 : ((p.2.rev.val : ℕ) : ℤ) = l - p.2.val := by rw [Fin.val_rev]; omega
    change ((p.1.rev.val : ℕ) : ℤ) * x + ((p.2.rev.val : ℕ) : ℤ) * y = _ - ((p.1.val : ℤ) * x + p.2.val * y)
    rw [h1, h2]; ring
  let Ev := {p : Fin (k + 1) × Fin (l + 1) // Even (p.1.val + p.2.val)}
  let S : Ev → C := fun p => state EW EV L L' x y p.1
  let T : {p : Fin (k + 1) × Fin (l + 1) // ¬ Even (p.1.val + p.2.val)} → C := fun p => state EW EV L L' x y p.1
  let _ : ExactPairing (⨁ S) (⨁ T) := ‹ExactPairing (evenSum EW EV L L' x y) (oddSum EW EV L L' x y)›
  have step : ∀ p : Ev, ∃ q : Ev, c q.1 = (k * x + l * y) + c p.1 := fun p => by
    obtain ⟨q, hq⟩ := exists_opposite_charge (S := S) (T := T) hL hu
      (m := fun p => c p.1) (n := fun p => c p.1) (fun p => turn_state h hW hV p.1) (fun p => turn_state h hW hV p.1)
      p (hne p.1)
    refine ⟨(oppositeEquiv hkl).symm q, ?_⟩
    have : c ((oppositeEquiv hkl).symm q).1 = _ := hc q.1
    rw [this]; linear_combination -hq
  have : Nonempty Ev := ⟨⟨(0, 0), by simp⟩⟩
  obtain ⟨p, hp⟩ := Finite.exists_max fun p : Ev => c p.1
  obtain ⟨r, hr⟩ := Finite.exists_min fun p : Ev => c p.1
  obtain ⟨q, hq⟩ := step p
  obtain ⟨s, hs⟩ := step r
  have := hp q
  have := hr s
  omega

end Charge

section Datum

variable {R : Type u} [CommRing R] (D : UniverseDatum R) (i j : Fin D.n) (hi : IsUnit (1 + ((D.strand i).q : R) ^ 2))
  (hj : IsUnit (1 + ((D.strand j).q : R) ^ 2)) (g : D.G) (x y : ℤ)

/-- The whole powers of the line of `g`. -/
noncomputable abbrev power (z : ℤ) : D.Cat := linePower (D.line g) (D.line g⁻¹) z

/-- Whole powers of a line are the line of the power. -/
noncomputable def powersLine : ∀ z : ℤ, power D g z ≅ D.line (g ^ z)
  | Int.ofNat n => D.copiesLine g n ≪≫ eqToIso (by rw [Int.ofNat_eq_natCast, zpow_natCast])
  | Int.negSucc n => D.copiesLine g⁻¹ (n + 1) ≪≫ eqToIso (by rw [zpow_negSucc, inv_pow])

theorem power_braiding (z : ℤ) : (β_ (power D g z) (power D g z)).hom = (D.χ (g ^ z) (g ^ z) : R) • 𝟙 _ :=
  braiding_scalar_of_iso (powersLine D g z) (D.line_braiding _)

theorem power_transparent (z : ℤ) : Transparent (D.Y j) (power D g z) :=
  MathlibExt.StrandsSplit.transparent_of_iso (transparent_symm (D.line_transparent _ j)) (powersLine D g z)

/-- **The charged strand** `Y ⊗ L^z`. -/
noncomputable abbrev charged (z : ℤ) : D.Cat := D.Y j ⊗ power D g z

/-- The scalar of its exterior powers. -/
def chargedScalar (z : ℤ) : R := (D.strand j).antiScalar * (D.χ (g ^ z) (g ^ z) : R)

/-- A dual of copies of a power of the line. -/
@[reducible] noncomputable def powerCopiesPairing (z : ℤ) (n : ℕ) :
    ExactPairing (copies (power D g z) n) (copies (power D g (-z)) n) :=
  letI := linePowerPairing (D.line g) (D.line g⁻¹) z
  copiesPairing (power D g z) (power D g (-z)) n

/-- The exterior powers of a charged strand. -/
noncomputable def chargedLevel (z : ℤ) (n : ℕ) : ExteriorPower (chargedScalar D j g z) (charged D j g z) n :=
  letI := powerCopiesPairing D g z n
  chargedExterior (power_transparent D j g z) (power_braiding D g z) (D.strandExterior j hj n) (copies (power D g (-z)) n)

include hj in
/-- Nothing above the degree. -/
theorem charged_above (z : ℤ) {n : ℕ} (hn : (D.strand j).k < n) {Z : D.Cat} (f : copies (charged D j g z) n ⟶ Z)
    (hf : Antisymm (chargedScalar D j g z) f) : f = 0 :=
  letI := powerCopiesPairing D g z n
  charged_zero (power_transparent D j g z) (power_braiding D g z) (copies (power D g (-z)) n)
    (fun f hf => antisymm_zero_of_lt (D := D.Y' j) (D.strand_hasTrivialDet j hj).degree hn f hf) f hf

/-- Two levels with their charges are the state at the position. -/
noncomputable def stateIso (a b : ℕ) :
    (chargedLevel D j hj g x a).obj ⊗ (chargedLevel D i hi g y b).obj ≅
      ((D.strandExterior j hj a).obj ⊗ (D.strandExterior i hi b).obj) ⊗ power D g (a * x + b * y) :=
  middleIso (D.strandExterior j hj a).obj (copies (power D g x) a) (D.strandExterior i hi b).obj (copies (power D g y) b) ≪≫
    whiskerLeftIso _ (((copiesIso (powersLine D g x) a ≪≫ D.copiesLine (g ^ x) a) ⊗ᵢ
      (copiesIso (powersLine D g y) b ≪≫ D.copiesLine (g ^ y) b)) ≪≫ D.lineProd _ _ ≪≫
        eqToIso (by rw [← zpow_natCast, ← zpow_natCast, ← zpow_mul, ← zpow_mul, ← zpow_add, mul_comm x, mul_comm y]) ≪≫
          (powersLine D g (a * x + b * y)).symm)

/-- The sum of the states at the levels `n` with `P n`. -/
noncomputable def levelSum (k l : ℕ) (P : ℕ → Prop) : D.Cat :=
  ⨁ fun p : Place k l P => state (D.levels j hj k) (D.levels i hi l) (D.line g) (D.line g⁻¹) x y p.1

/-- **The exterior states of two charged strands** at the levels `n` with `P n`. -/
noncomputable def levelStates {k l : ℕ} (hk : (D.strand j).k = k) (hl : (D.strand i).k = l) (P : ℕ → Prop) :
    SumStates (chargedScalar D j g x) (chargedScalar D i g y) (charged D j g x) (charged D i g y) P :=
  letI dY : ∀ (m : Fin D.n) (z : ℤ), ExactPairing (charged D m g z) (power D g (-z) ⊗ D.Y' m) := fun _ z =>
    letI := linePowerPairing (D.line g) (D.line g⁻¹) z
    inferInstance
  letI : ∀ a, ExactPairing (copies (power D g (-x) ⊗ D.Y' j) a) (copies (charged D j g x) a) := fun a =>
    letI := dY j x
    letI := copiesPairing (charged D j g x) (power D g (-x) ⊗ D.Y' j) a
    BraidedCategory.exactPairing_swap _ _
  letI : ∀ b, ExactPairing (copies (charged D i g y) b) (copies (power D g (-y) ⊗ D.Y' i) b) := fun b =>
    letI := dY i y
    copiesPairing (charged D i g y) (power D g (-y) ⊗ D.Y' i) b
  letI : ∀ a, ExactPairing (copies (power D g (-x)) a ⊗ (D.exterior_dual j hj a).choose) (chargedLevel D j hj g x a).obj :=
    fun a =>
    letI := powerCopiesPairing D g x a
    letI : ExactPairing (D.strandExterior j hj a).obj (D.exterior_dual j hj a).choose := (D.exterior_dual j hj a).choose_spec.some
    letI : ExactPairing (chargedLevel D j hj g x a).obj (copies (power D g (-x)) a ⊗ (D.exterior_dual j hj a).choose) :=
      (inferInstance : ExactPairing ((D.strandExterior j hj a).obj ⊗ copies (power D g x) a)
        (copies (power D g (-x)) a ⊗ (D.exterior_dual j hj a).choose))
    BraidedCategory.exactPairing_swap _ _
  (sumStates (k := k) (l := l) (chargedLevel D j hj g x) (chargedLevel D i hi g y) P
    (fun a => copies (power D g (-x) ⊗ D.Y' j) a) (fun b => copies (power D g (-y) ⊗ D.Y' i) b)
    (fun a => copies (power D g (-x)) a ⊗ (D.exterior_dual j hj a).choose)
    (fun _ ha _ f hf => charged_above D j hj g x (hk ▸ ha) f hf)
    (fun _ hb _ f hf => charged_above D i hi g y (hl ▸ hb) f hf)).ofIso
      (biproduct.mapIso fun p : Place k l P => stateIso D i j hi hj g x y p.1.1.val p.1.2.val)

theorem line_turn : doubleBraiding (D.line g) (D.line g) = (((D.χ g g) ^ 2 : Rˣ) : R) • 𝟙 _ := by
  rw [doubleBraiding, D.line_braiding, Linear.smul_comp, Linear.comp_smul, Category.comp_id, smul_smul, ← Units.val_mul,
    ← pow_two]

/-- **The duality is the relation of the charges.** For `k + l` odd, if `L` sees its own powers, the sum of the odd states
is a dual of the sum of the even ones exactly if `k x + l y = 0`. -/
theorem sum_dual_iff [Nontrivial R] {k l : ℕ} (hk : (D.strand j).k = k) (hl : (D.strand i).k = l) (hkl : Odd (k + l))
    (hu : ∀ m : ℤ, m ≠ 0 → IsUnit ((((D.χ g g ^ 2) ^ m : Rˣ) : R) - 1)) :
    Nonempty (ExactPairing (evenSum (D.levels j hj k) (D.levels i hi l) (D.line g) (D.line g⁻¹) x y)
      (oddSum (D.levels j hj k) (D.levels i hi l) (D.line g) (D.line g⁻¹) x y)) ↔ k * x + l * y = 0 := by
  refine ⟨fun ⟨P⟩ => ?_, fun h => D.exists_generationPairing i j hi hj hk hl hkl g h⟩
  refine charges_of_dual (EW := D.levels j hj k) (EV := D.levels i hi l) (L' := D.line g⁻¹) hkl (D.line_isLine g) (line_turn D g) hu (fun a => D.exterior_transparent g j hj a.val)
    (fun b => D.exterior_transparent g i hi b.val) fun p h => ?_
  refine D.exterior_ne_zero j i hj hi (a := p.1.val) (b := p.2.val) (by omega) (by omega) (g ^ (p.1.val * x + p.2.val * y)) ?_
  have e : state (D.levels j hj k) (D.levels i hi l) (D.line g) (D.line g⁻¹) x y p ≅
      ((D.strandExterior j hj p.1.val).obj ⊗ (D.strandExterior i hi p.2.val).obj) ⊗ D.line (g ^ (p.1.val * x + p.2.val * y)) :=
    whiskerLeftIso _ (powersLine D g _)
  rw [← e.inv_hom_id, ← Category.id_comp e.hom, h, zero_comp, comp_zero]

include hi hj in
/-- **The odd exterior object is a dual of the even one exactly if the charges add to zero**: for the exterior objects of
`(W ⊗ L^x) ⊕ (V ⊗ L^y)` in the sense of `def:exterior-states-of-a-sum`, whichever are chosen. -/
theorem exterior_dual_iff [Nontrivial R] {k l : ℕ} (hk : (D.strand j).k = k) (hl : (D.strand i).k = l) (hkl : Odd (k + l))
    (hu : ∀ m : ℤ, m ≠ 0 → IsUnit ((((D.χ g g ^ 2) ^ m : Rˣ) : R) - 1))
    (E : SumStates (chargedScalar D j g x) (chargedScalar D i g y) (charged D j g x) (charged D i g y) Even)
    (E' : SumStates (chargedScalar D j g x) (chargedScalar D i g y) (charged D j g x) (charged D i g y) (¬ Even ·)) :
    Nonempty (ExactPairing E.obj E'.obj) ↔ k * x + l * y = 0 := by
  have e : E.obj ≅ evenSum (D.levels j hj k) (D.levels i hi l) (D.line g) (D.line g⁻¹) x y :=
    E.iso (levelStates D i j hi hj g x y hk hl Even)
  have e' : E'.obj ≅ oddSum (D.levels j hj k) (D.levels i hi l) (D.line g) (D.line g⁻¹) x y :=
    E'.iso (levelStates D i j hi hj g x y hk hl (¬ Even ·))
  rw [← sum_dual_iff D i j hi hj g x y hk hl hkl hu]
  exact ⟨fun ⟨_⟩ => ⟨exactPairingCongr e.symm e'.symm⟩, fun ⟨_⟩ => ⟨exactPairingCongr e e'⟩⟩

/-- The top exterior power of a strand is the unit object. -/
theorem top_unit : Nonempty ((D.strandExterior j hj (D.strand j).k).obj ≅ 𝟙_ D.Cat) := by
  obtain ⟨E, ⟨i⟩⟩ := (D.strand_hasTrivialDet j hj).det
  let F := D.strandExterior j hj (D.strand j).k
  exact ⟨{ hom := F.desc E.π E.anti
           inv := E.desc F.π F.anti
           hom_inv_id := F.uniq _ _ (by rw [← Category.assoc, F.fac, E.fac, Category.comp_id])
           inv_hom_id := E.uniq _ _ (by rw [← Category.assoc, E.fac, F.fac, Category.comp_id]) } ≪≫ i⟩

/-- **A power of the line is the unit object only if it is the power zero.** -/
theorem power_unit_iff [Nontrivial R] (hu : ∀ m : ℤ, m ≠ 0 → IsUnit ((((D.χ g g ^ 2) ^ m : Rˣ) : R) - 1)) (z : ℤ) :
    Nonempty (power D g z ≅ 𝟙_ D.Cat) ↔ z = 0 := by
  refine ⟨fun ⟨i⟩ => by_contra fun hz => ?_, fun h => ⟨eqToIso (by rw [h]; rfl)⟩⟩
  have h0 := eq_zero_of_charge (D.line_isLine g) (turn_linePower (L' := D.line g⁻¹) (line_turn D g) z) (hu z hz) i.inv
  exact D.unit_ne_zero (by rw [← i.inv_hom_id, h0, zero_comp])

include hi hj in
/-- **The determinant of the charged strands is trivial exactly if the charges add to zero**: the top level `k + l` of the
exterior states of `(W ⊗ L^x) ⊕ (V ⊗ L^y)` is `L^(k x + l y)`. With `exterior_dual_iff` this is the equivalence of the
duality in S1 with a trivial determinant. -/
theorem det_unit_iff [Nontrivial R] {k l : ℕ} (hk : (D.strand j).k = k) (hl : (D.strand i).k = l)
    (hu : ∀ m : ℤ, m ≠ 0 → IsUnit ((((D.χ g g ^ 2) ^ m : Rˣ) : R) - 1))
    (E : SumStates (chargedScalar D j g x) (chargedScalar D i g y) (charged D j g x) (charged D i g y) (· = k + l)) :
    Nonempty (E.obj ≅ 𝟙_ D.Cat) ↔ k * x + l * y = 0 := by
  subst hk hl
  obtain ⟨a⟩ := top_unit D j hj
  obtain ⟨b⟩ := top_unit D i hi
  let _ : Unique (Place (D.strand j).k (D.strand i).k (· = (D.strand j).k + (D.strand i).k)) :=
    { default := ⟨(Fin.last _, Fin.last _), rfl⟩
      uniq := fun p => Subtype.ext (Prod.ext (Fin.ext (by have := p.2; have := p.1.1.isLt; have := p.1.2.isLt; simp; omega))
        (Fin.ext (by have := p.2; have := p.1.1.isLt; have := p.1.2.isLt; simp; omega))) }
  have e : E.obj ≅ power D g ((D.strand j).k * x + (D.strand i).k * y) :=
    E.iso (levelStates D i j hi hj g x y rfl rfl _) ≪≫ biproductUniqueIso _ ≪≫
      whiskerRightIso ((a ⊗ᵢ b) ≪≫ λ_ _) _ ≪≫ λ_ _
  rw [← power_unit_iff D g hu]
  exact ⟨fun ⟨f⟩ => ⟨e.symm ≪≫ f⟩, fun ⟨f⟩ => ⟨e ≪≫ f⟩⟩

/-- The states of the matter positions add to the even exterior object. -/
noncomputable def matterIso {i j : Fin D.n} (gi : (D.strand i).Generic) (gj : (D.strand j).Generic) (g : D.G) (x y : ℤ) :
    (⨁ fun p : {p // Matter p} => generation D gi gj g x y p.1) ≅
      evenSum (D.levels j gj.two 3) (D.levels i gi.two 2) (D.line g) (D.line g⁻¹) x y :=
  biproduct.whiskerEquiv (g := fun p : {p : Fin (3 + 1) × Fin (2 + 1) // Even (p.1.val + p.2.val)} =>
    state (D.levels j gj.two 3) (D.levels i gi.two 2) (D.line g) (D.line g⁻¹) x y p.1)
    (Equiv.subtypeEquivRight matter_iff_even) fun _ => Iso.refl _

/-- The states of the other positions add to the odd exterior object. -/
noncomputable def antimatterIso {i j : Fin D.n} (gi : (D.strand i).Generic) (gj : (D.strand j).Generic) (g : D.G) (x y : ℤ) :
    (⨁ fun p : {p // ¬ Matter p} => generation D gi gj g x y p.1) ≅
      oddSum (D.levels j gj.two 3) (D.levels i gi.two 2) (D.line g) (D.line g⁻¹) x y :=
  biproduct.whiskerEquiv (g := fun p : {p : Fin (3 + 1) × Fin (2 + 1) // ¬ Even (p.1.val + p.2.val)} =>
    state (D.levels j gj.two 3) (D.levels i gi.two 2) (D.line g) (D.line g⁻¹) x y p.1)
    (Equiv.subtypeEquivRight fun p => not_congr (matter_iff_even p)) fun _ => Iso.refl _

/-- The exterior states of the two charged strands at the levels with `P`. -/
abbrev States (P : ℕ → Prop) := SumStates (chargedScalar D j g x) (chargedScalar D i g y) (charged D j g x) (charged D i g y) P

end Datum

/-- **The Standard Model with its generation as an exterior object.** Over any field with a unit `s` no positive power of
which is `1` there is a datum whose model satisfies W0 and W1, whose strands satisfy N0, N1, N2, W2 and W3, and which carries
the axioms of `Axioms`, with the charges `x = -2 k` and `y = 3 k`. In it, for the charged strands `W ⊗ L^x` and `V ⊗ L^y`,

* the even and the odd exterior objects exist, and the matter and the antimatter states of a generation add to them;
* the matter of the three generations is `G ⊞ G ⊞ G` for the even exterior object `G`;
* every object with a dual is built from `V`, `W`, `L` and the dual of `L` by tensor products, finite sums and summands;
* for all charges `x`, `y`, the odd exterior object is a dual of the even one exactly if `3 x + 2 y = 0`, and so
  is the top exterior object the unit object. -/
theorem exists_standardModel_exterior {K : Type u} [CommRing K] (hK : IsField K) (s : Kˣ)
    (hs : ∀ m : ℕ, 0 < m → (s : K) ^ m ≠ 1) {k : ℤ} (hk : k ≠ 0) :
    ∃ D : UniverseDatum K, Observability D.model ∧
      (∀ j, ∃ S : MathlibExt.Noether.FundamentalStrand D.model.transcribe D.model.fibre
        (show D.model.base.C from D.Y j),
        S.degree = (D.strand j).k ∧ S.crossing = (D.strand j).antiScalar) ∧
      ∃ (i j : Fin D.n) (g : D.G) (M : Position → D.Cat), (D.strand i).k = 2 ∧ (D.strand j).k = 3 ∧
        Axioms (D.strand i).antiScalar (D.strand j).antiScalar (D.line g) (D.line g⁻¹) (D.Y i) (D.Y' i) (D.Y j) (D.Y' j)
          (-2 * k) (3 * k) 3 (fun _ => M) ∧
        (∀ X Y : D.Cat, ExactPairing X Y → MathlibExt.ForceOfAStrand.Generated
          (fun A => A = D.Y i ∨ A = D.Y j ∨ A = D.line g ∨ A = D.line g⁻¹) X) ∧
        (∀ x y, Nonempty (States D i j g x y Even) ∧ Nonempty (States D i j g x y (¬ Even ·))) ∧
        (∀ E : States D i j g (-2 * k) (3 * k) Even, Nonempty (E.obj ≅ ⨁ fun p : {p // Matter p} => M p.1)) ∧
        (∀ E : States D i j g (-2 * k) (3 * k) (¬ Even ·), Nonempty (E.obj ≅ ⨁ fun p : {p // ¬ Matter p} => M p.1)) ∧
        (∀ E : States D i j g (-2 * k) (3 * k) Even,
          Nonempty ((⨁ fun _ : Fin 3 => ⨁ fun p : {p // Matter p} => M p.1) ≅ E.obj ⊞ E.obj ⊞ E.obj)) ∧
        (∀ x y (E : States D i j g x y Even) (E' : States D i j g x y (¬ Even ·)),
          Nonempty (ExactPairing E.obj E'.obj) ↔ 3 * x + 2 * y = 0) ∧
        ∀ x y (E : States D i j g x y (· = 3 + 2)), Nonempty (E.obj ≅ 𝟙_ D.Cat) ↔ 3 * x + 2 * y = 0 := by
  have unit_of : ∀ a : K, a ≠ 1 → IsUnit (a - 1) := fun a ha =>
    let ⟨b, hb⟩ := hK.mul_inv_cancel (sub_ne_zero.2 ha)
    .of_mul_eq_one b hb
  have hu : ∀ m : ℕ, 0 < m → IsUnit ((s : K) ^ m - 1) := fun m hm => unit_of _ (hs m hm)
  have hz : ∀ m : ℤ, m ≠ 0 → s ^ m ≠ 1 := fun m hm h => by
    have h1 : s ^ m.natAbs = 1 := by
      rcases Int.natAbs_eq m with e | e
      · rw [e, zpow_natCast] at h; exact h
      · rw [e, zpow_neg, zpow_natCast, inv_eq_one] at h; exact h
    exact hs _ (Int.natAbs_pos.2 hm) (by rw [← Units.val_pow_eq_pow_val, h1, Units.val_one])
  have : Nontrivial K := hK.nontrivial
  let _ := hK.toField
  let D := unitDatum s ![2, 3] (by decide)
  let c : D.G := ⟨.ofAdd 1⟩
  have hc : D.χ c c = s := (show s ^ ((1 : ℤ) * 1) = s by rw [_root_.mul_one, zpow_one])
  have hg : ∀ m : ℕ, 0 < m → ((D.χ c c : K) ^ 2) ^ m ≠ 1 := fun m hm => by
    rw [hc, ← pow_mul]
    exact hs _ (Nat.mul_pos two_pos hm)
  have hg' : ∀ m : ℤ, m ≠ 0 → IsUnit ((((D.χ c c ^ 2) ^ m : Kˣ) : K) - 1) := fun m hm => by
    refine unit_of _ fun h => hz (2 * m) (mul_ne_zero two_ne_zero hm) (Units.ext ?_)
    rw [hc] at h
    rw [zpow_mul]; exact h
  have g : ∀ j, (D.strand j).Generic := fun j => unitStrand_generic s hu _
  have e2 : (D.strand (0 : Fin 2)).k = 2 := rfl
  have e3 : (D.strand (1 : Fin 2)).k = 3 := rfl
  refine ⟨D, D.observability_of_isField hK fun l => qIntNeZero_unitStrand s hs _,
    fun j => D.exists_fundamentalStrand_model j (g j).regular, (0 : Fin 2), (1 : Fin 2), c,
    generation D (g (0 : Fin 2)) (g (1 : Fin 2)) c (-2 * k) (3 * k), e2, e3,
    axioms_of_datum D (D.flat_of_isField hK) (show (0 : Fin 2) ≠ 1 by decide) rfl rfl (g _) (g _) _ hg hk,
    fun X Y _ => MathlibExt.StrandsSplit.Generated.mono (fun A hA => by
        obtain ⟨l, rfl⟩ | h := hA
        · obtain rfl | rfl : l = (0 : Fin 2) ∨ l = (1 : Fin 2) := by
            change Fin 2 at l; fin_cases l; exacts [.inl rfl, .inr rfl]
          exacts [.inl rfl, .inr (.inl rfl)]
        · exact .inr (.inr h))
      (D.generated_of_dual_line hK (fun l => qIntNeZero_unitStrand s hs _) (c := c) (fun a => ⟨a.down.toAdd, ULift.ext (by
        change Multiplicative.ofAdd (1 : ℤ) ^ a.down.toAdd = a.down
        rw [← ofAdd_zsmul, smul_eq_mul, _root_.mul_one, ofAdd_toAdd])⟩) X Y),
    fun x y => ⟨⟨levelStates D _ _ (g _).two (g _).two c x y e3 e2 _⟩, ⟨levelStates D _ _ (g _).two (g _).two c x y e3 e2 _⟩⟩,
    fun E => ⟨E.iso (levelStates D _ _ (g _).two (g _).two c _ _ e3 e2 _) ≪≫ (matterIso D (g _) (g _) c _ _).symm⟩,
    fun E => ⟨E.iso (levelStates D _ _ (g _).two (g _).two c _ _ e3 e2 _) ≪≫ (antimatterIso D (g _) (g _) c _ _).symm⟩,
    fun E => ?_, fun x y E E' => ?_, fun x y E => ?_⟩
  · have e : (⨁ fun p : {p // Matter p} => generation D (g (0 : Fin 2)) (g (1 : Fin 2)) c (-2 * k) (3 * k) p.1) ≅ E.obj :=
      matterIso D (g _) (g _) c _ _ ≪≫ (E.iso (levelStates D _ _ (g _).two (g _).two c _ _ e3 e2 _)).symm
    exact ⟨threeCopies _ ≪≫ biprod.mapIso e (biprod.mapIso e e)⟩
  · exact_mod_cast exterior_dual_iff D _ _ (g _).two (g _).two c x y e3 e2 (by decide) hg' E E'
  · exact_mod_cast det_unit_iff D _ _ (g _).two (g _).two c x y e3 e2 hg' E

end QOU.StandardModel
