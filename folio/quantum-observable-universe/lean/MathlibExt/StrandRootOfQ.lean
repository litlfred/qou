import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Basic
import Mathlib.LinearAlgebra.Basis.Basic
import Mathlib.Tactic.LinearCombination

/-!
# A volume form of degree `k` gives a `k`-th root of `q`

Let `F` be a monoidal functor from a braided category to the modules over a commutative ring `R`,
and let the crossing of `X` act on basis letters by `b i ⊗ b j ↦ r • b j ⊗ b i` for `i < j` and
`b i ⊗ b i ↦ r q • b i ⊗ b i`. This is the part of the braiding `r c_q` that is needed.

* `slide_lt`, `slide_last`: a strand with the largest letter passes an increasing word with the
  factor `r^k`, or `r^k q` when the word ends in the same letter.
* `pow_mul_eq_one`: if a form `X^{⊗k} ⟶ 𝟙` takes a unit value on an increasing word of length `k`,
  then `r^k q = 1`. So `r⁻¹` is a `k`-th root of `q`. No condition on `q` is used.
* `cube_root`: degree three.
* `eq_one_of_common_scalar`: one pair `(r, q)` cannot serve a degree two and a degree three strand,
  unless `q = 1`.
* `sixth_root`: roots of the same `q` of degree two and three are the cube and the square of one
  sixth root.
* `crossing_factor`: changing that sixth root by `ζ` with `ζ^6 = 1` changes a crossing of matter by
  `ζ^(n n')`, where `n = 3 j - 2 i` counts `i` colour and `j` weak strands.
* `cubeRoot_iff`: when `K[x]/(x² - d x + 1)` contains a cube root of `x`.
-/

set_option autoImplicit false

universe v₁ u₁ u

namespace MathlibExt.StrandRootOfQ

open CategoryTheory MonoidalCategory TensorProduct Functor.LaxMonoidal

section Slide

variable {R : Type u} [CommRing R] {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C]
  (F : C ⥤ ModuleCat.{u} R) [F.Monoidal]

/-- The tensorator of `F` on elements. -/
def mu (X Y : C) : F.obj X →ₗ[R] F.obj Y →ₗ[R] F.obj (X ⊗ Y) :=
  TensorProduct.curry (Functor.LaxMonoidal.μ F X Y).hom

variable {F}

theorem map_whiskerRight {X X' : C} (f : X ⟶ X') (Y : C) (x : F.obj X) (y : F.obj Y) :
    (F.map (f ▷ Y)).hom (mu F X Y x y) = mu F X' Y ((F.map f).hom x) y :=
  (congrArg (fun g => g.hom (x ⊗ₜ[R] y)) (μ_natural_left F f Y)).symm

theorem map_whiskerLeft {Y Y' : C} (X : C) (f : Y ⟶ Y') (x : F.obj X) (y : F.obj Y) :
    (F.map (X ◁ f)).hom (mu F X Y x y) = mu F X Y' x ((F.map f).hom y) :=
  (congrArg (fun g => g.hom (x ⊗ₜ[R] y)) (μ_natural_right F X f)).symm

theorem map_assoc (X Y Z : C) (x : F.obj X) (y : F.obj Y) (z : F.obj Z) :
    (F.map (α_ X Y Z).hom).hom (mu F (X ⊗ Y) Z (mu F X Y x y) z) =
      mu F X (Y ⊗ Z) x (mu F Y Z y z) :=
  congrArg (fun g => g.hom ((x ⊗ₜ[R] y) ⊗ₜ[R] z)) (Functor.LaxMonoidal.associativity F X Y Z)

theorem map_assoc_inv (X Y Z : C) (x : F.obj X) (y : F.obj Y) (z : F.obj Z) :
    (F.map (α_ X Y Z).inv).hom (mu F X (Y ⊗ Z) x (mu F Y Z y z)) =
      mu F (X ⊗ Y) Z (mu F X Y x y) z := by
  rw [← map_assoc, ← ModuleCat.comp_apply, ← F.map_comp, Iso.hom_inv_id, F.map_id]
  rfl

/-- The unit vector of `F 𝟙`. -/
def one (F : C ⥤ ModuleCat.{u} R) [F.Monoidal] : F.obj (𝟙_ C) := (Functor.LaxMonoidal.ε F).hom (1 : R)

theorem map_leftUnitor (X : C) (x : F.obj X) :
    (F.map (λ_ X).hom).hom (mu F (𝟙_ C) X (one F) x) = x := by
  have h := congrArg (fun g => g.hom ((1 : R) ⊗ₜ[R] x)) (Functor.LaxMonoidal.left_unitality F X)
  exact h.symm.trans (one_smul R x)

theorem map_rightUnitor (X : C) (x : F.obj X) :
    (F.map (ρ_ X).hom).hom (mu F X (𝟙_ C) x (one F)) = x := by
  have h := congrArg (fun g => g.hom (x ⊗ₜ[R] (1 : R))) (Functor.LaxMonoidal.right_unitality F X)
  exact h.symm.trans (one_smul R x)

/-- `X^{⊗(m+1)}`, bracketed to the left. -/
def pow (X : C) : ℕ → C
  | 0 => X
  | m + 1 => pow X m ⊗ X

variable {X : C} {ι : Type*}

/-- The word `b (l 0) ⊗ ⋯ ⊗ b (l m)`. -/
def word (b : ι → F.obj X) (l : ℕ → ι) : ∀ m, F.obj (pow X m)
  | 0 => b (l 0)
  | m + 1 => mu F (pow X m) X (word b l m) (b (l (m + 1)))

variable [BraidedCategory C] {b : ι → F.obj X} {q r : R}

/-- One step of the slide: the hexagon on elements. -/
theorem slide_step {P : C} (x : F.obj P) (y z y' z' : F.obj X) (s t : R)
    (h1 : (F.map (β_ X X).hom).hom (mu F X X y z) = s • mu F X X z' y')
    (h2 : (F.map (β_ P X).hom).hom (mu F P X x z') = t • mu F X P z' x) :
    (F.map (β_ (P ⊗ X) X).hom).hom (mu F (P ⊗ X) X (mu F P X x y) z) =
      (t * s) • mu F X (P ⊗ X) z' (mu F P X x y') := by
  rw [BraidedCategory.braiding_tensor_left_hom]
  simp only [F.map_comp, ModuleCat.comp_apply]
  rw [map_assoc, map_whiskerLeft, h1, map_smul, map_smul, map_assoc_inv, map_smul,
    map_whiskerRight, h2]
  simp only [map_smul, LinearMap.smul_apply]
  rw [map_assoc, smul_smul, mul_comm]

/-- A letter that differs from all letters of the word on the right side of the order passes with
the factor `r` for each letter. -/
theorem slide_lt (l : ℕ → ι) (j : ι) (m : ℕ)
    (h : ∀ i ≤ m, (F.map (β_ X X).hom).hom (mu F X X (b (l i)) (b j)) =
      r • mu F X X (b j) (b (l i))) :
    (F.map (β_ (pow X m) X).hom).hom (mu F (pow X m) X (word b l m) (b j)) =
      r ^ (m + 1) • mu F X (pow X m) (b j) (word b l m) := by
  induction m with
  | zero => rw [zero_add, pow_one]; exact h 0 le_rfl
  | succ m ih =>
    rw [pow_succ]
    exact slide_step _ _ _ _ _ _ _ (h (m + 1) le_rfl) (ih fun i hi => h i (hi.trans m.le_succ))

/-- The same letter as the last one: one more factor `q`. -/
theorem slide_last (l : ℕ → ι) (m : ℕ)
    (h : ∀ i ≤ m, (F.map (β_ X X).hom).hom (mu F X X (b (l i)) (b (l (m + 1)))) =
      r • mu F X X (b (l (m + 1))) (b (l i)))
    (h' : (F.map (β_ X X).hom).hom (mu F X X (b (l (m + 1))) (b (l (m + 1)))) =
      (r * q) • mu F X X (b (l (m + 1))) (b (l (m + 1)))) :
    (F.map (β_ (pow X (m + 1)) X).hom).hom
        (mu F (pow X (m + 1)) X (word b l (m + 1)) (b (l (m + 1)))) =
      (r ^ (m + 2) * q) • mu F X (pow X (m + 1)) (b (l (m + 1))) (word b l (m + 1)) := by
  rw [show r ^ (m + 2) * q = r ^ (m + 1) * (r * q) by ring]
  exact slide_step _ _ _ _ _ _ _ h' (slide_lt l _ m h)

/-- **A volume form of degree `k = m + 2` gives a `k`-th root of `q`.** Let the transcribed form
take the unit value `a` on a word whose last letter crosses the earlier ones with the factor `r` and
itself with the factor `r q`. Then `r^k q = 1`. -/
theorem pow_mul_eq_one (B : Module.Basis ι R (F.obj X)) (l : ℕ → ι) (m : ℕ)
    (h : ∀ i ≤ m, (F.map (β_ X X).hom).hom (mu F X X (B (l i)) (B (l (m + 1)))) =
      r • mu F X X (B (l (m + 1))) (B (l i)))
    (h' : (F.map (β_ X X).hom).hom (mu F X X (B (l (m + 1))) (B (l (m + 1)))) =
      (r * q) • mu F X X (B (l (m + 1))) (B (l (m + 1))))
    (e : pow X (m + 1) ⟶ 𝟙_ C) (a : R) (ha : IsUnit a)
    (he : (F.map e).hom (word B l (m + 1)) = a • one F) : r ^ (m + 2) * q = 1 := by
  have nat : (β_ (pow X (m + 1)) X).hom ≫ X ◁ e ≫ (ρ_ X).hom = e ▷ X ≫ (λ_ X).hom := by
    rw [← BraidedCategory.braiding_naturality_left_assoc, braiding_tensorUnit_left]
    simp
  have key := congrArg
    (fun g => (F.map g).hom (mu F (pow X (m + 1)) X (word B l (m + 1)) (B (l (m + 1))))) nat
  simp only [F.map_comp, ModuleCat.comp_apply] at key
  rw [slide_last (b := B) l m h h', map_smul, map_smul, map_whiskerLeft, map_whiskerRight, he,
    map_smul, map_smul, map_rightUnitor, map_smul, LinearMap.smul_apply, map_smul,
    map_leftUnitor] at key
  have k2 := congrArg (fun v => B.repr v (l (m + 1))) key
  simp only [map_smul, Finsupp.smul_apply, Module.Basis.repr_self, Finsupp.single_eq_same,
    smul_eq_mul, mul_one] at k2
  exact ha.mul_right_cancel (k2.trans (one_mul a).symm)

/-- **Colour gives a cube root of `q`.** For the crossing `r c_q` on the letters `0 < 1 < 2` and a
volume form of degree three with a unit value on `b 0 ⊗ b 1 ⊗ b 2`, `r³ q = 1`. -/
theorem cube_root (B : Module.Basis (Fin 3) R (F.obj X))
    (h : ∀ i j, i < j → (F.map (β_ X X).hom).hom (mu F X X (B i) (B j)) = r • mu F X X (B j) (B i))
    (h' : ∀ i, (F.map (β_ X X).hom).hom (mu F X X (B i) (B i)) = (r * q) • mu F X X (B i) (B i))
    (e : (X ⊗ X) ⊗ X ⟶ 𝟙_ C) (a : R) (ha : IsUnit a)
    (he : (F.map e).hom (mu F (X ⊗ X) X (mu F X X (B 0) (B 1)) (B 2)) = a • one F) :
    r ^ 3 * q = 1 := by
  refine pow_mul_eq_one B (fun i => if i = 0 then 0 else if i = 1 then 1 else 2) 1
    (fun i hi => h _ _ ?_) (h' _) e a ha he
  obtain rfl | rfl : i = 0 ∨ i = 1 := by omega
  all_goals decide

end Slide

section Roots

variable {R : Type*} [CommRing R]

/-- One normalised braiding `r c_q` cannot carry volume forms of degree two and three. -/
theorem eq_one_of_common_scalar {q r : R} (h2 : r ^ 2 * q = 1) (h3 : r ^ 3 * q = 1) :
    r = 1 ∧ q = 1 := by
  have hr : r = 1 := by linear_combination h3 - r * h2
  exact ⟨hr, by rw [hr] at h2; simpa using h2⟩

/-- A square root `u` and a cube root `w` of the same unit `q` are the cube and the square of the
sixth root `u / w`, and of no other element. -/
theorem sixth_root {q u w : Rˣ} (hu : u ^ 2 = q) (hw : w ^ 3 = q) :
    (u / w) ^ 6 = q ∧ (u / w) ^ 3 = u ∧ (u / w) ^ 2 = w ∧
      ∀ t : Rˣ, t ^ 3 = u → t ^ 2 = w → t = u / w := by
  have h3 : (u / w) ^ 3 = u := by rw [div_pow, hw, pow_succ, hu, mul_div_cancel_left]
  have h2 : (u / w) ^ 2 = w := by rw [div_pow, hu, ← hw, pow_succ, mul_div_cancel_left]
  refine ⟨?_, h3, h2, fun t a b => ?_⟩
  · rw [show 6 = 3 * 2 from rfl, pow_mul, h3, hu]
  · rw [← a, ← b, pow_succ, mul_div_cancel_left]

/-- **The sixth root and the hypercharge.** Replace `u, w` by `ζ³ u, ζ² w` with `ζ^6 = 1`. A
crossing of `i` colour and `j` weak strands with `i'` and `j'` of them contains the colour scalar
`w⁻¹` to the power `i i'` and the weak scalar `u⁻¹` to the power `j j'`. It changes by `ζ^(n n')`,
with `n = 3 j - 2 i` and `n' = 3 j' - 2 i'`. -/
theorem crossing_factor {ζ : Rˣ} (h : ζ ^ (6 : ℤ) = 1) (u w : Rˣ) (i j i' j' : ℤ) :
    ((ζ ^ (2 : ℤ) * w)⁻¹) ^ (i * i') * ((ζ ^ (3 : ℤ) * u)⁻¹) ^ (j * j') =
      ζ ^ ((3 * j - 2 * i) * (3 * j' - 2 * i')) * ((w⁻¹) ^ (i * i') * (u⁻¹) ^ (j * j')) := by
  have e : ζ ^ ((3 * j - 2 * i) * (3 * j' - 2 * i')) =
      ζ ^ (-(2 * (i * i')) + -(3 * (j * j'))) := by
    rw [show (3 * j - 2 * i) * (3 * j' - 2 * i') = 6 * (2 * (j * j') - i * j' - j * i' + i * i') +
      (-(2 * (i * i')) + -(3 * (j * j'))) by ring, zpow_add, zpow_mul, h, one_zpow, one_mul]
  rw [e, zpow_add, mul_inv, mul_inv, mul_zpow, mul_zpow, ← zpow_neg, ← zpow_neg, ← zpow_mul,
    ← zpow_mul, neg_mul, neg_mul]
  exact mul_mul_mul_comm _ _ _ _

/-- The central symmetry `ζ³` on weak strands, `ζ²` on colour strands and `ζ^n` on the charge line
is trivial on matter, where `n = 3 j - 2 i`. -/
theorem central_factor {ζ : Rˣ} (h : ζ ^ (6 : ℤ) = 1) (i j : ℤ) :
    (ζ ^ (3 : ℤ)) ^ j * (ζ ^ (2 : ℤ)) ^ i * ζ ^ (3 * j - 2 * i) = 1 := by
  rw [← zpow_mul, ← zpow_mul, ← zpow_add, ← zpow_add,
    show 3 * j + 2 * i + (3 * j - 2 * i) = 6 * j by ring, zpow_mul, h, one_zpow]

/-- **When the aether ring contains a cube root of `q`.** Write elements of `K[x]/(x² - d x + 1)` as
`a + b x`; the two equations on the left say `(a + b x)³ = x`. There is a solution exactly when
`d = t³ - 3 ε t` with `ε³ = 1` and `t² - ε` a unit. -/
theorem cubeRoot_iff (d : R) :
    (∃ a b : R, a * (a * a - b * b) - b * (2 * a * b + d * b * b) = 0 ∧
      a * (2 * a * b + d * b * b) + b * (a * a - b * b) + d * b * (2 * a * b + d * b * b) = 1) ↔
    ∃ ε t s : R, ε ^ 3 = 1 ∧ (t ^ 2 - ε) * s = 1 ∧ t ^ 3 - 3 * ε * t = d := by
  constructor
  · rintro ⟨a, b, f, g⟩
    refine ⟨a * a + d * a * b + b * b, 2 * a + d * b, b, ?_, ?_, ?_⟩
    · linear_combination
        (a * (a * a - b * b) - b * (2 * a * b + d * b * b)) * f + d * (a * (2 * a * b + d * b * b) +
          b * (a * a - b * b) + d * b * (2 * a * b + d * b * b)) * f +
        (a * (2 * a * b + d * b * b) + b * (a * a - b * b) + d * b * (2 * a * b + d * b * b) + 1) * g
    · linear_combination g
    · linear_combination 2 * f + d * g
  · rintro ⟨ε, t, s, he, hs, rfl⟩
    refine ⟨ε * t * s, s, ?_, ?_⟩
    · linear_combination s ^ 3 * t ^ 3 * he
    · linear_combination s ^ 3 * he + (ε ^ 2 * s ^ 2 - 2 * ε * s ^ 2 * t ^ 2 - ε * s + s ^ 2 * t ^ 4 +
        s * t ^ 2 + 1) * hs

end Roots

end MathlibExt.StrandRootOfQ
