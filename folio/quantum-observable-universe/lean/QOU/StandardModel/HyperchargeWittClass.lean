/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Tactic

/-!
# The hypercharge glue as a Witt-class condition, and why it cannot see the sign of `Y`

Epic `qou-n24q` (hypercharge bit), bean `qou-h0zz` (sign of `Y`), input 2 of
`QOU.StandardModel.AnomalyFreeHypercharge` ("the categorical origin of anomaly freedom is not
formalised"). Literature: survey item 3 of the Dec 4 2026 braided-literature gap survey.

## Background (cited, not formalised here)

* Pointed braided fusion categories are the same as *pre-metric groups* `(A, q)`: a finite
  abelian group with a quadratic function `q : A → ℚ/ℤ`, the twist being `θ_a = exp(2πi q(a))`
  (Joyal–Street; Drinfeld–Gelaki–Nikshych–Ostrik, *On braided fusion categories I*,
  Selecta Math. 16 (2010), arXiv 0906.0620, §2.11 and App. A). Non-degenerate (modular) means
  the bilinear form `b(x, y) = q(x + y) - q(x) - q(y)` is non-degenerate.
* Condensing an isotropic subgroup `H` (`q|_H = 0`) gives the modular category `H^⊥ / H`, and
  `(A, q)` is Witt-equivalent to `H^⊥ / H`. The class is trivial iff there is a Lagrangian
  `H = H^⊥`, iff the category is a Drinfeld centre `Z(Vec_A^ω)`
  (Davydov–Müger–Nikshych–Ostrik, *The Witt group of non-degenerate braided fusion
  categories*, J. reine angew. Math. 677 (2013), arXiv 1009.2117, §5.3).
* Reversing the braiding (orientation reversal of the 3-manifold side) is `q ↦ -q` and is the
  inverse in the Witt group: `[C^rev] = -[C]`.

## The glue (the human statement)

The level-one pointed categories of the two non-abelian factors are
`SU(3)_1 = (ℤ/3, a ↦ a²/3)` and `SU(2)_1 = (ℤ/2, b ↦ b²/4)` (the semion). For the abelian factor
take the metric group `U_ℓ = (ℤ/30, n ↦ ℓ n²/60)` with `ℓ` a unit mod 60 (well defined on
`ℤ/30`; non-degenerate). All three are written with common denominator 60, so
`q_ℓ(a, b, n) = (20 a² + 15 b² + ℓ n²) / 60`.

The `ℤ/6` centre of `SU(3) × SU(2) × U(1)` acts by `(1, 1, n)` for the abelian charge `n` of
the quark doublet `Q`. Gluing along this `ℤ/6` (the quotient `(SU(3) × SU(2) × U(1))/ℤ/6`)
is, in pointed braided language, the condition that the diagonal `ℤ/6 = ⟨(1,1,n)⟩` be isotropic.

## Results

1. `glue_iff` — at `ℓ = 1` the diagonal `ℤ/6` is isotropic iff `n = ±5` in `ℤ/30`. Reading the
   abelian charge as `n = 30 Y`, this is `Y_Q ≡ ±1/6` modulo 1, with the same open sign as
   `neutral_lepton_iff` in `AnomalyFreeHypercharge`. That theorem fixes the value; the glue does
   not, since `Y_Q = ±5/6` also passes (`NeutralLineWindingCentreBlind.glue_at_winding_iff`).
2. `glue_exists_iff_level` — some `n` glues iff `ℓ ∈ {1, 13, 37, 49}`, i.e. `ℓ ≡ 1 (mod 12)`;
   for each such `ℓ` the glue is again `n = ±5` (`glue_iff_of_level`).
3. `perp_card`, `perp_eq_span`, `quotient_form` — `H^⊥` has 30 elements and is
   `{k (0,0,12) + j (1,1,5)}`; the induced form on `H^⊥/H ≅ ℤ/5` is `k ↦ 2k²/5`, the metric group
   of `SU(5)_1`. So `[SU(3)_1 ⊠ SU(2)_1 ⊠ U_1] = [SU(5)_1]` in the Witt group: the classical
   level-one embedding read as a Witt equivalence.
4. `su5_witt_order_two` — `SU(5)_1 ⊕ SU(5)_1` has the Lagrangian `⟨(1,2)⟩`, so `[SU(5)_1]` has
   order 2 and equals its own reverse.
5. **Sign blindness.** `negY_isometry`: `(a, b, n) ↦ (a, b, -n)` (flip the sign of the abelian
   charge only, i.e. `Y ↦ -Y`) is an isometry of every `q_ℓ`; `isotropic_negY_iff` carries the
   glue at `n` to the glue at `-n`. `isotropic_neg_form_iff`: orientation reversal `q ↦ -q`
   preserves every isotropy condition. Hence no condition stated through the metric group
   (isotropy, Lagrangians, the Witt class, `H^⊥/H`) can fix the sign of `Y`. A Witt class could
   tell the two orientations apart only if it had order `> 2`; the glued class `[SU(5)_1]` has
   order 2 (result 4), so even the orientation is invisible here.

## Honest scope

* Named choices (not derived here): the level one of `SU(3)` and `SU(2)`, and the normalisation
  `n = 30 Y` of the abelian factor. Result 2 shows that the level of `U(1)` is forced mod 12.
* This is the pointed (`ℤ/6` centre) part of the anomaly story, a categorical *reading* of the
  global condition. The four perturbative conditions of `AnomalyFreeHypercharge` are polynomial
  and are not Witt classes; nothing here replaces them.
* For `qou-h0zz`: this adds one more structural exclusion to the sign ledger, alongside
  `BraidChiralityBlindToHyperchargeSign`. The sign stays open; adopting a sign needs Carl's tap.

Integer arithmetic in `ZMod` only; every statement is decided by finite enumeration.
No empirical value enters.
-/

namespace QOU.StandardModel.HyperchargeWitt

/-! ## Pre-metric groups: isotropy, and invariance under isometries and reversal -/

section General

variable {A : Type*} {N : ℕ}

/-- The bilinear form of a quadratic function: `b(x, y) = q(x + y) - q(x) - q(y)`. -/
def bil [Add A] (q : A → ZMod N) (x y : A) : ZMod N := q (x + y) - q x - q y

/-- A family of elements is isotropic for `q` when `q` vanishes on all of it. -/
def Isotropic {ι : Type*} (q : A → ZMod N) (h : ι → A) : Prop := ∀ i, q (h i) = 0

/-- Isotropy is transported by any isometry. -/
theorem isotropic_comp_iff {ι : Type*} (q : A → ZMod N) (φ : A → A) (hφ : ∀ x, q (φ x) = q x)
    (h : ι → A) : Isotropic q (φ ∘ h) ↔ Isotropic q h := by
  simp [Isotropic, hφ]

/-- Orientation reversal `q ↦ -q` (the reverse braiding) preserves every isotropy condition. -/
theorem isotropic_neg_form_iff {ι : Type*} (q : A → ZMod N) (h : ι → A) :
    Isotropic (fun x => -q x) h ↔ Isotropic q h := by
  simp [Isotropic]

end General

/-! ## The level-one glue of `SU(3) × SU(2) × U(1)` -/

/-- The product group `ℤ/3 × ℤ/2 × ℤ/30` carrying `SU(3)_1 ⊠ SU(2)_1 ⊠ U_ℓ`. -/
abbrev G := ZMod 3 × ZMod 2 × ZMod 30

/-- `q_ℓ(a, b, n) = (20 a² + 15 b² + ℓ n²) / 60`, valued in `ℤ/60` (numerator over 60). -/
def qf (ℓ : ZMod 60) (x : G) : ZMod 60 :=
  20 * (x.1.val : ZMod 60) ^ 2 + 15 * (x.2.1.val : ZMod 60) ^ 2 + ℓ * (x.2.2.val : ZMod 60) ^ 2

/-- The diagonal centre element `(1, 1, n)` attached to the abelian charge `n` of `Q`. -/
def diag (n : ZMod 30) : G := (1, 1, n)

/-- The six elements `j • (1, 1, n)` of the diagonal `ℤ/6`. -/
def diagFamily (n : ZMod 30) (j : Fin 6) : G := (j : ℕ) • diag n

/-- `(1, 1, n)` has order exactly 6 whatever `n` is: the `ℤ/3 × ℤ/2` part already does. -/
theorem diagFamily_injective (n : ZMod 30) : Function.Injective (diagFamily n) := by
  revert n; decide

/-- **Glue at `ℓ = 1`.** The diagonal `ℤ/6` is isotropic iff `n = ±5`, i.e. `Y_Q ≡ ±1/6`
modulo 1. -/
theorem glue_iff (n : ZMod 30) : Isotropic (qf 1) (diagFamily n) ↔ n = 5 ∨ n = -5 := by
  unfold Isotropic; revert n; decide

set_option maxRecDepth 100000 in
/-- The levels at which some abelian charge glues: exactly `ℓ ≡ 1 (mod 12)` among units. -/
theorem glue_exists_iff_level (ℓ : ZMod 60) (hℓ : IsUnit ℓ) :
    (∃ n : ZMod 30, Isotropic (qf ℓ) (diagFamily n)) ↔ ℓ = 1 ∨ ℓ = 13 ∨ ℓ = 37 ∨ ℓ = 49 := by
  unfold Isotropic; revert hℓ; revert ℓ; decide +kernel

/-- At every admissible level the glue is again `n = ±5`. -/
theorem glue_iff_of_level (ℓ : ZMod 60) (hℓ : ℓ = 1 ∨ ℓ = 13 ∨ ℓ = 37 ∨ ℓ = 49)
    (n : ZMod 30) : Isotropic (qf ℓ) (diagFamily n) ↔ n = 5 ∨ n = -5 := by
  unfold Isotropic
  rcases hℓ with rfl | rfl | rfl | rfl <;> revert n <;> decide

/-! ## The quotient `H^⊥ / H` is `SU(5)_1` -/

/-- The orthogonal complement of the glued `ℤ/6 = ⟨(1,1,5)⟩` for `q_1`. -/
def perp : Finset G :=
  Finset.univ.filter fun x => ∀ j : Fin 6, bil (qf 1) x (diagFamily 5 j) = 0

set_option maxRecDepth 100000 in
theorem perp_card : perp.card = 30 := by decide +kernel

set_option maxRecDepth 100000 in
/-- `H^⊥ = {k • (0,0,12) + j • (1,1,5)}`: generated by `H` and one element of order 5. -/
theorem perp_eq_span (x : G) :
    x ∈ perp ↔ ∃ k : Fin 5, ∃ j : Fin 6, x = (k : ℕ) • ((0, 0, 12) : G) + diagFamily 5 j := by
  unfold perp; revert x; decide +kernel

/-- The induced form on `H^⊥/H ≅ ℤ/5`: on `k • (0,0,12) + h` it is `24 k² / 60 = 2k²/5`, the
metric group of `SU(5)_1`. Independent of the representative `h ∈ H`. -/
theorem quotient_form (k : Fin 5) (j : Fin 6) :
    qf 1 ((k : ℕ) • ((0, 0, 12) : G) + diagFamily 5 j) = 24 * (k : ZMod 60) ^ 2 := by
  revert k j; decide

/-- `(ℤ/5, k ↦ 2k²/5)`, written over 5. -/
def qSU5 (k : ZMod 5) : ZMod 5 := 2 * k ^ 2

/-- The form `2k²/5` is non-degenerate: its bilinear form `4kl/5` pairs `1` with every class. -/
theorem qSU5_nondegenerate (k : ZMod 5) (hk : ∀ l, bil qSU5 k l = 0) : k = 0 := by
  revert hk; revert k; decide

/-- **`[SU(5)_1]` has order two in the Witt group.** `⟨(1, 2)⟩ ⊂ ℤ/5 ⊕ ℤ/5` is isotropic for
`qSU5 ⊕ qSU5` and has 5 = √25 elements, so it is a Lagrangian. -/
theorem su5_witt_order_two :
    Isotropic (fun x : ZMod 5 × ZMod 5 => qSU5 x.1 + qSU5 x.2)
      (fun k : ZMod 5 => k • ((1, 2) : ZMod 5 × ZMod 5)) ∧
    Function.Injective (fun k : ZMod 5 => k • ((1, 2) : ZMod 5 × ZMod 5)) := by
  refine ⟨fun k => ?_, ?_⟩
  · revert k; decide
  · decide

/-! ## Sign blindness -/

/-- Flip the sign of the abelian charge only: `Y ↦ -Y`. -/
def negY (x : G) : G := (x.1, x.2.1, -x.2.2)

/-- `Y ↦ -Y` is an isometry of every `q_ℓ`. -/
theorem negY_isometry (ℓ : ZMod 60) (x : G) : qf ℓ (negY x) = qf ℓ x := by
  have h : ∀ n : ZMod 30, ((-n).val : ZMod 60) ^ 2 = (n.val : ZMod 60) ^ 2 := by decide
  simp only [qf, negY]; rw [h]

theorem negY_diagFamily (n : ZMod 30) : negY ∘ diagFamily n = diagFamily (-n) := by
  funext j; revert n j; decide

/-- The glue at `n` and the glue at `-n` are the same condition, at every level `ℓ`. -/
theorem isotropic_negY_iff (ℓ : ZMod 60) (n : ZMod 30) :
    Isotropic (qf ℓ) (diagFamily (-n)) ↔ Isotropic (qf ℓ) (diagFamily n) := by
  rw [← negY_diagFamily]; exact isotropic_comp_iff _ _ (negY_isometry ℓ) _

/-- **No metric-group condition fixes the sign of `Y`.** Any predicate on charges that only
reads the isotropy of the glue, for either orientation of the braiding, takes the same value on
`n` and `-n`. -/
theorem glue_sign_blind (ℓ : ZMod 60) (rev : Bool) (n : ZMod 30) :
    Isotropic (fun x => (if rev then -1 else 1) * qf ℓ x) (diagFamily n) ↔
      Isotropic (fun x => (if rev then -1 else 1) * qf ℓ x) (diagFamily (-n)) := by
  cases rev
  · simpa using (isotropic_negY_iff ℓ n).symm
  · simpa using (isotropic_neg_form_iff (qf ℓ) (diagFamily n)).trans
      ((isotropic_negY_iff ℓ n).symm.trans (isotropic_neg_form_iff (qf ℓ) _).symm)

/-- **The hypercharge glue as a Witt class**, every item of `prop:hypercharge-glue-witt-class`.
(1) For a unit `ℓ`, the diagonal `ℤ/6` is isotropic for some `n` iff `ℓ ≡ 1 (mod 12)`, and then iff
`n = ±5`. (2) At `ℓ = 1`, `H^⊥` has 30 elements `k (0,0,12) + j (1,1,5)` and the form there is
`2k²/5`; this form on `ℤ/5` is non-degenerate and anisotropic, and its double has a Lagrangian. (3)
`Y ↦ -Y` is an additive involution and an isometry, reversal negates the form, and neither changes an
isotropy condition. -/
theorem hypercharge_glue_witt_class :
    ((∀ n : ZMod 30, Function.Injective (diagFamily n)) ∧
      ∀ ℓ : ZMod 60, IsUnit ℓ →
        ((∃ n : ZMod 30, Isotropic (qf ℓ) (diagFamily n)) ↔ ℓ.val % 12 = 1) ∧
        (ℓ.val % 12 = 1 → ∀ n : ZMod 30, Isotropic (qf ℓ) (diagFamily n) ↔ n = 5 ∨ n = -5)) ∧
    (perp.card = 30 ∧
      (∀ x : G, x ∈ perp ↔
        ∃ k : Fin 5, ∃ j : Fin 6, x = (k : ℕ) • ((0, 0, 12) : G) + diagFamily 5 j) ∧
      (∀ (k : Fin 5) (j : Fin 6), qf 1 ((k : ℕ) • ((0, 0, 12) : G) + diagFamily 5 j) =
        12 * ((qSU5 (k : ℕ)).val : ZMod 60)) ∧
      (∀ k, (∀ l, bil qSU5 k l = 0) → k = 0) ∧ (∀ k, qSU5 k = 0 → k = 0) ∧
      Isotropic (fun x : ZMod 5 × ZMod 5 => qSU5 x.1 + qSU5 x.2)
        (fun k : ZMod 5 => k • ((1, 2) : ZMod 5 × ZMod 5)) ∧
      Function.Injective (fun k : ZMod 5 => k • ((1, 2) : ZMod 5 × ZMod 5))) ∧
    (∀ x y : G, negY (x + y) = negY x + negY y) ∧ (∀ x : G, negY (negY x) = x) ∧
    ∀ ℓ : ZMod 60, (∀ x : G, qf ℓ (negY x) = qf ℓ x) ∧
      (∀ x y : G, bil (qf ℓ) (negY x) (negY y) = bil (qf ℓ) x y) ∧
      (∀ {ι : Type*} (h : ι → G), (Isotropic (qf ℓ) (negY ∘ h) ↔ Isotropic (qf ℓ) h) ∧
        (Isotropic (fun x => -qf ℓ x) h ↔ Isotropic (qf ℓ) h)) ∧
      ∀ n : ZMod 30, Isotropic (qf ℓ) (diagFamily (-n)) ↔ Isotropic (qf ℓ) (diagFamily n) := by
  have hadd : ∀ x y : G, negY (x + y) = negY x + negY y := fun x y => by
    simp only [negY, Prod.fst_add, Prod.snd_add, neg_add, Prod.mk_add_mk]
  have hlev : ∀ ℓ : ZMod 60, IsUnit ℓ →
      (ℓ.val % 12 = 1 ↔ ℓ = 1 ∨ ℓ = 13 ∨ ℓ = 37 ∨ ℓ = 49) := by decide +kernel
  refine ⟨⟨diagFamily_injective, fun ℓ hℓ => ⟨(glue_exists_iff_level ℓ hℓ).trans (hlev ℓ hℓ).symm,
    fun h => glue_iff_of_level ℓ ((hlev ℓ hℓ).1 h)⟩⟩, ⟨perp_card, perp_eq_span, fun k j => ?_,
    qSU5_nondegenerate, by decide, su5_witt_order_two⟩, hadd, fun x => ?_, fun ℓ =>
    ⟨negY_isometry ℓ, fun x y => ?_, fun h => ⟨isotropic_comp_iff _ _ (negY_isometry ℓ) h,
      isotropic_neg_form_iff _ h⟩, isotropic_negY_iff ℓ⟩⟩
  · rw [quotient_form]; revert k; decide
  · simp only [negY, neg_neg]
  · simp only [bil, ← hadd, negY_isometry]

end QOU.StandardModel.HyperchargeWitt
