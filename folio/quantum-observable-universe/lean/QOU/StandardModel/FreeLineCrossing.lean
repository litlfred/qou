import QOU.StandardModel.GenerationExterior
import QOU.StandardModel.MajoranaFromAxioms
import QOU.StandardModel.StandardModelStrands

/-!
# The crossing of the charge line with itself is free

Over a field, let `s` and `u` be units, neither of them a root of unity. `exists_standardModel_line`: there is a
quantum observable universe with the axioms of the Standard Model in which both strands have `q = s ^ 6` and the line `L`
crosses itself by `u`. So nothing relates `u` to `q`, and `u = s` or any power of it is allowed too. The one condition on `u`
is that it is not a root of unity, and `line_infinite_order` shows that it is necessary.

The antiparticle of the right-handed electron is the state at the position `(0, 2)`, two weak strands in their volume and the line to the power `6 k`.
It crosses itself by `u ^ (36 k ^ 2)`.

`no_function_of_q`: no function of `q` gives the crossing of the line in every model, even over one field.
-/

set_option backward.isDefEq.respectTransparency false
set_option autoImplicit false

open CategoryTheory MonoidalCategory MathlibExt.ForceOfAStrand MathlibExt.MugerCentre MathlibExt.StrandsSplit
open QOU.QuantumUniverse QOU.AlgebraicSubstrate.OqMat QOU.Core.FunctorialModels MathlibExt.Noether

universe u₀

namespace QOU.StandardModel

open StrandGrid

/-- The datum of two strands of degrees two and three with `q = s ^ 6`, and of whole charges that cross by `u ^ (m n)`. -/
def freeLineDatum {R : Type u₀} [CommRing R] (s u : Rˣ) : UniverseDatum R :=
  { oneQDatum u with strand := (oneQDatum s).strand }

/-- **The condition is necessary**: an elementary line that crosses itself by `u` has `u ^ m ≠ 1` for every `m > 0`. -/
theorem line_infinite_order {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C] [Preadditive C]
    [MonoidalPreadditive C] {R : Type*} [CommRing R] [Linear R C] [MonoidalLinear R C] {L : C} (h : Elementary R L) (u : R)
    (hu : (β_ L L).hom = u • 𝟙 _) (m : ℕ) (hm : 0 < m) : u ^ m ≠ 1 := fun h1 => by
  have hd : doubleBraiding L L = (u ^ 2) • 𝟙 _ := by
    rw [doubleBraiding, hu, Linear.smul_comp, Linear.comp_smul, Category.comp_id, smul_smul, pow_two]
  have key : ∀ n : ℕ, turns L n = ((u ^ 2) ^ n) • 𝟙 _ := fun n => by
    induction n with
    | zero => simp [turns]
    | succ n ih =>
      rw [turns, ih, hd, Linear.smul_comp, Linear.comp_smul, Category.comp_id, smul_smul, ← pow_succ]
  exact h.2 m hm (by rw [key, ← pow_mul, mul_comm 2 m, pow_mul, h1, one_pow, one_smul])

variable {K : Type u₀} [CommRing K]

/-- **The Standard Model with a free line.** For units `s` and `u` of a field, neither a root of unity, there is a quantum observable
universe with fundamental strands and the axioms of the Standard Model in which both strands have `q = s ^ 6`, the line crosses
itself by `u`, and the antiparticle of the right-handed electron, the state at `(0, 2)`, crosses itself by `u ^ (6 k) ^ 2`. -/
theorem exists_standardModel_line (hK : IsField K) (s u : Kˣ) (hs : ∀ m : ℕ, 0 < m → (s : K) ^ m ≠ 1)
    (hu : ∀ m : ℕ, 0 < m → (u : K) ^ m ≠ 1) {k : ℤ} (hk : k ≠ 0) :
    ∃ D : UniverseDatum K, Observability D.model ∧
      (∀ j, ∃ S : FundamentalStrand D.model.transcribe D.model.fibre (show D.model.base.C from D.Y j),
        S.degree = (D.strand j).k ∧ S.crossing = (D.strand j).antiScalar) ∧
      ∃ (i j : Fin D.n) (g : D.G) (M : Position → D.Cat), (D.strand i).k = 2 ∧ (D.strand j).k = 3 ∧
        (D.strand i).q = s ^ 6 ∧ (D.strand j).q = s ^ 6 ∧
        (β_ (D.line g) (D.line g)).hom = (u : K) • 𝟙 _ ∧
        (β_ (M (0, 2)) (M (0, 2))).hom = ((u ^ (6 * k) ^ 2 : Kˣ) : K) • 𝟙 _ ∧
        Axioms (D.strand i).antiScalar (D.strand j).antiScalar (D.line g) (D.line g⁻¹) (D.Y i) (D.Y' i) (D.Y j) (D.Y' j)
          (-2 * k) (3 * k) 3 (fun _ => M) := by
  have hs' : ∀ m : ℕ, 0 < m → IsUnit ((s : K) ^ m - 1) := fun m hm =>
    let ⟨b, hb⟩ := hK.mul_inv_cancel (sub_ne_zero.2 (hs m hm))
    .of_mul_eq_one b hb
  have : Nontrivial K := hK.nontrivial
  let _ := hK.toField
  let D := freeLineDatum s u
  let c : D.G := ⟨.ofAdd 1⟩
  have g : ∀ j, (D.strand j).Generic := oneQDatum_generic s hs'
  have e2 : (D.strand (0 : Fin 2)).k = 2 := rfl
  have e3 : (D.strand (1 : Fin 2)).k = 3 := rfl
  have q2 : (D.strand (0 : Fin 2)).q = s ^ 6 := (pow_mul s 3 2).symm
  have q3 : (D.strand (1 : Fin 2)).q = s ^ 6 := (pow_mul s 2 3).symm
  have hχ : ∀ z : ℤ, D.χ (c ^ z) (c ^ z) = u ^ z ^ 2 := fun z => by
    change u ^ ((c ^ z).down.toAdd * (c ^ z).down.toAdd) = _
    have : (c ^ z).down.toAdd = z := by
      change (Multiplicative.ofAdd (1 : ℤ) ^ z).toAdd = z
      rw [← ofAdd_zsmul, smul_eq_mul, _root_.mul_one, toAdd_ofAdd]
    rw [this, pow_two]
  have hc : D.χ c c = u := by simpa using hχ 1
  obtain ⟨t⟩ := top_unit D (0 : Fin 2) (g (0 : Fin 2)).two
  have hW : Nonempty ((D.strandExterior (1 : Fin 2) (g (1 : Fin 2)).two 0).obj ≅ 𝟙_ D.Cat) :=
    exteriorPower_zero_iso _
  · obtain ⟨w⟩ := hW
    have e : generation D (g (0 : Fin 2)) (g (1 : Fin 2)) c (-2 * k) (3 * k) (0, 2) ≅ power D c (6 * k) :=
      whiskerRightIso ((w ⊗ᵢ t) ≪≫ λ_ _) _ ≪≫ λ_ _ ≪≫ eqToIso (by
        congr 1
        simp [charge]
        ring)
    refine ⟨D, D.observability_of_isField hK (oneQDatum_qIntNeZero s hs),
      fun j => D.exists_fundamentalStrand_model j (g j).regular, (0 : Fin 2), (1 : Fin 2), c,
      generation D (g (0 : Fin 2)) (g (1 : Fin 2)) c (-2 * k) (3 * k), e2, e3, q2, q3, ?_, ?_,
      axioms_of_datum D (D.flat_of_isField hK) (show (0 : Fin 2) ≠ 1 by decide) rfl rfl (g _) (g _) (q2.trans q3.symm) _
        (fun m hm => ?_) hk⟩
    · rw [D.line_braiding, hc]
    · rw [braiding_scalar_of_iso e (power_braiding D c (6 * k)), hχ]
    · rw [hc, ← pow_mul]
      exact hu _ (Nat.mul_pos two_pos hm)

/-- **No function of `q` is the crossing of the line.** Over a field with a unit `s` that is not a root of unity, whatever unit
`f` is proposed for `q = s ^ 6`, some model with this `q` has another crossing. -/
theorem no_function_of_q (hK : IsField K) (s : Kˣ) (hs : ∀ m : ℕ, 0 < m → (s : K) ^ m ≠ 1) (f : Kˣ → Kˣ) :
    ∃ (D : UniverseDatum K) (i j : Fin D.n) (g : D.G) (M : Position → D.Cat) (u : Kˣ), Observability D.model ∧
      (D.strand i).q = s ^ 6 ∧ (D.strand j).q = s ^ 6 ∧ (β_ (D.line g) (D.line g)).hom = (u : K) • 𝟙 _ ∧ u ≠ f (s ^ 6) ∧
      Axioms (D.strand i).antiScalar (D.strand j).antiScalar (D.line g) (D.line g⁻¹) (D.Y i) (D.Y' i) (D.Y j) (D.Y' j)
        (-2) 3 3 (fun _ => M) := by
  have h2 : ∀ m : ℕ, 0 < m → ((s ^ 2 : Kˣ) : K) ^ m ≠ 1 := fun m hm => by
    rw [Units.val_pow_eq_pow_val, ← pow_mul]
    exact hs _ (Nat.mul_pos two_pos hm)
  have hne : s ^ 2 ≠ s := fun h => hs 1 one_pos (by
    have : s = 1 := by rwa [pow_two, mul_eq_left] at h
    rw [this, Units.val_one, one_pow])
  obtain ⟨u, hu, hf⟩ : ∃ u : Kˣ, (∀ m : ℕ, 0 < m → (u : K) ^ m ≠ 1) ∧ u ≠ f (s ^ 6) := by
    by_cases h : s = f (s ^ 6)
    · exact ⟨s ^ 2, h2, h ▸ hne⟩
    · exact ⟨s, hs, h⟩
  obtain ⟨D, hO, -, i, j, g, M, -, -, q2, q3, hL, -, hA⟩ := exists_standardModel_line hK s u hs hu (k := 1) one_ne_zero
  exact ⟨D, i, j, g, M, u, hO, q2, q3, hL, hf, by simpa using hA⟩

/-- **One scale for the crossings of the charged strands.** With `q = s ^ 6` the trivial volumes give `V` the scale `s ^ (-3)` and `W` the scale
`s ^ (-2)`. The charged strands `V ⊗ L^(3k)` and `W ⊗ L^(-2k)` have the scales `s ^ (-3) u ^ (9 k²)` and `s ^ (-2) u ^ (4 k²)`, and cross each other
by `u ^ (-6 k²)`. All three are equal exactly if `s = u ^ (5 k²)`, and then `q = u ^ (30 k²)`. -/
theorem free_line_one_scale_iff {G : Type*} [CommGroup G] (s u : G) (k : ℤ) :
    (s ^ (-3 : ℤ) * u ^ (9 * k ^ 2) = u ^ (-6 * k ^ 2) ∧ s ^ (-2 : ℤ) * u ^ (4 * k ^ 2) = u ^ (-6 * k ^ 2)) ↔
      s = u ^ (5 * k ^ 2) := by
  constructor
  · rintro ⟨h1, h2⟩
    have e : s = (s ^ (-2 : ℤ) * u ^ (4 * k ^ 2)) * (s ^ (-3 : ℤ) * u ^ (9 * k ^ 2))⁻¹ * u ^ (5 * k ^ 2) := by
      rw [mul_inv, ← zpow_neg, ← zpow_neg]
      have h3 : s ^ (-2 : ℤ) * u ^ (4 * k ^ 2) * (s ^ (-(-3) : ℤ) * u ^ (-(9 * k ^ 2))) * u ^ (5 * k ^ 2) =
          (s ^ (-2 : ℤ) * s ^ (-(-3) : ℤ)) * (u ^ (4 * k ^ 2) * u ^ (-(9 * k ^ 2)) * u ^ (5 * k ^ 2)) := by
        simp only [mul_assoc, mul_left_comm, mul_comm]
      rw [h3, ← zpow_add, ← zpow_add, ← zpow_add]
      have h4 : 4 * k ^ 2 + -(9 * k ^ 2) + 5 * k ^ 2 = 0 := by ring
      rw [h4, zpow_zero, mul_one]
      norm_num
    rw [h1, h2, mul_inv_cancel, one_mul] at e
    exact e
  · rintro rfl
    constructor <;> rw [← zpow_mul, ← zpow_add] <;> congr 1 <;> ring

/-- **Such a model exists**, for every unit `u` of a field that is not a root of unity and every `k ≠ 0`: the line crosses itself by `u`, both
strands have `q = u ^ (30 k²)`, and the three scales of `free_line_one_scale_iff` agree. -/
theorem exists_standardModel_one_scale (hK : IsField K) (u : Kˣ) (hu : ∀ m : ℕ, 0 < m → (u : K) ^ m ≠ 1) {k : ℤ}
    (hk : k ≠ 0) :
    ∃ (D : UniverseDatum K) (i j : Fin D.n) (g : D.G) (M : Position → D.Cat), Observability D.model ∧
      (D.strand i).q = u ^ (30 * k ^ 2) ∧ (D.strand j).q = u ^ (30 * k ^ 2) ∧ (β_ (D.line g) (D.line g)).hom = (u : K) • 𝟙 _ ∧
      Axioms (D.strand i).antiScalar (D.strand j).antiScalar (D.line g) (D.line g⁻¹) (D.Y i) (D.Y' i) (D.Y j) (D.Y' j)
        (-2 * k) (3 * k) 3 (fun _ => M) := by
  have hn : 0 < 5 * k.natAbs ^ 2 := by have := Int.natAbs_pos.2 hk; positivity
  have hs : ∀ m : ℕ, 0 < m → ((u ^ (5 * k.natAbs ^ 2) : Kˣ) : K) ^ m ≠ 1 := fun m hm => by
    rw [Units.val_pow_eq_pow_val, ← pow_mul]
    exact hu _ (Nat.mul_pos hn hm)
  have e : (u ^ (5 * k.natAbs ^ 2)) ^ 6 = u ^ (30 * k ^ 2) := by
    rw [← pow_mul, ← zpow_natCast]
    congr 1
    push_cast
    rw [sq_abs]
    ring
  obtain ⟨D, hO, -, i, j, g, M, -, -, q2, q3, hL, -, hA⟩ := exists_standardModel_line hK (u ^ (5 * k.natAbs ^ 2)) u hs hu hk
  exact ⟨D, i, j, g, M, hO, q2.trans e, q3.trans e, hL, hA⟩

end QOU.StandardModel
