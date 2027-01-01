import QOU.StandardModel.CoherentStrands

/-!
# Coherent strands, full turns and roots of `q`

`Y` crosses itself with the antisymmetric factor `c` and the crossing ratio `t`.

* `CrossingRatio.turn`: a full turn of `Y` around `Y` has the two factors `c ^ 2` and `t ^ 2 * c ^ 2`. So its ratio is `t ^ 2`.
* `turn_ratio_iff`: the turns of two strands have one ratio exactly when their crossing ratios agree up to a unit with square `1`.
* `root_torsor`: two solutions of `r ^ k * q = 1` differ by a unit `ζ` with `ζ ^ k = 1`, and every such unit gives a solution.
* `sixthRootEquiv`, `sixthRootEquiv_pow`: scales of degrees two and three with one `q` are the same as one unit, and `q` is its sixth
  power.
* `coherent_turns`: the statements on strands together, for `rem:coherent-roots-and-turns`.
-/

set_option autoImplicit false

namespace QOU.StandardModel

open CategoryTheory MonoidalCategory MathlibExt.ForceOfAStrand MathlibExt.MugerCentre

section Roots

variable {G : Type*} [CommGroup G]

/-- **The roots form a torsor.** -/
theorem root_torsor {q r : G} {k : ℕ} (h : r ^ k * q = 1) (r' : G) : r' ^ k * q = 1 ↔ ∃ ζ : G, ζ ^ k = 1 ∧ r' = ζ * r := by
  constructor
  · intro h'
    exact ⟨r' * r⁻¹, by rw [mul_pow, inv_pow, mul_inv_eq_one]; exact mul_right_cancel (h'.trans h.symm),
      (inv_mul_cancel_right _ _).symm⟩
  · rintro ⟨ζ, hζ, rfl⟩
    rw [mul_pow, hζ, one_mul, h]

/-- **One `q`, one sixth root.** Strands of degrees two and three with the scales `v` and `w` have one `q` exactly when
`v ^ 2 = w ^ 3`, since each side is then the inverse of `q`. Such pairs are the same as single units `s`, with `s = w v⁻¹`,
`v = s⁻³` and `w = s⁻²`. No root of `q` is chosen here: `q` is the sixth power of `s` (`sixthRootEquiv_pow`). -/
def sixthRootEquiv : {p : G × G // p.1 ^ 2 = p.2 ^ 3} ≃ G where
  toFun p := p.1.2 * p.1.1⁻¹
  invFun s := ⟨((s ^ 3)⁻¹, (s ^ 2)⁻¹), by rw [inv_pow, inv_pow, ← pow_mul, ← pow_mul]⟩
  left_inv p := by
    obtain ⟨⟨v, w⟩, e⟩ := p
    replace e : v ^ 2 = w ^ 3 := e
    refine Subtype.ext (Prod.ext ?_ ?_)
    · change ((w * v⁻¹) ^ 3)⁻¹ = v
      rw [mul_pow, ← e, inv_pow, pow_succ v 2, mul_inv, inv_inv, inv_mul_cancel_left]
    · change ((w * v⁻¹) ^ 2)⁻¹ = w
      rw [mul_pow, inv_pow, e, pow_succ w 2, mul_inv, inv_inv, inv_mul_cancel_left]
  right_inv s := by
    change (s ^ 2)⁻¹ * ((s ^ 3)⁻¹)⁻¹ = s
    rw [inv_inv, pow_succ s 2, inv_mul_cancel_left]

/-- The sixth power of `s` is the common `q`, the inverse of `v ^ 2 = w ^ 3`. -/
theorem sixthRootEquiv_pow (p : {p : G × G // p.1 ^ 2 = p.2 ^ 3}) :
    sixthRootEquiv p ^ 6 = (p.1.1 ^ 2)⁻¹ ∧ sixthRootEquiv p ^ 6 = (p.1.2 ^ 3)⁻¹ := by
  obtain ⟨s, rfl⟩ := sixthRootEquiv.symm.surjective p
  rw [Equiv.apply_symm_apply]
  change s ^ 6 = (((s ^ 3)⁻¹) ^ 2)⁻¹ ∧ s ^ 6 = (((s ^ 2)⁻¹) ^ 3)⁻¹
  rw [inv_pow, inv_inv, ← pow_mul, inv_pow, inv_inv, ← pow_mul]
  exact ⟨rfl, rfl⟩

/-- The turns have one ratio exactly when the crossing ratios agree up to a unit with square `1`. -/
theorem turn_ratio_iff {t t' : G} : t ^ 2 = t' ^ 2 ↔ ∃ u : G, u ^ 2 = 1 ∧ t' = u * t := by
  constructor
  · intro h
    exact ⟨t' * t⁻¹, by rw [mul_pow, inv_pow, h, mul_inv_cancel], (inv_mul_cancel_right _ _).symm⟩
  · rintro ⟨u, hu, rfl⟩
    rw [mul_pow, hu, one_mul]

end Roots

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
variable [Preadditive C]
variable {R : Type w} [CommRing R] [Linear R C]

/-- **The ratio of a full turn** is the square of the crossing ratio: the turn has the factors `c ^ 2` and `t ^ 2 * c ^ 2`. -/
theorem CrossingRatio.turn {t c : R} {Y : C} (h : CrossingRatio t c Y) :
    (doubleBraiding Y Y - (c ^ 2) • 𝟙 _) ≫ (doubleBraiding Y Y - (t ^ 2 * c ^ 2) • 𝟙 _) = 0 := by
  unfold CrossingRatio at h
  have h2 : ((c - t * c) • (β_ Y Y).hom + (t * c * c) • 𝟙 (Y ⊗ Y)) ≫ ((c - t * c) • (β_ Y Y).hom + (t * c * c) • 𝟙 (Y ⊗ Y)) =
      ((c - t * c) * (c - t * c) * (c - t * c) + 2 * (c - t * c) * (t * c * c)) • (β_ Y Y).hom +
        ((c - t * c) * (c - t * c) * (t * c * c) + (t * c * c) * (t * c * c)) • 𝟙 _ := by
    simp only [Preadditive.add_comp, Preadditive.comp_add, Linear.smul_comp, Linear.comp_smul, Category.id_comp,
      Category.comp_id, h]
    module
  unfold doubleBraiding
  simp only [Preadditive.sub_comp, Preadditive.comp_sub, Linear.smul_comp, Linear.comp_smul, Category.id_comp, Category.comp_id]
  rw [h, h2]
  module

/-- **Coherent strands and their turns** (`rem:coherent-roots-and-turns`). For Hecke strands `Y i` with the parameters `q i`:

1. the full turn of `Y i` around `Y i` has the factors `(c i) ^ 2` and `(q i) ^ 4 * (c i) ^ 2`;
2. if all `q i` have the same square, the turns have the same ratio;
3. if the turns of `Y i` and `Y j` have the same ratio, then `q j ^ 2 = u * q i ^ 2` with `u ^ 2 = 1`. -/
theorem coherent_turns {I : Type*} {c : I → R} {Y : I → C} {k : I → ℕ} (q : I → Rˣ)
    (h : ∀ i, HasTwoEigenvaluesAt (q i) (c i) (Y i) (k i)) :
    (∀ i, (doubleBraiding (Y i) (Y i) - (c i ^ 2) • 𝟙 _) ≫
      (doubleBraiding (Y i) (Y i) - (((q i : R) ^ 2) ^ 2 * c i ^ 2) • 𝟙 _) = 0) ∧
    ((∀ i j, q i ^ 2 = q j ^ 2) → ∀ i j, (q i ^ 2) ^ 2 = (q j ^ 2) ^ 2) ∧
    ∀ i j, (q i ^ 2) ^ 2 = (q j ^ 2) ^ 2 → ∃ u : Rˣ, u ^ 2 = 1 ∧ q j ^ 2 = u * q i ^ 2 :=
  ⟨fun i => (h i).ratio.turn, fun e i j => by rw [e i j], fun _ _ => turn_ratio_iff.1⟩

end QOU.StandardModel
