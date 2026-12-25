import FothLeitner2003.LeafRank
import FothLeitner2003.Bruhat

/-!
# A 4-vector field whose image is the tangent space of the Bruhat cells

Theorem 5.7 of the paper (the leaves of `ℵ` are the Bruhat cells) fails for every `n ≥ 3`
(`LeafRank.theorem_5_7_false`). Here is a 4-vector field for which the statement holds for
every `n`.

Let `𝒰` be the group of upper unitriangular matrices and `𝔲` its Lie algebra. For `p < q` let
`υ_{pq}` be the volume element of the root space `ℍ e_{pq}`, and put `Λ⁺ = Σ_{p<q} t_{pq} υ_{pq}`
with positive weights `t_{pq}` (`LamU`). The group `𝒰` acts on `F_n = 𝓑\GL_n(ℍ)` from the right
and its orbits are the Bruhat cells. Let `ℵ⁺` be the image of `Λ⁺` under the infinitesimal
action (`alephU`): at `𝓑g` it is the class of `g Λ⁺ g⁻¹` in `⋀⁴(𝔤𝔩_n(ℍ) / 𝔟)`.

* `exists_smul_mem_contrSpan_alephU`, `contrSpan_alephU`: at every point `𝓑g` the image of `ℵ⁺` (the span of the contractions with
  three covectors) is, up to denominators, the tangent space of the orbit `𝓑g𝒰`, that is, of the Bruhat cell.
* `rank_alephU`: on the cell of `w` the rank is four times the number of inversions of `w`.

The ground ring is any ordered commutative ring; over an ordered field no denominators occur. Over
a ring a point is given with its Bruhat form `g = M P_w V`, which not every `g` has
(`FothLeitner2003.isUnit_of_bruhat_exists`).

So the distribution spanned by `ℵ⁺` is tangent to the cells, and its leaves are the cells.

The proof. A covector `ξ` at `𝓑g` that kills the image gives quaternions `T_{pq}` (`p < q`),
its restrictions to the root spaces. Contracting with three covectors at the places `(r,q')`,
`(r,t)`, `(p',t)` gives relations between the `T_{pq}` with weights `|u_{rp}|² |v_{qt}|²`
(`sum_units`). For `(r,t)` ordered by the values of `w`, the relations add up to
`Σ |u_{rp}|² |v_{qt}|² |T_{pq}|² = 0` (`core`).

-- Ref: [fothleitner2003] P. Foth, F. C. Leitner, quaternionic flag manifolds, §5.
-/

namespace FothLeitner2003.BruhatField

open Quaternion Matrix BruhatQuatrisson
open RankClassification (contrVec contrSpan rank)

/-! ### Quaternion identities -/

section Units

variable {K : Type*} [CommRing K]

/-- `A B̄ C - C B̄ A`, twice the triple cross product. -/
def cr (A B C : ℍ[K]) : ℍ[K] := A * star B * C - C * star B * A

lemma sum_re_mul (P Q : ℍ[K]) : ∑ a, (P * unit a).re • (Q * unit a) = Q * star P := by
  ext <;> simp [Fin.sum_univ_four, unit] <;> ring

lemma sum_conj (Z : ℍ[K]) : ∑ b, star (unit b) * Z * unit b = (4 * Z.re) • (1 : ℍ[K]) := by
  ext <;> simp [Fin.sum_univ_four, unit]
  ring

lemma sum_re_star (M : ℍ[K]) : ∑ c, (M * star (unit c)).re • unit c = M := by
  ext <;> simp [Fin.sum_univ_four, unit]

lemma star_mul_unit (b : Fin 4) : star (unit b : ℍ[K]) * unit b = 1 := by
  fin_cases b <;> ext <;> simp [unit]

lemma re_sum' {ι : Type*} (s : Finset ι) (f : ι → ℍ[K]) :
    (∑ i ∈ s, f i).re = ∑ i ∈ s, (f i).re :=
  map_sum (⟨⟨QuaternionAlgebra.re, rfl⟩, fun _ _ => rfl⟩ : ℍ[K] →+ K) f s

lemma re_mul_comm (a b : ℍ[K]) : (a * b).re = (b * a).re := by simp; ring

lemma mul_self_star (x : ℍ[K]) : x * star x = normSq x • (1 : ℍ[K]) := by
  rw [Quaternion.self_mul_star, ← Quaternion.coe_mul_eq_smul, mul_one]

lemma star_mul_self' (x : ℍ[K]) : star x * x = normSq x • (1 : ℍ[K]) := by
  rw [Quaternion.star_mul_self, ← Quaternion.coe_mul_eq_smul, mul_one]

lemma cyc (a b c d : ℍ[K]) : (d * a * b * c).re = ((b * c * d) * a).re := by
  rw [mul_assoc (d * a), re_mul_comm, ← mul_assoc]

lemma sum_units₁ (d : ℍ[K]) : ∑ b, ∑ c, ∑ a, (d * unit a * star (unit b) * unit c).re •
    (unit a * star (unit b) * unit c) = (16 : K) • star d := by
  have h : ∀ b c : Fin 4, ∑ a, (d * unit a * star (unit b) * unit c).re •
      (unit a * star (unit b) * unit c) = star d := fun b c => by
    have : ∀ a : Fin 4, (d * unit a * star (unit b) * unit c).re •
        (unit a * star (unit b) * unit c) =
        ((star (unit b) * unit c * d) * unit a).re • ((1 : ℍ[K]) * unit a) *
          (star (unit b) * unit c) := fun a => by
      rw [cyc, one_mul, smul_mul_assoc, mul_assoc (unit a)]
    rw [Finset.sum_congr rfl fun a _ => this a, ← Finset.sum_mul, sum_re_mul, one_mul,
      StarMul.star_mul, StarMul.star_mul, star_star]
    calc star d * (star (unit c) * unit b) * (star (unit b) * unit c)
        = star d * (star (unit c) * (unit b * star (unit b)) * unit c) := by
          simp only [mul_assoc]
      _ = star d := by
          rw [mul_self_star]
          have : normSq (unit b : ℍ[K]) = 1 := by fin_cases b <;> simp [unit, normSq_def']
          rw [this, one_smul, mul_one, star_mul_unit, mul_one]
  simp only [h, Finset.sum_const, Finset.card_univ, Fintype.card_fin, smul_smul]
  module

lemma sum_units₂ (d X Y : ℍ[K]) : ∑ c, ∑ b, ∑ a, (d * unit a * star (unit b) * unit c).re •
    (unit c * X * star (unit b) * Y * unit a) = (4 : K) • (Y * star d * X) := by
  have h1 : ∀ c b : Fin 4, ∑ a, (d * unit a * star (unit b) * unit c).re •
      (unit c * X * star (unit b) * Y * unit a) =
      unit c * X * (star (unit b) * (Y * star d * star (unit c)) * unit b) := fun c b => by
    simp only [cyc]
    rw [sum_re_mul]
    simp only [StarMul.star_mul, star_star, mul_assoc]
  have h2 : ∀ c : Fin 4, ∑ b, ∑ a, (d * unit a * star (unit b) * unit c).re •
      (unit c * X * star (unit b) * Y * unit a) =
      (4 : K) • (((Y * star d * star (unit c)).re • unit c) * X) := fun c => by
    simp only [h1]
    rw [← Finset.mul_sum, sum_conj, mul_smul_comm, mul_one, smul_mul_assoc, smul_smul]
  simp only [h2]
  rw [← Finset.smul_sum, ← Finset.sum_mul, sum_re_star]

/-- Summing the triple products over the units leaves one term. -/
theorem sum_units (d x x' y y' : ℍ[K]) :
    ∑ b, ∑ c, ∑ a, (d * unit a * star (unit b) * unit c).re •
      cr (y' * unit a * x) (y * unit b * x) (y * unit c * x') =
      (12 * (normSq x * normSq y)) • (y' * star d * x') := by
  have e1 : ∀ a b c : Fin 4, y' * unit a * x * star (y * unit b * x) * (y * unit c * x') =
      (normSq x * normSq y) • (y' * (unit a * star (unit b) * unit c) * x') := fun a b c => by
    calc _ = y' * unit a * (x * star x) * star (unit b) * (star y * y) * unit c * x' := by
          simp only [StarMul.star_mul, mul_assoc]
      _ = _ := by
          rw [mul_self_star, star_mul_self']
          simp only [mul_smul_comm, smul_mul_assoc, mul_one, smul_smul, mul_assoc]
          rw [mul_comm]
  have e2 : ∀ a b c : Fin 4, y * unit c * x' * star (y * unit b * x) * (y' * unit a * x) =
      y * (unit c * (x' * star x) * star (unit b) * (star y * y') * unit a) * x := fun a b c => by
    simp only [StarMul.star_mul, mul_assoc]
  have e3 : y * (star y * y' * star d * (x' * star x)) * x =
      (normSq x * normSq y) • (y' * star d * x') := by
    calc _ = y * star y * y' * star d * x' * (star x * x) := by simp only [mul_assoc]
      _ = _ := by
          rw [mul_self_star, star_mul_self']
          simp only [mul_smul_comm, smul_mul_assoc, mul_one, one_mul, smul_smul]
  simp only [cr, e1, e2, smul_sub, Finset.sum_sub_distrib]
  have p1 : ∑ b, ∑ c, ∑ a, (d * unit a * star (unit b) * unit c).re •
      (normSq x * normSq y) • (y' * (unit a * star (unit b) * unit c) * x') =
      (normSq x * normSq y) • (y' * ((16 : K) • star d) * x') := by
    rw [← sum_units₁]
    simp only [Finset.mul_sum, Finset.sum_mul, Finset.smul_sum, mul_smul_comm, smul_mul_assoc]
    refine Finset.sum_congr rfl fun b _ => Finset.sum_congr rfl fun c _ =>
      Finset.sum_congr rfl fun a _ => smul_comm _ _ _
  have p2 : ∑ b, ∑ c, ∑ a, (d * unit a * star (unit b) * unit c).re •
      (y * (unit c * (x' * star x) * star (unit b) * (star y * y') * unit a) * x) =
      y * ((4 : K) • (star y * y' * star d * (x' * star x))) * x := by
    rw [← sum_units₂, Finset.sum_comm]
    simp only [Finset.mul_sum, Finset.sum_mul, mul_smul_comm, smul_mul_assoc]
  rw [p1, p2, mul_smul_comm, mul_smul_comm, smul_mul_assoc, smul_mul_assoc, e3]
  module

end Units

/-! ### The core: a sum of squares -/

section Core

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
variable {n B : Type*} [Fintype n] [DecidableEq n]

/-- `T_b = Σ y_{q}(b) c_{pq} x_p(b)`: the restriction of the covector `c` to the `b`-th plane. -/
def Tb (x y : n → B → ℍ[K]) (c : n → n → ℍ[K]) (b : B) : ℍ[K] :=
  ∑ p, ∑ q, y q b * c p q * x p b

omit [DecidableEq n] in
/-- **Core.** Let `c` be supported on the pairs with `w q < w p`. If the contractions of
`Σ_b t_b vol_b` with `c` and all triples of covectors with that support vanish, then `c` vanishes
on every plane `b` with `T_b ≠ 0`, that is, `T = 0`. -/
theorem core (w : n → ℕ) (x y : n → B → ℍ[K]) (c : n → n → ℍ[K]) (s : Finset B) (t : B → K)
    (ht : ∀ b ∈ s, 0 < t b) (hc : ∀ p q, c p q ≠ 0 → w q < w p)
    (H : ∀ (p₁ q₁ p₂ q₂ p₃ q₃ : n) (a₁ a₂ a₃ : ℍ[K]), w q₁ < w p₁ → w q₂ < w p₂ → w q₃ < w p₃ →
      ∑ b ∈ s, t b * (Tb x y c b * star (cr (y q₁ b * a₁ * x p₁ b) (y q₂ b * a₂ * x p₂ b)
        (y q₃ b * a₃ * x p₃ b))).re = 0) :
    ∀ b ∈ s, Tb x y c b = 0 := by
  -- the relations with weights
  have N : ∀ (r r' p q : n) (d : ℍ[K]), w r' < w r → w r' < w p → w q < w r →
      ∑ b ∈ s, t b * (normSq (x r b) * normSq (y r' b) *
        (Tb x y c b * star (y q b * d * x p b)).re) = 0 := by
    intro r r' p q d h1 h2 h3
    have key : ∀ b, 12 * (t b * (normSq (x r b) * normSq (y r' b) *
        (Tb x y c b * star (y q b * d * x p b)).re)) =
        ∑ i, ∑ j, ∑ k, (star d * unit k * star (unit i) * unit j).re *
          (t b * (Tb x y c b * star (cr (y q b * unit k * x r b) (y r' b * unit i * x r b)
            (y r' b * unit j * x p b))).re) := by
      intro b
      have h := congrArg (fun z => t b * (Tb x y c b * star z).re)
        (sum_units (star d) (x r b) (x p b) (y r' b) (y q b))
      simp only [star_star] at h
      have hl : ∀ (a : K) (z : ℍ[K]), (Tb x y c b * star (a • z)).re =
          a * (Tb x y c b * star z).re := fun a z => by
        rw [Quaternion.star_smul, mul_smul_comm, Quaternion.re_smul, smul_eq_mul]
      rw [hl] at h
      let L : ℍ[K] →+ K :=
        { toFun := fun z => t b * (Tb x y c b * star z).re
          map_zero' := by simp
          map_add' := fun z z' => by rw [star_add, mul_add, Quaternion.re_add, mul_add] }
      have hL : ∀ z, t b * (Tb x y c b * star z).re = L z := fun _ => rfl
      rw [hL] at h
      simp only [map_sum] at h
      have hL' : ∀ (a : K) z, L (a • z) = a * (t b * (Tb x y c b * star z).re) := fun a z => by
        rw [← hL, hl]; ring
      simp only [hL'] at h
      rw [h]; ring
    have h12 : (12 : K) ≠ 0 := by norm_num
    refine (mul_eq_zero.1 ?_).resolve_left h12
    rw [Finset.mul_sum, Finset.sum_congr rfl fun b _ => key b, Finset.sum_comm]
    refine Finset.sum_eq_zero fun i _ => ?_
    rw [Finset.sum_comm]
    refine Finset.sum_eq_zero fun j _ => ?_
    rw [Finset.sum_comm]
    refine Finset.sum_eq_zero fun k _ => ?_
    rw [← Finset.mul_sum, H r q r r' p r' _ _ _ h3 h1 h2, mul_zero]
  -- induction on the pair `(r, r')`
  have main : ∀ (m : ℕ) (r r' : n), (∑ i, w i - w r) + w r' = m → w r' < w r →
      ∀ b ∈ s, x r b ≠ 0 → y r' b ≠ 0 → Tb x y c b = 0 := by
    intro m
    induction m using Nat.strong_induction_on with
    | _ m ih =>
    intro r r' hm hr b₀ hb₀ hx hy
    have hle : ∀ i, w i ≤ ∑ i, w i := fun i =>
      Finset.single_le_sum (f := w) (fun _ _ => Nat.zero_le _) (Finset.mem_univ i)
    have hsum : ∑ b ∈ s, t b * (normSq (x r b) * normSq (y r' b) * normSq (Tb x y c b)) = 0 := by
      have h1 : ∑ p, ∑ q, (if w r' < w p ∧ w q < w r then
          ∑ b ∈ s, t b * (normSq (x r b) * normSq (y r' b) *
            (Tb x y c b * star (y q b * c p q * x p b)).re) else 0) = 0 :=
        Finset.sum_eq_zero fun p _ => Finset.sum_eq_zero fun q _ => by
          split_ifs with h
          · exact N r r' p q _ hr h.1 h.2
          · rfl
      rw [← h1]
      have h2 : ∀ p q, (if w r' < w p ∧ w q < w r then
          ∑ b ∈ s, t b * (normSq (x r b) * normSq (y r' b) *
            (Tb x y c b * star (y q b * c p q * x p b)).re) else 0) =
          ∑ b ∈ s, if w r' < w p ∧ w q < w r then t b * (normSq (x r b) * normSq (y r' b) *
            (Tb x y c b * star (y q b * c p q * x p b)).re) else 0 := fun p q => by
        split_ifs <;> simp
      simp only [h2]
      rw [Finset.sum_congr rfl fun p _ => Finset.sum_comm, Finset.sum_comm]
      refine Finset.sum_congr rfl fun b hb => ?_
      by_cases hz : x r b = 0 ∨ y r' b = 0 ∨ Tb x y c b = 0
      · rcases hz with h | h | h <;> simp [h]
      push_neg at hz
      obtain ⟨z1, z2, z3⟩ := hz
      have h3 : ∀ p q, (if w r' < w p ∧ w q < w r then t b * (normSq (x r b) * normSq (y r' b) *
            (Tb x y c b * star (y q b * c p q * x p b)).re) else 0) =
          t b * (normSq (x r b) * normSq (y r' b) *
            (Tb x y c b * star (y q b * c p q * x p b)).re) := fun p q => by
        split_ifs with h
        · rfl
        by_cases hcz : c p q = 0
        · simp [hcz]
        have hpq := hc p q hcz
        rcases not_and_or.1 h with h | h
        · by_cases hyq : y q b = 0
          · simp [hyq]
          · exact absurd (ih _ (by omega) r q rfl (by omega) b hb z1 hyq) z3
        · by_cases hxp : x p b = 0
          · simp [hxp]
          · have := hle p
            exact absurd (ih _ (by omega) p r' rfl (by omega) b hb hxp z2) z3
      simp only [h3]
      have h4 : normSq (Tb x y c b) =
          ∑ p, ∑ q, (Tb x y c b * star (y q b * c p q * x p b)).re := by
        have : normSq (Tb x y c b) = (Tb x y c b * star (Tb x y c b)).re := by
          rw [Quaternion.self_mul_star, Quaternion.re_coe]
        rw [this]
        conv_lhs => rw [show star (Tb x y c b) = ∑ p, ∑ q, star (y q b * c p q * x p b) by
          rw [Tb]; simp only [star_sum]]
        simp only [Finset.mul_sum, re_sum']
      rw [h4]
      simp only [Finset.mul_sum]
    have h0 := (Finset.sum_eq_zero_iff_of_nonneg fun b hb => mul_nonneg (ht b hb).le
      (mul_nonneg (mul_nonneg normSq_nonneg normSq_nonneg) normSq_nonneg)).1 hsum b₀ hb₀
    have h5 := (mul_eq_zero.1 h0).resolve_left (ht b₀ hb₀).ne'
    exact normSq_eq_zero.1 ((mul_eq_zero.1 h5).resolve_left
      (mul_ne_zero (normSq_ne_zero.2 hx) (normSq_ne_zero.2 hy)))
  intro b hb
  by_contra hT
  obtain ⟨p, -, hp⟩ := Finset.exists_ne_zero_of_sum_ne_zero hT
  obtain ⟨q, -, hq⟩ := Finset.exists_ne_zero_of_sum_ne_zero hp
  have hyq := left_ne_zero_of_mul (left_ne_zero_of_mul hq)
  have hcz := right_ne_zero_of_mul (left_ne_zero_of_mul hq)
  exact hT (main _ p q rfl (hc p q hcz) b hb (right_ne_zero_of_mul hq) hyq)

end Core

/-! ### Upper triangular matrices -/

section Upper

variable {K : Type*} [CommRing K] {n : ℕ}

/-- `𝔟`: upper triangular matrices. -/
def bb (K : Type*) [CommRing K] (n : ℕ) : Submodule K (Mat K n) where
  carrier := {Z | ∀ i j, j < i → Z i j = 0}
  add_mem' h h' i j hij := by rw [Matrix.add_apply, h i j hij, h' i j hij, add_zero]
  zero_mem' _ _ _ := rfl
  smul_mem' r Z h i j hij := by rw [Matrix.smul_apply, h i j hij, smul_zero]

/-- `𝔲`: strictly upper triangular matrices, the Lie algebra of `𝒰`. -/
def uu (K : Type*) [CommRing K] (n : ℕ) : Submodule K (Mat K n) where
  carrier := {Z | ∀ i j, j ≤ i → Z i j = 0}
  add_mem' h h' i j hij := by rw [Matrix.add_apply, h i j hij, h' i j hij, add_zero]
  zero_mem' _ _ _ := rfl
  smul_mem' r Z h i j hij := by rw [Matrix.smul_apply, h i j hij, smul_zero]

lemma mem_bb {Z : Mat K n} : Z ∈ bb K n ↔ ∀ i j, j < i → Z i j = 0 := Iff.rfl

lemma mem_uu {Z : Mat K n} : Z ∈ uu K n ↔ ∀ i j, j ≤ i → Z i j = 0 := Iff.rfl

lemma one_mem_bb : (1 : Mat K n) ∈ bb K n := fun _ _ h => Matrix.one_apply_ne h.ne'

lemma mul_mem_bb {A B : Mat K n} (hA : A ∈ bb K n) (hB : B ∈ bb K n) : A * B ∈ bb K n := by
  intro i j hij
  rw [Matrix.mul_apply]
  refine Finset.sum_eq_zero fun k _ => ?_
  rcases lt_or_ge k i with h | h
  · rw [hA _ _ h, zero_mul]
  · rw [hB _ _ (hij.trans_le h), mul_zero]

lemma mul_mem_uu {A B : Mat K n} (hA : A ∈ bb K n) (hB : B ∈ uu K n) : A * B ∈ uu K n := by
  intro i j hij
  rw [Matrix.mul_apply]
  refine Finset.sum_eq_zero fun k _ => ?_
  rcases lt_or_ge k i with h | h
  · rw [hA _ _ h, zero_mul]
  · rw [hB _ _ (hij.trans h), mul_zero]

lemma mul_mem_uu' {A B : Mat K n} (hA : A ∈ uu K n) (hB : B ∈ bb K n) : A * B ∈ uu K n := by
  intro i j hij
  rw [Matrix.mul_apply]
  refine Finset.sum_eq_zero fun k _ => ?_
  rcases le_or_gt k i with h | h
  · rw [hA _ _ h, zero_mul]
  · rw [hB _ _ (hij.trans_lt h), mul_zero]

/-- Conjugation by `P_w` moves the `(w p, w q)` entry to `(p, q)`. -/
lemma perm_conj_apply (w : Equiv.Perm (Fin n)) (Z : Mat K n) (p q : Fin n) :
    ((paperPerm w⁻¹ * Z * paperPerm w : Mat K n)) p q = Z (w p) (w q) := by
  rw [Matrix.mul_apply, Finset.sum_eq_single (w q)]
  · rw [paperPerm_mul_apply]; simp
  · intro k _ hk; simp [hk]
  · simp

lemma perm_mul (w : Equiv.Perm (Fin n)) : (paperPerm w : Mat K n) * paperPerm w⁻¹ = 1 := by
  refine Matrix.ext fun i j => ?_
  rw [paperPerm_mul_apply, paperPerm_apply, Matrix.one_apply]
  simp

lemma perm_mul' (w : Equiv.Perm (Fin n)) : (paperPerm w⁻¹ : Mat K n) * paperPerm w = 1 := by
  simpa using perm_mul (K := K) w⁻¹

/-- The Bruhat data of an invertible matrix: `g = M P_w V` with `M`, `V` upper triangular and
invertible, together with the inverses. -/
structure BruhatData (g : (Mat K n)ˣ) (w : Equiv.Perm (Fin n)) (M M' V V' : Mat K n) : Prop where
  hM : M ∈ bb K n
  hM' : M' ∈ bb K n
  hV : V ∈ bb K n
  hV' : V' ∈ bb K n
  mm' : M * M' = 1
  m'm : M' * M = 1
  vv' : V * V' = 1
  v'v : V' * V = 1
  eq : (g : Mat K n) = M * paperPerm w * V

namespace BruhatData

variable {g : (Mat K n)ˣ} {w : Equiv.Perm (Fin n)} {M M' V V' : Mat K n}

lemma inv_eq (h : BruhatData g w M M' V V') :
    ((g⁻¹ : (Mat K n)ˣ) : Mat K n) = V' * paperPerm w⁻¹ * M' := by
  refine Units.inv_eq_of_mul_eq_one_right ?_
  rw [h.eq]
  calc M * paperPerm w * V * (V' * paperPerm w⁻¹ * M')
      = M * (paperPerm w * (V * V') * paperPerm w⁻¹) * M' := by simp only [mul_assoc]
    _ = 1 := by rw [h.vv', mul_one, perm_mul, mul_one, h.mm']

end BruhatData

section Existence

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] {n : ℕ}

/-- A left or right invertible upper triangular matrix has an upper triangular inverse. -/
lemma exists_inv {M : Mat K n} (hM : M ∈ bb K n) (h : (∃ N, N * M = 1) ∨ ∃ N, M * N = 1) :
    ∃ N ∈ bb K n, M * N = 1 ∧ N * M = 1 := by
  rcases h with ⟨N, hN⟩ | ⟨N, hN⟩
  · let L : bb K n →ₗ[K] bb K n := (LinearMap.mulLeft K M).restrict fun Z hZ => mul_mem_bb hM hZ
    have hinj : Function.Injective L := by
      rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
      rintro ⟨Z, hZ⟩ h0
      have h1 : M * Z = 0 := congrArg Subtype.val h0
      refine Subtype.ext ?_
      calc Z = N * M * Z := by rw [hN, one_mul]
        _ = 0 := by rw [mul_assoc, h1, mul_zero]
    obtain ⟨Z, hZ⟩ := LinearMap.injective_iff_surjective.1 hinj ⟨1, one_mem_bb⟩
    have h1 : M * Z.1 = 1 := congrArg Subtype.val hZ
    have : N = Z.1 := left_inv_eq_right_inv hN h1
    exact ⟨Z.1, Z.2, h1, this ▸ hN⟩
  · let L : bb K n →ₗ[K] bb K n := (LinearMap.mulRight K M).restrict fun Z hZ => mul_mem_bb hZ hM
    have hinj : Function.Injective L := by
      rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
      rintro ⟨Z, hZ⟩ h0
      have h1 : Z * M = 0 := congrArg Subtype.val h0
      refine Subtype.ext ?_
      calc Z = Z * (M * N) := by rw [hN, mul_one]
        _ = 0 := by rw [← mul_assoc, h1, zero_mul]
    obtain ⟨Z, hZ⟩ := LinearMap.injective_iff_surjective.1 hinj ⟨1, one_mem_bb⟩
    have h1 : Z.1 * M = 1 := congrArg Subtype.val hZ
    have : Z.1 = N := left_inv_eq_right_inv h1 hN
    exact ⟨Z.1, Z.2, this ▸ hN, h1⟩

/-- Every `g ∈ GL_n(ℍ)` lies in some `𝓑 P_w 𝒰`, over an ordered field. Over a ring this fails:
the matrix with rows `(1, 0)`, `(2, 1)` over `ℤ` is in no `𝓑 P_w 𝒰`, because its entry `2` is
neither zero nor a unit. -/
theorem exists_bruhatData (g : (Mat K n)ˣ) : ∃ w M M' V V', BruhatData g w M M' V V' := by
  obtain ⟨U, D, w, V, hU, hD, hV, hg⟩ := bruhat_exists (g : Mat K n) g.isUnit
  have hUb : U ∈ bb K n := hU.2
  have hDb : D ∈ bb K n := fun i j hij => hD.1 i j hij.ne'
  have hVb : V ∈ bb K n := hV.1.2
  obtain ⟨M', hM', h1, h2⟩ := exists_inv (mul_mem_bb hUb hDb)
    (Or.inr ⟨paperPerm w * V * ((g⁻¹ : (Mat K n)ˣ) : Mat K n), by
      have : U * D * (paperPerm w * V * ((g⁻¹ : (Mat K n)ˣ) : Mat K n)) =
          U * D * paperPerm w * V * ((g⁻¹ : (Mat K n)ˣ) : Mat K n) := by simp only [mul_assoc]
      rw [this, ← hg, Units.mul_inv]⟩)
  obtain ⟨V', hV', h3, h4⟩ := exists_inv hVb
    (Or.inl ⟨((g⁻¹ : (Mat K n)ˣ) : Mat K n) * (U * D * paperPerm w), by
      rw [mul_assoc ((g⁻¹ : (Mat K n)ˣ) : Mat K n), ← hg, Units.inv_mul]⟩)
  exact ⟨w, U * D, M', V, V', mul_mem_bb hUb hDb, hM', hVb, hV', h1, h2, h3, h4, hg⟩

end Existence

end Upper

/-! ### The field `ℵ⁺` -/

section Field

variable {K : Type*} [CommRing K] {n : ℕ}

/-- The root space `ℍ e_{pq}`. -/
def rt (p q : Fin n) : ℍ[K] →ₗ[K] Mat K n := Matrix.singleLinearMap K p q

/-- `υ_{pq}`: the volume element of `ℍ e_{pq}`. -/
noncomputable def ups (p q : Fin n) : ExteriorAlgebra K (Mat K n) :=
  LeafRank.w4 (rt p q (unit 0)) (rt p q (unit 1)) (rt p q (unit 2)) (rt p q (unit 3))

/-- The pairs `p < q`. -/
def prs (n : ℕ) : Finset (Fin n × Fin n) := Finset.univ.filter fun b => b.1 < b.2

/-- `Λ⁺ = Σ_{p<q} t_{pq} υ_{pq}`. -/
noncomputable def LamU (t : Fin n × Fin n → K) : ExteriorAlgebra K (Mat K n) :=
  ∑ b ∈ prs n, t b • ups b.1 b.2

/-- The infinitesimal action at `𝓑g`: `Z ↦ g Z g⁻¹` modulo `𝔟`. The tangent space of
`𝓑\GL_n(ℍ)` at `𝓑g` is identified with `𝔤𝔩_n(ℍ) / 𝔟`. -/
def tg (g : (Mat K n)ˣ) : Mat K n →ₗ[K] Mat K n ⧸ bb K n :=
  (bb K n).mkQ ∘ₗ LinearMap.mulRight K ((g⁻¹ : (Mat K n)ˣ) : Mat K n) ∘ₗ
    LinearMap.mulLeft K (g : Mat K n)

/-- `ℵ⁺` at `𝓑g`. -/
noncomputable def alephU (t : Fin n × Fin n → K) (g : (Mat K n)ˣ) :
    ExteriorAlgebra K (Mat K n ⧸ bb K n) :=
  ExteriorAlgebra.map (tg g) (LamU t)

/-- The tangent space at `𝓑g` of the orbit `𝓑g𝒰`, the Bruhat cell of `𝓑g`. -/
def cellTangent (g : (Mat K n)ˣ) : Submodule K (Mat K n ⧸ bb K n) := (uu K n).map (tg g)

lemma tg_apply (g : (Mat K n)ˣ) (Z : Mat K n) :
    tg g Z = (bb K n).mkQ ((g : Mat K n) * Z * ((g⁻¹ : (Mat K n)ˣ) : Mat K n)) := rfl

/-- A linear form on `ℍ` is `h ↦ Re (c h)`. -/
lemma exists_re (f : ℍ[K] →ₗ[K] K) : ∃ c : ℍ[K], ∀ h, f h = (c * h).re := by
  refine ⟨⟨f (unit 0), -f (unit 1), -f (unit 2), -f (unit 3)⟩, fun h => ?_⟩
  have hh : h = h.re • unit 0 + h.imI • unit 1 + h.imJ • unit 2 + h.imK • unit 3 := by
    ext <;> simp [unit]
  conv_lhs => rw [hh]
  simp only [map_add, map_smul, smul_eq_mul, Quaternion.re_mul]
  ring

/-- Contraction of the volume element of `ℍ` by four linear forms. -/
lemma det4 (T A B C : ℍ[K]) :
    2 * ((A.re * (-B.imI * -C.imJ - -B.imJ * -C.imI) - -A.imI * (B.re * -C.imJ - -B.imJ * C.re) +
      -A.imJ * (B.re * -C.imI - -B.imI * C.re)) * -T.imK -
     (A.re * (-B.imI * -C.imK - -B.imK * -C.imI) - -A.imI * (B.re * -C.imK - -B.imK * C.re) +
      -A.imK * (B.re * -C.imI - -B.imI * C.re)) * -T.imJ +
     (A.re * (-B.imJ * -C.imK - -B.imK * -C.imJ) - -A.imJ * (B.re * -C.imK - -B.imK * C.re) +
      -A.imK * (B.re * -C.imJ - -B.imJ * C.re)) * -T.imI -
     (-A.imI * (-B.imJ * -C.imK - -B.imK * -C.imJ) - -A.imJ * (-B.imI * -C.imK - -B.imK * -C.imI) +
      -A.imK * (-B.imI * -C.imJ - -B.imJ * -C.imI)) * T.re) = (T * star (cr A B C)).re := by
  simp only [cr, Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul,
    Quaternion.re_star, Quaternion.imI_star, Quaternion.imJ_star, Quaternion.imK_star,
    Quaternion.re_sub, Quaternion.imI_sub, Quaternion.imJ_sub, Quaternion.imK_sub]
  ring

lemma re_unit (T : ℍ[K]) : (T * unit 0).re = T.re ∧ (T * unit 1).re = -T.imI ∧
    (T * unit 2).re = -T.imJ ∧ (T * unit 3).re = -T.imK := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [unit]

/-- The contractions of `ℵ⁺` in terms of the restrictions of the covectors to the root spaces. -/
lemma contr_alephU (t : Fin n × Fin n → K) (g : (Mat K n)ˣ)
    {ξ α β γ : Module.Dual K (Mat K n ⧸ bb K n)} {T A B C : Fin n × Fin n → ℍ[K]}
    (hT : ∀ b ∈ prs n, ∀ h, ξ (tg g (rt b.1 b.2 h)) = (T b * h).re)
    (hA : ∀ b ∈ prs n, ∀ h, α (tg g (rt b.1 b.2 h)) = (A b * h).re)
    (hB : ∀ b ∈ prs n, ∀ h, β (tg g (rt b.1 b.2 h)) = (B b * h).re)
    (hC : ∀ b ∈ prs n, ∀ h, γ (tg g (rt b.1 b.2 h)) = (C b * h).re) :
    2 * ξ (contrVec (alephU t g) α β γ) =
      ∑ b ∈ prs n, t b * (T b * star (cr (A b) (B b) (C b))).re := by
  rw [alephU, RankClassification.contrVec_map, LamU, LeafRank.contrVec_sum, map_sum, map_sum,
    Finset.mul_sum]
  refine Finset.sum_congr rfl fun b hb => ?_
  rw [LeafRank.contrVec_smul, map_smul, map_smul, smul_eq_mul, ← det4, ups, LeafRank.contr_w4]
  simp only [LeafRank.det3, LinearMap.comp_apply, map_add, map_sub, map_smul, smul_eq_mul,
    hT b hb, hA b hb, hB b hb, hC b hb, (re_unit _).1, (re_unit _).2.1, (re_unit _).2.2.1,
    (re_unit _).2.2.2]
  ring

lemma rt_ne {p q i j : Fin n} (h : ¬(p = i ∧ q = j)) (u : ℍ[K]) : rt p q u i j = 0 := by
  change Matrix.single p q u i j = 0
  rw [Matrix.single, Matrix.of_apply, if_neg h]

lemma rt_mem {p q : Fin n} (h : p < q) (u : ℍ[K]) : rt p q u ∈ uu K n := by
  intro i j hij
  refine rt_ne ?_ _
  rintro ⟨rfl, rfl⟩
  exact absurd h hij.not_gt

/-- `𝔲` is spanned by the root spaces. -/
lemma eq_sum_rt {Z : Mat K n} (hZ : Z ∈ uu K n) : Z = ∑ b ∈ prs n, rt b.1 b.2 (Z b.1 b.2) := by
  rw [prs, Finset.sum_filter, Fintype.sum_prod_type]
  conv_lhs => rw [Matrix.matrix_eq_sum_single Z]
  refine Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun q _ => ?_
  split_ifs with h
  · rfl
  · rw [hZ _ _ (not_lt.1 h), Matrix.single_zero]

lemma contrSpan_le (t : Fin n × Fin n → K) (g : (Mat K n)ˣ) :
    contrSpan (alephU t g) ≤ cellTangent g := by
  refine Submodule.span_le.2 ?_
  rintro _ ⟨⟨α, β, γ⟩, rfl⟩
  simp only [alephU, RankClassification.contrVec_map]
  refine Submodule.mem_map_of_mem ?_
  rw [LamU, LeafRank.contrVec_sum]
  refine sum_mem fun b hb => ?_
  have hb' : b.1 < b.2 := (Finset.mem_filter.1 hb).2
  rw [LeafRank.contrVec_smul, ups, LeafRank.contr_w4]
  have h := fun k => rt_mem (K := K) hb' (unit k)
  exact Submodule.smul_mem _ _ (sub_mem (add_mem (sub_mem (Submodule.smul_mem _ _ (h _))
    (Submodule.smul_mem _ _ (h _))) (Submodule.smul_mem _ _ (h _))) (Submodule.smul_mem _ _ (h _)))

lemma mul_rt_mul (X Y : Mat K n) (p q : Fin n) (h : ℍ[K]) (i j : Fin n) :
    (X * rt p q h * Y) i j = X i p * h * Y q j := by
  change (X * Matrix.single p q h * Y) i j = _
  rw [Matrix.mul_apply, Finset.sum_eq_single q]
  · simp
  · intro k _ hk; rw [Matrix.mul_single_apply_of_ne _ _ _ _ _ hk, zero_mul]
  · simp

lemma tg_eq_zero (g : (Mat K n)ˣ) {Z : Mat K n} :
    tg g Z = 0 ↔ (g : Mat K n) * Z * ((g⁻¹ : (Mat K n)ˣ) : Mat K n) ∈ bb K n := by
  rw [tg_apply, Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]

/-- Let `N` be a submodule of a finitely generated module over a domain, and `v` a vector with no
nonzero multiple in `N`. Then some linear form vanishes on `N` and not at `v`. -/
lemma exists_dual_of_notMem {R Q : Type*} [CommRing R] [IsDomain R] [AddCommGroup Q] [Module R Q]
    [Module.Finite R Q] (N : Submodule R Q) {v : Q} (hv : ∀ r : R, r ≠ 0 → r • v ∉ N) :
    ∃ ξ : Module.Dual R Q, ξ v ≠ 0 ∧ N ≤ LinearMap.ker ξ := by
  let F := FractionRing R
  let ι := LocalizedModule.mkLinearMap (nonZeroDivisors R) (Q ⧸ N)
  have h1 : ι (N.mkQ v) ≠ 0 := by
    intro h
    obtain ⟨c, hc⟩ := (IsLocalizedModule.eq_zero_iff (nonZeroDivisors R) ι).1 h
    refine hv c (nonZeroDivisors.ne_zero c.2) ?_
    rw [← Submodule.Quotient.mk_eq_zero, Submodule.Quotient.mk_smul]
    exact hc
  obtain ⟨φ, hφ⟩ : ∃ φ : Module.Dual F (LocalizedModule (nonZeroDivisors R) (Q ⧸ N)),
      φ (ι (N.mkQ v)) ≠ 0 := by
    by_contra! h
    exact h1 ((Module.forall_dual_apply_eq_zero_iff F _).1 h)
  let ψ : Q →ₗ[R] F := φ.restrictScalars R ∘ₗ ι ∘ₗ N.mkQ
  obtain ⟨T, hT⟩ := (Module.Finite.fg_top : (⊤ : Submodule R Q).FG)
  classical
  obtain ⟨b, hb⟩ := IsLocalization.exist_integer_multiples_of_finset (nonZeroDivisors R)
    (T.image ψ)
  let A := LinearMap.range (Algebra.linearMap R F)
  have h2 : ∀ q, ((b : R) • ψ) q ∈ A := by
    have : (⊤ : Submodule R Q) ≤ A.comap ((b : R) • ψ) := by
      rw [← hT, Submodule.span_le]
      intro q hq
      obtain ⟨z, hz⟩ := hb (ψ q) (Finset.mem_image_of_mem ψ hq)
      exact ⟨z, hz⟩
    exact fun q => this (Submodule.mem_top (x := q))
  have hinj : Function.Injective (Algebra.linearMap R F) := IsFractionRing.injective R F
  let ξ : Module.Dual R Q :=
    (LinearEquiv.ofInjective _ hinj).symm.toLinearMap ∘ₗ ((b : R) • ψ).codRestrict A h2
  have h3 : ∀ q, algebraMap R F (ξ q) = (b : R) • ψ q := fun q =>
    congrArg Subtype.val ((LinearEquiv.ofInjective _ hinj).apply_symm_apply
      (((b : R) • ψ).codRestrict A h2 q))
  refine ⟨ξ, fun h => ?_, fun q hq => ?_⟩
  · have := h3 v
    rw [h, map_zero, eq_comm, ← algebraMap_smul F (b : R), smul_eq_zero] at this
    rcases this with h | h
    · exact nonZeroDivisors.ne_zero b.2 (hinj (h.trans (map_zero _).symm))
    · exact hφ h
  · refine hinj ?_
    change algebraMap R F (ξ q) = algebraMap R F 0
    have : N.mkQ q = 0 := (Submodule.Quotient.mk_eq_zero _).2 hq
    rw [h3, map_zero]
    simp [ψ, this]

section Ordered

variable [LinearOrder K] [IsStrictOrderedRing K]

/-- **The image of `ℵ⁺` at `𝓑g` has full rank in the tangent space of the Bruhat cell of `𝓑g`**,
for every `n`, every point `g = M P_w V` and all positive weights, over every ordered commutative
ring: it lies in the tangent space and contains a nonzero multiple of each tangent vector. Over a
field the two are equal (`contrSpan_alephU`); over `ℤ` they are not, since with the weight `t = 2`
for `n = 2` the image is `2` times the tangent space. -/
theorem exists_smul_mem_contrSpan_alephU {t : Fin n × Fin n → K} (ht : ∀ b ∈ prs n, 0 < t b)
    {g : (Mat K n)ˣ} {w : Equiv.Perm (Fin n)} {M M' V V' : Mat K n}
    (hd : BruhatData g w M M' V V') {v : Mat K n ⧸ bb K n} (hv : v ∈ cellTangent g) :
    ∃ r : K, r ≠ 0 ∧ r • v ∈ contrSpan (alephU t g) := by
  have hg := hd.eq
  have hg' := hd.inv_eq
  -- a covector which kills the image and not the tangent space of the cell
  by_contra! hne
  obtain ⟨ξ, hξv, hξ⟩ := exists_dual_of_notMem _ hne
  obtain ⟨Z, hZ, rfl⟩ := hv
  -- its coefficients in the coordinates `P⁻¹ M⁻¹ (·) M P`
  let f : Mat K n →ₗ[K] K := ξ ∘ₗ (bb K n).mkQ ∘ₗ
    LinearMap.mulRight K (paperPerm w⁻¹ * M') ∘ₗ LinearMap.mulLeft K (M * paperPerm w)
  have hf : ∀ Y, f Y = ξ ((bb K n).mkQ (M * paperPerm w * Y * (paperPerm w⁻¹ * M'))) :=
    fun _ => rfl
  choose c hc using fun p q => exists_re (f ∘ₗ rt p q)
  have hcne : ∀ p q, c p q ≠ 0 → w q < w p := by
    intro p q h0
    by_contra hw
    have hz : ∀ h, f (rt p q h) = 0 := fun h => by
      have hm : M * paperPerm w * rt p q h * (paperPerm w⁻¹ * M') ∈ bb K n := by
        have : M * paperPerm w * rt p q h * (paperPerm w⁻¹ * M') =
            M * (paperPerm w * rt p q h * paperPerm w⁻¹) * M' := by simp only [mul_assoc]
        rw [this]
        refine mul_mem_bb (mul_mem_bb hd.hM fun i j hij => ?_) hd.hM'
        have := perm_conj_apply (K := K) w⁻¹ (rt p q h) i j
        rw [inv_inv] at this
        rw [this]
        refine rt_ne ?_ _
        rintro ⟨h1, h2⟩
        have e1 : i = w p := by rw [h1]; simp
        have e2 : j = w q := by rw [h2]; simp
        rw [e1, e2] at hij
        exact hw hij
      rw [hf, Submodule.mkQ_apply, (Submodule.Quotient.mk_eq_zero _).2 hm, map_zero]
    have h1 := (hc p q (star (c p q))).symm.trans (hz _)
    rw [Quaternion.self_mul_star, Quaternion.re_coe] at h1
    exact h0 (normSq_eq_zero.1 h1)
  let x : Fin n → Fin n × Fin n → ℍ[K] := fun p b => V p b.1
  let y : Fin n → Fin n × Fin n → ℍ[K] := fun q b => V' b.2 q
  have hT : ∀ b ∈ prs n, ∀ h, ξ (tg g (rt b.1 b.2 h)) = (Tb x y c b * h).re := by
    intro b _ h
    have e1 : tg g (rt b.1 b.2 h) = (bb K n).mkQ
        (M * paperPerm w * (V * rt b.1 b.2 h * V') * (paperPerm w⁻¹ * M')) := by
      rw [tg_apply, hg, hg']; simp only [mul_assoc]
    rw [e1, ← hf, Matrix.matrix_eq_sum_single (V * rt b.1 b.2 h * V'), map_sum, Tb,
      Finset.sum_mul, re_sum']
    refine Finset.sum_congr rfl fun p _ => ?_
    rw [map_sum, Finset.sum_mul, re_sum']
    refine Finset.sum_congr rfl fun q _ => ?_
    refine (hc p q _).trans ?_
    rw [mul_rt_mul, ← mul_assoc, re_mul_comm]
    simp only [x, y, mul_assoc]
  -- the test covectors
  have test : ∀ (p q : Fin n) (a : ℍ[K]), w q < w p →
      ∃ α : Module.Dual K (Mat K n ⧸ bb K n),
        ∀ b ∈ prs n, ∀ h, α (tg g (rt b.1 b.2 h)) = (y q b * a * x p b * h).re := by
    intro p q a hw
    let r : Mat K n →ₗ[K] K :=
      { toFun := fun Y => (a * (M' * Y * M) (w p) (w q)).re
        map_add' := fun Y Y' => by
          rw [Matrix.mul_add, Matrix.add_mul, Matrix.add_apply, mul_add, Quaternion.re_add]
        map_smul' := fun k Y => by
          rw [Matrix.mul_smul, Matrix.smul_mul, Matrix.smul_apply, mul_smul_comm,
            Quaternion.re_smul, RingHom.id_apply] }
    have hr : bb K n ≤ LinearMap.ker r := fun Y hY => by
      change (a * (M' * Y * M) (w p) (w q)).re = 0
      rw [mul_mem_bb (mul_mem_bb hd.hM' hY) hd.hM _ _ hw, mul_zero, Quaternion.re_zero]
    refine ⟨(bb K n).liftQ r hr, fun b _ h => ?_⟩
    rw [tg_apply, Submodule.mkQ_apply, Submodule.liftQ_apply]
    change (a * (M' * ((g : Mat K n) * rt b.1 b.2 h * ((g⁻¹ : (Mat K n)ˣ) : Mat K n)) * M)
      (w p) (w q)).re = _
    have e1 : M' * ((g : Mat K n) * rt b.1 b.2 h * ((g⁻¹ : (Mat K n)ˣ) : Mat K n)) * M =
        paperPerm w * (V * rt b.1 b.2 h * V') * paperPerm w⁻¹ := by
      rw [hg, hg']
      calc _ = (M' * M) * (paperPerm w * (V * rt b.1 b.2 h * V') * paperPerm w⁻¹) * (M' * M) := by
            simp only [mul_assoc]
        _ = _ := by rw [hd.m'm, one_mul, mul_one]
    have e2 := perm_conj_apply (K := K) w⁻¹ (V * rt b.1 b.2 h * V') (w p) (w q)
    rw [inv_inv] at e2
    rw [e1, e2, Equiv.Perm.inv_def, Equiv.symm_apply_apply, Equiv.Perm.inv_def, Equiv.symm_apply_apply, mul_rt_mul, ← mul_assoc,
      re_mul_comm]
    simp only [x, y, mul_assoc]
  have hcore := core (fun p => (w p : ℕ)) x y c (prs n) t ht hcne ?_
  · refine hξv ?_
    rw [eq_sum_rt hZ, map_sum, map_sum]
    exact Finset.sum_eq_zero fun b hb => by rw [hT b hb, hcore b hb, zero_mul, Quaternion.re_zero]
  · intro p₁ q₁ p₂ q₂ p₃ q₃ a₁ a₂ a₃ h1 h2 h3
    obtain ⟨α, hα⟩ := test p₁ q₁ a₁ h1
    obtain ⟨β, hβ⟩ := test p₂ q₂ a₂ h2
    obtain ⟨γ, hγ⟩ := test p₃ q₃ a₃ h3
    rw [← contr_alephU t g hT hα hβ hγ]
    have : ξ (contrVec (alephU t g) α β γ) = 0 := hξ (RankClassification.contrVec_mem _ α β γ)
    rw [this, mul_zero]

end Ordered

/-- **The image of `ℵ⁺` at `𝓑g` is the tangent space of the Bruhat cell of `𝓑g`**, for every
`n`, every point and all positive weights, over an ordered field. -/
theorem contrSpan_alephU {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] {n : ℕ}
    {t : Fin n × Fin n → K} (ht : ∀ b ∈ prs n, 0 < t b) (g : (Mat K n)ˣ) :
    contrSpan (alephU t g) = cellTangent g := by
  refine le_antisymm (contrSpan_le t g) fun v hv => ?_
  obtain ⟨w, M, M', V, V', hd⟩ := exists_bruhatData g
  obtain ⟨r, hr, h⟩ := exists_smul_mem_contrSpan_alephU ht hd hv
  exact (Submodule.smul_mem_iff _ hr).1 h

/-- The inversions of `w`: pairs `p < q` with `w q < w p`. Their number is the length of `w`. -/
def invs (w : Equiv.Perm (Fin n)) : Finset (Fin n × Fin n) :=
  Finset.univ.filter fun b => b.1 < b.2 ∧ w b.2 < w b.1

lemma perm_conj_rt (w : Equiv.Perm (Fin n)) (p q : Fin n) (h : ℍ[K]) :
    (paperPerm w * rt p q h * paperPerm w⁻¹ : Mat K n) = rt (w p) (w q) h := by
  refine Matrix.ext fun i j => ?_
  have := perm_conj_apply (K := K) w⁻¹ (rt p q h) i j
  rw [inv_inv] at this
  rw [this]
  change Matrix.single p q h _ _ = Matrix.single (w p) (w q) h _ _
  simp only [Matrix.single, Matrix.of_apply, Equiv.Perm.eq_inv_iff_eq]

/-- **The Bruhat cell of `w` has dimension `4 ℓ(w)`**: the tangent space `cellTangent` at any of
its points has four dimensions for each inversion of `w`. -/
theorem finrank_cellTangent [Nontrivial K] {g : (Mat K n)ˣ} {w : Equiv.Perm (Fin n)} {M M' V V' : Mat K n}
    (hd : BruhatData g w M M' V V') :
    Module.finrank K (cellTangent g) = 4 * (invs w).card := by
  have hg := hd.eq
  have hg' := hd.inv_eq
  let Ψ : (invs w → ℍ[K]) →ₗ[K] Mat K n ⧸ bb K n := LinearMap.lsum K (fun _ => ℍ[K]) K fun b =>
    (bb K n).mkQ ∘ₗ LinearMap.mulRight K M' ∘ₗ LinearMap.mulLeft K M ∘ₗ rt (w b.1.1) (w b.1.2)
  have hΨ : ∀ f, Ψ f = (bb K n).mkQ (M * (∑ b, rt (w b.1.1) (w b.1.2) (f b)) * M') := fun f => by
    simp only [Ψ, LinearMap.lsum_apply, LinearMap.sum_apply, LinearMap.comp_apply,
      LinearMap.proj_apply, LinearMap.mulRight_apply, LinearMap.mulLeft_apply, Finset.mul_sum,
      Finset.sum_mul, map_sum]
  have hinj : Function.Injective Ψ := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro f hf
    rw [hΨ, Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero] at hf
    have h1 : (∑ b, rt (w b.1.1) (w b.1.2) (f b) : Mat K n) ∈ bb K n := by
      have := mul_mem_bb (mul_mem_bb hd.hM' hf) hd.hM
      have e : M' * (M * (∑ b, rt (w b.1.1) (w b.1.2) (f b)) * M') * M =
          (M' * M) * (∑ b, rt (w b.1.1) (w b.1.2) (f b)) * (M' * M) := by simp only [mul_assoc]
      rwa [e, hd.m'm, one_mul, mul_one] at this
    funext b
    have hb := (Finset.mem_filter.1 b.2).2
    have h2 := h1 (w b.1.1) (w b.1.2) hb.2
    rw [Matrix.sum_apply, Finset.sum_eq_single b] at h2
    · simpa [rt] using h2
    · intro b' _ hne
      refine rt_ne ?_ _
      rintro ⟨h3, h4⟩
      exact hne (Subtype.ext (Prod.ext (w.injective h3) (w.injective h4)))
    · simp
  have hrange : LinearMap.range Ψ = cellTangent g := by
    apply le_antisymm
    · rintro _ ⟨f, rfl⟩
      refine ⟨V' * (∑ b : invs w, rt b.1.1 b.1.2 (f b)) * V, ?_, ?_⟩
      · refine mul_mem_uu' (mul_mem_uu hd.hV' (sum_mem fun b _ => rt_mem ?_ _)) hd.hV
        exact (Finset.mem_filter.1 b.2).2.1
      · rw [hΨ, tg_apply, hg, hg']
        congr 1
        calc _ = M * (paperPerm w * ((V * V') * (∑ b : invs w, rt b.1.1 b.1.2 (f b)) *
              (V * V')) * paperPerm w⁻¹) * M' := by simp only [mul_assoc]
          _ = _ := by
            rw [hd.vv', one_mul, mul_one, Finset.mul_sum, Finset.sum_mul]
            simp only [perm_conj_rt]
    · rintro _ ⟨Z, hZ, rfl⟩
      set Y := V * Z * V' with hY
      have hYu : Y ∈ uu K n := mul_mem_uu' (mul_mem_uu hd.hV hZ) hd.hV'
      refine ⟨fun b => Y b.1.1 b.1.2, ?_⟩
      have e1 : tg g Z = (bb K n).mkQ (M * (paperPerm w * Y * paperPerm w⁻¹) * M') := by
        rw [tg_apply, hg, hg', hY]; simp only [mul_assoc]
      have e2 : (paperPerm w * Y * paperPerm w⁻¹ : Mat K n) =
          ∑ b ∈ prs n, rt (w b.1) (w b.2) (Y b.1 b.2) := by
        conv_lhs => rw [eq_sum_rt hYu]
        rw [Finset.mul_sum, Finset.sum_mul]
        simp only [perm_conj_rt]
      rw [e1, hΨ, e2, ← sub_eq_zero, ← map_sub, Submodule.mkQ_apply,
        Submodule.Quotient.mk_eq_zero, ← Matrix.sub_mul, ← Matrix.mul_sub]
      refine mul_mem_bb (mul_mem_bb hd.hM ?_) hd.hM'
      have hsub : invs w ⊆ prs n := fun b hb =>
        Finset.mem_filter.2 ⟨Finset.mem_univ _, (Finset.mem_filter.1 hb).2.1⟩
      rw [Finset.sum_coe_sort (invs w) fun b => rt (w b.1) (w b.2) (Y b.1 b.2), ← neg_sub,
        ← Finset.sum_sdiff_eq_sub hsub]
      refine neg_mem (sum_mem fun b hb => fun i j hij => ?_)
      obtain ⟨h1, h2⟩ := Finset.mem_sdiff.1 hb
      refine rt_ne ?_ _
      rintro ⟨rfl, rfl⟩
      exact h2 (Finset.mem_filter.2 ⟨Finset.mem_univ _, (Finset.mem_filter.1 h1).2, hij⟩)
  rw [← hrange, LinearMap.finrank_range_of_inj hinj, Module.finrank_pi_fintype K]
  simp [Quaternion.finrank_eq_four, mul_comm]

/-- A submodule that contains a nonzero multiple of every vector has full rank. -/
lemma finrank_eq_of_smul_mem {R Q : Type*} [CommRing R] [IsDomain R] [AddCommGroup Q] [Module R Q]
    {N T : Submodule R Q} (hN : N ≤ T) (h : ∀ v ∈ T, ∃ r : R, r ≠ 0 ∧ r • v ∈ N) :
    Module.finrank R N = Module.finrank R T := by
  have h1 := rank_quotient_add_rank_of_isDomain (N.submoduleOf T)
  have h2 : Module.rank R (T ⧸ N.submoduleOf T) = 0 := by
    rw [rank_eq_zero_iff]
    intro x
    obtain ⟨v, rfl⟩ := Submodule.Quotient.mk_surjective _ x
    obtain ⟨r, hr, h⟩ := h v v.2
    exact ⟨r, hr, by rw [← Submodule.Quotient.mk_smul, Submodule.Quotient.mk_eq_zero]; exact h⟩
  rw [h2, zero_add] at h1
  rw [← (Submodule.submoduleOfEquivOfLe hN).finrank_eq]
  exact congrArg Cardinal.toNat h1

/-- **The rank of `ℵ⁺` on the Bruhat cell of `w` is `4 ℓ(w)`**, over every ordered commutative
ring. -/
theorem rank_alephU [LinearOrder K] [IsStrictOrderedRing K] {t : Fin n × Fin n → K}
    (ht : ∀ b ∈ prs n, 0 < t b) {g : (Mat K n)ˣ}
    {w : Equiv.Perm (Fin n)} {M M' V V' : Mat K n} (hd : BruhatData g w M M' V V') :
    rank (alephU t g) = 4 * (invs w).card := by
  rw [rank, finrank_eq_of_smul_mem (contrSpan_le t g) fun _ hv =>
    exists_smul_mem_contrSpan_alephU ht hd hv, finrank_cellTangent hd]

/-- `ℵ⁺` is well defined on `𝓑\GL_n(ℍ)`: for `m ∈ 𝓑` the values at `g` and `m g` correspond
under the change of the identification of the tangent space, `Ad_m` on `𝔤𝔩_n(ℍ) / 𝔟`. -/
theorem alephU_mul (t : Fin n × Fin n → K) (m g : (Mat K n)ˣ)
    (hm : bb K n ≤ (bb K n).comap (LinearMap.mulRight K ((m⁻¹ : (Mat K n)ˣ) : Mat K n) ∘ₗ
      LinearMap.mulLeft K (m : Mat K n))) :
    alephU t (m * g) = ExteriorAlgebra.map ((bb K n).mapQ (bb K n) _ hm) (alephU t g) := by
  rw [alephU, alephU, LeafRank.map_map']
  congr 2
  refine LinearMap.ext fun Z => ?_
  rw [LinearMap.comp_apply, tg_apply, tg_apply, Submodule.mkQ_apply, Submodule.mkQ_apply,
    Submodule.mapQ_apply]
  congr 1
  rw [Units.val_mul, _root_.mul_inv_rev, Units.val_mul]
  simp only [LinearMap.comp_apply, LinearMap.mulRight_apply, LinearMap.mulLeft_apply, mul_assoc]

end Field

end FothLeitner2003.BruhatField
