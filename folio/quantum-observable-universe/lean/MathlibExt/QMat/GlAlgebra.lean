import Mathlib.Algebra.FreeAlgebra
import Mathlib.Algebra.RingQuot
import Mathlib.Order.Cover
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.Tactic.NoncommRing

/-!
# `U_q(𝔤𝔩)` by generators and relations, and its coproduct

Let `I` be a linear order, for example `{0, …, k−1}`. `UqGl R q q⁻¹ I` is the algebra with
generators `K_i^{±1}`, `D_i` (`i ∈ I`) and `E_a`, `F_a`, one for each pair `a = (i < i')` of
neighbours in `I`. The relations are those of `IsUqGl`, with `H_a = K_i K_{i'}⁻¹`. The element `D_i`
is the diagonal matrix unit. In the setting of formal power series `K_i = q^{D_i}`. The coproduct is

  `Δ(E_a) = E_a ⊗ H_a + 1 ⊗ E_a`,  `Δ(F_a) = F_a ⊗ 1 + H_a⁻¹ ⊗ F_a`,
  `Δ(K_i) = K_i ⊗ K_i`,  `Δ(D_i) = D_i ⊗ 1 + 1 ⊗ D_i`.

* `IsWt.serre`, `IsWt.ef`, `IsWt.comm`: for two commuting families that only satisfy the relations
  with `K` and `D`, each other relation of the coproduct is a combination of that relation of the
  two families. The mixed terms cancel.
* `IsUqGl.coprod`: so the coproduct satisfies the relations, and `UqGl.comul` is an algebra map.

The base ring is any commutative ring with a unit `q`. The relation between `E_a` and `F_a` is
`(q − q⁻¹)(E_a F_a − F_a E_a) = H_a − H_a⁻¹`, without a division.

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), §4.
-/

set_option autoImplicit false

namespace QMat

/-- The pairs of neighbours in `I`. -/
abbrev Adj (I : Type*) [LinearOrder I] : Type _ := {a : I × I // a.1 ⋖ a.2}

/-- The names of the generators; `k' i` is the inverse of `k i`. -/
inductive GlGen (I : Type*) [LinearOrder I]
  | k (i : I)
  | k' (i : I)
  | d (i : I)
  | e (a : Adj I)
  | f (a : Adj I)

variable {R : Type*} [CommRing R] {I : Type*} [LinearOrder I] {A : Type*} [Ring A] [Algebra R A]

/-- The weight of `E_a`: `K_i E_a = wt E_a K_i`, and `wt⁻¹` for `F_a`. -/
def wt (q qi : R) (i : I) (a : Adj I) : R := if i = a.1.1 then q else if i = a.1.2 then qi else 1

/-- The additive weight of `E_a`. -/
def dw (R : Type*) [CommRing R] (i : I) (a : Adj I) : R :=
  if i = a.1.1 then 1 else if i = a.1.2 then -1 else 0

/-- The relations with `K` and `D`. -/
structure IsWt (q qi : R) (g : GlGen I → A) : Prop where
  kk' : ∀ i, g (.k i) * g (.k' i) = 1
  k'k : ∀ i, g (.k' i) * g (.k i) = 1
  kk : ∀ i j, g (.k i) * g (.k j) = g (.k j) * g (.k i)
  kd : ∀ i j, g (.k i) * g (.d j) = g (.d j) * g (.k i)
  dd : ∀ i j, g (.d i) * g (.d j) = g (.d j) * g (.d i)
  ke : ∀ i a, g (.k i) * g (.e a) = wt q qi i a • (g (.e a) * g (.k i))
  kf : ∀ i a, g (.k i) * g (.f a) = wt qi q i a • (g (.f a) * g (.k i))
  de : ∀ i a, g (.d i) * g (.e a) = g (.e a) * g (.d i) + dw R i a • g (.e a)
  df : ∀ i a, g (.d i) * g (.f a) = g (.f a) * g (.d i) - dw R i a • g (.f a)

/-- The Serre expression `x² y − (q + q⁻¹) x y x + y x²`. -/
def serre (q qi : R) (x y : A) : A := x * x * y - (q + qi) • (x * y * x) + y * x * x

/-- **The defining relations of `U_q(𝔤𝔩)`.** -/
structure IsUqGl (q qi : R) (g : GlGen I → A) : Prop
    extends IsWt q qi g where
  ef : ∀ a, (q - qi) • (g (.e a) * g (.f a) - g (.f a) * g (.e a)) = g (.k a.1.1) *
      g (.k' a.1.2) - g (.k' a.1.1) * g (.k a.1.2)
  ef_ne : ∀ a b, a ≠ b → g (.e a) * g (.f b) - g (.f b) * g (.e a) = 0
  ee : ∀ a b, a.1.2 ≠ b.1.1 → b.1.2 ≠ a.1.1 → g (.e a) * g (.e b) - g (.e b) * g (.e a) = 0
  ff : ∀ a b, a.1.2 ≠ b.1.1 → b.1.2 ≠ a.1.1 → g (.f a) * g (.f b) - g (.f b) * g (.f a) = 0
  serre_e : ∀ a b, a.1.2 = b.1.1 ∨ b.1.2 = a.1.1 → serre q qi (g (.e a)) (g (.e b)) = 0
  serre_f : ∀ a b, a.1.2 = b.1.1 ∨ b.1.2 = a.1.1 → serre q qi (g (.f a)) (g (.f b)) = 0

/-! ### Two commuting families -/

/-- The weight of `E_b` for `H_a`. -/
def hw (q qi : R) (a b : Adj I) : R := wt q qi a.1.1 b * wt qi q a.1.2 b

theorem wt_mul_wt {q qi : R} (hq : q * qi = 1) (i : I) (a : Adj I) :
    wt q qi i a * wt qi q i a = 1 := by
  rw [wt, wt]; split_ifs
  · exact hq
  · rw [mul_comm, hq]
  · exact one_mul 1

namespace IsWt

variable {q qi : R} {g : GlGen I → A}

theorem k'x (H : IsWt q qi g) {i : I} {x : A} {c c' : R} (hc : c * c' = 1)
    (h : g (.k i) * x = c • (x * g (.k i))) : g (.k' i) * x = c' • (x * g (.k' i)) := by
  have h1 : g (.k' i) * (g (.k i) * x) * g (.k' i) = c • (g (.k' i) * x) := by
    rw [h, mul_smul_comm, smul_mul_assoc, mul_assoc, mul_assoc, H.kk', mul_one]
  rw [← mul_assoc, H.k'k, one_mul] at h1
  rw [h1, smul_smul, mul_comm, hc, one_smul]

theorem k'e (H : IsWt q qi g) (hq : q * qi = 1) (i : I) (a : Adj I) :
    g (.k' i) * g (.e a) = wt qi q i a • (g (.e a) * g (.k' i)) :=
        H.k'x (wt_mul_wt hq i a) (H.ke i a)

theorem k'f (H : IsWt q qi g) (hq : q * qi = 1) (i : I) (a : Adj I) :
    g (.k' i) * g (.f a) = wt q qi i a • (g (.f a) * g (.k' i)) :=
  H.k'x ((mul_comm _ _).trans (wt_mul_wt hq i a)) (H.kf i a)

theorem kk'c (H : IsWt q qi g) (i j : I) : g (.k' i) * g (.k j) = g (.k j) * g (.k' i) := by
  have := H.k'x (i := i) (x := g (.k j)) (c := (1 : R)) (c' :=
      1) (one_mul 1) (by rw [one_smul, H.kk])
  rwa [one_smul] at this

theorem k'k' (H : IsWt q qi g) (i j : I) : g (.k' i) * g (.k' j) = g (.k' j) * g (.k' i) := by
  have := H.k'x (i := i) (x := g (.k' j)) (c := (1 : R)) (c' := 1) (one_mul 1)
    (by rw [one_smul, H.kk'c])
  rwa [one_smul] at this

/-- `H_a = K_i K_{i'}⁻¹` for `a = (i < i')`. -/
def _root_.QMat.gH (g : GlGen I → A) (a : Adj I) : A := g (.k a.1.1) * g (.k' a.1.2)

/-- `H_a⁻¹`. -/
def _root_.QMat.gH' (g : GlGen I → A) (a : Adj I) : A := g (.k' a.1.1) * g (.k a.1.2)

theorem He (H : IsWt q qi g) (hq : q * qi = 1) (a b : Adj I) :
    gH g a * g (.e b) = hw q qi a b • (g (.e b) * gH g a) := by
  rw [gH, mul_assoc, H.k'e hq, mul_smul_comm, ← mul_assoc, H.ke, smul_mul_assoc, smul_smul,
    mul_assoc, hw, mul_comm (wt q qi _ _)]

theorem H'e (H : IsWt q qi g) (hq : q * qi = 1) (a b : Adj I) :
    gH' g a * g (.e b) = hw qi q a b • (g (.e b) * gH' g a) := by
  rw [gH', mul_assoc, H.ke, mul_smul_comm, ← mul_assoc, H.k'e hq, smul_mul_assoc, smul_smul,
    mul_assoc, hw, mul_comm (wt q qi _ _)]

theorem Hf (H : IsWt q qi g) (hq : q * qi = 1) (a b : Adj I) :
    gH g a * g (.f b) = hw qi q a b • (g (.f b) * gH g a) := by
  rw [gH, mul_assoc, H.k'f hq, mul_smul_comm, ← mul_assoc, H.kf, smul_mul_assoc, smul_smul,
    mul_assoc, hw, mul_comm (wt q qi _ _)]

theorem H'f (H : IsWt q qi g) (hq : q * qi = 1) (a b : Adj I) :
    gH' g a * g (.f b) = hw q qi a b • (g (.f b) * gH' g a) := by
  rw [gH', mul_assoc, H.kf, mul_smul_comm, ← mul_assoc, H.k'f hq, smul_mul_assoc, smul_smul,
    mul_assoc, hw, mul_comm (wt q qi _ _)]

theorem HH' (H : IsWt q qi g) (a : Adj I) : gH g a * gH' g a = 1 := by
  rw [gH, gH', mul_assoc, ← mul_assoc (g (.k' _)), H.k'k', mul_assoc, H.k'k, mul_one, H.kk']

theorem H'H (H : IsWt q qi g) (a : Adj I) : gH' g a * gH g a = 1 := by
  rw [gH, gH', mul_assoc, ← mul_assoc (g (.k _)), H.kk, mul_assoc, H.kk', mul_one, H.k'k]

theorem k'd (H : IsWt q qi g) (i j : I) : g (.k' i) * g (.d j) = g (.d j) * g (.k' i) := by
  have := H.k'x (i := i) (x := g (.d j)) (c := (1 : R)) (c' := 1) (one_mul 1)
    (by rw [one_smul, H.kd])
  rwa [one_smul] at this

/-- A Cartan element that commutes with all `K_i^{±1}` commutes with `H_a^{±1}`. -/
theorem _root_.QMat.commute_gH {x : A} (h : ∀ i, Commute x (g (.k i)))
    (h' : ∀ i, Commute x (g (.k' i))) (a : Adj I) : Commute x (gH g a) ∧ Commute x (gH' g a) :=
  ⟨(h _).mul_right (h' _), (h' _).mul_right (h _)⟩

theorem HHc (H : IsWt q qi g) (a b : Adj I) : gH g a * gH g b = gH g b * gH g a := by
  have h1 := H.kk; have h2 := H.k'k'; have h3 := H.kk'c
  simp only [gH]
  exact (Commute.mul_right (Commute.mul_left (h1 _ _) (h3 _ _))
    (Commute.mul_left (h3 _ _).symm (h2 _ _))).eq

theorem H'H'c (H : IsWt q qi g) (a b : Adj I) : gH' g a * gH' g b = gH' g b * gH' g a := by
  have h1 := H.kk; have h2 := H.k'k'; have h3 := H.kk'c
  simp only [gH']
  exact (Commute.mul_right (Commute.mul_left (h2 _ _) (h3 _ _).symm)
    (Commute.mul_left (h3 _ _) (h1 _ _))).eq

end IsWt

/-! ### The mixed terms -/

section Mixed

variable {q qi : R} {x x' y y' H H' : A}

theorem serre_add_right (hq : q * qi = 1) (h1 : y * x = x * y) (h2 : y * x' = x' * y)
    (h3 : y' * x = x * y') (h4 : H * x = x * H) (h5 : H * x' = x' * H) (h6 : H' * x = x * H')
    (h7 : H * y = (q * q) • (y * H)) (h8 : H * y' = qi • (y' * H)) (h9 : H' * y = qi • (y * H'))
    (h10 : H' * H = H * H') :
    serre q qi (x * H + y) (x' * H' + y') = serre q qi x x' * (H * H * H') + serre q qi y y' := by
  have a1 (z : A) : y * (x * z) = x * (y * z) := by rw [← mul_assoc, h1, mul_assoc]
  have a2 (z : A) : y * (x' * z) = x' * (y * z) := by rw [← mul_assoc, h2, mul_assoc]
  have a3 (z : A) : y' * (x * z) = x * (y' * z) := by rw [← mul_assoc, h3, mul_assoc]
  have a4 (z : A) : H * (x * z) = x * (H * z) := by rw [← mul_assoc, h4, mul_assoc]
  have a5 (z : A) : H * (x' * z) = x' * (H * z) := by rw [← mul_assoc, h5, mul_assoc]
  have a6 (z : A) : H' * (x * z) = x * (H' * z) := by rw [← mul_assoc, h6, mul_assoc]
  have a7 (z : A) : H * (y * z) = (q * q) • (y * (H * z)) := by
    rw [← mul_assoc, h7, smul_mul_assoc, mul_assoc]
  have a8 (z : A) : H * (y' * z) = qi • (y' * (H * z)) := by
    rw [← mul_assoc, h8, smul_mul_assoc, mul_assoc]
  have a9 (z : A) : H' * (y * z) = qi • (y * (H' * z)) := by
    rw [← mul_assoc, h9, smul_mul_assoc, mul_assoc]
  have a10 (z : A) : H' * (H * z) = H * (H' * z) := by rw [← mul_assoc, h10, mul_assoc]
  simp only [serre, mul_add, add_mul, sub_mul, mul_assoc, a1, a2, a3, a4, a5, a6, a7, a8, h7, h8,
      h9, h10, smul_mul_assoc, mul_smul_comm, smul_add, smul_smul]
  match_scalars <;> grind

theorem serre_add_left (hq : q * qi = 1) (h1 : y * x = x * y) (h2 : y * x' = x' * y)
    (h3 : y' * x = x * y') (h4 : y * H = H * y) (h5 : y' * H = H * y') (h6 : y * H' = H' * y)
    (h7 : H * x = (q * q) • (x * H)) (h8 : H * x' = qi • (x' * H)) (h9 : H' * x = qi • (x * H'))
    (h10 : H' * H = H * H') :
    serre q qi (x + H * y) (x' + H' * y') = serre q qi x x' + H * H * H' * serre q qi y y' := by
  have a1 (z : A) : y * (x * z) = x * (y * z) := by rw [← mul_assoc, h1, mul_assoc]
  have a2 (z : A) : y * (x' * z) = x' * (y * z) := by rw [← mul_assoc, h2, mul_assoc]
  have a3 (z : A) : y' * (x * z) = x * (y' * z) := by rw [← mul_assoc, h3, mul_assoc]
  have a4 (z : A) : y * (H * z) = H * (y * z) := by rw [← mul_assoc, h4, mul_assoc]
  have a5 (z : A) : y' * (H * z) = H * (y' * z) := by rw [← mul_assoc, h5, mul_assoc]
  have a6 (z : A) : y * (H' * z) = H' * (y * z) := by rw [← mul_assoc, h6, mul_assoc]
  have a7 (z : A) : H * (x * z) = (q * q) • (x * (H * z)) := by
    rw [← mul_assoc, h7, smul_mul_assoc, mul_assoc]
  have a8 (z : A) : H * (x' * z) = qi • (x' * (H * z)) := by
    rw [← mul_assoc, h8, smul_mul_assoc, mul_assoc]
  have a9 (z : A) : H' * (x * z) = qi • (x * (H' * z)) := by
    rw [← mul_assoc, h9, smul_mul_assoc, mul_assoc]
  have a10 (z : A) : H' * (H * z) = H * (H' * z) := by rw [← mul_assoc, h10, mul_assoc]
  simp only [serre, mul_add, add_mul, mul_sub, mul_assoc, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10,
    h1, h2, h3, smul_mul_assoc, mul_smul_comm, smul_add, smul_smul]
  match_scalars <;> grind

end Mixed

/-- The coproduct of two families. -/
def cop (g₁ g₂ : GlGen I → A) : GlGen I → A
  | .k i => g₁ (.k i) * g₂ (.k i)
  | .k' i => g₁ (.k' i) * g₂ (.k' i)
  | .d i => g₁ (.d i) + g₂ (.d i)
  | .e a => g₁ (.e a) * gH g₂ a + g₂ (.e a)
  | .f a => g₁ (.f a) + gH' g₁ a * g₂ (.f a)

section Coprod

variable {q qi : R} {g₁ g₂ : GlGen I → A}

/-- The product of the weights of two commuting elements. -/
theorem mul_weight {a b c d : A} {u v : R} (hbc : b * c = c * b) (hbd : b * d = d * b)
    (hac : a * c = u • (c * a)) (hd : a * d = v • (d * a)) :
    a * b * (c * d) = (u * v) • (c * d * (a * b)) := by
  rw [mul_assoc, ← mul_assoc b, hbc, mul_assoc c, hbd, ← mul_assoc a, hac, smul_mul_assoc,
    mul_assoc c, ← mul_assoc a, hd, smul_mul_assoc, mul_smul_comm, smul_smul, mul_assoc c,
    mul_assoc d]

theorem hw_self (a : Adj I) : hw q qi a a = q * q := by
  rw [hw, wt, wt, if_pos rfl, if_neg a.2.1.ne', if_pos rfl]

theorem hw_adj {a b : Adj I} (h : a.1.2 = b.1.1 ∨ b.1.2 = a.1.1) :
    hw q qi a b = qi := by
  have h1 := a.2.1; have h2 := b.2.1
  rcases h with h | h
  · rw [hw, wt, wt, if_neg (h ▸ h1.ne), if_neg ((h1.trans_eq h).trans h2).ne, if_pos h, one_mul]
  · rw [hw, wt, wt, if_neg (h ▸ h2.ne'), if_pos h.symm, if_neg ((h2.trans_eq h).trans h1).ne',
      if_neg (h ▸ h1.ne'), mul_one]

theorem hw_far {a b : Adj I} (hab : a ≠ b) (h1 : a.1.2 ≠ b.1.1)
    (h2 : b.1.2 ≠ a.1.1) : hw q qi a b = 1 := by
  have h3 : a.1.1 ≠ b.1.1 := fun h => hab (Subtype.ext (Prod.ext h (a.2.unique_right (h ▸ b.2))))
  have h4 : a.1.2 ≠ b.1.2 := fun h => hab (Subtype.ext (Prod.ext (a.2.unique_left (h ▸ b.2)) h))
  rw [hw, wt, wt, if_neg h3, if_neg h2.symm, if_neg h1, if_neg h4, one_mul]

theorem hw_symm (a b : Adj I) : hw q qi a b = hw q qi b a := by
  by_cases h : a = b
  · rw [h]
  by_cases h1 : a.1.2 = b.1.1 ∨ b.1.2 = a.1.1
  · rw [hw_adj h1, hw_adj h1.symm]
  · have h2 := not_or.1 h1
    rw [hw_far h h2.1 h2.2, hw_far (Ne.symm h) h2.2 h2.1]

variable (hq : q * qi = 1) (G₁ : IsWt q qi g₁) (G₂ : IsWt q qi g₂)
  (hc : ∀ x y, g₂ y * g₁ x = g₁ x * g₂ y)
include hc

omit [Algebra R A] in
theorem H₂c (a : Adj I) (x : GlGen I) : gH g₂ a * g₁ x = g₁ x * gH g₂ a := by
  rw [gH, mul_assoc, hc, ← mul_assoc, hc, mul_assoc]

omit [Algebra R A] in
theorem H₁c (a : Adj I) (y : GlGen I) : g₂ y * gH' g₁ a = gH' g₁ a * g₂ y := by
  rw [gH', ← mul_assoc, hc, mul_assoc, hc, mul_assoc]

omit [Algebra R A] in
theorem H₁₂c (a b : Adj I) : gH g₂ b * gH' g₁ a = gH' g₁ a * gH g₂ b := by
  rw [gH', ← mul_assoc, H₂c hc, mul_assoc, H₂c hc, mul_assoc]

include hq G₁ G₂

omit hq in
/-- The relations with `K` and `D` hold for the coproduct. -/
theorem IsWt.cop : IsWt q qi (cop g₁ g₂) where
  kk' i := by
    change g₁ _ * g₂ _ * (g₁ _ * g₂ _) = 1
    rw [mul_assoc, ← mul_assoc (g₂ _), hc, mul_assoc, G₂.kk', mul_one, G₁.kk']
  k'k i := by
    change g₁ _ * g₂ _ * (g₁ _ * g₂ _) = 1
    rw [mul_assoc, ← mul_assoc (g₂ _), hc, mul_assoc, G₂.k'k, mul_one, G₁.k'k]
  kk i j := (((show Commute _ _ from G₁.kk i j).mul_right (hc _ _).symm).mul_left
    ((show Commute _ _ from hc _ _).mul_right (G₂.kk i j))).eq
  kd i j := (((show Commute _ _ from G₁.kd i j).add_right (hc _ _).symm).mul_left
    ((show Commute _ _ from hc _ _).add_right (G₂.kd i j))).eq
  dd i j := (((show Commute _ _ from G₁.dd i j).add_right (hc _ _).symm).add_left
    ((show Commute _ _ from hc _ _).add_right (G₂.dd i j))).eq
  ke i a := by
    have h1 : g₂ (.k i) * gH g₂ a = gH g₂ a * g₂ (.k i) :=
      (commute_gH (fun j => G₂.kk i j) (fun j => (G₂.kk'c j i).symm) a).1.eq
    have h2 := mul_weight (hc (.e a) (.k i)) h1 (G₁.ke i a)
      ((H₂c hc a (.k i)).symm.trans (one_smul R _).symm)
    change g₁ _ * g₂ _ * (g₁ _ * _ + g₂ _) = _ • ((g₁ _ * _ + g₂ _) * (g₁ _ * g₂ _))
    have h3 : g₁ (.k i) * g₂ (.k i) * g₂ (.e a) =
        wt q qi i a • (g₂ (.e a) * (g₁ (.k i) * g₂ (.k i))) := by
      rw [mul_assoc, G₂.ke, mul_smul_comm, ← mul_assoc, ← hc, mul_assoc]
    rw [mul_add, h2, mul_one, h3, ← smul_add, ← add_mul]
  kf i a := by
    have h1 : g₁ (.k i) * gH' g₁ a = gH' g₁ a * g₁ (.k i) :=
      (commute_gH (fun j => G₁.kk i j) (fun j => (G₁.kk'c j i).symm) a).2.eq
    change g₁ _ * g₂ _ * (g₁ _ + _ * g₂ _) = _ • ((g₁ _ + _ * g₂ _) * (g₁ _ * g₂ _))
    have h2 : g₁ (.k i) * g₂ (.k i) * g₁ (.f a) =
        wt qi q i a • (g₁ (.f a) * (g₁ (.k i) * g₂ (.k i))) := by
      rw [mul_assoc, hc, ← mul_assoc, G₁.kf, smul_mul_assoc, mul_assoc]
    have h3 : g₁ (.k i) * g₂ (.k i) * (gH' g₁ a * g₂ (.f a)) =
        wt qi q i a • (gH' g₁ a * g₂ (.f a) * (g₁ (.k i) * g₂ (.k i))) := by
      rw [mul_assoc, ← mul_assoc (g₂ _), H₁c hc, mul_assoc, G₂.kf, mul_smul_comm, mul_smul_comm,
        ← mul_assoc, h1, mul_assoc, mul_assoc, ← mul_assoc (g₂ _), hc, mul_assoc]
    rw [mul_add, h2, h3, ← smul_add, ← add_mul]
  de i a := by
    have h1 : g₂ (.d i) * gH g₂ a = gH g₂ a * g₂ (.d i) :=
      (commute_gH (fun j => (G₂.kd j i).symm) (fun j => (G₂.k'd j i).symm) a).1.eq
    change (g₁ _ + g₂ _) * (g₁ _ * _ + g₂ _) = (g₁ _ * _ + g₂ _) * (g₁ _ + g₂ _) +
      _ • (g₁ _ * _ + g₂ _)
    have h2 := congrArg (· * gH g₂ a) (G₁.de i a)
    simp only [add_mul, smul_mul_assoc] at h2
    rw [smul_add]
    linear_combination (norm := noncomm_ring) h2 + G₂.de i a + hc (.e a) (.d i) * gH g₂ a +
      g₁ (.e a) * h1 - hc (.d i) (.e a) - g₁ (.e a) * H₂c hc a (.d i)
  df i a := by
    have h1 : g₁ (.d i) * gH' g₁ a = gH' g₁ a * g₁ (.d i) :=
      (commute_gH (fun j => (G₁.kd j i).symm) (fun j => (G₁.k'd j i).symm) a).2.eq
    change (g₁ _ + g₂ _) * (g₁ _ + _ * g₂ _) = (g₁ _ + _ * g₂ _) * (g₁ _ + g₂ _) -
      _ • (g₁ _ + _ * g₂ _)
    have h2 := congrArg (gH' g₁ a * ·) (G₂.df i a)
    simp only [mul_sub, mul_smul_comm] at h2
    rw [smul_add]
    linear_combination (norm := noncomm_ring) h2 + G₁.df i a + hc (.f a) (.d i) +
      h1 * g₂ (.f a) - gH' g₁ a * hc (.d i) (.f a) + H₁c hc a (.d i) * g₂ (.f a)

omit G₁ in
theorem cop_ee {a b : Adj I} (h : hw q qi a b = 1) :
    cop g₁ g₂ (.e a) * cop g₁ g₂ (.e b) - cop g₁ g₂ (.e b) * cop g₁ g₂ (.e a) =
      (g₁ (.e a) * g₁ (.e b) - g₁ (.e b) * g₁ (.e a)) * (gH g₂ a * gH g₂ b) +
        (g₂ (.e a) * g₂ (.e b) - g₂ (.e b) * g₂ (.e a)) := by
  have h1 := G₂.He hq a b
  have h2 := G₂.He hq b a
  rw [h, one_smul] at h1
  rw [hw_symm b a, h, one_smul] at h2
  simp only [cop]
  linear_combination (norm := noncomm_ring)
    g₁ (.e a) * H₂c hc a (.e b) * gH g₂ b - g₁ (.e b) * H₂c hc b (.e a) * gH g₂ a
     + g₁ (.e a) * h1 - g₁ (.e b) * h2 + hc (.e b) (.e a) * gH g₂ b - hc (.e a) (.e b) * gH g₂ a
     - g₁ (.e b) * g₁ (.e a) * G₂.HHc b a

omit G₂ in
theorem cop_ff {a b : Adj I} (h : hw q qi a b = 1) :
    cop g₁ g₂ (.f a) * cop g₁ g₂ (.f b) - cop g₁ g₂ (.f b) * cop g₁ g₂ (.f a) =
      (g₁ (.f a) * g₁ (.f b) - g₁ (.f b) * g₁ (.f a)) +
        gH' g₁ a * gH' g₁ b * (g₂ (.f a) * g₂ (.f b) - g₂ (.f b) * g₂ (.f a)) := by
  have h1 := G₁.H'f hq a b
  have h2 := G₁.H'f hq b a
  rw [h, one_smul] at h1
  rw [hw_symm b a, h, one_smul] at h2
  simp only [cop]
  linear_combination (norm := noncomm_ring)
    gH' g₁ a * hc (.f b) (.f a) + h1 * g₂ (.f a) - gH' g₁ b * hc (.f a) (.f b) - h2 * g₂ (.f b) +
      gH' g₁ a * H₁c hc b (.f a) * g₂ (.f b) - gH' g₁ b * H₁c hc a (.f b) * g₂ (.f a) -
      G₁.H'H'c b a * g₂ (.f b) * g₂ (.f a)

theorem cop_ef (a b : Adj I) :
    cop g₁ g₂ (.e a) * cop g₁ g₂ (.f b) - cop g₁ g₂ (.f b) * cop g₁ g₂ (.e a) =
      (g₁ (.e a) * g₁ (.f b) - g₁ (.f b) * g₁ (.e a)) * gH g₂ a +
        gH' g₁ b * (g₂ (.e a) * g₂ (.f b) - g₂ (.f b) * g₂ (.e a)) := by
  have h : g₁ (.e a) * gH g₂ a * (gH' g₁ b * g₂ (.f b)) =
      gH' g₁ b * g₂ (.f b) * (g₁ (.e a) * gH g₂ a) := by
    have h1 : g₁ (.e a) * gH g₂ a * (gH' g₁ b * g₂ (.f b)) =
        g₁ (.e a) * gH' g₁ b * (gH g₂ a * g₂ (.f b)) := by
      rw [mul_assoc, ← mul_assoc (gH g₂ a), H₁₂c hc, mul_assoc, mul_assoc]
    have h2 : gH' g₁ b * g₂ (.f b) * (g₁ (.e a) * gH g₂ a) =
        gH' g₁ b * g₁ (.e a) * (g₂ (.f b) * gH g₂ a) := by
      rw [mul_assoc, ← mul_assoc (g₂ _), hc, mul_assoc, mul_assoc]
    rw [h1, h2, G₂.Hf hq, G₁.H'e hq, hw_symm a b, mul_smul_comm, smul_mul_assoc]
  simp only [cop]
  linear_combination (norm := noncomm_ring) h + g₁ (.e a) * H₂c hc a (.f b) +
    hc (.f b) (.e a) + H₁c hc b (.e a) * g₂ (.f b)

omit G₁ in
theorem cop_serre_e {a b : Adj I} (h : a.1.2 = b.1.1 ∨ b.1.2 = a.1.1) :
    serre q qi (cop g₁ g₂ (.e a)) (cop g₁ g₂ (.e b)) =
      serre q qi (g₁ (.e a)) (g₁ (.e b)) * (gH g₂ a * gH g₂ a * gH g₂ b) +
        serre q qi (g₂ (.e a)) (g₂ (.e b)) := by
  refine serre_add_right hq (hc _ _) (hc _ _) (hc _ _) (H₂c hc _ _) (H₂c hc _ _) (H₂c hc _ _)
    ?_ ?_ ?_ (G₂.HHc b a)
  · rw [G₂.He hq, hw_self]
  · rw [G₂.He hq, hw_adj h]
  · rw [G₂.He hq, hw_adj h.symm]

omit G₂ in
theorem cop_serre_f {a b : Adj I} (h : a.1.2 = b.1.1 ∨ b.1.2 = a.1.1) :
    serre q qi (cop g₁ g₂ (.f a)) (cop g₁ g₂ (.f b)) =
      serre q qi (g₁ (.f a)) (g₁ (.f b)) + gH' g₁ a * gH' g₁ a * gH' g₁ b *
        serre q qi (g₂ (.f a)) (g₂ (.f b)) := by
  refine serre_add_left hq (hc _ _) (hc _ _) (hc _ _) (H₁c hc _ _) (H₁c hc _ _) (H₁c hc _ _)
    ?_ ?_ ?_ (G₁.H'H'c b a)
  · rw [G₁.H'f hq, hw_self]
  · rw [G₁.H'f hq, hw_adj h]
  · rw [G₁.H'f hq, hw_adj h.symm]

omit G₁ G₂ in
/-- **The coproduct of two commuting families with the relations of `U_q(𝔤𝔩)` satisfies them.** -/
theorem _root_.QMat.IsUqGl.cop (G₁ : IsUqGl q qi g₁) (G₂ : IsUqGl q qi g₂) :
    IsUqGl q qi (cop g₁ g₂) where
  toIsWt := IsWt.cop G₁.toIsWt G₂.toIsWt hc
  ef a := by
    have h1 := G₁.ef a
    have h2 := G₂.ef a
    rw [cop_ef hq G₁.toIsWt G₂.toIsWt hc, smul_add, ← smul_mul_assoc, ← mul_smul_comm, h1, h2]
    change (gH g₁ a - gH' g₁ a) * gH g₂ a + gH' g₁ a * (gH g₂ a - gH' g₂ a) =
      g₁ _ * g₂ _ * (g₁ _ * g₂ _) - g₁ _ * g₂ _ * (g₁ _ * g₂ _)
    rw [sub_mul, mul_sub, sub_add_sub_cancel, gH, gH, gH', gH', mul_assoc, mul_assoc,
      ← mul_assoc (g₁ (.k' a.1.2)), ← hc, ← mul_assoc (g₁ (.k a.1.2)), ← hc]
    simp only [mul_assoc]
  ef_ne a b h := by
    rw [cop_ef hq G₁.toIsWt G₂.toIsWt hc, G₁.ef_ne a b h, G₂.ef_ne a b h, zero_mul, mul_zero,
      add_zero]
  ee a b h1 h2 := by
    by_cases h : a = b
    · rw [h, sub_self]
    · rw [cop_ee hq G₂.toIsWt hc (hw_far h h1 h2), G₁.ee a b h1 h2, G₂.ee a b h1 h2,
        zero_mul, add_zero]
  ff a b h1 h2 := by
    by_cases h : a = b
    · rw [h, sub_self]
    · rw [cop_ff hq G₁.toIsWt hc (hw_far h h1 h2), G₁.ff a b h1 h2, G₂.ff a b h1 h2,
        mul_zero, add_zero]
  serre_e a b h := by
    rw [cop_serre_e hq G₂.toIsWt hc h, G₁.serre_e a b h, G₂.serre_e a b h, zero_mul,
      add_zero]
  serre_f a b h := by
    rw [cop_serre_f hq G₁.toIsWt hc h, G₁.serre_f a b h, G₂.serre_f a b h, mul_zero,
      add_zero]

end Coprod

/-! ### The algebra -/

section Presentation

open scoped TensorProduct

theorem map_serre {B : Type*} [Ring B] [Algebra R B] (φ : A →ₐ[R] B) (q qi : R) (x y : A) :
    φ (serre q qi x y) = serre q qi (φ x) (φ y) := by
  simp only [serre, map_add, map_sub, map_mul, map_smul]

/-- An algebra map preserves the relations with `K` and `D`. -/
theorem IsWt.map {B : Type*} [Ring B] [Algebra R B] {q qi : R} {g : GlGen I → A}
    (G : IsWt q qi g) (φ : A →ₐ[R] B) : IsWt q qi fun x => φ (g x) where
  kk' i := by rw [← map_mul, G.kk', map_one]
  k'k i := by rw [← map_mul, G.k'k, map_one]
  kk i j := by rw [← map_mul, G.kk, map_mul]
  kd i j := by rw [← map_mul, G.kd, map_mul]
  dd i j := by rw [← map_mul, G.dd, map_mul]
  ke i a := by rw [← map_mul, G.ke, map_smul, map_mul]
  kf i a := by rw [← map_mul, G.kf, map_smul, map_mul]
  de i a := by rw [← map_mul, G.de, map_add, map_smul, map_mul]
  df i a := by rw [← map_mul, G.df, map_sub, map_smul, map_mul]

/-- An algebra map preserves the relations. -/
theorem IsUqGl.map {B : Type*} [Ring B] [Algebra R B] {q qi : R} {g : GlGen I → A}
    (G : IsUqGl q qi g) (φ : A →ₐ[R] B) : IsUqGl q qi fun x => φ (g x) where
  toIsWt := G.toIsWt.map φ
  ef a := by simpa only [map_smul, map_sub, map_mul] using congrArg φ (G.ef a)
  ef_ne a b h := by simpa only [map_sub, map_mul, map_zero] using congrArg φ (G.ef_ne a b h)
  ee a b h h' := by simpa only [map_sub, map_mul, map_zero] using congrArg φ (G.ee a b h h')
  ff a b h h' := by simpa only [map_sub, map_mul, map_zero] using congrArg φ (G.ff a b h h')
  serre_e a b h := by rw [← map_serre, G.serre_e a b h, map_zero]
  serre_f a b h := by rw [← map_serre, G.serre_f a b h, map_zero]

/-- The defining relations, as pairs of elements of the free algebra. -/
inductive UqRel (q qi : R) (I : Type*) [LinearOrder I] :
    FreeAlgebra R (GlGen I) → FreeAlgebra R (GlGen I) → Prop
  | kk' (i : I) : UqRel q qi I (.ι R (.k i) * .ι R (.k' i)) 1
  | k'k (i : I) : UqRel q qi I (.ι R (.k' i) * .ι R (.k i)) 1
  | kk (i j : I) : UqRel q qi I (.ι R (.k i) * .ι R (.k j)) (.ι R (.k j) * .ι R (.k i))
  | kd (i j : I) : UqRel q qi I (.ι R (.k i) * .ι R (.d j)) (.ι R (.d j) * .ι R (.k i))
  | dd (i j : I) : UqRel q qi I (.ι R (.d i) * .ι R (.d j)) (.ι R (.d j) * .ι R (.d i))
  | ke (i : I) (a : Adj I) : UqRel q qi I (.ι R (.k i) * .ι R (.e a))
      (wt q qi i a • (.ι R (.e a) * .ι R (.k i)))
  | kf (i : I) (a : Adj I) : UqRel q qi I (.ι R (.k i) * .ι R (.f a))
      (wt qi q i a • (.ι R (.f a) * .ι R (.k i)))
  | de (i : I) (a : Adj I) : UqRel q qi I (.ι R (.d i) * .ι R (.e a))
      (.ι R (.e a) * .ι R (.d i) + dw R i a • .ι R (.e a))
  | df (i : I) (a : Adj I) : UqRel q qi I (.ι R (.d i) * .ι R (.f a))
      (.ι R (.f a) * .ι R (.d i) - dw R i a • .ι R (.f a))
  | ef (a : Adj I) : UqRel q qi I
      ((q - qi) • (.ι R (.e a) * .ι R (.f a) - .ι R (.f a) * .ι R (.e a)))
      (.ι R (.k a.1.1) * .ι R (.k' a.1.2) - .ι R (.k' a.1.1) * .ι R (.k a.1.2))
  | ef_ne (a b : Adj I) (h : a ≠ b) : UqRel q qi I
      (.ι R (.e a) * .ι R (.f b) - .ι R (.f b) * .ι R (.e a)) 0
  | ee (a b : Adj I) (h : a.1.2 ≠ b.1.1) (h' : b.1.2 ≠ a.1.1) : UqRel q qi I
      (.ι R (.e a) * .ι R (.e b) - .ι R (.e b) * .ι R (.e a)) 0
  | ff (a b : Adj I) (h : a.1.2 ≠ b.1.1) (h' : b.1.2 ≠ a.1.1) : UqRel q qi I
      (.ι R (.f a) * .ι R (.f b) - .ι R (.f b) * .ι R (.f a)) 0
  | serre_e (a b : Adj I) (h : a.1.2 = b.1.1 ∨ b.1.2 = a.1.1) : UqRel q qi I
      (serre q qi (.ι R (.e a)) (.ι R (.e b))) 0
  | serre_f (a b : Adj I) (h : a.1.2 = b.1.1 ∨ b.1.2 = a.1.1) : UqRel q qi I
      (serre q qi (.ι R (.f a)) (.ι R (.f b))) 0

variable (R) in
/-- **`U_q(𝔤𝔩)`** by generators and relations. -/
def UqGl (q qi : R) (I : Type*) [LinearOrder I] : Type _ := RingQuot (UqRel q qi I)

namespace UqGl

variable {q qi : R}

noncomputable instance : Ring (UqGl R q qi I) := inferInstanceAs (Ring (RingQuot (UqRel q qi I)))

noncomputable instance : Algebra R (UqGl R q qi I) :=
  inferInstanceAs (Algebra R (RingQuot (UqRel q qi I)))

variable (q qi) in
/-- The generators. -/
noncomputable def gen (x : GlGen I) : UqGl R q qi I :=
  RingQuot.mkAlgHom R (UqRel q qi I) (FreeAlgebra.ι R x)

theorem isUqGl : IsUqGl q qi (gen q qi : GlGen I → UqGl R q qi I) := by
  let φ : FreeAlgebra R (GlGen I) →ₐ[R] UqGl R q qi I := RingQuot.mkAlgHom R (UqRel q qi I)
  have h {x y : FreeAlgebra R (GlGen I)} (hxy : UqRel q qi I x y) : φ x = φ y :=
    RingQuot.mkAlgHom_rel R hxy
  change IsUqGl q qi fun x => φ (FreeAlgebra.ι R x)
  refine ⟨⟨fun i => ?_, fun i => ?_, fun i j => ?_, fun i j => ?_, fun i j => ?_, fun i a => ?_,
    fun i a => ?_, fun i a => ?_, fun i a => ?_⟩, fun a => ?_, fun a b hab => ?_,
    fun a b h1 h2 => ?_, fun a b h1 h2 => ?_, fun a b hab => ?_, fun a b hab => ?_⟩
  · simpa only [map_mul, map_one] using h (.kk' i)
  · simpa only [map_mul, map_one] using h (.k'k i)
  · simpa only [map_mul] using h (.kk i j)
  · simpa only [map_mul] using h (.kd i j)
  · simpa only [map_mul] using h (.dd i j)
  · simpa only [map_mul, map_smul] using h (.ke i a)
  · simpa only [map_mul, map_smul] using h (.kf i a)
  · simpa only [map_mul, map_smul, map_add] using h (.de i a)
  · simpa only [map_mul, map_smul, map_sub] using h (.df i a)
  · simpa only [map_mul, map_smul, map_sub] using h (.ef a)
  · simpa only [map_mul, map_sub, map_zero] using h (.ef_ne a b hab)
  · simpa only [map_mul, map_sub, map_zero] using h (.ee a b h1 h2)
  · simpa only [map_mul, map_sub, map_zero] using h (.ff a b h1 h2)
  · simpa only [map_serre, map_zero] using h (.serre_e a b hab)
  · simpa only [map_serre, map_zero] using h (.serre_f a b hab)

/-- The universal property. -/
noncomputable def lift {g : GlGen I → A} (G : IsUqGl q qi g) : UqGl R q qi I →ₐ[R] A :=
  RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R g, by
    intro x y hxy
    induction hxy with
    | kk' i => simpa only [map_mul, map_one, FreeAlgebra.lift_ι_apply] using G.kk' i
    | k'k i => simpa only [map_mul, map_one, FreeAlgebra.lift_ι_apply] using G.k'k i
    | kk i j => simpa only [map_mul, FreeAlgebra.lift_ι_apply] using G.kk i j
    | kd i j => simpa only [map_mul, FreeAlgebra.lift_ι_apply] using G.kd i j
    | dd i j => simpa only [map_mul, FreeAlgebra.lift_ι_apply] using G.dd i j
    | ke i a => simpa only [map_mul, map_smul, FreeAlgebra.lift_ι_apply] using G.ke i a
    | kf i a => simpa only [map_mul, map_smul, FreeAlgebra.lift_ι_apply] using G.kf i a
    | de i a => simpa only [map_mul, map_smul, map_add, FreeAlgebra.lift_ι_apply] using G.de i a
    | df i a => simpa only [map_mul, map_smul, map_sub, FreeAlgebra.lift_ι_apply] using G.df i a
    | ef a => simpa only [map_mul, map_smul, map_sub, FreeAlgebra.lift_ι_apply] using G.ef a
    | ef_ne a b h =>
      simpa only [map_mul, map_zero, map_sub, FreeAlgebra.lift_ι_apply] using G.ef_ne a b h
    | ee a b h h' =>
      simpa only [map_mul, map_zero, map_sub, FreeAlgebra.lift_ι_apply] using G.ee a b h h'
    | ff a b h h' =>
      simpa only [map_mul, map_zero, map_sub, FreeAlgebra.lift_ι_apply] using G.ff a b h h'
    | serre_e a b h =>
      simpa only [map_serre, map_zero, FreeAlgebra.lift_ι_apply] using G.serre_e a b h
    | serre_f a b h =>
      simpa only [map_serre, map_zero, FreeAlgebra.lift_ι_apply] using G.serre_f a b h⟩

theorem lift_gen {g : GlGen I → A} (G : IsUqGl q qi g) (x : GlGen I) :
    lift G (gen q qi x) = g x :=
  (RingQuot.liftAlgHom_mkAlgHom_apply _ _ _ _).trans (FreeAlgebra.lift_ι_apply _ _)

theorem algHom_ext {B : Type*} [Semiring B] [Algebra R B] {φ ψ : UqGl R q qi I →ₐ[R] B}
    (h : ∀ x, φ (gen q qi x) = ψ (gen q qi x)) : φ = ψ :=
  RingQuot.ringQuot_ext' R _ _ (FreeAlgebra.hom_ext (funext h))

/-- A subalgebra that contains the generators is everything. -/
theorem mem_of_gen (S : Subalgebra R (UqGl R q qi I)) (h : ∀ x, gen q qi x ∈ S)
    (u : UqGl R q qi I) : u ∈ S := by
  obtain ⟨x, rfl⟩ : ∃ x, RingQuot.mkAlgHom R (UqRel q qi I) x = u :=
    RingQuot.mkAlgHom_surjective R (UqRel q qi I) u
  induction x using FreeAlgebra.induction with
  | grade0 r => rw [AlgHom.commutes]; exact S.algebraMap_mem r
  | grade1 x => exact h x
  | mul x y hx hy => rw [map_mul]; exact S.mul_mem hx hy
  | add x y hx hy => rw [map_add]; exact S.add_mem hx hy

/-- The generators in the first factor. -/
noncomputable def genL (x : GlGen I) : UqGl R q qi I ⊗[R] UqGl R q qi I := gen q qi x ⊗ₜ 1

/-- The generators in the second factor. -/
noncomputable def genR (x : GlGen I) : UqGl R q qi I ⊗[R] UqGl R q qi I := 1 ⊗ₜ gen q qi x

theorem genR_mul_genL (x y : GlGen I) :
    (genR y * genL x : UqGl R q qi I ⊗[R] UqGl R q qi I) = genL x * genR y := by
  rw [genR, genL, Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul,
    one_mul, mul_one, one_mul, mul_one]

theorem isUqGl_genL : IsUqGl q qi (genL : GlGen I → UqGl R q qi I ⊗[R] UqGl R q qi I) :=
  isUqGl.map (Algebra.TensorProduct.includeLeft : UqGl R q qi I →ₐ[R] _)

theorem isUqGl_genR : IsUqGl q qi (genR : GlGen I → UqGl R q qi I ⊗[R] UqGl R q qi I) :=
  isUqGl.map (Algebra.TensorProduct.includeRight :
    UqGl R q qi I →ₐ[R] UqGl R q qi I ⊗[R] UqGl R q qi I)

/-- **The coproduct.** -/
noncomputable def comul (hq : q * qi = 1) :
    UqGl R q qi I →ₐ[R] UqGl R q qi I ⊗[R] UqGl R q qi I :=
  lift (IsUqGl.cop hq genR_mul_genL isUqGl_genL isUqGl_genR)

theorem comul_gen (hq : q * qi = 1) (x : GlGen I) :
    comul hq (gen q qi x) = cop genL genR x := lift_gen _ _

end UqGl

end Presentation

end QMat
