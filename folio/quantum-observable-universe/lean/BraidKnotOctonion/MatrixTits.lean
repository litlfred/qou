import BraidKnotOctonion.MatrixFock
import MathlibExt.TruncatedExpLog
import Mathlib.LinearAlgebra.Pi

/-!
# The Tits lift of a transposition on polynomials in a matrix

Let `x` be an operator on a module over a `ℚ`-algebra. `ExpAt x f g` says that the series `exp(x) f` is a finite sum, with value `g`.

* `ExpAt.mul`: if `[x, X] = Y` and `[x, Y] = 0`, then `exp(x) X f = (X + Y) exp(x) f`.
* **`tits_mon`**: for columns `a ≠ b`, `exp(x_{ab}) exp(−x_{ba}) exp(x_{ab})` carries `x^M` to `(−1)^d x^{M'}`, with `d` the degree of the
  column `a` in `x^M` and `M'` the matrix `M` with the columns `a`, `b` exchanged (`titsM`).

*Proof.* The operator carries `x_{pa} f` to `−x_{pb}` and `x_{pb} f` to `x_{pa}` times the image of `f`, by `ExpAt.mul`, and it fixes `1`. ∎

Base ring: any commutative `ℚ`-algebra.

-- Ref: [toledano-laredo2000] §2, §3.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MatrixFock

open Finset

section Exp

variable {R V : Type*} [CommRing R] [Algebra ℚ R] [AddCommGroup V] [Module R V]

/-- The first `N` terms of the exponential series. -/
noncomputable abbrev expSum (x : Module.End R V) (N : ℕ) : Module.End R V := TruncExpLog.expSum R N x

theorem expSum_eq (x : Module.End R V) (N : ℕ) : expSum x N = ∑ r ∈ range N, TruncExpLog.dpOne R r • x ^ r := rfl

/-- The series `exp(x) f` is a finite sum with value `g`. -/
def ExpAt (x : Module.End R V) (f g : V) : Prop := ∃ N₀, ∀ N, N₀ ≤ N → expSum x N f = g

theorem ExpAt.add {x : Module.End R V} {f g f' g' : V} (h : ExpAt x f g) (h' : ExpAt x f' g') : ExpAt x (f + f') (g + g') := by
  obtain ⟨N, h⟩ := h
  obtain ⟨N', h'⟩ := h'
  exact ⟨max N N', fun K hK => by rw [map_add, h K (le_of_max_le_left hK), h' K (le_of_max_le_right hK)]⟩

theorem ExpAt.smul {x : Module.End R V} {f g : V} (h : ExpAt x f g) (c : R) : ExpAt x (c • f) (c • g) := by
  obtain ⟨N, h⟩ := h
  exact ⟨N, fun K hK => by rw [map_smul, h K hK]⟩

theorem ExpAt.of_eq_zero {x : Module.End R V} {f : V} (h : x f = 0) : ExpAt x f f := ⟨1, fun N hN => by
  rw [expSum_eq, LinearMap.sum_apply, sum_eq_single_of_mem 0 (mem_range.2 (by omega))]
  · simp
  · intro r _ hr
    obtain ⟨r, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hr
    rw [LinearMap.smul_apply, Nat.succ_eq_add_one, pow_succ, Module.End.mul_apply, h, map_zero, smul_zero]⟩

omit [Algebra ℚ R] in
theorem pow_mul_of_bracket {x X Y : Module.End R V} (h1 : x * X = X * x + Y) (h2 : x * Y = Y * x) :
    ∀ r : ℕ, x ^ (r + 1) * X = X * x ^ (r + 1) + ((r + 1 : ℕ) : R) • (Y * x ^ r)
  | 0 => by rw [zero_add, pow_one, h1, Nat.cast_one, one_smul, pow_zero, mul_one]
  | r + 1 => by
    have h3 : x * (Y * x ^ r) = Y * x ^ (r + 1) := by rw [← mul_assoc, h2, mul_assoc, ← pow_succ']
    rw [pow_succ' x (r + 1), mul_assoc, pow_mul_of_bracket h1 h2 r, mul_add, ← mul_assoc, h1, add_mul, mul_assoc,
      mul_smul_comm, h3, add_assoc, Nat.cast_succ (r + 1), add_smul, one_smul, add_comm (Y * x ^ (r + 1))]

theorem expSum_mul {x X Y : Module.End R V} (h1 : x * X = X * x + Y) (h2 : x * Y = Y * x) (N : ℕ) :
    expSum x (N + 1) * X = X * expSum x (N + 1) + Y * expSum x N := by
  rw [expSum_eq, sum_range_succ', expSum_eq, add_mul, sum_mul, mul_add, mul_sum, mul_sum,
    add_right_comm, ← sum_add_distrib]
  congr 1
  · refine sum_congr rfl fun r _ => ?_
    rw [smul_mul_assoc, pow_mul_of_bracket h1 h2, smul_add, mul_smul_comm, mul_smul_comm, smul_smul]
    congr 2
    rw [mul_comm]; push_cast; exact TruncExpLog.succ_mul_dpOne r
  · rw [pow_zero, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]

/-- `exp(x) X f = (X + Y) exp(x) f`, if `[x, X] = Y` commutes with `x`. -/
theorem ExpAt.mul {x X Y : Module.End R V} (h1 : x * X = X * x + Y) (h2 : x * Y = Y * x) {f g : V} (h : ExpAt x f g) :
    ExpAt x (X f) (X g + Y g) := by
  obtain ⟨N, h⟩ := h
  refine ⟨N + 1, fun K hK => ?_⟩
  obtain ⟨K, rfl⟩ : ∃ K', K = K' + 1 := ⟨K - 1, by omega⟩
  have := LinearMap.congr_fun (expSum_mul h1 h2 K) f
  rw [LinearMap.add_apply, Module.End.mul_apply, Module.End.mul_apply, Module.End.mul_apply, h _ (by omega), h _ (by omega)] at this
  exact this

end Exp

variable {R : Type*} [CommRing R] {m n : ℕ}

theorem mE_mX (a b c : Fin (m + 1)) (p : Fin (n + 1)) :
    mE R m n a b * mX R m n p c = mX R m n p c * mE R m n a b + if b = c then mX R m n p a else 0 := by
  have h := matrixWeyl (R := R) (m := m) (n := n)
  have e : ∀ q, mX R m n q a * mD R m n q b * mX R m n p c = mX R m n p c * (mX R m n q a * mD R m n q b) +
      if q = p then (if b = c then mX R m n p a else 0) else 0 := fun q => by
    rw [mul_assoc, h.DX, mul_add, ← mul_assoc, h.XX, mul_assoc]
    congr 1
    by_cases h1 : q = p <;> by_cases h2 : b = c <;> simp [h1, h2]
  rw [mE, QOU.BraidsAndKnots.CasimirFlatness.columnOp, sum_mul, mul_sum, sum_congr rfl fun q _ => e q, sum_add_distrib,
    sum_ite_eq' univ p, if_pos (mem_univ _)]

/-- The monomials with the columns `a`, `b` exchanged, with the sign `(−1)^d`, `d` the degree of the column `a`. -/
noncomputable def titsM (R : Type*) [CommRing R] (m n : ℕ) (a b : Fin (m + 1)) : Module.End R (MFock R m n) :=
  mop (fun M => M ∘ Equiv.swap a b) fun M => (-1) ^ ∑ p, M a p

theorem titsM_mon (a b : Fin (m + 1)) (M : Exps m n) : titsM R m n a b (Finsupp.single M 1) =
    (-1 : R) ^ (∑ p, M a p) • Finsupp.single (M ∘ Equiv.swap a b) 1 := mop_mon _ _ _

theorem inc_comp_swap (a b c : Fin (m + 1)) (p : Fin (n + 1)) (M : Exps m n) :
    inc p c M ∘ Equiv.swap a b = inc p (Equiv.swap a b c) (M ∘ Equiv.swap a b) := funext fun d => funext fun l => by
  simp only [inc, Function.comp_apply]
  refine if_congr (and_congr ⟨fun h => ?_, fun h => ?_⟩ Iff.rfl) rfl rfl
  · rw [← h, Equiv.swap_apply_self]
  · rw [h, Equiv.swap_apply_self]

theorem sum_inc (p : Fin (n + 1)) (a c : Fin (m + 1)) (M : Exps m n) :
    ∑ l, inc p c M a l = (∑ l, M a l) + if a = c then 1 else 0 := by
  have h : ∀ l, inc p c M a l = M a l + if l = p then (if a = c then 1 else 0) else 0 := fun l => by
    simp only [inc]
    by_cases h1 : a = c <;> by_cases h2 : l = p <;> simp [h1, h2]
  rw [sum_congr rfl fun l _ => h l, sum_add_distrib, sum_ite_eq' univ p, if_pos (mem_univ _)]

theorem titsM_mX (a b c : Fin (m + 1)) (p : Fin (n + 1)) (f : MFock R m n) :
    titsM R m n a b (mX R m n p c f) = (if a = c then (-1 : R) else 1) • mX R m n p (Equiv.swap a b c) (titsM R m n a b f) := by
  have : titsM R m n a b * mX R m n p c = (if a = c then (-1 : R) else 1) • (mX R m n p (Equiv.swap a b c) * titsM R m n a b) :=
    ext_M fun M => by
      rw [LinearMap.smul_apply, Module.End.mul_apply, Module.End.mul_apply, mX_mon, titsM_mon, titsM_mon, map_smul, mX_mon,
        inc_comp_swap, sum_inc, smul_smul]
      refine congrArg (· • _) ?_
      by_cases h : a = c
      · rw [if_pos h, if_pos h, pow_succ, mul_comm]
      · rw [if_neg h, if_neg h, add_zero, one_mul]
  exact LinearMap.congr_fun this f

theorem expAt_E [Algebra ℚ R] {a b c : Fin (m + 1)} (hab : a ≠ b) {p : Fin (n + 1)} {f g : MFock R m n}
    (h : ExpAt (mE R m n a b) f g) : ExpAt (mE R m n a b) (mX R m n p c f)
      (mX R m n p c g + (if b = c then mX R m n p a else 0 : Module.End R (MFock R m n)) g) :=
  h.mul (mE_mX a b c p) (by
    split_ifs
    · rw [mE_mX, if_neg hab.symm, add_zero]
    · rw [mul_zero, zero_mul])

theorem expAt_F [Algebra ℚ R] {a b c : Fin (m + 1)} (hab : a ≠ b) {p : Fin (n + 1)} {f g : MFock R m n}
    (h : ExpAt (-mE R m n b a) f g) : ExpAt (-mE R m n b a) (mX R m n p c f)
      (mX R m n p c g + (-(if a = c then mX R m n p b else 0) : Module.End R (MFock R m n)) g) :=
  h.mul (LinearMap.ext fun v => by
      have e := LinearMap.congr_fun (mE_mX (R := R) b a c p) v
      rw [LinearMap.add_apply, Module.End.mul_apply, Module.End.mul_apply] at e ⊢
      rw [LinearMap.neg_apply, LinearMap.neg_apply, LinearMap.neg_apply, e, neg_add, map_neg]) (by
    split_ifs with hac
    · refine LinearMap.ext fun v => ?_
      have e := LinearMap.congr_fun (mE_mX (R := R) b a b p) v
      rw [if_neg hab, add_zero, Module.End.mul_apply, Module.End.mul_apply] at e
      rw [Module.End.mul_apply, Module.End.mul_apply]
      first | simp only [LinearMap.neg_apply, map_neg, e] | exact e | simpa using e | (simp only [Module.End.neg_apply, LinearMap.neg_apply, map_neg] at e ⊢; exact e)
    · first | simp | (ext v; simp) | exact ((Commute.zero_right _).neg_right).eq | (erw [neg_zero, mul_zero, zero_mul]) | rfl)

/-- **The Tits lift of a transposition.** The three series are finite sums on every monomial. -/
theorem tits_mon [Algebra ℚ R] {a b : Fin (m + 1)} (hab : a ≠ b) (M : Exps m n) :
    ∃ g₁ g₂, ExpAt (mE R m n a b) (Finsupp.single M 1) g₁ ∧ ExpAt (-mE R m n b a) g₁ g₂ ∧
      ExpAt (mE R m n a b) g₂ (titsM R m n a b (Finsupp.single M 1)) := by
  induction hd : ∑ c, ∑ p, M c p generalizing M with
  | zero =>
    have h0 : ∀ c p, M c p = 0 := fun c p => (sum_eq_zero_iff.1 (sum_eq_zero_iff.1 hd c (mem_univ _))) p (mem_univ _)
    have h1 : ∀ c d, mE R m n c d (Finsupp.single M 1) = 0 := fun c d => by
      rw [mE_mon]; exact sum_eq_zero fun p _ => by rw [h0, Nat.cast_zero, zero_smul]
    refine ⟨_, _, .of_eq_zero (h1 _ _), .of_eq_zero (by rw [LinearMap.neg_apply, h1, neg_zero]), ?_⟩
    rw [titsM_mon, sum_eq_zero fun p _ => h0 a p, pow_zero, one_smul,
      show M ∘ Equiv.swap a b = M from funext fun c => funext fun p => by rw [Function.comp_apply, h0, h0]]
    exact .of_eq_zero (h1 _ _)
  | succ d ih =>
    obtain ⟨c, -, hc⟩ := exists_ne_zero_of_sum_ne_zero (show ∑ c, ∑ p, M c p ≠ 0 by omega)
    obtain ⟨p, -, hp⟩ := exists_ne_zero_of_sum_ne_zero hc
    have hM := inc_dec_self hp
    have hd' : ∑ e, ∑ l, dec p c M e l = d := by
      have h : ∑ e, ∑ l, M e l = ∑ e, ∑ l, inc p c (dec p c M) e l := by rw [hM]
      rw [sum_congr rfl fun e _ => sum_inc p e c _, sum_add_distrib, sum_ite_eq' univ c, if_pos (mem_univ _)] at h
      omega
    obtain ⟨g₁, g₂, h1, h2, h3⟩ := ih (dec p c M) hd'
    rw [← hM, ← mX_mon, titsM_mX]
    generalize titsM R m n a b (Finsupp.single (dec p c M) 1) = g at h3 ⊢
    generalize (Finsupp.single (dec p c M) 1 : MFock R m n) = f at h1
    by_cases hca : c = a
    · subst hca
      refine ⟨mX R m n p c g₁, mX R m n p c g₂ - mX R m n p b g₂, ?_, ?_, ?_⟩
      · convert expAt_E (p := p) (c := c) hab h1 using 1
        rw [if_neg hab.symm, LinearMap.zero_apply, add_zero]
      · convert expAt_F (p := p) (c := c) hab h2 using 1
        rw [if_pos rfl, LinearMap.neg_apply, sub_eq_add_neg]
      · convert (expAt_E (p := p) (c := c) hab h3).add ((expAt_E (p := p) (c := b) hab h3).smul (-1)) using 1
        · rw [neg_smul, one_smul, sub_eq_add_neg]
        · rw [if_neg hab.symm, if_pos rfl, if_pos rfl, LinearMap.zero_apply, add_zero, Equiv.swap_apply_left, neg_smul, one_smul,
            neg_smul, one_smul]; abel
    · by_cases hcb : c = b
      · subst hcb
        refine ⟨mX R m n p c g₁ + mX R m n p a g₁, mX R m n p a g₂, ?_, ?_, ?_⟩
        · convert expAt_E (p := p) (c := c) hab h1 using 1
          rw [if_pos rfl]
        · convert (expAt_F (p := p) (c := c) hab h2).add (expAt_F (p := p) (c := a) hab h2) using 1
          rw [if_neg hab, if_pos rfl, LinearMap.neg_apply, LinearMap.neg_apply, LinearMap.zero_apply]; abel
        · convert expAt_E (p := p) (c := a) hab h3 using 1
          rw [if_neg hab, if_neg (Ne.symm hab), LinearMap.zero_apply, add_zero, one_smul, Equiv.swap_apply_right]
      · refine ⟨_, mX R m n p c g₂, expAt_E (c := c) hab h1, ?_, ?_⟩
        · convert expAt_F (p := p) (c := c) hab h2 using 1 <;> simp [Ne.symm hca, Ne.symm hcb]
        · convert expAt_E (p := p) (c := c) hab h3 using 1
          rw [if_neg (Ne.symm hca), if_neg (Ne.symm hcb), one_smul, LinearMap.zero_apply, add_zero,
            Equiv.swap_apply_of_ne_of_ne hca hcb]

end QOU.SchurWeyl.MatrixFock
