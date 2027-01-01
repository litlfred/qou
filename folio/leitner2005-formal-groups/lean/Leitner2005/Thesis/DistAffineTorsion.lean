import Leitner2005.Thesis.DistWeakFamily
import Mathlib.RingTheory.Polynomial.Pochhammer
import Mathlib.FieldTheory.Finite.Basic
import Mathlib.LinearAlgebra.Lagrange

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The family `B_λ` of the affine group has `λ`-torsion outside `λ B_λ`

Proposition 6.2.9 attaches to a formal group `G` in 1-geometric coordinates the family `B_λ`. Its
first order data (Def. 2.1.5) exists if and only if `λ c = 0` implies `c ∈ λ B_λ`
(`DistWeakFamily.famWeakDeformation_data_iff`). This file shows that the condition fails for the
affine group `x ↦ (1 + u) x + b` over every nontrivial ring of characteristic `p`.

Write `T = δ_u` and `b = δ_b` for the two primitive letters. In `Dist(G)` one has `T^p = T` and
`b T − T b = −b`. So in `B_λ`, `T^p = T` and `b T = (T − λ) b`. Hence
`b T = b T^p = (T − λ)^p b = (T − λ^p) b`, and `λ (1 − λ^{p−1}) b = 0`. The element
`c = (1 − λ^{p−1}) b` is `λ`-torsion and is congruent to `b ≠ 0` modulo `λ`.

* `affine_isOneGeometric`: the affine law is 1-geometric, with one-parameter subgroups the
  multiplicative and the additive group. It is not commutative, so Propositions 6.2.5 and 6.2.9
  apply to a non-commutative law.
* `gen_pow_eq`: `T^p = T` in `Dist(G)`.
* `affine_torsion`: the element `c`.
* `affine_not_exists_data`: `B_λ` has no first order data, for any bilinear map.

-- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005, Prop. 6.2.9, errata E6.18, E2.6.
-/

namespace Leitner2005.Thesis.DistAffineTorsion

open Leitner2005.Thesis.DistPresentationFull hiding coords
open MvPowerSeries FormalGroups FormalGroups.FormalGroupLaw Leitner2005.Thesis.DistFiltration
  Leitner2005.Thesis.DistMultBasis
  Leitner2005.Thesis.DistCommutativeModel Leitner2005.Thesis.DistSkewPoisson
  Leitner2005.Thesis.DistWeakFamily
  Leitner2005.DistPresentation UGB.GrobnerShirshov UGB.GrobnerShirshov.Diamond
  QOU.GrobnerShirshov QOU.GrobnerShirshov.BlockSplay

noncomputable section

set_option linter.unusedSectionVars false

variable {R : Type*} [CommRing R]

/-! ### Commutative laws have commutative distribution algebras -/

section Comm

variable {ι : Type*} [Finite ι]

/-- If `F(X, Y) = F(Y, X)`, the convolution of `Dist(G)` is commutative. -/
theorem conv_comm_of_isComm {G : FormalGroupLaw R ι} (hG : G.IsComm) (μ ν : Dist R ι) :
    conv G μ ν = conv G ν μ := by
  refine ext_pair fun f => ?_
  rw [pair_conv, pair_conv, tensor2, tensor2, tensor_comm (blk 0) (blk 1) ν μ, pair_tensor,
    pair_tensor]
  refine Finsupp.sum_congr fun m _ => Finsupp.sum_congr fun n _ => ?_
  congr 1
  let sw : Fin 2 × ι → Fin 2 × ι := fun x => (Equiv.swap 0 1 x.1, x.2)
  have hsw : Function.Injective sw := fun x y h => by
    have h1 := congrArg Prod.fst h
    have h2 := congrArg Prod.snd h
    exact Prod.ext ((Equiv.swap 0 1).injective h1) h2
  have hemb : embed sw (subst G.F f) = subst G.F f := by
    rw [embed, subst_comp_subst_apply G.hasSubst_F (hasSubst_X_comp sw)]
    congr 1
    funext j
    conv_rhs => rw [← hG j]
    rw [subst2]
    congr 1
    funext x
    obtain ⟨k, i⟩ := x
    fin_cases k <;> rfl
  rw [← coeff_embed_mapDomain hsw (subst G.F f), hemb, Finsupp.mapDomain_add,
    ← Finsupp.mapDomain_comp, ← Finsupp.mapDomain_comp]
  congr 2

end Comm

/-! ### The affine law is 1-geometric -/

/-- The product `G_m × G_a`: `F(X, Y) = (X₀ + Y₀ + X₀ Y₀, X₁ + Y₁)`. -/
def mulAddF (j : Fin 2) : MvPowerSeries (Fin 2 × Fin 2) R :=
  ![X (0, 0) + X (1, 0) + X (0, 0) * X (1, 0), X (0, 1) + X (1, 1)] j

lemma subst2_mulAddF {τ : Type*} {a b : Fin 2 → MvPowerSeries τ R} (ha : NoConst a)
    (hb : NoConst b) (j : Fin 2) :
    subst2 a b (mulAddF j) = ![a 0 + b 0 + a 0 * b 0, a 1 + b 1] j := by
  fin_cases j
  · simp only [mulAddF, Fin.zero_eta, Matrix.cons_val_zero]
    rw [subst2_add ha hb, subst2_add ha hb, subst2_mul ha hb]
    simp only [subst2_X ha hb]
    rfl
  · change subst2 a b (X (0, 1) + X (1, 1)) = a 1 + b 1
    rw [subst2_add ha hb]
    simp only [subst2_X ha hb]
    rfl

/-- The product of the multiplicative and the additive formal group law. -/
def mulAdd : FormalGroupLaw R (Fin 2) where
  F := mulAddF
  noConst j := by fin_cases j <;> simp [mulAddF]
  unit_left := by
    funext j
    rw [subst2_mulAddF (noConst_coords 0) noConst_zero]
    fin_cases j <;> simp [coords]
  unit_right := by
    funext j
    rw [subst2_mulAddF noConst_zero (noConst_coords 0)]
    fin_cases j <;> simp [coords]
  assoc := by
    have nab : NoConst (fun i => subst2 (coords (R := R) (m := 3) 0) (coords 1) (mulAddF i)) :=
      noConst_subst2 (noConst_coords 0) (noConst_coords 1) (fun j => by fin_cases j <;> simp [mulAddF])
    have nbc : NoConst (fun i => subst2 (coords (R := R) (m := 3) 1) (coords 2) (mulAddF i)) :=
      noConst_subst2 (noConst_coords 1) (noConst_coords 2) (fun j => by fin_cases j <;> simp [mulAddF])
    funext j
    rw [subst2_mulAddF nab (noConst_coords 2), subst2_mulAddF (noConst_coords 0) nbc]
    simp only [subst2_mulAddF (noConst_coords _) (noConst_coords _)]
    fin_cases j <;> simp [coords] <;> ring

theorem mulAdd_isComm : (mulAdd (R := R)).IsComm := by
  intro j
  change subst2 (coords 1) (coords 0) (mulAddF j) = mulAddF j
  rw [subst2_mulAddF (noConst_coords 1) (noConst_coords 0)]
  fin_cases j <;> simp [coords, mulAddF] <;> ring

lemma mulAdd_isProductLaw : DistProduct.IsProductLaw (mulAdd (R := R)) := by
  classical
  intro j D hD b k hk
  by_contra h
  apply hD
  have key : ∀ s : Fin 2 × Fin 2, s.2 = j → D ≠ Finsupp.single s 1 := by
    rintro s hs rfl
    refine h (Finsupp.single_eq_of_ne ?_)
    rintro rfl
    exact hk hs
  have key2 : ∀ s t : Fin 2 × Fin 2, s.2 = j → t.2 = j →
      D ≠ Finsupp.single s 1 + Finsupp.single t 1 := by
    rintro s t hs ht rfl
    refine h ?_
    have h1 : (b, k) ≠ s := fun e => hk (by rw [← hs, ← e])
    have h2 : (b, k) ≠ t := fun e => hk (by rw [← ht, ← e])
    rw [Finsupp.add_apply, Finsupp.single_eq_of_ne h1, Finsupp.single_eq_of_ne h2,
      add_zero]
  change coeff D (mulAddF j) = 0
  fin_cases j
  · have e : (X (0, 0) * X (1, 0) : MvPowerSeries (Fin 2 × Fin 2) R) =
        monomial (Finsupp.single (0, 0) 1 + Finsupp.single (1, 0) 1) 1 := by
      rw [X, X, monomial_mul_monomial, one_mul]
    simp only [mulAddF, Fin.zero_eta, Matrix.cons_val_zero, map_add, coeff_X, e, coeff_monomial]
    rw [if_neg (key _ rfl), if_neg (key _ rfl), if_neg (key2 _ _ rfl rfl)]
    simp
  · change coeff D (X (0, 1) + X (1, 1)) = 0
    simp only [map_add, coeff_X]
    rw [if_neg (key _ rfl), if_neg (key _ rfl), add_zero]

/-- The affine law is 1-geometric: its coordinate axes are a multiplicative and an additive
one-parameter subgroup. -/
theorem affine_isOneGeometric :
    DistCommutativeModel.IsOneGeometric (affine (R := R)) mulAdd where
  product := mulAdd_isProductLaw
  resAxis i j := by
    classical
    fin_cases j
    · rfl
    · refine MvPowerSeries.ext fun D => ?_
      change coeff D (resFun _ (affineF 1)) = coeff D (resFun _ (mulAddF 1))
      rw [coeff_resFun, coeff_resFun]
      split_ifs with hD
      · have e : (X (0, 0) * X (1, 1) : MvPowerSeries (Fin 2 × Fin 2) R) =
            monomial (Finsupp.single (0, 0) 1 + Finsupp.single (1, 1) 1) 1 := by
          rw [X, X, monomial_mul_monomial, one_mul]
        change coeff D (X (0, 1) + X (1, 1) + X (0, 0) * X (1, 1)) = coeff D (X (0, 1) + X (1, 1))
        rw [map_add _ (X (0, 1) + X (1, 1)), e, coeff_monomial, if_neg, add_zero]
        rintro rfl
        fin_cases i
        · have := hD (1, 1) (by simp [axisVar])
          simp at this
        · have := hD (0, 0) (by simp [axisVar])
          simp at this
      · rfl

theorem conv_mulAdd_comm (μ ν : Dist R (Fin 2)) : conv mulAdd μ ν = conv mulAdd ν μ :=
  conv_comm_of_isComm mulAdd_isComm μ ν

/-! ### `T^p = T` -/

/-- In characteristic `p`, `X (X − 1) ⋯ (X − p + 1) = X^p − X`. -/
lemma descPochhammer_prime (p : ℕ) [hp : Fact p.Prime] [CharP R p] :
    descPochhammer R p = Polynomial.X ^ p - Polynomial.X := by
  have hz : descPochhammer (ZMod p) p = Polynomial.X ^ p - Polynomial.X := by
    have hd : (Polynomial.X ^ p - Polynomial.X : Polynomial (ZMod p)).natDegree = p :=
      FiniteField.X_pow_card_sub_X_natDegree_eq _ hp.out.one_lt
    have hm : (Polynomial.X ^ p - Polynomial.X : Polynomial (ZMod p)).Monic :=
      Polynomial.monic_X_pow_sub (by rw [Polynomial.degree_X]; exact_mod_cast hp.out.one_lt)
    have hm' := monic_descPochhammer (ZMod p) p
    have hd' := descPochhammer_natDegree (ZMod p) p
    refine Polynomial.eq_of_degree_sub_lt_of_eval_finset_eq Finset.univ ?_ fun a _ => ?_
    · have h := Polynomial.degree_sub_lt (p := descPochhammer (ZMod p) p)
        (q := Polynomial.X ^ p - Polynomial.X)
        (by rw [Polynomial.degree_eq_natDegree hm'.ne_zero, Polynomial.degree_eq_natDegree
          hm.ne_zero, hd, hd']) hm'.ne_zero (by rw [hm'.leadingCoeff, hm.leadingCoeff])
      rw [Polynomial.degree_eq_natDegree hm'.ne_zero, hd'] at h
      rwa [Finset.card_univ, ZMod.card]
    · rw [Polynomial.eval_sub, Polynomial.eval_pow, Polynomial.eval_X, ZMod.pow_card, sub_self,
        ← ZMod.natCast_zmod_val a]
      exact descPochhammer_eval_coe_nat_of_lt (ZMod.val_lt a)
  have h := congrArg (Polynomial.map (ZMod.castHom dvd_rfl R)) hz
  rwa [descPochhammer_map, Polynomial.map_sub, Polynomial.map_pow, Polynomial.map_X] at h

section Power

local notation "e₀" => (Finsupp.single (0 : Fin 2) 1 : Fin 2 →₀ ℕ)
local notation "e₁" => (Finsupp.single (1 : Fin 2) 1 : Fin 2 →₀ ℕ)

lemma pairIdx_single (i j : Fin 2) (n m : ℕ) :
    pairIdx (Finsupp.single i n) (Finsupp.single j m) =
      Finsupp.single ((0 : Fin 2), i) n + Finsupp.single ((1 : Fin 2), j) m := by
  rw [pairIdx, Finsupp.mapDomain_single, Finsupp.mapDomain_single]; rfl

lemma powF_single_pow (G : FormalGroupLaw R (Fin 2)) (j : Fin 2) (n : ℕ) :
    powF G (Finsupp.single j n) = G.F j ^ n :=
  Finsupp.prod_single_index (h := fun j n => G.F j ^ n) (pow_zero _)

lemma coeff_mul_X_add {σ : Type*} (φ : MvPowerSeries σ R) (D : σ →₀ ℕ) (s : σ) :
    coeff (D + Finsupp.single s 1) (φ * X s) = coeff D φ := by
  rw [X, coeff_add_mul_monomial, mul_one]

lemma coeff_mul_X_of_eq_zero {σ : Type*} (φ : MvPowerSeries σ R) {D : σ →₀ ℕ} {s : σ}
    (h : D s = 0) : coeff D (φ * X s) = 0 := by
  classical
  rw [X, coeff_mul_monomial, if_neg]
  intro hle
  have := hle s
  rw [Finsupp.single_eq_same, h] at this
  omega

/-- The coefficient of `X₀^n Y₀` in `(X₀ + Y₀ + X₀ Y₀)^k`. -/
lemma coeff_powF_axis (n k : ℕ) :
    coeff (Finsupp.single ((0 : Fin 2), (0 : Fin 2)) n + Finsupp.single ((1 : Fin 2), (0 : Fin 2)) 1)
      ((affineF 0 : MvPowerSeries (Fin 2 × Fin 2) R) ^ k) =
      (k : R) * ((if k = n then 1 else 0) + if k = n + 1 then 1 else 0) := by
  classical
  have h0 : ∀ n k : ℕ, coeff (Finsupp.single ((0 : Fin 2), (0 : Fin 2)) n)
      ((affineF 0 : MvPowerSeries (Fin 2 × Fin 2) R) ^ k) = if k = n then 1 else 0 := by
    intro n k
    induction k generalizing n with
    | zero =>
      rw [pow_zero, coeff_one]
      exact if_congr ((Finsupp.single_eq_zero (b := n)).trans eq_comm) rfl rfl
    | succ k ih =>
      have e : (affineF 0 : MvPowerSeries (Fin 2 × Fin 2) R) ^ (k + 1) =
          affineF 0 ^ k * X (0, 0) + affineF 0 ^ k * (1 + X (0, 0)) * X (1, 0) := by
        rw [pow_succ]
        conv_lhs => rw [show (affineF 0 : MvPowerSeries (Fin 2 × Fin 2) R) =
          X (0, 0) + X (1, 0) + X (0, 0) * X (1, 0) from rfl]
        rw [show (affineF 0 : MvPowerSeries (Fin 2 × Fin 2) R) =
          X (0, 0) + X (1, 0) + X (0, 0) * X (1, 0) from rfl]
        ring
      rw [e, map_add, coeff_mul_X_of_eq_zero _ (D := Finsupp.single _ n) (s := (1, 0)) (by simp),
        add_zero]
      cases n with
      | zero => rw [coeff_mul_X_of_eq_zero _ (by simp)]; simp
      | succ n => rw [Finsupp.single_add, coeff_mul_X_add, ih]; simp
  induction k generalizing n with
  | zero =>
    rw [pow_zero, coeff_one, if_neg]
    · simp
    · intro h
      have := congrArg (fun D => D ((1 : Fin 2), (0 : Fin 2))) h
      simp at this
  | succ k ih =>
    have e : (affineF 0 : MvPowerSeries (Fin 2 × Fin 2) R) ^ (k + 1) =
        affineF 0 ^ k * X (0, 0) + (affineF 0 ^ k + affineF 0 ^ k * X (0, 0)) * X (1, 0) := by
      rw [pow_succ]
      generalize (affineF 0 : MvPowerSeries (Fin 2 × Fin 2) R) ^ k = φ
      rw [show (affineF 0 : MvPowerSeries (Fin 2 × Fin 2) R) =
        X (0, 0) + X (1, 0) + X (0, 0) * X (1, 0) from rfl]
      ring
    rw [e, map_add, coeff_mul_X_add, map_add, h0]
    cases n with
    | zero =>
      rw [coeff_mul_X_of_eq_zero _ (by simp), coeff_mul_X_of_eq_zero _ (by simp)]
      rcases k with _ | k <;> simp
    | succ n =>
      rw [show Finsupp.single ((0 : Fin 2), (0 : Fin 2)) (n + 1) +
        Finsupp.single ((1 : Fin 2), (0 : Fin 2)) 1 =
        (Finsupp.single ((0 : Fin 2), (0 : Fin 2)) n + Finsupp.single ((1 : Fin 2), (0 : Fin 2)) 1) +
          Finsupp.single ((0 : Fin 2), (0 : Fin 2)) 1 by rw [Finsupp.single_add]; abel,
        coeff_mul_X_add, ih, Finsupp.single_add, coeff_mul_X_add, h0]
      simp only [Nat.add_right_cancel_iff]
      by_cases h1 : k = n
      · subst h1; simp
      · by_cases h2 : k = n + 1
        · subst h2; simp
        · simp [h1, h2]

/-- `δ_{n e₀} T = n δ_{n e₀} + (n + 1) δ_{(n+1) e₀}` in `Dist(G)`. -/
lemma conv_single_e₀ (n : ℕ) :
    conv (affine (R := R)) (Finsupp.single (Finsupp.single 0 n) 1) (Finsupp.single e₀ 1) =
      (n : R) • Finsupp.single (Finsupp.single 0 n) 1 +
        ((n + 1 : ℕ) : R) • Finsupp.single (Finsupp.single 0 (n + 1)) 1 := by
  classical
  ext K
  by_cases hK : K 1 = 0
  · obtain ⟨k, rfl⟩ : ∃ k, K = Finsupp.single 0 k :=
      ⟨K 0, by ext i; fin_cases i <;> simp [hK]⟩
    rw [conv_single_single_apply, pairIdx_single, powF_single_pow]
    refine (coeff_powF_axis n k).trans ?_
    simp only [Finsupp.add_apply, Finsupp.smul_apply, Finsupp.single_apply, smul_eq_mul,
      (Finsupp.single_injective (0 : Fin 2)).eq_iff]
    by_cases h1 : k = n
    · subst h1; simp
    · by_cases h2 : k = n + 1
      · subst h2; simp
      · simp [h1, h2, Ne.symm h1, Ne.symm h2]
  · have h := conv_eq_and_mem (affine_isOneGeometric (R := R))
      (single_mem_axisSub (R := R) (single_mem_axisIdx (0 : Fin 2) n))
      (single_mem_axisSub (R := R) (single_mem_axisIdx (0 : Fin 2) 1))
    have h2 := h.2
    rw [← h.1, axisSub, Finsupp.mem_supported'] at h2
    rw [h2 K fun hK' => hK (hK' 1 (by decide))]
    have h3 : ∀ m, Finsupp.single 0 m ≠ K := by
      rintro m rfl; simp at hK
    rw [Finsupp.add_apply, Finsupp.smul_apply, Finsupp.smul_apply, Finsupp.single_eq_of_ne (h3 _).symm,
      Finsupp.single_eq_of_ne (h3 _).symm, smul_zero, smul_zero, add_zero]

variable (p : ℕ) [hp : Fact p.Prime] [CharP R p]

/-- **`T^p = T`** in `Dist(G)` for the primitive letter `T` of the multiplicative axis. -/
theorem gen_pow_eq : gen (affine (R := R)) p (0, 0) ^ p = gen (affine (R := R)) p (0, 0) := by
  set T := gen (affine (R := R)) p (0, 0) with hT
  have hT' : T = ofDist affine (Finsupp.single e₀ 1) := by rw [hT, gen, pow_zero]
  have h : ∀ n, Polynomial.aeval T (descPochhammer R n) =
      ((n.factorial : ℕ) : R) • ofDist (affine (R := R)) (Finsupp.single (Finsupp.single 0 n) 1) := by
    intro n
    induction n with
    | zero =>
      rw [descPochhammer_zero, map_one, Nat.factorial_zero, Nat.cast_one, one_smul,
        Finsupp.single_zero]
      rfl
    | succ n ih =>
      have h1 : ofDist (affine (R := R)) (Finsupp.single (Finsupp.single 0 n) 1) * T =
          (n : R) • ofDist affine (Finsupp.single (Finsupp.single 0 n) 1) +
            ((n + 1 : ℕ) : R) • ofDist affine (Finsupp.single (Finsupp.single 0 (n + 1)) 1) := by
        rw [hT']; exact conv_single_e₀ n
      rw [descPochhammer_succ_right, map_mul, ih, map_sub, Polynomial.aeval_X, map_natCast, mul_sub,
        smul_mul_assoc, h1, smul_mul_assoc, ← nsmul_eq_mul', ← Nat.cast_smul_eq_nsmul R, ← smul_sub,
        add_sub_cancel_left, smul_smul, Nat.factorial_succ, mul_comm (n + 1), Nat.cast_mul]
  have h2 := h p
  rw [(CharP.cast_eq_zero_iff R p _).mpr (Nat.dvd_factorial hp.out.pos le_rfl), zero_smul,
    descPochhammer_prime, map_sub, map_pow, Polynomial.aeval_X] at h2
  exact sub_eq_zero.mp h2

/-- **`b T − T b = −b`** in `Dist(G)`. -/
theorem gen_commutator :
    gen (affine (R := R)) p (1, 0) * gen affine p (0, 0) -
      gen affine p (0, 0) * gen affine p (1, 0) = -gen (affine (R := R)) p (1, 0) := by
  classical
  have hmem := commutator_mem_filtLt (affine (R := R)) p (1, 0) (0, 0)
  have hb : ∀ x : Fin 2 × ℕ, x.2 = 0 → gen (affine (R := R)) p x =
      ofDist affine (Finsupp.single (Finsupp.single x.1 1) 1) := by
    intro x hx; rw [gen, hx, pow_zero]
  rw [hb _ rfl, hb _ rfl] at hmem ⊢
  change conv affine (Finsupp.single e₁ 1) (Finsupp.single e₀ 1) -
    conv affine (Finsupp.single e₀ 1) (Finsupp.single e₁ 1) = -(Finsupp.single e₁ (1 : R))
  change conv affine (Finsupp.single e₁ 1) (Finsupp.single e₀ 1) -
    conv affine (Finsupp.single e₀ 1) (Finsupp.single e₁ 1) ∈ _ at hmem
  rw [filtLt, Finsupp.mem_supported'] at hmem
  ext K
  by_cases hK : K.degree < 2
  · have hdeg : K 0 + K 1 < 2 := by
      rwa [Finsupp.degree_eq_sum, Fin.sum_univ_two] at hK
    have hcases : K = 0 ∨ K = e₀ ∨ K = e₁ := by
      have : (K 0 = 0 ∧ K 1 = 0) ∨ (K 0 = 1 ∧ K 1 = 0) ∨ (K 0 = 0 ∧ K 1 = 1) := by omega
      rcases this with ⟨h0, h1⟩ | ⟨h0, h1⟩ | ⟨h0, h1⟩
      · left; ext i; fin_cases i <;> simp [h0, h1]
      · right; left; ext i; fin_cases i <;> simp [h0, h1]
      · right; right; ext i; fin_cases i <;> simp [h0, h1]
    have e : ∀ s t : Fin 2 × Fin 2, (X s * X t : MvPowerSeries (Fin 2 × Fin 2) R) =
        monomial (Finsupp.single s 1 + Finsupp.single t 1) 1 := fun s t => by
      rw [X, X, monomial_mul_monomial, one_mul]
    have ne1 : ∀ s t u : Fin 2 × Fin 2,
        Finsupp.single s 1 + Finsupp.single t 1 ≠ Finsupp.single u 1 := fun s t u h => by
      have := congrArg Finsupp.degree h
      simp at this
    have ne0 : ∀ s t : Fin 2 × Fin 2,
        Finsupp.single s 1 + Finsupp.single t 1 ≠ 0 := fun s t h => by
      have := congrArg Finsupp.degree h
      simp at this
    rw [Finsupp.sub_apply, conv_single_single_apply, conv_single_single_apply, pairIdx_single,
      pairIdx_single, Finsupp.neg_apply]
    rcases hcases with rfl | rfl | rfl
    · simp [powF, coeff_one, ne0]
    · have a1 : Finsupp.single ((0 : Fin 2), (1 : Fin 2)) 1 + Finsupp.single ((1 : Fin 2), (0 : Fin 2)) 1
          ≠ Finsupp.single ((0 : Fin 2), (0 : Fin 2)) 1 + Finsupp.single ((1 : Fin 2), (0 : Fin 2)) 1 :=
        fun h => by have := congrArg (fun D => D ((0 : Fin 2), (1 : Fin 2))) h; simp at this
      have a2 : Finsupp.single ((0 : Fin 2), (0 : Fin 2)) 1 + Finsupp.single ((1 : Fin 2), (1 : Fin 2)) 1
          ≠ Finsupp.single ((0 : Fin 2), (0 : Fin 2)) 1 + Finsupp.single ((1 : Fin 2), (0 : Fin 2)) 1 :=
        fun h => by have := congrArg (fun D => D ((1 : Fin 2), (1 : Fin 2))) h; simp at this
      rw [powF_single_pow, pow_one]
      change coeff _ (X (0, 0) + X (1, 0) + X (0, 0) * X (1, 0)) -
        coeff _ (X (0, 0) + X (1, 0) + X (0, 0) * X (1, 0)) = _
      simp [e, coeff_X, coeff_monomial, ne1, a1, a2, Finsupp.single_left_inj]
    · have a1 : Finsupp.single ((0 : Fin 2), (1 : Fin 2)) 1 + Finsupp.single ((1 : Fin 2), (0 : Fin 2)) 1
          ≠ Finsupp.single ((0 : Fin 2), (0 : Fin 2)) 1 + Finsupp.single ((1 : Fin 2), (1 : Fin 2)) 1 :=
        fun h => by have := congrArg (fun D => D ((0 : Fin 2), (1 : Fin 2))) h; simp at this
      rw [powF_single_pow, pow_one]
      change coeff _ (X (0, 1) + X (1, 1) + X (0, 0) * X (1, 1)) -
        coeff _ (X (0, 1) + X (1, 1) + X (0, 0) * X (1, 1)) = _
      simp [e, coeff_X, coeff_monomial, ne1, a1]
  · refine (hmem K (by simpa using hK)).trans ?_
    rw [Finsupp.neg_apply, Finsupp.single_eq_of_ne, neg_zero]
    rintro rfl
    simp at hK

/-! ### Torsion in `B_λ` -/

variable [Nontrivial R]

lemma toMA_smul_gen (r : R) (x : Fin 2 × ℕ) :
    DistPresentationFull.toMA (affine (R := R)) p (r • gen affine p x : DistConvAlg affine) =
      r • ofW [x] := by
  have hw : word p (idx p [x]) = [x] :=
    word_idx hp.out.one_lt (List.pairwise_singleton _ _) fun η =>
      lt_of_le_of_lt (List.count_le_length) (by simpa using hp.out.one_lt)
  have hb : mbasis (affine (R := R)) p (idx p [x]) = gen (affine (R := R)) p x := by
    have h1 := (evalMA_word (affine (R := R)) p (idx p [x])).symm
    rw [hw, evalMA_ofW, List.map_singleton, List.prod_singleton] at h1
    exact (mbasis_apply _ p _).trans h1
  rw [DistPresentationFull.toMA]
  change ((mbasis (affine (R := R)) p).repr (r • (gen affine p x : Dist R (Fin 2)))).sum _ = _
  rw [← hb, map_smul, Module.Basis.repr_self, Finsupp.smul_single, smul_eq_mul, mul_one,
    Finsupp.sum_single_index (h := fun J (c : R) => c • (ofW (word p J) : MA (Fin 2 × ℕ) R))
      (zero_smul _ _), hw]

local notation "λₛ" => (PowerSeries.X : PowerSeries R)

lemma ofW_replicate {X : Type*} [DecidableEq X] {S : Type*} [CommRing S] (x : X) (n : ℕ) :
    (ofW (List.replicate n x) : MA X S) = ofW [x] ^ n := by
  induction n with
  | zero => rw [pow_zero, List.replicate_zero, ofW_nil]
  | succ n ih => rw [List.replicate_succ, ← List.singleton_append, ofW_append, ih, pow_succ']

/-- A letter in `B_λ`. -/
abbrev letter (x : Fin 2 × ℕ) : BLam (affine (R := R)) p := qF (PowerSeries R) affine p λₛ (ofW [x])

lemma letter_pow : letter (R := R) p (0, 0) ^ p = letter p (0, 0) := by
  have h := RingQuot.mkAlgHom_rel (PowerSeries R)
    (DistPresentationData.PresRel.pow (P := famData (PowerSeries R) (affine (R := R)) p λₛ) (0, 0))
  have h1 : (famData (PowerSeries R) (affine (R := R)) p λₛ).Fpow (0, 0) = ofW [(0, 0)] := by
    change extMA _ (DistPresentationFull.toMA affine p (gen affine p (0, 0) ^ p)) = _
    rw [gen_pow_eq, ← one_smul R (gen affine p (0, 0)), toMA_smul_gen, one_smul, extMA_ofW]
  rw [h1] at h
  rw [letter, ← map_pow, ← ofW_replicate]
  exact h

lemma letter_mul : letter (R := R) p (1, 0) * letter p (0, 0) =
    (letter p (0, 0) - algebraMap (PowerSeries R) _ λₛ) * letter p (1, 0) := by
  have h := RingQuot.mkAlgHom_rel (PowerSeries R)
    (DistPresentationData.PresRel.comm (P := famData (PowerSeries R) (affine (R := R)) p λₛ)
      (1, 0) (0, 0) (Prod.Lex.toLex_lt_toLex.mpr (Or.inl Fin.zero_lt_one)))
  have h1 : (famData (PowerSeries R) (affine (R := R)) p λₛ).πtilde (1, 0) (0, 0) =
      λₛ • ((-1 : R) • ofW [(1, 0)]) := by
    change λₛ • extMA _ (DistPresentationFull.toMA affine p _) = _
    rw [gen_commutator, ← neg_one_smul R (gen affine p (1, 0)), toMA_smul_gen, map_smul, extMA_ofW]
  rw [h1, map_add, map_smul, neg_one_smul, map_neg, smul_neg] at h
  rw [sub_mul, ← Algebra.smul_def, sub_eq_add_neg, ← map_mul, ← map_mul, ← ofW_append,
    ← ofW_append]
  exact h

/-- The `λ`-torsion of `B_λ`: `λ (1 − λ^{p−1}) b = 0`. -/
theorem affine_torsion :
    λₛ • ((1 - λₛ ^ (p - 1)) • letter (R := R) p (1, 0)) = 0 := by
  set b := letter (R := R) p (1, 0)
  set T := letter (R := R) p (0, 0)
  set l := algebraMap (PowerSeries R) (BLam (affine (R := R)) p) λₛ with hl
  have hcomm : Commute T l := (Algebra.commutes _ _).symm
  have h1 : ∀ n, b * T ^ n = (T - l) ^ n * b := by
    intro n
    induction n with
    | zero => simp
    | succ n ih => rw [pow_succ, ← mul_assoc, ih, mul_assoc, letter_mul, ← mul_assoc, ← pow_succ]
  haveI : CharP (PowerSeries R) p := charP_of_injective_algebraMap
    (by rw [PowerSeries.algebraMap_eq]; exact PowerSeries.C_injective) p
  have h2 : (T - l) ^ p = T ^ p - l ^ p := by
    have h := sub_pow_char (p := p) (Polynomial.X : Polynomial (PowerSeries R)) (Polynomial.C λₛ)
    have h' := congrArg (Polynomial.aeval T) h
    simpa only [map_sub, map_pow, Polynomial.aeval_X, Polynomial.aeval_C] using h'
  have h3 := h1 p
  rw [h2, letter_pow, letter_mul, sub_mul, sub_mul, sub_right_inj] at h3
  rw [smul_smul, mul_sub, mul_one, ← pow_succ', Nat.sub_add_cancel hp.out.pos, sub_smul,
    Algebra.smul_def, Algebra.smul_def, map_pow, h3, sub_self]

/-- `(1 − λ^{p−1}) b` does not lie in `λ B_λ`. -/
theorem affine_torsion_not_mem :
    ¬ ∃ c, (1 - λₛ ^ (p - 1)) • letter (R := R) p (1, 0) = λₛ • c := by
  intro h
  have hq := ((famWeakDeformation p (affine_isOneGeometric (R := R)) conv_mulAdd_comm).ker_q _).mpr h
  have hq' : famToCx affine p λₛ (modLam R) modLam_X
      ((1 - λₛ ^ (p - 1)) • letter (R := R) p (1, 0)) = 0 := hq
  have h1 : modLam R (1 - λₛ ^ (p - 1)) = 1 := by
    rw [map_sub, map_one, map_pow, modLam_X, zero_pow (Nat.sub_ne_zero_of_lt hp.out.one_lt),
      sub_zero]
  rw [famToCx, famEval_smul, h1, one_smul] at hq'
  have h2 := famToCx_qF_ofW affine p λₛ (modLam R) modLam_X [(1, 0)]
  rw [famToCx, hq', cnt_cons, cnt_nil, add_zero, cmon_eq_basis p (affine_isOneGeometric (R := R))
    conv_mulAdd_comm (single_lt_prime p _)] at h2
  exact (cxBasis p (affine_isOneGeometric (R := R)) conv_mulAdd_comm).ne_zero _ h2.symm

/-- **The hypothesis of Proposition 6.2.9 (3) can fail.** For the affine group over a nontrivial
ring of characteristic `p`, no bilinear map on `C_x` is the first order data of `B_λ`. -/
theorem affine_not_exists_data :
    ¬ ∃ π, IsWeakDeformationData
      (famWeakDeformation p (affine_isOneGeometric (R := R)) conv_mulAdd_comm) π := by
  rw [exists_isWeakDeformationData_iff]
  intro h
  exact affine_torsion_not_mem p
    (((famWeakDeformation p (affine_isOneGeometric (R := R)) conv_mulAdd_comm).ker_q _).mp
      (h _ (affine_torsion p)))

end Power

end

end Leitner2005.Thesis.DistAffineTorsion
