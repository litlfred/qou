import MathlibExt.PairTerms
import QOU.StandardModel.CoherentStrands
import QOU.StandardModel.GenerationExterior
import QOU.StandardModel.StandardModelOfDatum

/-!
# Matter crossings need no root of `q`

`V` and `W` cross themselves with the scales `v` and `w` and with one `q`. Their volume forms give `v ^ 2 * q = 1` and
`w ^ 3 * q = 1`, so `v⁻¹` is a square root and `w⁻¹` a cube root of `q`. The line crosses itself by `μ`, and the charged strands
`W ⊗ A` and `V ⊗ B` carry its powers `-2 m` and `3 m`. Put `κ = w v⁻¹ μ ^ (m ^ 2)` (`matterUnit`).

* `charged_scales`: the scales of the charged strands are `κ ^ 4 q⁻¹` and `κ ^ 9 q⁻²`, and the charge part between them is
  `q κ⁻⁶`. This is a statement on units of a commutative group.
* `scales_determine`: the two scales give back `κ` and `q`. So two choices of the roots and of the line have the same scales
  exactly when they have the same `κ` and the same `q`.
* `one_scale_iff`: the two scales agree exactly when `κ ^ 5 = q`.
* `charges_mod_six`: charges `(x, y)` modulo six for which the line can undo every change of the sixth root.
* `matter_without_roots`: the crossings themselves, in any braided linear category, for `prop:matter-without-roots`.
* `matter_without_roots_of_datum`: the same for the explicit universes of the Standard Model.
-/

set_option backward.isDefEq.respectTransparency false
set_option autoImplicit false

namespace QOU.StandardModel

open CategoryTheory MonoidalCategory BraidedCategory MathlibExt.ForceOfAStrand MathlibExt.MugerCentre
  MathlibExt.StrandsSplit

/-- Identities of monomials in a commutative group. -/
local macro "comm_group" : tactic =>
  `(tactic| (apply Additive.ofMul.injective; simp only [ofMul_mul, ofMul_inv, ofMul_pow]; abel))

section Units

variable {G : Type*} [CommGroup G]

/-- The number `κ = w v⁻¹ μ ^ (m ^ 2)`. -/
def matterUnit (v w μ : G) (m : ℤ) : G := w * v⁻¹ * μ ^ (m ^ 2)

/-- **The scales of the charged strands are monomials in `q` and `κ`.** -/
theorem charged_scales {v w q : G} (hv : v ^ 2 * q = 1) (hw : w ^ 3 * q = 1) (μ : G) (m : ℤ) :
    w * μ ^ ((-2 * m) ^ 2) = matterUnit v w μ m ^ 4 * q⁻¹ ∧
    v * μ ^ ((3 * m) ^ 2) = matterUnit v w μ m ^ 9 * (q ^ 2)⁻¹ ∧
    μ ^ ((-2 * m) * (3 * m)) = q * (matterUnit v w μ m ^ 6)⁻¹ := by
  have hq : q = (v ^ 2)⁻¹ := eq_inv_of_mul_eq_one_right hv
  have hvw : w ^ 3 = v ^ 2 := by rw [hq, mul_inv_eq_one] at hw; exact hw
  have e₁ : μ ^ ((-2 * m) ^ 2) = (μ ^ (m ^ 2)) ^ 4 := by rw [← zpow_natCast, ← zpow_mul]; congr 1; ring
  have e₂ : μ ^ ((3 * m) ^ 2) = (μ ^ (m ^ 2)) ^ 9 := by rw [← zpow_natCast, ← zpow_mul]; congr 1; ring
  have e₃ : μ ^ ((-2 * m) * (3 * m)) = ((μ ^ (m ^ 2)) ^ 6)⁻¹ := by
    rw [← zpow_natCast, ← zpow_mul, ← zpow_neg]; congr 1; ring
  have w4 : w ^ 4 = w * v ^ 2 := by rw [pow_succ', hvw]
  have w6 : w ^ 6 = v ^ 4 := by rw [show 6 = 3 * 2 from rfl, pow_mul, hvw, ← pow_mul]
  have w9 : w ^ 9 = v ^ 6 := by rw [show 9 = 3 * 3 from rfl, pow_mul, hvw, ← pow_mul]
  unfold matterUnit
  rw [e₁, e₂, e₃, hq]
  generalize μ ^ (m ^ 2) = u
  refine ⟨?_, ?_, ?_⟩
  · rw [mul_pow, mul_pow, w4]; comm_group
  · rw [mul_pow, mul_pow, w9]; comm_group
  · rw [mul_pow, mul_pow, w6]; comm_group

/-- **The scales know `κ` and `q`**, and nothing else of the roots. -/
theorem scales_determine {κ q κ' q' : G} :
    (κ ^ 4 * q⁻¹ = κ' ^ 4 * q'⁻¹ ∧ κ ^ 9 * (q ^ 2)⁻¹ = κ' ^ 9 * (q' ^ 2)⁻¹) ↔ κ = κ' ∧ q = q' := by
  constructor
  · rintro ⟨h₁, h₂⟩
    have g : ∀ a b : G, a ^ 9 * (b ^ 2)⁻¹ * ((a ^ 4 * b⁻¹) ^ 2)⁻¹ = a := fun a b => by comm_group
    have hκ : κ = κ' := by rw [← g κ q, ← g κ' q', h₁, h₂]
    subst hκ
    exact ⟨rfl, inv_injective (mul_left_cancel h₁)⟩
  · rintro ⟨rfl, rfl⟩; exact ⟨rfl, rfl⟩

/-- **One scale for both strands** says that `κ` is a fifth root of `q`. Then the scale is `κ⁻¹`. -/
theorem one_scale_iff {κ q : G} :
    (κ ^ 4 * q⁻¹ = κ ^ 9 * (q ^ 2)⁻¹ ↔ κ ^ 5 = q) ∧ (κ ^ 5 = q → κ ^ 4 * q⁻¹ = κ⁻¹) := by
  refine ⟨⟨fun h => ?_, ?_⟩, ?_⟩
  · have e : κ ^ 9 * (q ^ 2)⁻¹ = κ ^ 4 * q⁻¹ * (κ ^ 5 * q⁻¹) := by comm_group
    rw [e, left_eq_mul, mul_inv_eq_one] at h
    exact h
  · rintro rfl; comm_group
  · rintro rfl; comm_group

/-- Let a sixth root of `q` change by a sixth root of unity `ζ`, so that the scales of `W` and `V` change by `ζ⁻²` and `ζ⁻³`. The
line can undo every such change, by `ζ ^ a` in its crossing with itself, exactly for charges `x = ±2` and `y = 3` modulo six. -/
theorem charges_mod_six : ∀ x y : ZMod 6, (∃ a : ZMod 6, a * x ^ 2 = 2 ∧ a * y ^ 2 = 3 ∧ a * (x * y) = 0) ↔
    (x = 2 ∨ x = 4) ∧ y = 3 := by decide

end Units

universe v₁ u₁ w₁

variable {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C] [BraidedCategory C]
variable [Preadditive C] [MonoidalPreadditive C]
variable {R : Type w₁} [CommRing R] [Linear R C] [MonoidalLinear R C]

/-- A line that does not see `Y` and crosses itself by `l` multiplies both factors of the crossing of `Y` by `l`. -/
theorem twoEigenvalues_tensor_line {a b l : R} {Y L : C} (hl : (β_ L L).hom = l • 𝟙 _) (hY : Transparent Y L)
    (h : TwoEigenvalues a b Y) : TwoEigenvalues (l * a) (l * b) (Y ⊗ L) := by
  have he := crossing_with_line (Y := Y) hl (m := (1 : R)) (by rw [one_smul]; exact hY)
  rw [mul_one] at he
  unfold TwoEigenvalues at h ⊢
  set e := setLineAside Y L
  have e₂ : (e.hom ≫ (β_ Y Y).hom ▷ (L ⊗ L) ≫ e.inv) ≫ (e.hom ≫ (β_ Y Y).hom ▷ (L ⊗ L) ≫ e.inv) =
      e.hom ≫ ((β_ Y Y).hom ≫ (β_ Y Y).hom) ▷ (L ⊗ L) ≫ e.inv := by simp
  rw [he, Linear.smul_comp, Linear.comp_smul, e₂, h]
  simp only [MonoidalPreadditive.add_whiskerRight, MonoidalLinear.smul_whiskerRight, id_whiskerRight,
    Preadditive.add_comp, Preadditive.comp_add, Linear.smul_comp, Linear.comp_smul, Category.id_comp, Iso.hom_inv_id]
  module

/-- Strands that do not see each other, with lines on them: a full turn is the full turn of the lines. -/
theorem turn_of_charged {Y Z A B : C} {u : R} (hYZ : Transparent Y Z) (hYB : Transparent Y B) (hAZ : Transparent A Z)
    (h : doubleBraiding A B = u • 𝟙 _) : doubleBraiding (Y ⊗ A) (Z ⊗ B) = u • 𝟙 _ := by
  have s := doubleBraiding_split hYB hAZ
  rw [show doubleBraiding Y Z = 𝟙 _ from hYZ, h] at s
  have s' := congrArg (· ≫ tensorδ Y A Z B) s
  simpa [tensorHom_def, MonoidalLinear.whiskerLeft_smul, Linear.comp_smul, Linear.smul_comp] using s'

/-- **Matter crossings need no root of `q`** (`prop:matter-without-roots`). Let `V` and `W` cross themselves with the scales `v`, `w`
and with one `q`, where `v ^ 2 * q = 1` and `w ^ 3 * q = 1`. Let `A` and `B` be lines that do not see `V` and `W`, and let them cross
as the powers `-2 m` and `3 m` of a line that crosses itself by `μ`. Let `V` and `W` not see each other. With
`κ = w v⁻¹ μ ^ (m ^ 2)`:

1. the crossing of `W ⊗ A` has the factors `κ ^ 4` and `-κ ^ 4 q⁻²`;
2. the crossing of `V ⊗ B` has the factors `κ ^ 9 q⁻¹` and `-κ ^ 9 q⁻³`;
3. a full turn of `W ⊗ A` around `V ⊗ B` is the number `(q κ⁻⁶) ^ 2`;
4. other scales `v'`, `w'` and another line `μ'` with a parameter `q'` give the same scales on both charged strands exactly when
   `κ' = κ` and `q' = q`;
5. both charged strands have one scale exactly when `κ ^ 5 = q`, and then the scale is `κ⁻¹`. -/
theorem matter_without_roots {V W A B : C} {v w q μ : Rˣ} {m : ℤ} (hv : v ^ 2 * q = 1) (hw : w ^ 3 * q = 1)
    (hV : TwoEigenvalues ((v : R) * q) ((v : R) * ((q⁻¹ : Rˣ) : R)) V)
    (hW : TwoEigenvalues ((w : R) * q) ((w : R) * ((q⁻¹ : Rˣ) : R)) W)
    (hA : (β_ A A).hom = ((μ ^ ((-2 * m) ^ 2) : Rˣ) : R) • 𝟙 _) (hB : (β_ B B).hom = ((μ ^ ((3 * m) ^ 2) : Rˣ) : R) • 𝟙 _)
    (hAB : doubleBraiding A B = (((μ ^ ((-2 * m) * (3 * m))) ^ 2 : Rˣ) : R) • 𝟙 _)
    (hWV : Transparent W V) (hWA : Transparent W A) (hWB : Transparent W B) (hVB : Transparent V B) (hAV : Transparent A V) :
    let κ : Rˣ := matterUnit v w μ m
    TwoEigenvalues ((κ ^ 4 : Rˣ) : R) ((κ ^ 4 * (q ^ 2)⁻¹ : Rˣ) : R) (W ⊗ A) ∧
    TwoEigenvalues ((κ ^ 9 * q⁻¹ : Rˣ) : R) ((κ ^ 9 * (q ^ 3)⁻¹ : Rˣ) : R) (V ⊗ B) ∧
    doubleBraiding (W ⊗ A) (V ⊗ B) = (((q * (κ ^ 6)⁻¹) ^ 2 : Rˣ) : R) • 𝟙 _ ∧
    (∀ v' w' q' μ' : Rˣ, v' ^ 2 * q' = 1 → w' ^ 3 * q' = 1 →
      ((w' * μ' ^ ((-2 * m) ^ 2) = w * μ ^ ((-2 * m) ^ 2) ∧ v' * μ' ^ ((3 * m) ^ 2) = v * μ ^ ((3 * m) ^ 2)) ↔
        matterUnit v' w' μ' m = κ ∧ q' = q)) ∧
    (w * μ ^ ((-2 * m) ^ 2) = v * μ ^ ((3 * m) ^ 2) ↔ κ ^ 5 = q) ∧ (κ ^ 5 = q → w * μ ^ ((-2 * m) ^ 2) = κ⁻¹) := by
  intro κ
  obtain ⟨s₁, s₂, s₃⟩ := charged_scales hv hw μ m
  have hW' := twoEigenvalues_tensor_line hA hWA hW
  have hV' := twoEigenvalues_tensor_line hB hVB hV
  refine ⟨?_, ?_, ?_, fun v' w' q' μ' hv' hw' => ?_, ?_, fun h => s₁.trans (one_scale_iff.2 h)⟩
  · convert hW' using 1 <;> rw [← mul_assoc, ← Units.val_mul, ← Units.val_mul, mul_comm _ w, s₁] <;> congr 1
    · exact (inv_mul_cancel_right _ _).symm
    · rw [mul_assoc, ← mul_inv, sq]
  · convert hV' using 1 <;> rw [← mul_assoc, ← Units.val_mul, ← Units.val_mul, mul_comm _ v, s₂] <;> congr 1 <;>
      change κ ^ 9 * _ = κ ^ 9 * _ * _ <;> rw [mul_assoc] <;> congr 1
    · rw [sq, mul_inv, inv_mul_cancel_right]
    · rw [← mul_inv, pow_succ q 2]
  · rw [s₃] at hAB
    exact turn_of_charged hWV hWB hAV hAB
  · obtain ⟨t₁, t₂, -⟩ := charged_scales hv' hw' μ' m
    rw [s₁, s₂, t₁, t₂]
    exact scales_determine
  · rw [s₁, s₂]; exact one_scale_iff.1

/-! ### The explicit universes -/

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
/-- Going around is symmetric. -/
theorem turn_symm {X Y : C} {r : R} (h : doubleBraiding X Y = r • 𝟙 _) : doubleBraiding Y X = r • 𝟙 _ := by
  have c : doubleBraiding Y X ≫ (β_ Y X).hom = (β_ Y X).hom ≫ doubleBraiding X Y := by simp [doubleBraiding]
  rw [← cancel_mono (β_ Y X).hom, c, h]
  simp

/-- What goes around a line by `u` goes around its power `z` by `u ^ z`. -/
theorem turn_around_linePower {X L L' : C} [ExactPairing L L'] {u : Rˣ} (h : doubleBraiding X L = (u : R) • 𝟙 _) :
    ∀ z : ℤ, doubleBraiding X (linePower L L' z) = ((u ^ z : Rˣ) : R) • 𝟙 _
  | Int.ofNat n => by rw [Int.ofNat_eq_natCast, zpow_natCast]; exact turn_copies h n
  | Int.negSucc n => by rw [zpow_negSucc, ← inv_pow]; exact turn_copies (turn_dual h) (n + 1)

/-- Two powers of one line. -/
theorem turn_linePowers {L L' : C} [ExactPairing L L'] {u : Rˣ} (h : doubleBraiding L L = (u : R) • 𝟙 _) (x y : ℤ) :
    doubleBraiding (linePower L L' x) (linePower L L' y) = ((u ^ (x * y) : Rˣ) : R) • 𝟙 _ := by
  rw [zpow_mul]
  exact turn_around_linePower (turn_symm (turn_around_linePower h x)) y

/-- **`V` and `W` do not see each other.** Axiom S0 gives this: independent strands meet by one number, and the two volume forms
make its square and its cube `1`. -/
theorem split_transparent {a b : R} {L L' V V' W W' : C} [ExactPairing L L'] [ExactPairing V V'] [ExactPairing W W']
    (h : SplitStrands a b L L' V V' W W') : Transparent V W := by
  obtain ⟨-, -, w, lv⟩ := h.closed
  obtain ⟨r, hr⟩ := h.split_three.meets_by_scalar R lv w (.gen (.inr (.inl rfl))) (.gen (.inl rfl))
    h.elementary.2.1.1 h.elementary.2.2.1
  obtain ⟨E, ⟨i⟩⟩ := h.two.det
  obtain ⟨F, ⟨j⟩⟩ := h.three.det
  have epi : ∀ {X D A : C} [ExactPairing X D] {c : R} {n : ℕ} (E : ExteriorPower c A n) (i : E.obj ≅ 𝟙_ C),
      Epi (X ◁ (E.π ≫ i.hom)) := fun {X D A} _ {c n} E i => by
    let _ : ExactPairing D X := exactPairing_swap X D
    have : Epi E.π := ⟨fun g h e => E.uniq g h e⟩
    have := Functor.preservesEpimorphisms_of_adjunction (tensorLeftAdjunction D X)
    exact inferInstanceAs (Epi ((tensorLeft X).map (E.π ≫ i.hom)))
  have copiesTurn : ∀ {X A : C} (_ : doubleBraiding X A = r • 𝟙 _) (n : ℕ), doubleBraiding X (copies A n) = r ^ n • 𝟙 _ :=
    fun {X A} h n => by
      induction n with
      | zero => simpa using doubleBraiding_unit X
      | succ n ih => rw [pow_succ']; exact scalar_tensor h ih
  have := epi (X := W) (D := W') E i
  have := epi (X := V) (D := V') F j
  have h3 : r ^ 3 • 𝟙 V = 𝟙 V := scalar_of_volume (copiesTurn hr 3) (F.π ≫ j.hom)
  have h2 : r ^ 2 • 𝟙 W = 𝟙 W := scalar_of_volume (copiesTurn (turn_symm hr) 2) (E.π ≫ i.hom)
  have h3' : r ^ 3 • 𝟙 (V ⊗ W) = 𝟙 (V ⊗ W) := by simpa using congrArg (· ▷ W) h3
  have h2' : r ^ 2 • 𝟙 (V ⊗ W) = 𝟙 (V ⊗ W) := by simpa using congrArg (V ◁ ·) h2
  change doubleBraiding V W = 𝟙 _
  rw [hr]
  calc r • 𝟙 (V ⊗ W) = r • (r ^ 2 • 𝟙 (V ⊗ W)) := by rw [h2']
    _ = 𝟙 (V ⊗ W) := by rw [smul_smul, ← pow_succ', h3']

section Datum

open QOU.QuantumUniverse

variable {K : Type u₁} [CommRing K] (D : UniverseDatum K)

/-- Powers of a charge cross by powers. -/
theorem chi_zpow (g : D.G) (z : ℤ) : D.χ (g ^ z) (g ^ z) = D.χ g g ^ (z ^ 2) := by
  let f : D.G → D.G →* Kˣ := fun h => MonoidHom.mk' (fun x => D.χ x h) fun x y => D.χ_mul_left x y h
  let f' : D.G → D.G →* Kˣ := fun h => MonoidHom.mk' (D.χ h) (D.χ_mul_right h)
  calc D.χ (g ^ z) (g ^ z) = D.χ g (g ^ z) ^ z := map_zpow (f (g ^ z)) g z
    _ = (D.χ g g ^ z) ^ z := congrArg (· ^ z) (map_zpow (f' g) g z)
    _ = D.χ g g ^ (z ^ 2) := by rw [← zpow_mul, sq]

/-- **The explicit universes of the Standard Model.** For every universe of a datum with strands `V` of degree two and `W` of degree
three, one `q`, and a line `L` of charge `g`, the charged strands `W ⊗ L^(-2m)` and `V ⊗ L^(3m)` cross with numbers in `q` and `κ` only. -/
theorem matter_without_roots_of_datum [IsDomain K] [IsPrincipalIdealRing K] (hf : D.Flat) {i j : Fin D.n} (hij : i ≠ j)
    (hi : (D.strand i).k = 2) (hj : (D.strand j).k = 3) (gi : (D.strand i).Generic) (gj : (D.strand j).Generic)
    (hq : (D.strand i).q = (D.strand j).q) (g : D.G) (hg : ∀ m : ℕ, 0 < m → ((D.χ g g : K) ^ 2) ^ m ≠ 1) (m : ℤ) :
    let q := (D.strand i).q
    let κ := matterUnit (D.strand i).r (D.strand j).r (D.χ g g) m
    TwoEigenvalues ((κ ^ 4 : Kˣ) : K) ((κ ^ 4 * (q ^ 2)⁻¹ : Kˣ) : K) (charged D j g (-2 * m)) ∧
    TwoEigenvalues ((κ ^ 9 * q⁻¹ : Kˣ) : K) ((κ ^ 9 * (q ^ 3)⁻¹ : Kˣ) : K) (charged D i g (3 * m)) ∧
    doubleBraiding (charged D j g (-2 * m)) (charged D i g (3 * m)) = (((q * (κ ^ 6)⁻¹) ^ 2 : Kˣ) : K) • 𝟙 _ := by
  intro q κ
  have hv : (D.strand i).r ^ 2 * (D.strand i).q = 1 := Units.ext (by simpa [hi] using (D.strand i).det)
  have hw : (D.strand j).r ^ 3 * (D.strand i).q = 1 := by rw [hq]; exact Units.ext (by simpa [hj] using (D.strand j).det)
  have hL : doubleBraiding (D.line g) (D.line g) = ((D.χ g g ^ 2 : Kˣ) : K) • 𝟙 _ := line_turn D g
  have pz : ∀ (a : Kˣ) (n : ℤ), (a ^ 2) ^ n = (a ^ n) ^ 2 := fun a n => by
    rw [sq, sq, mul_zpow]
  have t := matter_without_roots (m := m) (μ := D.χ g g) hv hw (D.strand_twoEigenvalues i)
    (by rw [hq]; exact D.strand_twoEigenvalues j)
    (by rw [← chi_zpow]; exact power_braiding D g (-2 * m)) (by rw [← chi_zpow]; exact power_braiding D g (3 * m))
    (by rw [← pz]; exact turn_linePowers hL _ _)
    (transparent_symm (split_transparent (splitStrands_of_datum D hf hij hi hj gi gj g hg)))
    (power_transparent D j g _) (power_transparent D j g _) (power_transparent D i g _)
    (transparent_symm (power_transparent D i g _))
  exact ⟨t.1, t.2.1, t.2.2.1⟩

end Datum

end QOU.StandardModel
