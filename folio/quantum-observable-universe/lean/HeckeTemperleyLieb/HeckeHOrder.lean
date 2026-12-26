import HeckeTemperleyLieb.PresTwBasis
import HeckeTemperleyLieb.HeckeMatsumoto

/-!
# QOU.IwahoriHecke.HOrder — the `h`-adic order on `H_{N+1}` over `ℤ[h]`

Work in `HZ N = Pres N h 1` over `ℤ[h]`: generators `σ₀, …, σ_{N−1}` with `σᵢ² = h σᵢ + 1`,
the braid relations and far commutation. By `QOU.IwahoriHecke.PresTwBasis.twBasis` it is free
over `ℤ[h]` on the `T_w`, `w ∈ S_{N+1}`. (With `h = q − q⁻¹` this is `H_{N+1}(q)` written in
the single parameter `h`.)

## Contents

* `eps`: the specialisation `h ↦ 0`, `σᵢ ↦ sᵢ`, onto the group ring `ℤ[S_{N+1}]`, with
  `eps (T_w) = w` (`eps_Tw`).
* `eps_eq_zero_iff`: **the kernel of `eps` is `h · HZ N`.** So `eps x` is the reduction of `x`
  modulo `h`, and an element is divisible by `h` exactly when its classical shadow vanishes.
* `HasHOrder x n E`: `x = hⁿ E` with `eps E ≠ 0`, i.e. `x` has `h`-adic order exactly `n` and
  leading symbol `eps E`. The order is unique (`HasHOrder.order_eq`) and `x` is not divisible by
  `h^{n+1}` (`HasHOrder.not_dvd`).
* `hasHOrder_mul_iff`: **the order of a product is the sum of the orders iff the leading
  symbols multiply to a nonzero element of `ℤ[S_{N+1}]`.** This is the statement the
  connected-`h`-order computations (PR 14068) use, now on the Hecke algebra itself rather than
  in an abstract ring with a central `h`.
* The generator departures: `σᵢ⁻¹ = σᵢ − h` (`pgen_mul_sub_hh`), and the departures of
  `σᵢ⁻¹`, `σᵢσⱼ⁻¹`, `σᵢ²` and `σᵢ⁴` from their classical sections all have `h`-order exactly one,
  with the leading symbols computed (`departure_inv`, `departure_mul_inv`, `departure_sq`,
  `departure_pow_four`).

No measured value enters; everything is over `ℤ[h]`.

-- Ref: [humphreys1990] §7.4, [geckpfeiffer2000] §4.4 (the specialisation `q ↦ 1`).
-/

namespace QOU.IwahoriHecke.HOrder

open QOU.IwahoriHecke.PresTwBasis QOU.IwahoriHecke.JonesNormalForm QOU.SchurWeyl
  QOU.SchurWeyl.HeckeCoset Polynomial Equiv

variable (N : ℕ)

/-- `H_{N+1}` over `ℤ[h]`, presented by `σᵢ² = h σᵢ + 1`, braid and far commutation. -/
abbrev HZ := Pres (R := ℤ[X]) N (X : ℤ[X]) 1

/-- The element `h` of `HZ N`. -/
noncomputable abbrev hh : HZ N := algebraMap ℤ[X] (HZ N) X

theorem hh_central (x : HZ N) : hh N * x = x * hh N := Algebra.commutes _ _

/-- The quadratic relation in the form `σ² = 1 + h σ`. -/
theorem pgen_sq {i : ℕ} (hi : i < N) :
    pgen N (X : ℤ[X]) 1 i * pgen N X 1 i = 1 + hh N * pgen N X 1 i := by
  rw [(pres_heckeFamily N (X : ℤ[X]) 1).quad i hi, one_smul, Algebra.smul_def, add_comm]

/-- **`σᵢ⁻¹ = σᵢ − h`.** -/
theorem pgen_mul_sub_hh {i : ℕ} (hi : i < N) :
    pgen N (X : ℤ[X]) 1 i * (pgen N X 1 i - hh N) = 1 ∧
      (pgen N (X : ℤ[X]) 1 i - hh N) * pgen N X 1 i = 1 := by
  constructor
  · rw [mul_sub, pgen_sq N hi, ← hh_central]; abel
  · rw [sub_mul, pgen_sq N hi]; abel

/-! ## The specialisation `h ↦ 0` -/

/-- The group ring `ℤ[S_{N+1}]`. -/
abbrev Cl := MonoidAlgebra ℤ (Perm (Fin (N + 1)))

/-- `ℤ[h]` acts on `ℤ[S_{N+1}]` through `h ↦ 0`. -/
noncomputable def algCl : Algebra ℤ[X] (Cl N) := Algebra.compHom _ (evalRingHom 0)

attribute [local instance] algCl

theorem smul_cl (c : ℤ[X]) (y : Cl N) : c • y = (c.eval 0) • y := rfl

theorem X_smul_cl (y : Cl N) : (X : ℤ[X]) • y = 0 := by
  rw [smul_cl, eval_X, zero_smul]

/-- The classical generators `sᵢ`, extended by `0`. -/
noncomputable def clGen (i : ℕ) : Cl N :=
  if h : i < N then MonoidAlgebra.of ℤ _ (adjT (⟨i, h⟩ : Fin N)) else 0

theorem clGen_of_lt {i : ℕ} (h : i < N) : clGen N i = MonoidAlgebra.of ℤ _ (adjT ⟨i, h⟩) := by
  simp [clGen, h]

theorem cl_heckeFamily : HeckeFamily N (X : ℤ[X]) 1 (clGen N) where
  quad i hi := by
    rw [clGen_of_lt N hi, ← map_mul, adjT_mul_self, X_smul_cl, one_smul, zero_add, map_one]
  braid i hi := by
    rw [clGen_of_lt N (show i < N by omega), clGen_of_lt N hi]
    simp only [← map_mul]
    exact congrArg _ (adjT_braid (⟨i, by omega⟩ : Fin N) hi)
  comm i j hij hj := by
    rw [clGen_of_lt N (show i < N by omega), clGen_of_lt N hj, ← map_mul, ← map_mul]
    exact congrArg _ (adjT_commute (⟨j, hj⟩ : Fin N) ⟨i, by omega⟩ hij).symm

/-- **The specialisation `h ↦ 0`**, `σᵢ ↦ sᵢ`, onto `ℤ[S_{N+1}]`. -/
noncomputable def eps : HZ N →ₐ[ℤ[X]] Cl N := lift (cl_heckeFamily N)

theorem eps_pgen {i : ℕ} (hi : i < N) : eps N (pgen N (X : ℤ[X]) 1 i) = clGen N i :=
  lift_pgen _ hi

theorem eps_hh : eps N (hh N) = 0 := by
  rw [AlgHom.commutes, Algebra.algebraMap_eq_smul_one, X_smul_cl]

theorem eps_prod (u : List (Fin N)) :
    eps N ((u.map fun i : Fin N => pgen N (X : ℤ[X]) 1 i).prod)
      = MonoidAlgebra.of ℤ _ ((u.map adjT).prod) := by
  rw [map_list_prod, map_list_prod, List.map_map, List.map_map]
  congr 1
  refine List.map_congr_left fun i _ => ?_
  simp only [Function.comp_apply, eps_pgen N i.isLt, clGen_of_lt N i.isLt]

/-- **`eps (T_w) = w`.** -/
theorem eps_Tw (w : Perm (Fin (N + 1))) :
    eps N (Tw N (X : ℤ[X]) 1 w) = MonoidAlgebra.of ℤ _ w := by
  rw [Tw, eps_prod, stdWord_prod_eq]

/-- The coefficient of `w` in `eps x` is the constant term of the `T_w`-coefficient of `x`. -/
theorem eps_apply (x : HZ N) (w : Perm (Fin (N + 1))) :
    (eps N x).coeff w = ((twBasis N (X : ℤ[X]) 1).repr x w).eval 0 := by
  conv_lhs => rw [← (twBasis N (X : ℤ[X]) 1).sum_repr x]
  rw [map_sum, MonoidAlgebra.coeff_sum, Finsupp.finset_sum_apply]
  simp only [map_smul, twBasis_apply, eps_Tw, smul_cl, MonoidAlgebra.of_apply]
  rw [Finset.sum_eq_single w (fun v _ hv => by simp [hv])
    (by simp)]
  simp

/-- **The kernel of the specialisation is `h · HZ N`**: `eps x = 0` iff `x = h • y`. -/
theorem eps_eq_zero_iff (x : HZ N) : eps N x = 0 ↔ ∃ y, x = (X : ℤ[X]) • y := by
  constructor
  · intro hx
    set B := twBasis N (X : ℤ[X]) 1
    have hdvd : ∀ w, (X : ℤ[X]) ∣ B.repr x w := fun w => by
      rw [X_dvd_iff, coeff_zero_eq_eval_zero, ← eps_apply, hx, MonoidAlgebra.coeff_zero, Finsupp.zero_apply]
    choose d hd using hdvd
    refine ⟨∑ w, d w • B w, ?_⟩
    conv_lhs => rw [← B.sum_repr x]
    rw [Finset.smul_sum]
    refine Finset.sum_congr rfl fun w _ => ?_
    rw [hd w, mul_smul]
  · rintro ⟨y, rfl⟩
    rw [map_smul, X_smul_cl]

/-! ## The `h`-adic order -/

/-- `HZ N` is free over `ℤ[h]`, so scalar multiplication by a nonzero polynomial is injective. -/
theorem smul_left_injective {c : ℤ[X]} (hc : c ≠ 0) {y z : HZ N} (h : c • y = c • z) :
    y = z := by
  haveI := Module.Free.of_basis (twBasis N (X : ℤ[X]) 1)
  exact smul_right_injective (HZ N) hc h

/-- `x` has `h`-adic order exactly `n` with leading symbol `eps E`. -/
def HasHOrder (x : HZ N) (n : ℕ) (E : HZ N) : Prop :=
  x = ((X : ℤ[X]) ^ n) • E ∧ eps N E ≠ 0

variable {N}

/-- An element of order exactly `n` is not divisible by `h^{n+1}`. -/
theorem HasHOrder.not_dvd {x E : HZ N} {n : ℕ} (hx : HasHOrder N x n E) :
    ¬ ∃ y, x = ((X : ℤ[X]) ^ (n + 1)) • y := by
  rintro ⟨y, hy⟩
  have h1 : ((X : ℤ[X]) ^ n) • E = ((X : ℤ[X]) ^ n) • ((X : ℤ[X]) • y) := by
    rw [← hx.1, hy, pow_succ, mul_smul]
  have h2 := smul_left_injective N (pow_ne_zero n X_ne_zero) h1
  exact hx.2 ((eps_eq_zero_iff N E).mpr ⟨y, h2⟩)

/-- **The `h`-order is well defined, and so is the leading symbol.** -/
theorem HasHOrder.order_eq {x E F : HZ N} {n m : ℕ} (hE : HasHOrder N x n E)
    (hF : HasHOrder N x m F) : n = m ∧ eps N E = eps N F := by
  have key : ∀ {n m : ℕ} {E F : HZ N}, HasHOrder N x n E → HasHOrder N x m F → ¬ n < m := by
    intro n m E F hE hF hlt
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt hlt
    apply hE.not_dvd
    refine ⟨((X : ℤ[X]) ^ k) • F, ?_⟩
    rw [hF.1, ← mul_smul, ← pow_add]
    ring_nf
  have hnm : n = m := by
    rcases lt_trichotomy n m with h | h | h
    · exact absurd h (key hE hF)
    · exact h
    · exact absurd h (key hF hE)
  subst hnm
  refine ⟨rfl, ?_⟩
  rw [smul_left_injective N (pow_ne_zero n X_ne_zero) (hE.1.symm.trans hF.1)]

/-- Products of `h`-powers: `(hᵛ E)(hᵘ F) = h^{v+u} (E F)`. -/
theorem pow_smul_mul_pow_smul (v u : ℕ) (E F : HZ N) :
    (((X : ℤ[X]) ^ v) • E) * (((X : ℤ[X]) ^ u) • F) = ((X : ℤ[X]) ^ (v + u)) • (E * F) := by
  rw [smul_mul_smul_comm, pow_add]

/-- **The `h`-order of a product is the sum of the orders exactly when the leading symbols
multiply to a nonzero element of `ℤ[S_{N+1}]`.** Otherwise the order is strictly larger. -/
theorem hasHOrder_mul_iff {x y E F : HZ N} {v u : ℕ} (hx : x = ((X : ℤ[X]) ^ v) • E)
    (hy : y = ((X : ℤ[X]) ^ u) • F) :
    HasHOrder N (x * y) (v + u) (E * F) ↔ eps N E * eps N F ≠ 0 := by
  rw [HasHOrder, hx, hy, pow_smul_mul_pow_smul, map_mul]
  simp

/-- When the leading symbols multiply to zero, the product is divisible by `h^{v+u+1}`. -/
theorem dvd_of_symbol_mul_eq_zero {x y E F : HZ N} {v u : ℕ} (hx : x = ((X : ℤ[X]) ^ v) • E)
    (hy : y = ((X : ℤ[X]) ^ u) • F) (h0 : eps N E * eps N F = 0) :
    ∃ z, x * y = ((X : ℤ[X]) ^ (v + u + 1)) • z := by
  obtain ⟨z, hz⟩ := (eps_eq_zero_iff N (E * F)).mp (by rw [map_mul, h0])
  refine ⟨z, ?_⟩
  rw [hx, hy, pow_smul_mul_pow_smul, hz, ← mul_smul, ← pow_succ]

/-! ## Generator departures -/

variable (N)

theorem eps_inv (i : ℕ) :
    eps N (pgen N (X : ℤ[X]) 1 i - hh N) = eps N (pgen N X 1 i) := by
  rw [map_sub, eps_hh, sub_zero]

theorem of_ne_zero (w : Perm (Fin (N + 1))) : MonoidAlgebra.of ℤ _ w ≠ (0 : Cl N) := by
  rw [MonoidAlgebra.of_apply]
  exact MonoidAlgebra.single_ne_zero.mpr one_ne_zero

/-- The departure of `σᵢ⁻¹` from its classical section `σᵢ` is `−h`: order one, symbol `−1`. -/
theorem departure_inv (i : ℕ) :
    HasHOrder N ((pgen N (X : ℤ[X]) 1 i - hh N) - pgen N X 1 i) 1 (-1) := by
  refine ⟨?_, ?_⟩
  · rw [pow_one, smul_neg, Algebra.smul_def, mul_one]; abel
  · rw [map_neg, map_one]
    exact neg_ne_zero.mpr one_ne_zero

/-- The departure of `σᵢσⱼ⁻¹` from `σᵢσⱼ` is `−h σᵢ`: order one, symbol `−sᵢ`. -/
theorem departure_mul_inv {i : ℕ} (j : ℕ) (hi : i < N) :
    HasHOrder N (pgen N (X : ℤ[X]) 1 i * (pgen N X 1 j - hh N) - pgen N X 1 i * pgen N X 1 j) 1
      (-pgen N X 1 i) := by
  refine ⟨?_, ?_⟩
  · rw [pow_one, smul_neg, Algebra.smul_def]
    show _ = -(hh N * _)
    rw [mul_sub, hh_central]; abel
  · rw [map_neg, eps_pgen N hi, clGen_of_lt N hi]
    exact neg_ne_zero.mpr (of_ne_zero N _)

/-- `σᵢ² − 1 = h σᵢ`: order one, symbol `sᵢ`. -/
theorem departure_sq {i : ℕ} (hi : i < N) :
    HasHOrder N (pgen N (X : ℤ[X]) 1 i * pgen N X 1 i - 1) 1 (pgen N X 1 i) := by
  refine ⟨?_, ?_⟩
  · rw [pgen_sq N hi, pow_one, Algebra.smul_def]; abel
  · rw [eps_pgen N hi, clGen_of_lt N hi]; exact of_ne_zero N _

/-- `σᵢ⁴ − 1 = h (2σᵢ + h + h²σᵢ)`: order one, symbol `2 sᵢ`. -/
theorem departure_pow_four {i : ℕ} (hi : i < N) :
    HasHOrder N (pgen N (X : ℤ[X]) 1 i ^ 4 - 1) 1
      (pgen N X 1 i + pgen N X 1 i + hh N + hh N * hh N * pgen N X 1 i) := by
  refine ⟨?_, ?_⟩
  · have hq := pgen_sq N hi
    have hc := hh_central N (pgen N X 1 i)
    rw [pow_one, Algebra.smul_def]
    have e : pgen N (X : ℤ[X]) 1 i ^ 4 = (1 + hh N * pgen N X 1 i) * (1 + hh N * pgen N X 1 i) := by
      rw [← hq, pow_succ, pow_succ, pow_succ, pow_one]; noncomm_ring
    rw [e]
    have e2 : hh N * pgen N (X : ℤ[X]) 1 i * (hh N * pgen N X 1 i)
        = hh N * hh N * (pgen N X 1 i * pgen N X 1 i) := by
      rw [mul_assoc, ← mul_assoc (pgen N X 1 i), ← hc, mul_assoc, mul_assoc]
    have e1 : (1 + hh N * pgen N (X : ℤ[X]) 1 i) * (1 + hh N * pgen N X 1 i)
        = 1 + hh N * pgen N X 1 i + hh N * pgen N X 1 i
          + hh N * pgen N X 1 i * (hh N * pgen N X 1 i) := by noncomm_ring
    rw [e1, e2, hq]
    show _ = algebraMap ℤ[X] (HZ N) X * _
    noncomm_ring
  · rw [map_add, map_add, map_add, map_mul, map_mul, eps_hh, eps_pgen N hi, clGen_of_lt N hi]
    simp only [zero_mul, add_zero]
    intro h
    have := congrArg (fun f : Cl N => f.coeff (adjT (⟨i, hi⟩ : Fin N))) h
    simp [MonoidAlgebra.of_apply] at this

/-- **A positive reduced word has departure zero**: it equals its classical section `T_w`
(Matsumoto, `prod_pgen_of_reduced`), and `eps` sends it to `w`. -/
theorem eps_reduced_word (u : List (Fin N)) (hu : u.length = ninv ((u.map adjT).prod)) :
    eps N ((u.map fun i : Fin N => pgen N (X : ℤ[X]) 1 i).prod)
      = MonoidAlgebra.of ℤ _ ((u.map adjT).prod) := by
  rw [prod_pgen_of_reduced N X 1 u hu, eps_Tw]

/-- A letter of a signed braid word: `σᵢ` for `true`, `σᵢ⁻¹ = σᵢ − h` for `false`. -/
noncomputable def letter (l : Fin N × Bool) : HZ N :=
  if l.2 then pgen N (X : ℤ[X]) 1 l.1 else pgen N X 1 l.1 - hh N

/-- **Every signed word departs from its classical section by a multiple of `h`.** The
classical section replaces each `σᵢ⁻¹` by `σᵢ`; the two have the same image under `eps`, so their
difference lies in `h · HZ N` (order at least one). -/
theorem signed_word_departure (u : List (Fin N × Bool)) :
    ∃ y, (u.map (letter N)).prod - (u.map fun l => pgen N (X : ℤ[X]) 1 l.1).prod
      = (X : ℤ[X]) • y := by
  rw [← eps_eq_zero_iff, map_sub, sub_eq_zero, map_list_prod, map_list_prod, List.map_map,
    List.map_map]
  congr 1
  refine List.map_congr_left fun l _ => ?_
  simp only [Function.comp_apply, letter]
  split_ifs
  · rfl
  · exact eps_inv N l.1

/-! ## Coefficient of `T_1` (bridge for the `H₃` hook element, PR 14113) -/

section TOne

variable {S : Type*} [CommRing S] (q qi : S)

/-- The `T_1`-coefficient of a nonempty positive reduced word is `0`; of the empty word, `1`. -/
theorem repr_reduced_word_one (m : ℕ) (u : List (Fin m))
    (hu : u.length = ninv ((u.map adjT).prod)) :
    (HeckeCoset.stdBasisAny q qi m).repr ((u.map (Hecke.σ S q qi m)).prod) 1
      = if u = [] then 1 else 0 := by
  rw [prod_σ_of_reduced m u hu, ← HeckeCoset.stdBasisAny_apply, Module.Basis.repr_self,
    Finsupp.single_apply]
  congr 1
  apply propext
  constructor
  · intro h
    rw [h, ninv_one] at hu
    exact List.length_eq_zero_iff.mp hu
  · rintro rfl; rfl

/-- **In `H₃`, the `T_1`-coefficient of `c₀ + c₁ a + c₂ b + c₃ ab + c₄ ba + c₅ aba` is `c₀`**
(`a = σ₀`, `b = σ₁`). Expanding the hook element `K` of PR 14113 in this form gives its
`T_1`-coefficient `pSym·pAlt − pAlt − pSym`, so `K ≠ 0` in `H₃` itself whenever that scalar is
nonzero. -/
theorem H3_repr_one [Nontrivial S] (c₀ c₁ c₂ c₃ c₄ c₅ : S) :
    let a := Hecke.σ S q qi 2 0
    let b := Hecke.σ S q qi 2 1
    (HeckeCoset.stdBasisAny q qi 2).repr
        (c₀ • 1 + c₁ • a + c₂ • b + c₃ • (a * b) + c₄ • (b * a) + c₅ • (a * b * a)) 1 = c₀ := by
  intro a b
  have w0 := repr_reduced_word_one q qi 2 [] (by decide)
  have w1 := repr_reduced_word_one q qi 2 [0] (by decide)
  have w2 := repr_reduced_word_one q qi 2 [1] (by decide)
  have w3 := repr_reduced_word_one q qi 2 [0, 1] (by decide)
  have w4 := repr_reduced_word_one q qi 2 [1, 0] (by decide)
  have w5 := repr_reduced_word_one q qi 2 [0, 1, 0] (by decide)
  simp only [List.map_nil, List.map_cons, List.prod_nil, List.prod_cons, mul_one,
    reduceIte, List.cons_ne_nil] at w0 w1 w2 w3 w4 w5
  rw [← mul_assoc] at w5
  simp only [map_add, map_smul, Finsupp.add_apply, Finsupp.smul_apply, smul_eq_mul, a, b,
    w0, w1, w2, w3, w4, w5]
  ring

end TOne

end QOU.IwahoriHecke.HOrder
