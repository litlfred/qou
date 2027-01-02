import MathlibExt.StandardModelStrands
import MathlibExt.StrandDuality
import QOU.StandardModel.StandardModelCharges

/-!
# The Standard Model from three independent strands, two-eigenvalue crossings, and three generations

`Axioms a b L L' V V' W W' x y nGen generations` formalizes the full three-axiom definition of the
Standard Model (`def:standard-model`):

* **S0 (Strands)**: `L`, `V` (degree two) and `W` (degree three) form `SplitStrands`, and the
  crossings of `V` and `W` with themselves each have two eigenvalues (`HasTwoEigenvalues`), with the
  same `q` (`HasTwoEigenvaluesAt`).
* **S1 (Matter, after Furey)**: strand charges `x` on `W` and `y` on `V`, not both zero, with each
  generation realizing the split exterior constituents `Λⁱ W ⊗ Λʲ V ⊗ L^{⊗ (i x + j y)}` whose odd
  half holds the antiparticles of the even half.
* **S2 (Generations, after Cabibbo, Kobayashi, Maskawa and Jarlskog)**: `nGen = 3` generations,
  all sharing the same strands and charges.

Consequences:
* `Axioms.complete`: one-generation sector spread, transparency, non-zero intra-sector weak and
  strong forces, inter-sector force vanishing, infinite-order line powers, ladder termination above
  degrees `2` and `3`, the `6` even positions with `16` states and distinct hypercharges, odd-half
  antimatter involution, and the `4` colour-free Yukawa mass pairs of charge `±3 k`
  (`prop:sm-constituents-complete`).
* `Axioms.two_eigenvalues_duality_and_scale`: unique antisymmetric volume coforms on `V` and `W`,
  crossing-scale locks `(r_V² q_V)² • 𝟙_V = 𝟙_V` and `(r_W³ q_W)² • 𝟙_W = 𝟙_W`, and volume duality
  `W' ≅ Λ² W` and `V' ≅ Λ¹ V`.
* `Axioms.three_generations_complete`: `nGen = 3` generations (`48` left-handed matter states across
  `18` chiral multiplets), duals and three-sector spread of every constituent object in every
  generation, generation-universal `CategoryPhase` hypercharge action, and three-generation anomaly
  cancellation.
-/

set_option autoImplicit false

namespace QOU.StandardModel

open CategoryTheory MonoidalCategory MathlibExt.ForceOfAStrand MathlibExt.MugerCentre
open MathlibExt.StrandsSplit StrandGrid

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
variable [Preadditive C] [MonoidalPreadditive C]
variable {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C]

omit [BraidedCategory C] [MonoidalPreadditive C] in
/-- Tensor powers `copies Y n` lie in the sector of `(Y, D)`. -/
theorem copies_inSector (Y D : C) : ∀ n : ℕ, InSector Y D (copies Y n)
  | 0 => .vacuum
  | n + 1 => .tensor .strand (copies_inSector Y D n)

omit [BraidedCategory C] [MonoidalPreadditive C] in
/-- Tensor powers `copies D n` of the dual lie in the sector of `(Y, D)`. -/
theorem copies_dual_inSector (Y D : C) : ∀ n : ℕ, InSector Y D (copies D n)
  | 0 => .vacuum
  | n + 1 => .tensor .dual (copies_dual_inSector Y D n)

/-- Signed integer tensor powers `L^{⊗ z}` of a line `L` with dual `L'`. -/
def linePower (L L' : C) : ℤ → C
  | Int.ofNat n => copies L n
  | Int.negSucc n => copies L' (n + 1)

omit [BraidedCategory C] [MonoidalPreadditive C] in
/-- Every signed power `L^{⊗ z}` lies in the line sector `InSector L L'`. -/
theorem linePower_inSector (L L' : C) : ∀ z : ℤ, InSector L L' (linePower L L' z)
  | Int.ofNat n => copies_inSector L L' n
  | Int.negSucc n => copies_dual_inSector L L' (n + 1)

omit [BraidedCategory C] in
/-- A phase of the category acting by scalars on `X` and `Y` acts by their product on `X ⊗ Y`. -/
theorem phase_tensor_smul (φ : CategoryPhase C) {X Y : C} {r s : R}
    (hX : φ.app X = r • 𝟙 X) (hY : φ.app Y = s • 𝟙 Y) :
    φ.app (X ⊗ Y) = (r * s) • 𝟙 (X ⊗ Y) := by
  rw [φ.tensor, hX, hY, tensorHom_def, MonoidalLinear.smul_whiskerRight,
    MonoidalLinear.whiskerLeft_smul]
  simp [smul_smul, mul_comm]

omit [BraidedCategory C] in
/-- A phase of the category acting on `Y` by a unit `r` acts on its dual `D` by `r⁻¹`. -/
theorem dual_phase (φ : CategoryPhase C) {Y D : C} [ExactPairing Y D] {r : Rˣ}
    (hr : φ.app Y = (r : R) • 𝟙 Y) : φ.app D = ((r⁻¹ : Rˣ) : R) • 𝟙 D := by
  have hn := φ.natural (ε_ Y D)
  rw [φ.unit, Category.comp_id, φ.tensor, hr, tensorHom_def,
    MonoidalLinear.whiskerLeft_smul, MonoidalCategory.whiskerLeft_id,
    Linear.comp_smul, Category.comp_id, ← MonoidalLinear.smul_whiskerRight] at hn
  have hid : (r : R) • φ.app D = 𝟙 D := VolumePair.end_eq_id (Y := Y) hn.symm
  calc φ.app D = (((r⁻¹ : Rˣ) : R) * (r : R)) • φ.app D := by simp
    _ = ((r⁻¹ : Rˣ) : R) • ((r : R) • φ.app D) := by rw [mul_smul]
    _ = ((r⁻¹ : Rˣ) : R) • 𝟙 D := by rw [hid]

omit [BraidedCategory C] in
/-- A phase of the category acting on `L` by a unit `r` acts on `L^{⊗ z}` by `r^z`. -/
theorem linePower_phase (φ : CategoryPhase C) {L L' : C} [ExactPairing L L'] {r : Rˣ}
    (hr : φ.app L = (r : R) • 𝟙 L) : ∀ z : ℤ,
    φ.app (linePower L L' z) = ((r ^ z : Rˣ) : R) • 𝟙 (linePower L L' z)
  | Int.ofNat n => by
    change φ.app (copies L n) = ((r ^ (n : ℤ) : Rˣ) : R) • 𝟙 (copies L n)
    rw [zpow_natCast, Units.val_pow_eq_pow_val]
    exact copies_phase φ hr n
  | Int.negSucc n => by
    change φ.app (copies L' (n + 1)) = ((r ^ Int.negSucc n : Rˣ) : R) • 𝟙 (copies L' (n + 1))
    have hz : ((r⁻¹ : Rˣ) : R) ^ (n + 1) = ((r ^ Int.negSucc n : Rˣ) : R) := by
      rw [← Units.val_pow_eq_pow_val, inv_pow, zpow_negSucc]
    rw [← hz]
    exact copies_phase φ (dual_phase φ hr) (n + 1)

omit [BraidedCategory C] [Preadditive C] [MonoidalPreadditive C] in
/-- Transport an `ExactPairing A B` across an isomorphism `M ≅ A`. -/
@[instance_reducible]
def exactPairingOfIso {M A B : C} [ExactPairing A B] (i : M ≅ A) : ExactPairing M B where
  coevaluation' := η_ A B ≫ i.inv ▷ B
  evaluation' := B ◁ i.hom ≫ ε_ A B
  coevaluation_evaluation' := by
    rw [MonoidalCategory.whiskerLeft_comp, comp_whiskerRight, Category.assoc,
      associator_inv_naturality_middle_assoc, ← comp_whiskerRight_assoc,
      ← MonoidalCategory.whiskerLeft_comp, i.inv_hom_id,
      MonoidalCategory.whiskerLeft_id, id_whiskerRight, Category.id_comp,
      ExactPairing.coevaluation_evaluation]
  evaluation_coevaluation' := by
    rw [comp_whiskerRight, MonoidalCategory.whiskerLeft_comp, Category.assoc,
      associator_naturality_left_assoc, ← whisker_exchange_assoc, ← whisker_exchange,
      ← associator_naturality_right_assoc, ← Category.assoc (η_ A B ▷ M), ← whisker_exchange,
      Category.assoc, ExactPairing.evaluation_coevaluation_assoc, ← rightUnitor_inv_naturality,
      leftUnitor_naturality_assoc, i.hom_inv_id_assoc]

/-- Scaling law `qnum (r q) (r q⁻¹) i = r^(i - 1) [i]_q` for `i ≥ 1`. -/
theorem qnum_hecke_scale (r q : Rˣ) : ∀ i : ℕ, 0 < i →
    qnum ((r : R) * (q : R)) ((r : R) * ((q⁻¹ : Rˣ) : R)) i =
      (r : R) ^ (i - 1) * qnum (q : R) ((q⁻¹ : Rˣ) : R) i
  | 0, h => (Nat.lt_irrefl 0 h).elim
  | 1, _ => by simp [qnum]
  | i + 2, _ => by
    have ih := qnum_hecke_scale r q (i + 1) (Nat.succ_pos i)
    simp only [Nat.add_sub_cancel] at ih ⊢
    calc qnum ((r : R) * (q : R)) ((r : R) * ((q⁻¹ : Rˣ) : R)) (i + 2)
        = ((r : R) * (q : R)) ^ (i + 1) +
            ((r : R) * ((q⁻¹ : Rˣ) : R)) *
              qnum ((r : R) * (q : R)) ((r : R) * ((q⁻¹ : Rˣ) : R)) (i + 1) := rfl
      _ = ((r : R) * (q : R)) ^ (i + 1) +
            ((r : R) * ((q⁻¹ : Rˣ) : R)) *
              ((r : R) ^ i * qnum (q : R) ((q⁻¹ : Rˣ) : R) (i + 1)) := by rw [ih]
      _ = (r : R) ^ (i + 1) *
            ((q : R) ^ (i + 1) + ((q⁻¹ : Rˣ) : R) * qnum (q : R) ((q⁻¹ : Rˣ) : R) (i + 1)) := by
          rw [mul_pow, pow_succ' (r : R) i]; ring
      _ = (r : R) ^ (i + 1) * qnum (q : R) ((q⁻¹ : Rˣ) : R) (i + 2) := rfl

/-- **Two-eigenvalue crossing** on a strand `Y` of degree `k` with antisymmetry scalar `c`
(`def:standard-model`, axiom **S0**): `(β_ Y Y).hom = r • g` with `(g - q)(g + q⁻¹) = 0`, where
`r`, `q` and `[2]_q, …, [k]_q` are units of `R`, and the antisymmetric states have `g = -q⁻¹`
(`c = -(r * q⁻¹)`). -/
structure HasTwoEigenvalues (c : R) (Y : C) (k : ℕ) : Prop where
  /-- Units `r, q` and Hecke operator `g` for the self-crossing of `Y`. -/
  hecke :
    ∃ (r q : Rˣ) (g : Y ⊗ Y ⟶ Y ⊗ Y),
      (β_ Y Y).hom = (r : R) • g ∧
      (g - (q : R) • 𝟙 (Y ⊗ Y)) ≫ (g + ((q⁻¹ : Rˣ) : R) • 𝟙 (Y ⊗ Y)) = 0 ∧
      (∀ i : ℕ, 2 ≤ i → i ≤ k → IsUnit (qnum (q : R) ((q⁻¹ : Rˣ) : R) i)) ∧
      c = -((r : R) * ((q⁻¹ : Rˣ) : R))

/-- **Two-eigenvalue crossing with a given `q`**: the relation of `HasTwoEigenvalues`, where `q` is named
and only the scalar `r` is left open. Axiom **S0** asks for it on `V` and on `W` with the same `q`. -/
def HasTwoEigenvaluesAt (q : Rˣ) (c : R) (Y : C) (k : ℕ) : Prop :=
  ∃ r : Rˣ,
    TwoEigenvalues ((r : R) * (q : R)) ((r : R) * ((q⁻¹ : Rˣ) : R)) Y ∧
    (∀ i : ℕ, 2 ≤ i → i ≤ k → IsUnit (qnum (q : R) ((q⁻¹ : Rˣ) : R) i)) ∧
    c = -((r : R) * ((q⁻¹ : Rˣ) : R))

namespace HasTwoEigenvalues

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
/-- Equivalence between the rescaled Hecke form `(g - q)(g + q⁻¹) = 0` of `def:standard-model` and
`TwoEigenvalues (r * q) (r * q⁻¹) Y` of `MathlibExt.StrandAntisymmetriser`. -/
theorem iff_twoEigenvalues {c : R} {Y : C} {k : ℕ} :
    HasTwoEigenvalues c Y k ↔
      ∃ (r q : Rˣ),
        TwoEigenvalues ((r : R) * (q : R)) ((r : R) * ((q⁻¹ : Rˣ) : R)) Y ∧
        (∀ i : ℕ, 2 ≤ i → i ≤ k → IsUnit (qnum (q : R) ((q⁻¹ : Rˣ) : R) i)) ∧
        c = -((r : R) * ((q⁻¹ : Rˣ) : R)) := by
  constructor
  · rintro ⟨⟨r, q, g, hβ, hg, hu, hc⟩⟩
    refine ⟨r, q, ?_, hu, hc⟩
    have hg' : g ≫ g = ((q : R) - ((q⁻¹ : Rˣ) : R)) • g + ((q : R) * ((q⁻¹ : Rˣ) : R)) • 𝟙 _ := by
      apply eq_of_sub_eq_zero
      calc g ≫ g - (((q : R) - ((q⁻¹ : Rˣ) : R)) • g + ((q : R) * ((q⁻¹ : Rˣ) : R)) • 𝟙 _)
          = (g - (q : R) • 𝟙 (Y ⊗ Y)) ≫ (g + ((q⁻¹ : Rˣ) : R) • 𝟙 (Y ⊗ Y)) := by
            simp only [Preadditive.sub_comp, Preadditive.comp_add, Linear.smul_comp,
              Linear.comp_smul, Category.id_comp, Category.comp_id, smul_sub, smul_smul]
            rw [mul_comm ((q⁻¹ : Rˣ) : R) (q : R)]
            module
        _ = 0 := hg
    unfold TwoEigenvalues
    rw [hβ, Linear.smul_comp, Linear.comp_smul, hg']
    module
  · rintro ⟨r, q, ht, hu, hc⟩
    refine ⟨⟨r, q, ((r⁻¹ : Rˣ) : R) • (β_ Y Y).hom, ?_, ?_, hu, hc⟩⟩
    · rw [smul_smul, Units.mul_inv, one_smul]
    · unfold TwoEigenvalues at ht
      simp only [Preadditive.sub_comp, Preadditive.comp_add, Linear.smul_comp, Linear.comp_smul,
        Category.id_comp, Category.comp_id, ht, smul_add, smul_sub, smul_smul]
      have hrr : (r : R) * ((r⁻¹ : Rˣ) : R) = 1 := Units.mul_inv r
      have h1 : (((r⁻¹ : Rˣ) : R) * (((r⁻¹ : Rˣ) : R) * ((r : R) * (q : R) -
          (r : R) * ((q⁻¹ : Rˣ) : R)))) =
          ((r⁻¹ : Rˣ) : R) * ((q : R) - ((q⁻¹ : Rˣ) : R)) := by
        linear_combination (((r⁻¹ : Rˣ) : R) * ((q : R) - ((q⁻¹ : Rˣ) : R))) * hrr
      have h2 : (((r⁻¹ : Rˣ) : R) * (((r⁻¹ : Rˣ) : R) *
          (((r : R) * (q : R)) * ((r : R) * ((q⁻¹ : Rˣ) : R))))) =
          (q : R) * ((q⁻¹ : Rˣ) : R) := by
        linear_combination ((q : R) * ((q⁻¹ : Rˣ) : R) * (1 + (r : R) * ((r⁻¹ : Rˣ) : R))) * hrr
      rw [h1, h2]
      module

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
/-- A strand has a two-eigenvalue crossing exactly when it has one for some `q`. -/
theorem iff_exists_at {c : R} {Y : C} {k : ℕ} :
    HasTwoEigenvalues c Y k ↔ ∃ q : Rˣ, HasTwoEigenvaluesAt q c Y k :=
  iff_twoEigenvalues.trans ⟨fun ⟨r, q, h⟩ => ⟨q, r, h⟩, fun ⟨q, r, h⟩ => ⟨r, q, h⟩⟩

/-- Under `HasTwoEigenvalues c Y k`, every `qnum (r q) (r q⁻¹) i` for `1 ≤ i ≤ k` is a unit. -/
theorem qnum_units {r q : Rˣ} {k : ℕ}
    (hu : ∀ i : ℕ, 2 ≤ i → i ≤ k → IsUnit (qnum (q : R) ((q⁻¹ : Rˣ) : R) i)) :
    ∀ i : ℕ, 0 < i → i ≤ k →
      IsUnit (qnum ((r : R) * (q : R)) ((r : R) * ((q⁻¹ : Rˣ) : R)) i) := by
  intro i h0 hi
  rw [qnum_hecke_scale r q i h0]
  rcases Nat.eq_or_lt_of_le (Nat.succ_le_of_lt h0) with rfl | h2
  · simp [qnum]
  · exact (r.isUnit.pow (i - 1)).mul (hu i h2 hi)

/-- For a two-eigenvalue strand of degree `k`, every exterior power `Λʲ Y` (`j ≤ k`) splits off
`copies Y j` via the antisymmetriser and therefore lies in `InSector Y D`. -/
theorem exterior_inSector {c : R} {Y : C} (D : C) {k j : ℕ} (h : HasTwoEigenvalues c Y k)
    (hj : j ≤ k) (E : ExteriorPower c Y j) : InSector Y D E.obj := by
  obtain ⟨r, q, ht, hu, rfl⟩ := iff_twoEigenvalues.1 h
  have hu' : ∀ i : ℕ, 0 < i → i ≤ j →
      IsUnit (qnum ((r : R) * (q : R)) ((r : R) * ((q⁻¹ : Rˣ) : R)) i) :=
    fun i h0 hi => qnum_units hu i h0 (hi.trans hj)
  let ι : E.obj ⟶ copies Y j :=
    E.desc (antisymmetriser ((r : R) * (q : R)) ((r : R) * ((q⁻¹ : Rˣ) : R)) Y j)
      (isAntisymmetriser ht hu').left
  have hι : ι ≫ E.π = 𝟙 E.obj := E.uniq _ _ (by
    rw [← Category.assoc, E.fac, antisymmetriser_comp hu' E.anti, Category.comp_id])
  exact .summand (copies_inSector Y D j) .vacuum ι E.π 0 0 (by simp [hι])

/-- **Unique antisymmetric coform, crossing-scale lock and volume duality** for a two-eigenvalue
strand `Y` of degree `k + 1` with trivial determinant and dual `D`. -/
theorem duality_and_scale {c : R} {Y D : C} [ExactPairing Y D] {k : ℕ}
    (hd : HasTrivialDet c Y (k + 1)) (h : HasTwoEigenvalues c Y (k + 1)) :
    ∃ (r q : Rˣ),
      c = -((r : R) * ((q⁻¹ : Rˣ) : R)) ∧
      (((r : R) ^ (k + 1) * (q : R)) ^ 2) • 𝟙 Y = 𝟙 Y ∧
      (∀ (Etop : ExteriorPower c Y (k + 1)) (itop : Etop.obj ≅ 𝟙_ C),
        ∃ S : VolumePair ((r : R) * (q : R)) ((r : R) * ((q⁻¹ : Rˣ) : R)) Y (k + 1),
          S.vol = Etop.π ≫ itop.hom ∧
          (∀ T : VolumePair ((r : R) * (q : R)) ((r : R) * ((q⁻¹ : Rˣ) : R)) Y (k + 1),
            T.vol = S.vol → T.covol = S.covol)) ∧
      ((∀ r₁ r₂ : R, r₁ • 𝟙 (𝟙_ C) = r₂ • 𝟙 (𝟙_ C) → r₁ = r₂) →
        ∀ {d : R} (Esub : ExteriorPower c Y k) (O : Loop Y d)
          (eB : O.back ≅ D), eB.inv ▷ Y ≫ O.cap = ε_ Y D →
          ((r : R) * (q : R)) ^ (k + 1) * d =
            qnum ((r : R) * (q : R)) ((r : R) * ((q⁻¹ : Rˣ) : R)) (k + 1) ∧
          Nonempty (D ≅ Esub.obj)) := by
  obtain ⟨r, q, ht, hu, rfl⟩ := iff_twoEigenvalues.1 h
  have huAll : ∀ i : ℕ, 0 < i → i ≤ k + 1 →
      IsUnit (qnum ((r : R) * (q : R)) ((r : R) * ((q⁻¹ : Rˣ) : R)) i) := qnum_units hu
  have ha : ((r : R) * (q : R)) * (((r⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R)) = 1 := by
    calc ((r : R) * (q : R)) * (((r⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R))
        = ((r : R) * ((r⁻¹ : Rˣ) : R)) * ((q : R) * ((q⁻¹ : Rˣ) : R)) := by ring
      _ = 1 := by rw [Units.mul_inv, Units.mul_inv, mul_one]
  have hb : ((r : R) * ((q⁻¹ : Rˣ) : R)) * (((r⁻¹ : Rˣ) : R) * (q : R)) = 1 := by
    calc ((r : R) * ((q⁻¹ : Rˣ) : R)) * (((r⁻¹ : Rˣ) : R) * (q : R))
        = ((r : R) * ((r⁻¹ : Rˣ) : R)) * (((q⁻¹ : Rˣ) : R) * (q : R)) := by ring
      _ = 1 := by rw [Units.mul_inv, Units.inv_mul, mul_one]
  have top : ∀ {Z : C} (f : copies Y (k + 2) ⟶ Z),
      Antisymm (-((r : R) * ((q⁻¹ : Rˣ) : R))) f → f = 0 :=
    fun f hf => antisymm_zero_of_lt (D := D) hd.degree (Nat.lt_succ_self (k + 1)) f hf
  obtain ⟨E₀, ⟨i₀⟩⟩ := hd.det
  have hsc := (volumePair ht huAll E₀ i₀).scale ht ha hb huAll top
  have hpow : ((r : R) * (q : R)) ^ (k + 2) * ((r : R) * ((q⁻¹ : Rˣ) : R)) ^ k =
      ((r : R) ^ (k + 1) * (q : R)) ^ 2 := by
    have hqq : (q : R) ^ k * ((q⁻¹ : Rˣ) : R) ^ k = 1 := by
      rw [← mul_pow, Units.mul_inv, one_pow]
    calc ((r : R) * (q : R)) ^ (k + 2) * ((r : R) * ((q⁻¹ : Rˣ) : R)) ^ k
        = (r : R) ^ (k + 2) * (r : R) ^ k * (q : R) ^ 2 *
            ((q : R) ^ k * ((q⁻¹ : Rˣ) : R) ^ k) := by
          rw [mul_pow, mul_pow, show k + 2 = k + 1 + 1 from rfl, pow_succ (q : R) (k + 1),
            pow_succ (q : R) k]; ring
      _ = ((r : R) ^ (k + 1) * (q : R)) ^ 2 := by
        rw [hqq, mul_one, mul_pow, ← pow_mul, ← pow_add,
          show k + 2 + k = (k + 1) * 2 by omega]
  rw [hpow] at hsc
  refine ⟨r, q, rfl, hsc, fun Etop itop => ?_, fun hR {d} Esub O eB hc => ?_⟩
  · obtain ⟨S, hvol, huniq, -⟩ := exists_unique_coform ht huAll Etop itop top
    exact ⟨S, hvol, huniq⟩
  · let O' : Loop Y d :=
      { back := D
        cup := O.cup ≫ eB.hom ▷ Y
        cap := eB.inv ▷ Y ≫ O.cap
        value := by
          rw [Category.assoc, ← Category.assoc (eB.hom ▷ Y), ← comp_whiskerRight,
            eB.hom_inv_id, id_whiskerRight, Category.id_comp, O.value]
        curl := by
          have : closeFirst (O.cup ≫ eB.hom ▷ Y) (eB.inv ▷ Y ≫ O.cap) (β_ Y Y).hom =
              closeFirst O.cup O.cap (β_ Y Y).hom := by
            simp only [closeFirst, comp_whiskerRight, Category.assoc]
            rw [associator_naturality_left_assoc, ← whisker_exchange_assoc,
              associator_inv_naturality_left_assoc,
              ← comp_whiskerRight_assoc (eB.hom ▷ Y) (eB.inv ▷ Y),
              ← comp_whiskerRight eB.hom eB.inv, eB.hom_inv_id,
              id_whiskerRight, id_whiskerRight, Category.id_comp]
          rw [this, O.curl] }
    have hdd := strand_dimension_duality ht ha hb huAll hR E₀ i₀ Esub top O' hc
    have : IsIso ((volumePair ht huAll E₀ i₀).fromDual O' ≫ Esub.π) := hdd.2.2.1
    exact ⟨hdd.1, ⟨asIso ((volumePair ht huAll E₀ i₀).fromDual O' ≫ Esub.π)⟩⟩

end HasTwoEigenvalues

/-- **One split generation** of `Λ(W ⊕ V)` with strands `L, V, W` and integer charges `x, y`
(`def:standard-model`, **S1**): at each position `p = (i, j)`, `M p` is isomorphic to
`Λⁱ W ⊗ Λʲ V ⊗ L^{⊗ (i x + j y)}`, where the exterior powers `Λⁱ W` and `Λʲ V` exist and have duals. -/
def IsGeneration (a b : R) (L L' V W : C) (x y : ℤ) (M : Position → C) : Prop :=
  ∀ p : Position,
    ∃ (EW : ExteriorPower b W p.1.val) (DW : C) (EV : ExteriorPower a V p.2.val) (DV : C),
      Nonempty (ExactPairing EW.obj DW) ∧
      Nonempty (ExactPairing EV.obj DV) ∧
      Nonempty (M p ≅ (EW.obj ⊗ EV.obj) ⊗ linePower L L' (charge x y p))

/-- **The axioms of the Standard Model** (`def:standard-model`: **S0**, **S1**, **S2**). -/
structure Axioms (a b : R) (L L' V V' W W' : C) [ExactPairing L L'] [ExactPairing V V']
    [ExactPairing W W'] (x y : ℤ) (nGen : ℕ) (generations : Fin nGen → Position → C) : Prop where
  /-- **S0**: three independent elementary strands `L`, `V` (degree 2), `W` (degree 3). -/
  strands : SplitStrands a b L L' V V' W W'
  /-- **S0**: the crossings of `V` and of `W` with themselves have two eigenvalues, with the same `q`. -/
  one_q : ∃ q : Rˣ, HasTwoEigenvaluesAt q a V 2 ∧ HasTwoEigenvaluesAt q b W 3
  /-- **S1**: the strand charges `x` and `y` are not both zero. -/
  charged : x ≠ 0 ∨ y ≠ 0
  /-- **S1**: the odd half of the grid holds the antiparticles of the even half. -/
  antimatter : ∀ p, Matter p → ∃ p', ¬ Matter p' ∧ kind x y p' = dualKind x y p
  /-- **S1 & S2**: every generation realizes the split exterior states with the same strands and charges. -/
  matter_generations : ∀ g : Fin nGen, IsGeneration a b L L' V W x y (generations g)
  /-- **S2**: there are three generations. -/
  three_generations : nGen = 3

omit [MonoidalPreadditive C] in
/-- The crossing of `V` with itself has two eigenvalues. -/
theorem Axioms.twoEigenvalues_two {a b : R} {L L' V V' W W' : C} [ExactPairing L L'] [ExactPairing V V']
    [ExactPairing W W'] {x y : ℤ} {nGen : ℕ} {generations : Fin nGen → Position → C}
    (h : Axioms a b L L' V V' W W' x y nGen generations) : HasTwoEigenvalues a V 2 :=
  let ⟨q, hV, _⟩ := h.one_q
  HasTwoEigenvalues.iff_exists_at.2 ⟨q, hV⟩

omit [MonoidalPreadditive C] in
/-- The crossing of `W` with itself has two eigenvalues. -/
theorem Axioms.twoEigenvalues_three {a b : R} {L L' V V' W W' : C} [ExactPairing L L'] [ExactPairing V V']
    [ExactPairing W W'] {x y : ℤ} {nGen : ℕ} {generations : Fin nGen → Position → C}
    (h : Axioms a b L L' V V' W W' x y nGen generations) : HasTwoEigenvalues b W 3 :=
  let ⟨q, _, hW⟩ := h.one_q
  HasTwoEigenvalues.iff_exists_at.2 ⟨q, hW⟩

/-- With charges `-2 k` and `3 k` a position has charge `k` times six times its hypercharge. -/
theorem charge_eq (k : ℤ) (p : Position) : charge (-2 * k) (3 * k) p = k * y6 p := by
  simp only [charge, y6]; ring

/-- **What follows from the axioms** (`prop:sm-constituents-complete`). Every object built from the
strands is spread over the three sectors. The weak and the strong force are not zero and stay in
their sectors, and no power of `L` is the vacuum. No exterior state lies above level two of `V` or
level three of `W`. The charges are those of the Standard Model up to one non-zero whole number `k`.
Matter is the six positions with sixteen states, the antimatter is the other half, and the mass
pairs are the four listed, with charge `3 k` or `-3 k`. -/
theorem Axioms.complete {a b : R} {L L' V V' W W' : C} [ExactPairing L L'] [ExactPairing V V']
    [ExactPairing W W'] {x y : ℤ} {nGen : ℕ} {generations : Fin nGen → Position → C}
    (h : Axioms a b L L' V V' W W' x y nGen generations)
    (cV : Carrier V V') (cW : Carrier W W') :
    (∀ {X : C}, Generated (fun A => InSector L L' A ∨ InSector V V' A ∨ InSector W W' A) X →
      Spread (InSector L L') (InSector V V') (InSector W W') X ∧
      ∀ {Z : C}, Transparent Z L → Transparent Z V → Transparent Z W → Transparent Z X) ∧
    (force cV V ≠ 0 ∧ force cW W ≠ 0) ∧
    (∀ {X : C}, (InSector W W' X → force cV X = 0) ∧ (InSector V V' X → force cW X = 0) ∧
      (InSector L L' X → force cV X = 0 ∧ force cW X = 0)) ∧
    (∀ {n : ℕ}, 0 < n → IsEmpty (copies L n ≅ 𝟙_ C)) ∧
    ((∀ {m : ℕ}, 2 < m → ∀ {Z : C} (f : copies V m ⟶ Z), Antisymm a f → f = 0) ∧
      ∀ {m : ℕ}, 3 < m → ∀ {Z : C} (f : copies W m ⟶ Z), Antisymm b f → f = 0) ∧
    ((∀ p : Position, Matter p ↔ p = (0, 0) ∨ p = (0, 2) ∨ p = (1, 1) ∨ p = (2, 0) ∨ p = (2, 2)
        ∨ p = (3, 1)) ∧ (∑ p : Position, if Matter p then size p else 0) = 16 ∧
      ∀ p p' : Position, Matter p → Matter p' → charge x y p = charge x y p' → p = p') ∧
    (∀ p : Position, (Matter p ↔ ¬ Matter (p.1.rev, p.2.rev)) ∧
      charge x y (p.1.rev, p.2.rev) = - charge x y p) ∧
    (∀ p p' : Position, Matter p → Matter p' → p.2 = 1 → p'.2 ≠ 1 →
      (ColourFree p p' ↔ (p = (1, 1) ∧ (p' = (2, 0) ∨ p' = (2, 2))) ∨
        (p = (3, 1) ∧ (p' = (0, 0) ∨ p' = (0, 2))))) ∧
    ∃ k : ℤ, k ≠ 0 ∧ x = -2 * k ∧ y = 3 * k ∧
      ∀ p p' : Position, Matter p → Matter p' → ColourFree p p' → Doublet p p' →
        charge x y p + charge x y p' = 3 * k ∨ charge x y p + charge x y p' = -(3 * k) := by
  obtain ⟨k, rfl, rfl⟩ := charges_of_neutral ((antiparticles_iff x y).1 h.antimatter)
  have hk : k ≠ 0 := by
    rintro rfl
    simpa using h.charged
  refine ⟨fun hX => ⟨generated_spread hX, fun xL xV xW => generated_transparent xL xV xW hX⟩,
    h.strands.self_force cV cW, h.strands.no_force_between cV cW,
    fun hn => h.strands.line_powers hn,
    ⟨fun hm _ f hf => antisymm_zero_of_lt (D := V') h.strands.two.degree hm f hf,
      fun hm _ f hf => antisymm_zero_of_lt (D := W') h.strands.three.degree hm f hf⟩,
    ⟨matter_complete.1, matter_complete.2.1, fun p p' m m' e => ?_⟩,
    fun p => ⟨(StrandGrid.antimatter p).1, ?_⟩, mass_pairs.1, k, hk, rfl, rfl, fun p p' m m' c d => ?_⟩
  · rw [charge_eq, charge_eq] at e
    exact matter_complete.2.2.1 p p' m m' (mul_left_cancel₀ hk e)
  · rw [charge_eq, charge_eq, (StrandGrid.antimatter p).2.1, mul_neg]
  · rw [charge_eq, charge_eq, ← mul_add]
    rcases mass_pairs.2 p p' m m' c d with e | e <;> rw [e] <;> [left; right] <;> ring

/-- **Consequences of the two-eigenvalue clause of S0** on `V` and `W`: unique antisymmetric volume
coforms, crossing-scale locks `(r_V² q_V)² • 𝟙_V = 𝟙_V` and `(r_W³ q_W)² • 𝟙_W = 𝟙_W`, and volume
duality `V' ≅ Λ¹ V` and `W' ≅ Λ² W` (justifying the three states at level two of `W`). -/
theorem Axioms.two_eigenvalues_duality_and_scale {a b : R} {L L' V V' W W' : C}
    [ExactPairing L L'] [ExactPairing V V'] [ExactPairing W W']
    {x y : ℤ} {nGen : ℕ} {generations : Fin nGen → Position → C}
    (h : Axioms a b L L' V V' W W' x y nGen generations) :
    (∃ (rV qV : Rˣ),
      a = -((rV : R) * ((qV⁻¹ : Rˣ) : R)) ∧
      (((rV : R) ^ 2 * (qV : R)) ^ 2) • 𝟙 V = 𝟙 V ∧
      ((∀ r₁ r₂ : R, r₁ • 𝟙 (𝟙_ C) = r₂ • 𝟙 (𝟙_ C) → r₁ = r₂) →
        ∀ {dV : R} (EV₁ : ExteriorPower a V 1) (OV : Loop V dV) (eV : OV.back ≅ V'),
          eV.inv ▷ V ≫ OV.cap = ε_ V V' →
          ((rV : R) * (qV : R)) ^ 2 * dV =
            qnum ((rV : R) * (qV : R)) ((rV : R) * ((qV⁻¹ : Rˣ) : R)) 2 ∧
          Nonempty (V' ≅ EV₁.obj))) ∧
    (∃ (rW qW : Rˣ),
      b = -((rW : R) * ((qW⁻¹ : Rˣ) : R)) ∧
      (((rW : R) ^ 3 * (qW : R)) ^ 2) • 𝟙 W = 𝟙 W ∧
      ((∀ r₁ r₂ : R, r₁ • 𝟙 (𝟙_ C) = r₂ • 𝟙 (𝟙_ C) → r₁ = r₂) →
        ∀ {dW : R} (EW₂ : ExteriorPower b W 2) (OW : Loop W dW) (eW : OW.back ≅ W'),
          eW.inv ▷ W ≫ OW.cap = ε_ W W' →
          ((rW : R) * (qW : R)) ^ 3 * dW =
            qnum ((rW : R) * (qW : R)) ((rW : R) * ((qW⁻¹ : Rˣ) : R)) 3 ∧
          Nonempty (W' ≅ EW₂.obj))) := by
  obtain ⟨rV, qV, ha, hsV, -, hdV⟩ := h.twoEigenvalues_two.duality_and_scale (D := V') h.strands.two
  obtain ⟨rW, qW, hb, hsW, -, hdW⟩ := h.twoEigenvalues_three.duality_and_scale (D := W') h.strands.three
  exact ⟨⟨rV, qV, ha, hsV, hdV⟩, ⟨rW, qW, hb, hsW, hdW⟩⟩

/-- **Three-generation completeness from S0, S1 and S2.**
1. Every constituent object `generations g p` across all three generations has a dual, is spread
   across the three sectors `⟨L⟩`, `⟨V⟩`, `⟨W⟩`, and transforms under any `CategoryPhase` by the
   generation-universal scalar `r_W^i r_V^j r_L^{k y_6(p)}`.
2. Across `(g, p) : Fin nGen × Position`, there are `3` generations (`nGen = 3`), `18` chiral matter
   multiplets (`3 × 6`), and `48` left-handed matter states (`3 × 16`).
3. All four gauge and gravitational anomaly sums over all three generations vanish over every
   commutative ring `S`. -/
theorem Axioms.three_generations_complete {a b : R} {L L' V V' W W' : C}
    [ExactPairing L L'] [ExactPairing V V'] [ExactPairing W W']
    {x y : ℤ} {nGen : ℕ} {generations : Fin nGen → Position → C}
    (h : Axioms a b L L' V V' W W' x y nGen generations) :
    nGen = 3 ∧
    (∑ _g : Fin nGen, ∑ p : Position, if Matter p then 1 else 0) = 18 ∧
    (∑ _g : Fin nGen, ∑ p : Position, if Matter p then size p else 0) = 48 ∧
    (∃ k : ℤ, k ≠ 0 ∧ x = -2 * k ∧ y = 3 * k ∧
      ∀ (g : Fin nGen) (p : Position),
        (∃ D : C, Nonempty (ExactPairing (generations g p) D)) ∧
        Spread (InSector L L') (InSector V V') (InSector W W') (generations g p) ∧
        ∀ (φ : CategoryPhase C) {rW rV : R} {rL : Rˣ},
          φ.app W = rW • 𝟙 W → φ.app V = rV • 𝟙 V → φ.app L = (rL : R) • 𝟙 L →
          φ.app (generations g p) =
            (rW ^ p.1.val * rV ^ p.2.val * ((rL ^ (k * y6 p) : Rˣ) : R)) • 𝟙 (generations g p)) ∧
    (∀ {S : Type*} [CommRing S],
      (∑ _g : Fin nGen, ∑ p : Position,
        if Matter p then (size p : S) * charge (x : S) (y : S) p else 0) = 0 ∧
      (∑ _g : Fin nGen, ∑ p : Position,
        if Matter p then (size p : S) * charge (x : S) (y : S) p ^ 3 else 0) = 0 ∧
      (∑ _g : Fin nGen, ∑ p : Position,
        if Matter p ∧ (p.1 = 1 ∨ p.1 = 2) then
          (Nat.choose 2 p.2.val : S) * charge (x : S) (y : S) p else 0) = 0 ∧
      (∑ _g : Fin nGen, ∑ p : Position,
        if Matter p ∧ p.2 = 1 then
          (Nat.choose 3 p.1.val : S) * charge (x : S) (y : S) p else 0) = 0) := by
  have hGen : nGen = 3 := h.three_generations
  obtain ⟨k, hx, hy⟩ := charges_of_neutral ((antiparticles_iff x y).1 h.antimatter)
  have hk : k ≠ 0 := by
    rintro rfl
    have hch := h.charged
    simp [hx, hy] at hch
  have h18 : (∑ _g : Fin nGen, ∑ p : Position, if Matter p then 1 else 0) = 18 := by
    subst hGen
    have hm6 : (∑ p : Position, if Matter p then 1 else 0) = 6 := by decide
    simp [hm6]
  have h48 : (∑ _g : Fin nGen, ∑ p : Position, if Matter p then size p else 0) = 48 := by
    subst hGen
    simp [matter_complete.2.1]
  refine ⟨hGen, h18, h48, ⟨k, hk, hx, hy, fun g p => ?_⟩, fun {S} _ => ?_⟩
  · obtain ⟨EW, DW, EV, DV, ⟨pEW⟩, ⟨pEV⟩, ⟨isoM⟩⟩ := h.matter_generations g p
    let _ : ExactPairing EW.obj DW := pEW
    let _ : ExactPairing EV.obj DV := pEV
    have hLdual : ∃ DL : C, Nonempty (ExactPairing (linePower L L' (charge x y p)) DL) := by
      have hcopies : ∀ (A B : C) [ExactPairing A B] (n : ℕ),
          ∃ Dn : C, Nonempty (ExactPairing (copies A n) Dn) := by
        intro A B _ n
        induction n with
        | zero => exact ⟨𝟙_ C, ⟨inferInstance⟩⟩
        | succ n ih =>
          obtain ⟨Dn, ⟨pDn⟩⟩ := ih
          let _ : ExactPairing (copies A n) Dn := pDn
          exact ⟨Dn ⊗ B, ⟨MathlibExt.tensorExactPairing A B (copies A n) Dn⟩⟩
      cases z : charge x y p with
      | ofNat n => simpa [linePower] using hcopies L L' n
      | negSucc n =>
        let _ : ExactPairing L' L := BraidedCategory.exactPairing_swap L L'
        simpa [linePower] using hcopies L' L (n + 1)
    obtain ⟨DL, ⟨pDL⟩⟩ := hLdual
    let _ : ExactPairing (linePower L L' (charge x y p)) DL := pDL
    let _ : ExactPairing (EW.obj ⊗ EV.obj) (DV ⊗ DW) :=
      MathlibExt.tensorExactPairing EW.obj DW EV.obj DV
    let _ : ExactPairing ((EW.obj ⊗ EV.obj) ⊗ linePower L L' (charge x y p))
        (DL ⊗ (DV ⊗ DW)) :=
      MathlibExt.tensorExactPairing (EW.obj ⊗ EV.obj) (DV ⊗ DW)
        (linePower L L' (charge x y p)) DL
    have hDualM : ∃ D : C, Nonempty (ExactPairing (generations g p) D) :=
      ⟨DL ⊗ (DV ⊗ DW), ⟨exactPairingOfIso isoM⟩⟩
    have hInW : InSector W W' EW.obj :=
      h.twoEigenvalues_three.exterior_inSector W' (Nat.le_of_lt_succ p.1.isLt) EW
    have hInV : InSector V V' EV.obj :=
      h.twoEigenvalues_two.exterior_inSector V' (Nat.le_of_lt_succ p.2.isLt) EV
    have hInL : InSector L L' (linePower L L' (charge x y p)) :=
      linePower_inSector L L' (charge x y p)
    have hGenM : Generated (fun A => InSector L L' A ∨ InSector V V' A ∨ InSector W W' A)
        (generations g p) :=
      .summand
        (.tensor (.tensor (.gen (.inr (.inr hInW))) (.gen (.inr (.inl hInV)))) (.gen (.inl hInL)))
        .vacuum isoM.hom isoM.inv 0 0 (by simp)
    refine ⟨hDualM, generated_spread hGenM, fun φ {rW rV rL} hW hV hL => ?_⟩
    have hEW : φ.app EW.obj = rW ^ p.1.val • 𝟙 EW.obj := state_phase φ hW EW
    have hEV : φ.app EV.obj = rV ^ p.2.val • 𝟙 EV.obj := state_phase φ hV EV
    have hLP : φ.app (linePower L L' (charge x y p)) =
        ((rL ^ (k * y6 p) : Rˣ) : R) • 𝟙 (linePower L L' (charge x y p)) := by
      have hc : charge x y p = k * y6 p := by rw [hx, hy, charge_eq]
      rw [← hc]
      exact linePower_phase φ hL (charge x y p)
    have hProd : φ.app ((EW.obj ⊗ EV.obj) ⊗ linePower L L' (charge x y p)) =
        (rW ^ p.1.val * rV ^ p.2.val * ((rL ^ (k * y6 p) : Rˣ) : R)) • 𝟙 _ :=
      phase_tensor_smul φ (phase_tensor_smul φ hEW hEV) hLP
    have hn := φ.natural isoM.hom
    rw [hProd, Linear.comp_smul, Category.comp_id] at hn
    rw [← cancel_mono isoM.hom, ← hn, Linear.smul_comp, Category.id_comp]
  · have hneut : (3 : S) * (x : S) + 2 * (y : S) = 0 := by
      rw [hx, hy]; push_cast; ring
    obtain ⟨a1, a2, a3, a4⟩ := anomalies (x : S) (y : S)
    rw [hneut, mul_zero] at a1 a3 a4
    rw [hneut, zero_mul] at a2
    simp [a1, a2, a3, a4]

end QOU.StandardModel
