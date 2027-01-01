import MathlibExt.DualQuasiBialgebra.ExteriorDuality
import MathlibExt.DualQuasiBialgebra.FiniteSums
import QOU.StandardModel.GenerationDuality
import QOU.StandardModel.StandardModelStrands

/-!
# Generations of a datum as objects, and their duals

* `UniverseDatum.exteriorPairing`: in the quantum universe of a datum, the exterior powers `Λᵃ` and `Λᵇ` of a strand of degree
  `a + b` are dual to each other.
* `UniverseDatum.exists_generationPairing`: for two strands of degrees `k` and `l` with `k + l` odd, and a line with charges
  `k x + l y = 0`, the sum of the odd exterior states is a dual of the sum of the even ones.
* `isGeneration_of_datum`: any number of copies of these states satisfies the clause on generations of `Axioms`.
* `exists_standardModel_objects`: the Standard Model of `exists_standardModel`, with the generation `G` as an object, the
  duality of **S1** between `G` and the odd states, and the matter of **S2** as `G ⊞ G ⊞ G`.

The number three of generations is put in, not derived.
-/

set_option backward.isDefEq.respectTransparency false
set_option autoImplicit false

open CategoryTheory MonoidalCategory Limits DualQuasiBialgebra MathlibExt.ForceOfAStrand
open QOU.QuantumUniverse QOU.AlgebraicSubstrate.OqMat QOU.Core.FunctorialModels

universe u

namespace QOU.QuantumUniverse.UniverseDatum

variable {R : Type u} [CommRing R] (D : UniverseDatum R) (j : Fin D.n)

/-- The volume form of a strand is a map of comodules of the quantum universe. -/
theorem volume_covariant_strand : (𝟙_ D.Cat).coaction.ρ ∘ₗ Comod.volume (Y := D.Y j) (D.letters j) (D.strand j).q =
    TensorProduct.map (Comod.volume (Y := D.Y j) (D.letters j) (D.strand j).q) .id ∘ₗ
      (copies (D.Y j) (D.strand j).k).coaction.ρ :=
  Comod.along_volume (i := D.strandIncl j) (Y := QOU.AlgebraicSubstrate.OqMat.strand R (D.strand j).q (D.strand j).k)
    (e := strandBasis R (D.strand j).q (D.strand j).k) (volume_covariant (D.strand j).q)

/-- **Complementary exterior powers of a strand are dual.** -/
@[reducible] noncomputable def exteriorPairing (hq : IsUnit (1 + ((D.strand j).q : R) ^ 2)) {a b : ℕ} (h : b + a = (D.strand j).k) :
    ExactPairing (D.strandExterior j hq b).obj (D.strandExterior j hq a).obj :=
  letI : ExactPairing (Comod.wedge (D.strand_letters j) hq b) (D.exterior_dual j hq b).choose :=
    (D.exterior_dual j hq b).choose_spec.some
  Comod.wedgeExactPairingOf (D := (D.exterior_dual j hq b).choose) hq h (D.strand_letters j) (D.volume_covariant_strand j)

/-- The exterior levels `0, …, k` of a strand. -/
noncomputable def levels (hq : IsUnit (1 + ((D.strand j).q : R) ^ 2)) (k : ℕ) (a : Fin (k + 1)) : D.Cat :=
  (D.strandExterior j hq a.val).obj

@[reducible] noncomputable def levelsPairing (hq : IsUnit (1 + ((D.strand j).q : R) ^ 2)) {k : ℕ} (h : (D.strand j).k = k)
    (a : Fin (k + 1)) : ExactPairing (D.levels j hq k a) (D.levels j hq k a.rev) :=
  D.exteriorPairing j hq (by rw [Fin.val_rev, h]; omega)

/-- **The duality of a generation**, for strands of any two degrees with an odd sum. -/
theorem exists_generationPairing (i j : Fin D.n) (hi : IsUnit (1 + ((D.strand i).q : R) ^ 2))
    (hj : IsUnit (1 + ((D.strand j).q : R) ^ 2)) {k l : ℕ} (hk : (D.strand j).k = k) (hl : (D.strand i).k = l)
    (hkl : Odd (k + l)) (g : D.G) {x y : ℤ} (h : k * x + l * y = 0) :
    Nonempty (ExactPairing
      (StandardModel.evenSum (D.levels j hj k) (D.levels i hi l) (D.line g) (D.line g⁻¹) x y)
      (StandardModel.oddSum (D.levels j hj k) (D.levels i hi l) (D.line g) (D.line g⁻¹) x y)) :=
  letI := D.levelsPairing j hj hk
  letI := D.levelsPairing i hi hl
  ⟨StandardModel.generationPairing hkl h⟩

end QOU.QuantumUniverse.UniverseDatum

namespace QOU.StandardModel

open StrandGrid

section Datum

variable {R : Type u} [CommRing R] (D : UniverseDatum R)

/-- **Any number of generations.** -/
theorem isGeneration_of_datum {i j : Fin D.n} (gi : (D.strand i).Generic) (gj : (D.strand j).Generic) (g : D.G) (x y : ℤ)
    (n : ℕ) (_a : Fin n) :
    IsGeneration (D.strand i).antiScalar (D.strand j).antiScalar (D.line g) (D.line g⁻¹) (D.Y i) (D.Y j) x y
      (generation D gi gj g x y) := fun p => by
  obtain ⟨A, hA⟩ := D.exterior_dual j gj.two p.1.val
  obtain ⟨B, hB⟩ := D.exterior_dual i gi.two p.2.val
  exact ⟨D.strandExterior j gj.two p.1.val, A, D.strandExterior i gi.two p.2.val, B, hA, hB, ⟨Iso.refl _⟩⟩

theorem matter_iff_even (p : Position) : Matter p ↔ Even (p.1.val + p.2.val) := Nat.even_iff.symm

/-- **The duality of axiom S1**: if three `W` and two `V` are neutral together, the sum of the antimatter positions is a dual
of the sum of the matter positions. -/
theorem generation_dual {i j : Fin D.n} (hi : (D.strand i).k = 2) (hj : (D.strand j).k = 3) (gi : (D.strand i).Generic)
    (gj : (D.strand j).Generic) (g : D.G) {x y : ℤ} (h : 3 * x + 2 * y = 0) :
    Nonempty (ExactPairing (⨁ fun p : {p // Matter p} => generation D gi gj g x y p.1)
      (⨁ fun p : {p // ¬ Matter p} => generation D gi gj g x y p.1)) := by
  obtain ⟨P⟩ := D.exists_generationPairing i j gi.two gj.two hj hi (by decide) g (x := x) (y := y) (by exact_mod_cast h)
  have e1 : (⨁ fun p : {p // Matter p} => generation D gi gj g x y p.1) ≅
      evenSum (D.levels j gj.two 3) (D.levels i gi.two 2) (D.line g) (D.line g⁻¹) x y :=
    biproduct.whiskerEquiv (g := fun p : {p : Fin (3 + 1) × Fin (2 + 1) // Even (p.1.val + p.2.val)} =>
      state (D.levels j gj.two 3) (D.levels i gi.two 2) (D.line g) (D.line g⁻¹) x y p.1)
      (Equiv.subtypeEquivRight matter_iff_even) fun _ => Iso.refl _
  have e2 : (⨁ fun p : {p // ¬ Matter p} => generation D gi gj g x y p.1) ≅
      oddSum (D.levels j gj.two 3) (D.levels i gi.two 2) (D.line g) (D.line g⁻¹) x y :=
    biproduct.whiskerEquiv (g := fun p : {p : Fin (3 + 1) × Fin (2 + 1) // ¬ Even (p.1.val + p.2.val)} =>
      state (D.levels j gj.two 3) (D.levels i gi.two 2) (D.line g) (D.line g⁻¹) x y p.1)
      (Equiv.subtypeEquivRight fun p => not_congr (matter_iff_even p)) fun _ => Iso.refl _
  exact ⟨exactPairingCongr e1 e2⟩

end Datum

/-- Three copies as an iterated sum. -/
noncomputable def threeCopies {C : Type*} [Category C] [Preadditive C] [HasFiniteBiproducts C]
    [HasBinaryBiproducts C] (G : C) :
    (⨁ fun _ : Fin 3 => G) ≅ G ⊞ G ⊞ G where
  hom := biprod.lift (biproduct.π _ 0) (biprod.lift (biproduct.π _ 1) (biproduct.π _ 2))
  inv := biprod.desc (biproduct.ι (fun _ : Fin 3 => G) 0) (biprod.desc (biproduct.ι (fun _ : Fin 3 => G) 1)
    (biproduct.ι (fun _ : Fin 3 => G) 2))
  hom_inv_id := by
    have h := biproduct.total (f := fun _ : Fin 3 => G)
    rw [Fin.sum_univ_three] at h
    rw [biprod.lift_desc, biprod.lift_desc, ← h, add_assoc]
  inv_hom_id := by
    have h0 : ∀ a b : Fin 3, a ≠ b → biproduct.ι (fun _ : Fin 3 => G) a ≫ biproduct.π _ b = 0 := fun a b h =>
      biproduct.ι_π_ne _ h
    ext <;> simp [h0]

/-- **The Standard Model with its generations as objects.** Over any field with a unit `s` no positive power of which is `1`,
there is a datum whose model satisfies W0 and W1, whose strands satisfy N0, N1, N2, W2 and W3, and which carries the axioms of
`Axioms`. The states `M p` of one generation have a sum `G` over the matter positions, the sum over the other positions is a
dual of `G`, and the states of the three generations add to `G ⊞ G ⊞ G`. -/
theorem exists_standardModel_objects {K : Type u} [CommRing K] (hK : IsField K) (s : Kˣ)
    (hs : ∀ m : ℕ, 0 < m → (s : K) ^ m ≠ 1) {k : ℤ} (hk : k ≠ 0) :
    ∃ D : UniverseDatum K, Observability D.model ∧
      (∀ j, ∃ (Y : D.model.base.C) (S : MathlibExt.Noether.FundamentalStrand D.model.transcribe D.model.fibre Y),
        S.degree = (D.strand j).k) ∧
      ∃ (i j : Fin D.n) (g : D.G) (M : Position → D.Cat), (D.strand i).k = 2 ∧ (D.strand j).k = 3 ∧
        Axioms (D.strand i).antiScalar (D.strand j).antiScalar (D.line g) (D.line g⁻¹) (D.Y i) (D.Y' i) (D.Y j) (D.Y' j)
          (-2 * k) (3 * k) 3 (fun _ => M) ∧
        Nonempty (ExactPairing (⨁ fun p : {p // Matter p} => M p.1) (⨁ fun p : {p // ¬ Matter p} => M p.1)) ∧
        Nonempty ((⨁ fun _ : Fin 3 => ⨁ fun p : {p // Matter p} => M p.1) ≅
          (⨁ fun p : {p // Matter p} => M p.1) ⊞ (⨁ fun p : {p // Matter p} => M p.1) ⊞
            (⨁ fun p : {p // Matter p} => M p.1)) := by
  have hu : ∀ m : ℕ, 0 < m → IsUnit ((s : K) ^ m - 1) := fun m hm =>
    let ⟨b, hb⟩ := hK.mul_inv_cancel (sub_ne_zero.2 (hs m hm))
    .of_mul_eq_one b hb
  have : Nontrivial K := hK.nontrivial
  let _ := hK.toField
  let D := unitDatum s ![2, 3] (by decide)
  have hg : ∀ m : ℕ, 0 < m → ((D.χ ⟨.ofAdd 1⟩ ⟨.ofAdd 1⟩ : K) ^ 2) ^ m ≠ 1 := fun m hm => by
    change (((s ^ ((1 : ℤ) * 1) : Kˣ) : K) ^ 2) ^ m ≠ 1
    rw [_root_.mul_one, zpow_one, ← pow_mul]
    exact hs _ (Nat.mul_pos two_pos hm)
  have g : ∀ j, (D.strand j).Generic := fun j => unitStrand_generic s hu _
  exact ⟨D, D.observability_of_isField hK fun l => qIntNeZero_unitStrand s hs _,
    fun j => D.exists_fundamentalStrand_model j (g j).regular, (0 : Fin 2), (1 : Fin 2), ⟨.ofAdd 1⟩,
    generation D (g (0 : Fin 2)) (g (1 : Fin 2)) ⟨.ofAdd 1⟩ (-2 * k) (3 * k), rfl, rfl,
    axioms_of_datum D (D.flat_of_isField hK) (show (0 : Fin 2) ≠ 1 by decide) rfl rfl (g _) (g _) _ hg hk,
    generation_dual D rfl rfl (g _) (g _) _ (by ring), ⟨threeCopies _⟩⟩

end QOU.StandardModel
