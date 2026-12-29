import BraidKnotOctonion.AnnulusRowEigen
import HeckeTemperleyLieb.AistonMorton.RowStep
import HeckeTemperleyLieb.BraidMonoidTwist

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The meridian map on the closure of a braid with parallel strands

Let `x` be an endomorphism of `n` parallel strands and `x̂` its closure in the annulus. One loop
around `x̂` is a strand that passes once around the `n` strands and then closes up.

* `meridian_clos`: the loop around `x̂` is the closure of `x` followed by a central element.
* `ptrR_loopInv`: this element is `δ - (s - s⁻¹) θ ∑_k L_k⁻¹`, where the `L_k⁻¹` are the Murphy
  elements in the negative crossings and `θ` is the factor of a negative curl.
* `meridian_clos_eigen`: so an eigenvector of `∑_k L_k⁻¹` gives an eigenvector of the meridian map.

*Why it holds.* By the skein relation the pass of the first strand around the others is `1` minus `s
- s⁻¹` times a sum of `n` braids. In the `k`-th one the first strand meets only the strand `k + 1`.
By the braid relations it can be written with one crossing of the first strand, between two words in
the other strands. Closing the first strand turns that crossing into a curl, and the two words that
remain multiply to `L_k⁻¹`.

-- Ref: [lukac-2001] §4
-/

set_option autoImplicit false

namespace QOU.OrientedSkein.AnnulusRow

open CategoryTheory MonoidalCategory BraidedCategory Finset _root_.MathlibExt _root_.MathlibExt.HTr
  _root_.MathlibExt.Meridian _root_.MathlibExt.MurphySeries QOU.SchurWeyl QOU.OrientedSkein.Morton
  QOU.BraidKnot.AistonMorton

universe r v w

section Words

variable {H H' : Type*} [Ring H] [Ring H']

/-- The sum `Vee` as a sum of palindromes with the peak on the right. -/
theorem Vee_eq_sum (g : ℕ → H) (n : ℕ) : ∀ a,
    Vee g a n = ∑ k ∈ range n, RowStep.up g a k * RowStep.dn g a (k + 1) := by
  induction n with
  | zero => intro a; simp [Vee]
  | succ n ih =>
    intro a
    rw [Vee, ih, sum_range_succ', add_comm, mul_sum, sum_mul]
    congr 1
    · refine sum_congr rfl fun k _ => ?_
      rw [RowStep.up_shift, RowStep.dn_shift g a (k + 1)]; simp only [mul_assoc]
    · simp [RowStep.up, RowStep.dn]

/-- The sum `Vee`, with every braid written with its first letter once. -/
theorem Vee_eq_pal {g : ℕ → H} {N : ℕ}
    (hbraid : ∀ i, i + 1 < N → g i * g (i + 1) * g i = g (i + 1) * g i * g (i + 1))
    (hfar : ∀ i j, i + 2 ≤ j → j < N → g i * g j = g j * g i) :
    Vee g 0 N = ∑ k ∈ range N, RowStep.dn g 1 k * g 0 * RowStep.up g 1 k := by
  rw [Vee_eq_sum]
  refine sum_congr rfl fun k hk => ?_
  rw [← RowStep.pal_eq hbraid hfar 0 k (by have := mem_range.mp hk; omega), RowStep.pal,
    RowStep.up_shift, mul_assoc]

theorem dn_map (f : H →+* H') {g : ℕ → H} {g' : ℕ → H'} (hf : ∀ i, g' (i + 1) = f (g i)) (k : ℕ) :
    RowStep.dn g' 1 k = f (RowStep.dn g 0 k) := by
  induction k with
  | zero => simp [RowStep.dn]
  | succ k ih => rw [RowStep.dn, RowStep.dn, ih, map_mul, ← hf]; congr 2; ring

theorem up_map (f : H →+* H') {g : ℕ → H} {g' : ℕ → H'} (hf : ∀ i, g' (i + 1) = f (g i)) (k : ℕ) :
    RowStep.up g' 1 k = f (RowStep.up g 0 k) := by
  induction k with
  | zero => simp [RowStep.up]
  | succ k ih => rw [RowStep.up, RowStep.up, ih, map_mul, ← hf]; congr 2; ring

theorem dn_mul_up (g : ℕ → H) (k : ℕ) :
    RowStep.dn g 0 k * RowStep.up g 0 k = BraidMonoidTwist.murphy g k := by
  induction k with
  | zero => simp [RowStep.dn, RowStep.up, BraidMonoidTwist.murphy]
  | succ k ih =>
    rw [RowStep.dn, RowStep.up, BraidMonoidTwist.murphy, ← ih, zero_add]; simp only [mul_assoc]

end Words

variable {R : Type r} [CommRing R] {s u : R}
variable {C : Type w} [Category.{v} C] [Preadditive C] [Linear R C]
  [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear R C] [BraidedCategory C]

set_option allowUnsafeReducibility true in
attribute [local reducible] tpow

variable {A B : C} {cup : 𝟙_ C ⟶ A ⊗ B} {cap : A ⊗ B ⟶ 𝟙_ C} {δ θ : R}

/-- One loop around the closure of `x`. -/
theorem meridian_clos {W : C} (x : W ⟶ W) :
    meridian (D := HTr R C) (A := ⟨A⟩) (B := ⟨B⟩) (incl.map cup) (incl.map cap) (clos (R := R) x) =
      clos (R := R) (x ≫ ptrR cup cap ((β_ W A).inv ≫ (β_ A W).inv)) := by
  have h1 : A ◁ x ≫ (β_ W A).inv = (A ◁ x ≫ (β_ W A).inv ≫ (β_ A W).inv) ≫ (β_ A W).hom := by
    simp
  have h2 := ptrR_bimod (cup := cup) (cap := cap) x (𝟙 W) ((β_ W A).inv ≫ (β_ A W).inv)
  rw [MonoidalCategory.whiskerLeft_id, Category.comp_id, Category.comp_id] at h2
  rw [meridian, sideL_clos, h1, closeR_cls, h2]

/-- Closing the first strand, as a linear map. -/
def ptrRL (R : Type r) [CommRing R] [Linear R C] [MonoidalLinear R C] (cup : 𝟙_ C ⟶ A ⊗ B)
    (cap : A ⊗ B ⟶ 𝟙_ C) (W : C) : End (A ⊗ W) →ₗ[R] End W where
  toFun x := End.of (ptrR cup cap x.asHom)
  map_add' x y := End.ext (ptrR_add x.asHom y.asHom)
  map_smul' c x := End.ext (ptrR_smul c x.asHom)

/-- The curl of the first strand between two words in the other strands. -/
theorem ptrR_word (h : Skein s u A) (hθ : ptrR cup cap (β_ A A).inv = θ • 𝟙 _) (m : ℕ)
    (a b : End (tpow A (m + 1))) :
    ptrRL R cup cap (tpow A (m + 1))
      (sh (R := R) A (m + 1) a * h.neg (m + 1) 0 * sh (R := R) A (m + 1) b) = θ • (a * b) := by
  refine End.ext ?_
  change ptrR cup cap (A ◁ b.asHom ≫ (h.neg (m + 1) 0).asHom ≫ A ◁ a.asHom) =
    θ • (b.asHom ≫ a.asHom)
  rw [ptrR_bimod, h.neg_zero]
  change b.asHom ≫ ptrR cup cap (hd (β_ A A).inv (tpow A m)) ≫ a.asHom = _
  rw [ptrR_hd, hθ, MonoidalLinear.smul_whiskerRight, id_whiskerRight, Linear.smul_comp,
    Linear.comp_smul]
  congr 2
  exact Category.id_comp a.asHom

/-- **The pass of a closed strand around `m + 1` strands** -/
theorem ptrR_loopInv (h : Skein s u A) (hδ : cup ≫ cap = δ • 𝟙 _)
    (hθ : ptrR cup cap (β_ A A).inv = θ • 𝟙 _) (m : ℕ) :
    ptrRL R cup cap (tpow A (m + 1)) (loopInv A (m + 1)) =
      δ • (1 : End (tpow A (m + 1))) - ((s - u) * θ) •
        ∑ k ∈ range (m + 1), BraidMonoidTwist.murphy (h.neg m) k := by
  have h1 := h.isNeg (m + 1)
  have hf : ∀ i, h.neg (m + 1) (i + 1) = (sh (R := R) A (m + 1)).toRingHom (h.neg m i) :=
    h.neg_succ m
  have h2 : ptrRL R cup cap (tpow A (m + 1)) (1 : End (tpow A (m + 1 + 1))) = δ • 1 := End.ext (ptrR_id hδ _)
  have h3 : ptrRL R cup cap (tpow A (m + 1)) (Vee (h.neg (m + 1)) 0 (m + 1)) =
      θ • ∑ k ∈ range (m + 1), BraidMonoidTwist.murphy (h.neg m) k := by
    rw [Vee_eq_pal h1.braid h1.comm, map_sum, smul_sum]
    refine sum_congr rfl fun k _ => ?_
    rw [dn_map _ hf, up_map _ hf, ← dn_mul_up]
    exact ptrR_word h hθ m _ _
  rw [h.inv_monodromy, map_sub, map_smul, h2, h3, smul_smul]

/-- **Eigenvectors of the meridian map.** If `x` is an eigenvector of the sum of the Murphy elements
in the negative crossings, then its closure is an eigenvector of the meridian map. -/
theorem meridian_clos_eigen (h : Skein s u A) (hδ : cup ≫ cap = δ • 𝟙 _)
    (hθ : ptrR cup cap (β_ A A).inv = θ • 𝟙 _) (m : ℕ) (x : End (tpow A (m + 1))) {μ : R}
    (hx : (∑ k ∈ range (m + 1), BraidMonoidTwist.murphy (h.neg m) k) * x = μ • x) :
    meridian (D := HTr R C) (A := ⟨A⟩) (B := ⟨B⟩) (incl.map cup) (incl.map cap)
        (clos (R := R) x.asHom) = (δ - (s - u) * θ * μ) • clos (R := R) x.asHom := by
  have e : x.asHom ≫ ptrR cup cap ((β_ (tpow A (m + 1)) A).inv ≫ (β_ A (tpow A (m + 1))).inv) =
      (δ - (s - u) * θ * μ) • x.asHom := by
    refine congrArg End.asHom (a₁ := ptrRL R cup cap (tpow A (m + 1)) (loopInv A (m + 1)) * x)
      (a₂ := (δ - (s - u) * θ * μ) • x) ?_
    rw [ptrR_loopInv h hδ hθ, sub_mul, smul_mul_assoc, smul_mul_assoc, hx, one_mul, smul_smul,
      sub_smul]
  rw [meridian_clos, e, clos_smul]

end QOU.OrientedSkein.AnnulusRow
