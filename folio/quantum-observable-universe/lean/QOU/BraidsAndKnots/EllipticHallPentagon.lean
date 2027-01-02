import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.NatAntidiagonal
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Algebra.Algebra.Opposite
import Mathlib.Algebra.Algebra.Operations
import Mathlib.Tactic

/-!
# The pentagon of the elliptic Hall algebra, from its relations

Let `e_{(a,b)}` be the standard generators of the Ding-Iohara-Miki algebra (the elliptic Hall
algebra of Burban and Schiffmann) with `a, b ≥ 0`, and put
`T_x(u) = exp(-∑_{n ≥ 1} (-u)ⁿ e_{n x} / n)`. `pentagon` proves, coefficient by coefficient,

  `T_{(0,1)}(v) T_{(1,0)}(u) = T_{(1,0)}(u) T_{(1,1)}(uv) T_{(0,1)}(v)`.

`plane_pentagon` is the same identity in the quantum plane, where it is the pentagon of the quantum
dilogarithm of Faddeev and Kashaev. There both hypotheses are proved. What is assumed is that `q` is
central, that all `qⁿ - 1` with `n ≥ 1` are invertible, and that `X x = 0` only for `x = 0`.

**What is used.** `Relations e` lists the relations that the proof needs: the generators on each of
the three rays commute, and three families of commutators `[e_y, e_x] = ± e_{x+y}` in which `x` is
next to the ray of `y`. Each is a case of the relation of Burban and Schiffmann for a triangle
`0, x, x + y` without interior lattice points (`HallRelations.relations`). The second hypothesis is
`hinj`: an element of positive vertical degree that commutes with `e_{(1,0)}` is `0`. It is proved for
`q`-shift operators in `QOU.BraidsAndKnots.ShiftOperators`, and the pentagon is carried from there to
the elliptic Hall algebra in `QOU.BraidsAndKnots.EllipticHallFromSpherical`.

**Why it holds.** Conjugation by `T_y` adds one term: `T_{(0,1)}(v)` carries `e_{(1,0)}` to
`e_{(1,0)} + v e_{(1,1)}` (`step`). By the three commutators both sides `L`, `R` of the pentagon
satisfy `X e_{(1,0)} = (e_{(1,0)} + v e_{(1,1)}) X`. So in the difference `D = L - R` the lowest
coefficient in `v` commutes with `e_{(1,0)}` and is `0` by `hinj`. There is no such coefficient for
`v⁰`, where both sides are `T_{(1,0)}(u)`.

-- Ref: [zenkevich2023] Zenkevich, Conjecture 1.
-- Ref: [hu2025-skein-pentagon] Hu, *A proof of the pentagon relation for skeins*, Theorem 2.12: a
--      topological proof in the skein algebra, which maps to this one.
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.EllipticHallPentagon

open Finset

variable {A : Type*} [Ring A] [Algebra ℚ A]

/-- The coefficients of `exp(-∑_{n ≥ 1} (-u)ⁿ p_n / n)`, by the recursion of Newton
`n t_n = ∑_{k=1}^{n} (-1)^{k-1} p_k t_{n-k}`. The argument `p k` is the generator number `k + 1`. -/
def expCoeff (p : ℕ → A) : ℕ → A
  | 0 => 1
  | n + 1 => ((n + 1 : ℚ)⁻¹) • ∑ k : Fin (n + 1), ((-1 : ℚ) ^ (k : ℕ)) • (p k * expCoeff p (n - k))

@[simp] lemma expCoeff_zero (p : ℕ → A) : expCoeff p 0 = 1 := by rw [expCoeff]

/-- The recursion of Newton. -/
lemma newton (p : ℕ → A) (n : ℕ) :
    ((n : ℚ) + 1) • expCoeff p (n + 1) =
      ∑ k ∈ range (n + 1), ((-1 : ℚ) ^ k) • (p k * expCoeff p (n - k)) := by
  rw [expCoeff, smul_smul, mul_inv_cancel₀ (by positivity), one_smul,
    Fin.sum_univ_eq_sum_range (fun k => ((-1 : ℚ) ^ k) • (p k * expCoeff p (n - k)))]

/-- An element that commutes with all `p_k` commutes with the series. -/
lemma commute_expCoeff {p : ℕ → A} {y : A} (h : ∀ k, Commute (p k) y) (n : ℕ) :
    Commute (expCoeff p n) y := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    cases n with
    | zero => rw [expCoeff_zero]; exact Commute.one_left y
    | succ n =>
      rw [expCoeff]
      refine Commute.smul_left (Commute.sum_left _ _ _ fun k _ => Commute.smul_left ?_ _) _
      exact (h k).mul_left (ih _ (by omega))

/-- **Conjugation by the series adds one term.** If `[p_k, y_b] = y_{b+k}` for all `k ≥ 1`, then
`T(u) y_b = (y_b + u y_{b+1}) T(u)`. -/
lemma step {p y : ℕ → A} (h : ∀ k b, p k * y b = y b * p k + y (b + (k + 1))) (n b : ℕ) :
    expCoeff p (n + 1) * y b = y b * expCoeff p (n + 1) + y (b + 1) * expCoeff p n := by
  induction n using Nat.strong_induction_on generalizing b with
  | _ n ih =>
    have hq : ((n : ℚ) + 1) ≠ 0 := by positivity
    -- the terms of the recursion
    have e1 : ∀ k ∈ range n, ((-1 : ℚ) ^ k) • (p k * expCoeff p (n - k)) * y b =
        y b * ((-1 : ℚ) ^ k • (p k * expCoeff p (n - k))) +
        y (b + 1) * ((-1 : ℚ) ^ k • (p k * expCoeff p (n - 1 - k))) +
        ((-1 : ℚ) ^ k • (y (b + (k + 1)) * expCoeff p (n - k)) -
          (-1 : ℚ) ^ (k + 1) • (y (b + (k + 1 + 1)) * expCoeff p (n - (k + 1)))) := fun k hk => by
      have hk' := mem_range.mp hk
      obtain ⟨m, hm⟩ : ∃ m, n - k = m + 1 := ⟨n - k - 1, by omega⟩
      have i := ih m (by omega) b
      rw [hm, show n - 1 - k = m by omega, show n - (k + 1) = m by omega, smul_mul_assoc, mul_assoc,
        i, mul_add, ← mul_assoc, ← mul_assoc, h, h, show b + 1 + (k + 1) = b + (k + 1 + 1) by ring]
      simp only [add_mul, smul_add, mul_smul_comm, mul_assoc, pow_succ, mul_neg, mul_one, neg_smul]
      abel
    have e2 : ((-1 : ℚ) ^ n) • (p n * expCoeff p (n - n)) * y b =
        y b * ((-1 : ℚ) ^ n • (p n * expCoeff p (n - n))) +
          (-1 : ℚ) ^ n • (y (b + (n + 1)) * expCoeff p (n - n)) := by
      rw [Nat.sub_self, expCoeff_zero, mul_one, mul_one, smul_mul_assoc, h, smul_add, mul_smul_comm]
    have e3 := sum_range_sub' (fun k => (-1 : ℚ) ^ k • (y (b + (k + 1)) * expCoeff p (n - k))) n
    have e4 : ∑ k ∈ range n, (-1 : ℚ) ^ k • (p k * expCoeff p (n - 1 - k)) =
        (n : ℚ) • expCoeff p n := by
      cases n with
      | zero => simp
      | succ m => rw [Nat.cast_add, Nat.cast_one, newton]; rfl
    have key : ((n : ℚ) + 1) • (expCoeff p (n + 1) * y b) =
        ((n : ℚ) + 1) • (y b * expCoeff p (n + 1) + y (b + 1) * expCoeff p n) := by
      rw [← smul_mul_assoc, newton, sum_mul, sum_range_succ, sum_congr rfl e1, e2, sum_add_distrib,
        sum_add_distrib, e3, ← mul_sum, ← mul_sum, e4, smul_add, ← mul_smul_comm _ _ (expCoeff p (n + 1)), newton,
        sum_range_succ, mul_add]
      simp only [pow_zero, one_smul, zero_add, Nat.sub_zero, mul_smul_comm, add_smul]
      abel
    exact (smul_right_injective A hq) key

/-- The same with the series on the right: if `[y_b, p_k] = y_{b+k}`, then
`y_b T(u) = T(u) (y_b + u y_{b+1})`. -/
lemma step' {p y : ℕ → A} (hp : ∀ j k, Commute (p j) (p k))
    (h : ∀ k b, y b * p k = p k * y b + y (b + (k + 1))) (n b : ℕ) :
    y b * expCoeff p (n + 1) = expCoeff p (n + 1) * y b + expCoeff p n * y (b + 1) := by
  have hop : ∀ n, expCoeff (fun k => MulOpposite.op (p k)) n = MulOpposite.op (expCoeff p n) := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      cases n with
      | zero => simp
      | succ n =>
        rw [expCoeff, expCoeff, MulOpposite.op_smul, ← MulOpposite.opAddEquiv_apply, map_sum]
        simp only [MulOpposite.opAddEquiv_apply]
        congr 1
        refine sum_congr rfl fun k _ => ?_
        rw [ih _ (by omega), ← MulOpposite.op_mul, ← MulOpposite.op_smul,
          (commute_expCoeff (fun j => hp j k) (n - k)).eq]
  have := step (p := fun k => MulOpposite.op (p k)) (y := fun b => MulOpposite.op (y b))
    (fun k b => by rw [← MulOpposite.op_mul, ← MulOpposite.op_mul, h, MulOpposite.op_add]) n b
  rw [hop, hop] at this
  simp only [← MulOpposite.op_mul, ← MulOpposite.op_add] at this
  exact MulOpposite.op_injective this

/-! ### The pentagon -/

/-- **The relations that the pentagon needs**, for the generators `e a b = e_{(a,b)}`, `a, b ≥ 0`. -/
structure Relations (e : ℕ → ℕ → A) : Prop where
  /-- The horizontal ray commutes. -/
  comm_h : ∀ m n, Commute (e (m + 1) 0) (e (n + 1) 0)
  /-- The vertical ray commutes. -/
  comm_v : ∀ m n, Commute (e 0 (m + 1)) (e 0 (n + 1))
  /-- The diagonal ray commutes. -/
  comm_d : ∀ m n, Commute (e (m + 1) (m + 1)) (e (n + 1) (n + 1))
  /-- `[e_{(n,0)}, e_{(a,1)}] = -e_{(a+n,1)}`. -/
  horizontal : ∀ n a, e a 1 * e (n + 1) 0 = e (n + 1) 0 * e a 1 + e (a + (n + 1)) 1
  /-- `[e_{(0,n)}, e_{(1,b)}] = e_{(1,b+n)}`. -/
  vertical : ∀ n b, e 0 (n + 1) * e 1 b = e 1 b * e 0 (n + 1) + e 1 (b + (n + 1))
  /-- `[e_{(n,n)}, e_{(a+1,a)}] = e_{(a+1+n,a+n)}`. -/
  diagonal : ∀ n a, e (n + 1) (n + 1) * e (a + 1) a =
    e (a + 1) a * e (n + 1) (n + 1) + e (a + (n + 1) + 1) (a + (n + 1))

open PowerSeries

/-- The formal power series in `u` and `v` with coefficients in `A`; `v` is the outer variable. -/
abbrev Series (A : Type*) [Ring A] : Type _ := PowerSeries (PowerSeries A)

/-- The variable `u`. -/
noncomputable def uVar : Series A := C X

/-- The variable `v`. -/
noncomputable def vVar : Series A := X

/-- An element of the algebra as a constant series. -/
noncomputable def const : A →+* Series A := (C (R := PowerSeries A)).comp C

/-- `T_x(u)` for the ray `p k = e_{(k+1)x}`. -/
noncomputable def expU (p : ℕ → A) : Series A := C (mk (expCoeff p))

/-- `T_x(v)`. -/
noncomputable def expV (p : ℕ → A) : Series A := mk fun n => C (expCoeff p n)

/-- `T_x(uv)`. -/
noncomputable def expUV (p : ℕ → A) : Series A := mk fun n => monomial n (expCoeff p n)

omit [Algebra ℚ A] in
lemma uVar_comm (F : Series A) : uVar * F = F * uVar := by
  refine PowerSeries.ext fun n => ?_
  rw [uVar, coeff_C_mul, coeff_mul_C]
  exact (PowerSeries.commute_X _).symm.eq

omit [Algebra ℚ A] in
lemma vVar_comm (F : Series A) : vVar * F = F * vVar := (PowerSeries.commute_X F).symm.eq

lemma coeff_expV (p : ℕ → A) (n : ℕ) : coeff n (expV p) = C (expCoeff p n) := coeff_mk _ _

lemma coeff_expUV (p : ℕ → A) (n : ℕ) : coeff n (expUV p) = monomial n (expCoeff p n) :=
  coeff_mk _ _

lemma expV_mul {p y : ℕ → A} (h : ∀ k b, p k * y b = y b * p k + y (b + (k + 1))) (b : ℕ) :
    expV p * const (y b) = (const (y b) + vVar * const (y (b + 1))) * expV p := by
  refine PowerSeries.ext fun n => ?_
  rw [add_mul, mul_assoc, map_add, const, RingHom.comp_apply, RingHom.comp_apply, coeff_mul_C,
    coeff_C_mul, vVar]
  cases n with
  | zero => rw [coeff_zero_X_mul, add_zero, expV, coeff_mk, expCoeff_zero, map_one, one_mul, mul_one]
  | succ n =>
    rw [coeff_succ_X_mul, coeff_C_mul, expV, coeff_mk, coeff_mk, ← map_mul, step h, map_add,
      map_mul, map_mul]

lemma mul_expU {p y : ℕ → A} (hp : ∀ j k, Commute (p j) (p k))
    (h : ∀ k b, y b * p k = p k * y b + y (b + (k + 1))) (b : ℕ) :
    const (y b) * expU p = expU p * (const (y b) + uVar * const (y (b + 1))) := by
  rw [const, RingHom.comp_apply, RingHom.comp_apply, expU, uVar, ← map_mul, ← map_mul, ← map_add,
    ← map_mul]
  congr 1
  refine PowerSeries.ext fun n => ?_
  rw [mul_add, ← mul_assoc, (PowerSeries.commute_X _).eq, mul_assoc, map_add, coeff_C_mul,
    coeff_mul_C]
  cases n with
  | zero => rw [coeff_zero_X_mul, add_zero, coeff_mk, expCoeff_zero, one_mul, mul_one]
  | succ n => rw [coeff_succ_X_mul, coeff_mul_C, coeff_mk, coeff_mk, step' hp h]

lemma expUV_mul {p y : ℕ → A} (h : ∀ k b, p k * y b = y b * p k + y (b + (k + 1))) (b : ℕ) :
    expUV p * const (y b) =
      (const (y b) + uVar * vVar * const (y (b + 1))) * expUV p := by
  refine PowerSeries.ext fun n => ?_
  rw [add_mul, mul_assoc, mul_assoc, uVar, map_add, const, RingHom.comp_apply, RingHom.comp_apply,
    coeff_mul_C, coeff_C_mul, coeff_C_mul, vVar]
  refine PowerSeries.ext fun m => ?_
  cases n with
  | zero =>
    rw [coeff_zero_X_mul, mul_zero, add_zero, expUV, coeff_mk, expCoeff_zero, coeff_mul_C,
      coeff_C_mul, coeff_monomial]
    split_ifs <;> simp
  | succ n =>
    rw [coeff_succ_X_mul, coeff_C_mul, expUV, coeff_mk, coeff_mk, map_add, coeff_mul_C,
      coeff_C_mul, coeff_monomial]
    cases m with
    | zero => rw [coeff_zero_X_mul]; simp
    | succ m =>
      rw [coeff_succ_X_mul, coeff_C_mul, coeff_monomial]
      by_cases hm : m = n
      · subst hm; simp [step h]
      · simp [hm]

lemma expU_comm {p : ℕ → A} {y : A} (h : ∀ k, Commute (p k) y) :
    expU p * const y = const y * expU p := by
  rw [const, RingHom.comp_apply, expU, ← map_mul, ← map_mul]
  congr 1
  refine PowerSeries.ext fun n => ?_
  rw [coeff_mul_C, coeff_C_mul, coeff_mk, (commute_expCoeff h n).eq]

lemma expUV_comm {p : ℕ → A} {y : A} (h : ∀ k, Commute (p k) y) :
    expUV p * const y = const y * expUV p := by
  refine PowerSeries.ext fun n => PowerSeries.ext fun m => ?_
  rw [const, RingHom.comp_apply, coeff_mul_C, coeff_C_mul, coeff_mul_C, coeff_C_mul, expUV, coeff_mk,
    coeff_monomial]
  split_ifs
  · exact (commute_expCoeff h n).eq
  · simp

/-- The coefficient of `vᵇ` lies in the part `V b` of the algebra, for all `b`. -/
def Graded (V : ℕ → AddSubgroup A) (F : Series A) : Prop := ∀ a b, coeff a (coeff b F) ∈ V b

omit [Algebra ℚ A] in
lemma Graded.mul {V : ℕ → AddSubgroup A} (hV : ∀ {a b x y}, x ∈ V a → y ∈ V b → x * y ∈ V (a + b))
    {F G : Series A} (hF : Graded V F) (hG : Graded V G) : Graded V (F * G) := fun a b => by
  rw [coeff_mul, map_sum]
  refine AddSubgroup.sum_mem _ fun i hi => ?_
  rw [coeff_mul]
  refine AddSubgroup.sum_mem _ fun j _ => ?_
  rw [← mem_antidiagonal.mp hi]
  exact hV (hF _ _) (hG _ _)

lemma expCoeff_mem {V : ℕ → AddSubgroup A} (h1 : 1 ∈ V 0)
    (hQ : ∀ b (r : ℚ), ∀ x ∈ V b, r • x ∈ V b)
    (hV : ∀ {a b x y}, x ∈ V a → y ∈ V b → x * y ∈ V (a + b)) {p : ℕ → A} {d : ℕ}
    (hp : ∀ k, p k ∈ V ((k + 1) * d)) (n : ℕ) : expCoeff p n ∈ V (n * d) := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    cases n with
    | zero => simpa using h1
    | succ n =>
      rw [expCoeff]
      refine hQ _ _ _ (AddSubgroup.sum_mem _ fun k _ => hQ _ _ _ ?_)
      have := hV (hp k) (ih (n - k) (by omega))
      rwa [← add_mul, show (k : ℕ) + 1 + (n - k) = n + 1 by omega] at this

/-- **The pentagon from the relations.** `V b` is the part of the algebra of vertical degree `b`, and
in positive vertical degree only `0` commutes with `e_{(1,0)}`. -/
theorem pentagon {e : ℕ → ℕ → A} (he : Relations e) (V : ℕ → AddSubgroup A) (h1 : 1 ∈ V 0)
    (hQ : ∀ b (r : ℚ), ∀ x ∈ V b, r • x ∈ V b)
    (hV : ∀ {a b x y}, x ∈ V a → y ∈ V b → x * y ∈ V (a + b)) (heV : ∀ a b, e a b ∈ V b)
    (hinj : ∀ b, ∀ x ∈ V (b + 1), x * e 1 0 = e 1 0 * x → x = 0) :
    expV (fun k => e 0 (k + 1)) * expU (fun k => e (k + 1) 0) =
      expU (fun k => e (k + 1) 0) * expUV (fun k => e (k + 1) (k + 1)) *
        expV (fun k => e 0 (k + 1)) := by
  set TV := expV fun k => e 0 (k + 1)
  set TH := expU fun k => e (k + 1) 0
  set TD := expUV fun k => e (k + 1) (k + 1)
  set x := const (e 1 0)
  set y := const (e 1 1)
  set z := const (e 2 1)
  have v1 : TV * x = (x + vVar * y) * TV := expV_mul (y := fun b => e 1 b) he.vertical 0
  have d1 : TD * x = (x + uVar * vVar * z) * TD :=
    expUV_mul (y := fun a => e (a + 1) a) he.diagonal 0
  have d2 : TD * y = y * TD := expUV_comm fun k => he.comm_d k 0
  have u1 : TH * x = x * TH := expU_comm fun k => he.comm_h k 0
  have u2 : y * TH = TH * (y + uVar * z) := mul_expU (y := fun a => e a 1) he.comm_h he.horizontal 1
  have hL : TV * TH * x = (x + vVar * y) * (TV * TH) := by
    rw [mul_assoc, u1, ← mul_assoc, v1, mul_assoc]
  have hR : TH * TD * TV * x = (x + vVar * y) * (TH * TD * TV) := by
    have a1 : TD * (x + vVar * y) = (x + vVar * (y + uVar * z)) * TD := by
      have hv : TD * (vVar * y) = vVar * (y * TD) := by rw [← mul_assoc, ← vVar_comm, mul_assoc, d2]
      rw [mul_add, d1, hv, uVar_comm vVar]
      simp only [add_mul, mul_add, mul_assoc]
      abel
    have a2 : TH * (x + vVar * (y + uVar * z)) = (x + vVar * y) * TH := by
      rw [mul_add, u1, ← mul_assoc, ← vVar_comm, mul_assoc, ← u2, add_mul, mul_assoc]
    rw [mul_assoc _ TV, v1, ← mul_assoc, mul_assoc TH, a1, ← mul_assoc, a2]
    simp only [mul_assoc]
  have hD : (TV * TH - TH * TD * TV) * x = (x + vVar * y) * (TV * TH - TH * TD * TV) := by
    rw [sub_mul, mul_sub, hL, hR]
  have gV : Graded V TV := fun a b => by
    rw [coeff_expV, coeff_C]
    split_ifs
    · simpa using expCoeff_mem (d := 1) h1 hQ hV (fun k => by simpa using heV 0 (k + 1)) b
    · exact zero_mem _
  have gH : Graded V TH := fun a b => by
    change coeff a (coeff b (C _)) ∈ _
    rw [coeff_C]
    split_ifs with h
    · subst h
      rw [coeff_mk]
      simpa using expCoeff_mem (d := 0) h1 hQ hV (fun k => by simpa using heV (k + 1) 0) a
    · rw [map_zero]; exact zero_mem _
  have gD : Graded V TD := fun a b => by
    rw [coeff_expUV, coeff_monomial]
    split_ifs
    · simpa using expCoeff_mem (d := 1) h1 hQ hV (fun k => by simpa using heV (k + 1) (k + 1)) b
    · exact zero_mem _
  have gL := gV.mul hV gH
  have gR := (gH.mul hV gD).mul hV gV
  have key : ∀ b, coeff b (TV * TH - TH * TD * TV) = 0 := fun b => by
    induction b with
    | zero =>
      have c1 : coeff 0 TV = 1 := by rw [coeff_expV, expCoeff_zero, map_one]
      have c2 : coeff 0 TD = 1 := by rw [coeff_expUV, expCoeff_zero, monomial_zero_eq_C_apply, map_one]
      rw [coeff_zero_eq_constantCoeff] at *
      rw [map_sub, map_mul, map_mul, map_mul, c1, c2, mul_one, mul_one, one_mul, sub_self]
    | succ b ih =>
      have h3 := congrArg (coeff (b + 1)) hD
      rw [add_mul, mul_assoc vVar, map_add, vVar, coeff_succ_X_mul] at h3
      simp only [y, x, const, RingHom.comp_apply, coeff_mul_C, coeff_C_mul] at h3
      rw [ih, mul_zero, add_zero] at h3
      refine PowerSeries.ext fun a => ?_
      have h4 := congrArg (coeff a) h3
      rw [coeff_mul_C, coeff_C_mul] at h4
      rw [map_zero]
      refine hinj b _ ?_ h4
      rw [map_sub, map_sub]
      exact sub_mem (gL a (b + 1)) (gR a (b + 1))
  exact sub_eq_zero.mp (PowerSeries.ext fun b => by rw [key, map_zero])

/-! ### The relations of Burban and Schiffmann -/

/-- The determinant of two lattice vectors. -/
def det (x y : ℤ × ℤ) : ℤ := x.1 * y.2 - x.2 * y.1

/-- `p` lies strictly inside the triangle `0, x, z`. -/
def Inside (x z p : ℤ × ℤ) : Prop :=
  0 < (det x z).sign * det x p ∧ 0 < (det x z).sign * det p z ∧
    0 < (det x z).sign * det (z - x) (p - x)

/-- **The relations of the elliptic Hall algebra** for its generators `E x`, `x ∈ ℤ² \ {0}`, and the
elements `θ x` [Burban-Schiffmann]. The elements `θ` on a ray are the coefficients of
`exp(∑ α_n E_{n x₀} zⁿ)`; only their value `α₁ E_x` at a primitive vector `x` is used below. -/
structure HallRelations (α₁ : A) (E θ : ℤ × ℤ → A) : Prop where
  /-- Generators on one ray commute. -/
  comm : ∀ x y, det x y = 0 → 0 < x.1 * y.1 + x.2 * y.2 → Commute (E x) (E y)
  /-- `θ_x = α₁ E_x` at a primitive vector. -/
  theta : ∀ x, Int.gcd x.1 x.2 = 1 → θ x = α₁ * E x
  /-- `α₁ [E_y, E_x] = ± θ_{x+y}` if `x` is primitive and the triangle `0, x, x + y` has no lattice
  point inside. For opposite vectors, or vectors in different half planes, the algebra with central
  charges has extra central factors; no such pair is used below. -/
  tri : ∀ x y, Int.gcd x.1 x.2 = 1 → det x y ≠ 0 → (∀ p, ¬ Inside x (x + y) p) →
    α₁ * (E y * E x - E x * E y) = ((det x y).sign : A) * θ (x + y)


/-- If `det(x, y₀) = ± 1` there is no lattice point inside the triangle `0, x, x + n y₀`. -/
lemma not_inside {x y₀ : ℤ × ℤ} (h : det x y₀ = 1 ∨ det x y₀ = -1) (n : ℤ) (p : ℤ × ℤ) :
    ¬ Inside x (x + (n * y₀.1, n * y₀.2)) p := by
  rintro ⟨h1, h2, h3⟩
  have e0 : det x (x + (n * y₀.1, n * y₀.2)) = n * det x y₀ := by simp [det]; ring
  have e2 : det p (x + (n * y₀.1, n * y₀.2)) = n * det p y₀ - det x p := by simp [det]; ring
  have e3 : det (x + (n * y₀.1, n * y₀.2) - x) (p - x) = n * (det x y₀ - det p y₀) := by
    simp [det]; ring
  rw [e0] at h1 h2 h3
  rw [e2] at h2
  rw [e3] at h3
  set s := (n * det x y₀).sign
  have h4 : 0 < s * n * det p y₀ := by linarith
  have h5 : 0 < s * n * (det x y₀ - det p y₀) := by linarith
  have h6 : 0 < s * n * det x y₀ := by linarith
  rcases h with h | h <;> rw [h] at h5 h6
  · have hk : 0 < s * n := by linarith
    have a1 := (mul_pos_iff_of_pos_left hk).mp h4
    have a2 := (mul_pos_iff_of_pos_left hk).mp h5
    omega
  · have hk : s * n < 0 := by linarith
    have a1 : det p y₀ < 0 := by by_contra! hh; nlinarith
    have a2 : -1 - det p y₀ < 0 := by by_contra! hh; nlinarith
    omega

omit [Algebra ℚ A] in
/-- One commutator next to a ray. -/
lemma HallRelations.step {α₁ : A} {E θ : ℤ × ℤ → A} (h : HallRelations α₁ E θ)
    (hα : ∀ x, α₁ * x = 0 → x = 0) {x y₀ : ℤ × ℤ} (hd : det x y₀ = 1 ∨ det x y₀ = -1)
    {n : ℤ} (hn : 0 < n) :
    E (n * y₀.1, n * y₀.2) * E x - E x * E (n * y₀.1, n * y₀.2) =
      (det x y₀ : A) * E (x + (n * y₀.1, n * y₀.2)) := by
  have gcd_one : ∀ w : ℤ × ℤ, det w y₀ = det x y₀ → Int.gcd w.1 w.2 = 1 := fun w hw => by
    rw [← Int.isCoprime_iff_gcd_eq_one]
    rcases hd with hd | hd <;> rw [hd] at hw <;> unfold det at hw
    · exact ⟨y₀.2, -y₀.1, by linarith⟩
    · exact ⟨-y₀.2, y₀.1, by linarith⟩
  have e0 : det x (n * y₀.1, n * y₀.2) = n * det x y₀ := by simp [det]; ring
  have e1 : (n * det x y₀).sign = det x y₀ := by
    rw [Int.sign_mul, Int.sign_eq_one_of_pos hn]
    rcases hd with hd | hd <;> rw [hd] <;> rfl
  have ht := h.tri x (n * y₀.1, n * y₀.2) (gcd_one x rfl)
    (by rw [e0]; exact mul_ne_zero hn.ne' (by omega)) (not_inside hd n)
  rw [e0, e1, h.theta _ (gcd_one _ (by simp [det]; ring)), ← mul_assoc,
    (Int.cast_commute (det x y₀) α₁).eq, mul_assoc] at ht
  exact sub_eq_zero.mp (hα _ (by rw [mul_sub, ht, sub_self]))

omit [Algebra ℚ A] in
/-- **The relations of the elliptic Hall algebra contain those that the pentagon needs.** -/
theorem HallRelations.relations {α₁ : A} {E θ : ℤ × ℤ → A} (h : HallRelations α₁ E θ)
    (hα : ∀ x, α₁ * x = 0 → x = 0) : Relations fun a b : ℕ => E (a, b) where
  comm_h m n := h.comm _ _ (by simp [det]) (by push_cast; positivity)
  comm_v m n := h.comm _ _ (by simp [det]) (by push_cast; positivity)
  comm_d m n := h.comm _ _ (by simp only [det]; ring) (by push_cast; positivity)
  horizontal n a := by
    have := h.step hα (x := (a, 1)) (y₀ := (1, 0)) (n := n + 1) (by simp [det]) (by positivity)
    simp only [det, mul_one, mul_zero, zero_sub, Int.cast_neg, Int.cast_one, neg_mul, one_mul,
      Prod.mk_add_mk, add_zero] at this
    push_cast
    rw [← sub_eq_iff_eq_add', ← neg_sub, this, neg_neg]
  vertical n b := by
    have := h.step hα (x := (1, b)) (y₀ := (0, 1)) (n := n + 1) (by simp [det]) (by positivity)
    simp only [det, mul_one, mul_zero, sub_zero, Int.cast_one, one_mul, Prod.mk_add_mk,
      add_zero] at this
    push_cast
    rw [← sub_eq_iff_eq_add', this]
  diagonal n a := by
    have := h.step hα (x := (a + 1, a)) (y₀ := (1, 1)) (n := n + 1) (by simp [det]) (by positivity)
    simp only [det, mul_one, add_sub_cancel_left, Int.cast_one, one_mul, Prod.mk_add_mk] at this
    push_cast
    rw [← sub_eq_iff_eq_add', this]
    congr 2; ring

/-! ### The quantum plane: the pentagon of the quantum dilogarithm -/

section Plane

variable {X Y q : A} {c : ℕ → A}

/-- The generators in the quantum plane `Y X = q X Y`, with `c n = 1 / (q^{n+1} - 1)`. Off the
three rays and their neighbours the value is not used. -/
def planeGen (X Y : A) (c : ℕ → A) (a b : ℕ) : A :=
  if b = 0 then c (a - 1) * X ^ a else if a = 0 then c (b - 1) * Y ^ b
  else if a = b then c (a - 1) * (X * Y) ^ a else if b = 1 then c 0 * (X ^ a * Y)
  else if a = 1 then c 0 * (X * Y ^ b) else if a = b + 1 then c 0 * (X * (X * Y) ^ b) else 0

omit [Algebra ℚ A] in
lemma planeGen_h (a : ℕ) : planeGen X Y c (a + 1) 0 = c a * X ^ (a + 1) := by simp [planeGen]

omit [Algebra ℚ A] in
lemma planeGen_v (b : ℕ) : planeGen X Y c 0 (b + 1) = c b * Y ^ (b + 1) := by simp [planeGen]

omit [Algebra ℚ A] in
lemma planeGen_d (a : ℕ) : planeGen X Y c (a + 1) (a + 1) = c a * (X * Y) ^ (a + 1) := by
  simp [planeGen]

omit [Algebra ℚ A] in
lemma planeGen_one_right (a : ℕ) : planeGen X Y c a 1 = c 0 * (X ^ a * Y) := by
  rcases a with _ | _ | a <;> simp [planeGen]

omit [Algebra ℚ A] in
lemma planeGen_one_left (b : ℕ) : planeGen X Y c 1 b = c 0 * (X * Y ^ b) := by
  rcases b with _ | _ | b <;> simp [planeGen]

omit [Algebra ℚ A] in
lemma planeGen_next (a : ℕ) : planeGen X Y c (a + 1) a = c 0 * (X * (X * Y) ^ a) := by
  rcases a with _ | _ | a
  · simp [planeGen]
  · simp [planeGen, pow_succ, mul_assoc]
  · simp [planeGen]

omit [Algebra ℚ A] in
/-- `Zⁿ W = qⁿ W Zⁿ` if `Z W = q W Z`. -/
lemma pow_swap (hq : ∀ x, Commute q x) {Z W : A} (h : Z * W = q * (W * Z)) (n : ℕ) :
    Z ^ n * W = q ^ n * (W * Z ^ n) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ', mul_assoc, ih, ← mul_assoc, ((hq Z).pow_left n).symm.eq, mul_assoc, ← mul_assoc Z,
      h, pow_succ]
    simp only [mul_assoc]

omit [Algebra ℚ A] in
/-- The commutator of `c_n Z^{n+1}` with `c₀ W`. -/
lemma plane_comm (hq : ∀ x, Commute q x) (hc : ∀ n x, Commute (c n) x)
    (hcq : ∀ n, c n * (q ^ (n + 1) - 1) = 1) {Z W : A} (h : Z * W = q * (W * Z)) (n : ℕ) :
    c n * Z ^ (n + 1) * (c 0 * W) = c 0 * W * (c n * Z ^ (n + 1)) + c 0 * (W * Z ^ (n + 1)) := by
  have e : c n * (q ^ (n + 1) * (W * Z ^ (n + 1))) = c n * (W * Z ^ (n + 1)) + W * Z ^ (n + 1) := by
    have := congrArg (· * (W * Z ^ (n + 1))) (hcq n)
    simp only [mul_sub, mul_one, sub_mul, one_mul, mul_assoc] at this
    exact sub_eq_iff_eq_add'.mp this
  calc c n * Z ^ (n + 1) * (c 0 * W) = c 0 * (c n * (Z ^ (n + 1) * W)) := by
        rw [← mul_assoc, ((hc 0 _).symm).eq, mul_assoc, mul_assoc]
    _ = c 0 * (c n * (W * Z ^ (n + 1))) + c 0 * (W * Z ^ (n + 1)) := by
        rw [pow_swap hq h, e, mul_add]
    _ = _ := by
        congr 1
        rw [← mul_assoc (c n), (hc n W).eq]
        simp only [mul_assoc]

/-- **The pentagon of Faddeev and Kashaev** for the quantum dilogarithm, from `pentagon`: let
`Y X = q X Y` with `q` central, all `q^{n+1} - 1` invertible, and `X` not a zero divisor from the
left. With `Φ_Z(u) = exp(-∑_{n ≥ 1} (-u)ⁿ Zⁿ / (n (qⁿ - 1)))`,

  `Φ_Y(v) Φ_X(u) = Φ_X(u) Φ_{XY}(uv) Φ_Y(v)`. -/
theorem plane_pentagon (hq : ∀ x, Commute q x) (hc : ∀ n x, Commute (c n) x)
    (hcq : ∀ n, c n * (q ^ (n + 1) - 1) = 1) (hXY : Y * X = q * (X * Y))
    (hX : ∀ x, X * x = 0 → x = 0) :
    expV (fun k => c k * Y ^ (k + 1)) * expU (fun k => c k * X ^ (k + 1)) =
      expU (fun k => c k * X ^ (k + 1)) * expUV (fun k => c k * (X * Y) ^ (k + 1)) *
        expV (fun k => c k * Y ^ (k + 1)) := by
  have hcc : ∀ (Z : A) m n, Commute (c m * Z ^ (m + 1)) (c n * Z ^ (n + 1)) := fun Z m n =>
    Commute.mul_left (hc m _) ((hc n _).symm.mul_right ((Commute.refl Z).pow_pow _ _))
  have hXYX : X * Y * X = q * (X * (X * Y)) := by
    rw [mul_assoc, hXY, ← mul_assoc, (hq X).symm.eq, mul_assoc]
  have he : Relations (planeGen X Y c) := by
    refine ⟨fun m n => ?_, fun m n => ?_, fun m n => ?_, fun n a => ?_, fun n b => ?_, fun n a => ?_⟩
    · rw [planeGen_h, planeGen_h]; exact hcc X m n
    · rw [planeGen_v, planeGen_v]; exact hcc Y m n
    · rw [planeGen_d, planeGen_d]; exact hcc (X * Y) m n
    · rw [planeGen_h, planeGen_one_right, planeGen_one_right]
      have h1 : Y * X ^ (n + 1) = q ^ (n + 1) * (X ^ (n + 1) * Y) := by
        generalize n + 1 = m
        induction m with
        | zero => simp
        | succ m ih =>
          rw [pow_succ, ← mul_assoc, ih, mul_assoc, mul_assoc, hXY, ← mul_assoc (X ^ m),
            (hq _).symm.eq, pow_succ]
          simp only [mul_assoc]
      have e : c n * (q ^ (n + 1) * (X ^ (a + (n + 1)) * Y)) =
          c n * (X ^ (a + (n + 1)) * Y) + X ^ (a + (n + 1)) * Y := by
        have := congrArg (· * (X ^ (a + (n + 1)) * Y)) (hcq n)
        simp only [mul_sub, mul_one, sub_mul, one_mul, mul_assoc] at this
        exact sub_eq_iff_eq_add'.mp this
      calc c 0 * (X ^ a * Y) * (c n * X ^ (n + 1))
          = c 0 * (c n * (X ^ a * (Y * X ^ (n + 1)))) := by
            rw [mul_assoc, ← mul_assoc _ (c n), (hc n _).symm.eq]; simp only [mul_assoc]
        _ = c 0 * (c n * (X ^ (a + (n + 1)) * Y)) + c 0 * (X ^ (a + (n + 1)) * Y) := by
            rw [h1, ← mul_assoc (X ^ a), ((hq (X ^ a)).pow_left (n + 1)).symm.eq, mul_assoc,
              ← mul_assoc (X ^ a), ← pow_add, e, mul_add]
        _ = _ := by
            congr 1
            rw [← mul_assoc, (hc 0 _).eq, add_comm a, pow_add]
            simp only [mul_assoc]
            rw [← mul_assoc (X ^ (n + 1)) (c 0), (hc 0 (X ^ (n + 1))).symm.eq]
            simp only [mul_assoc]
    · have := plane_comm (Z := Y) (W := X * Y ^ b) hq hc hcq (by
        rw [← mul_assoc, hXY, mul_assoc, mul_assoc, mul_assoc, ← pow_succ', pow_succ]) n
      rw [planeGen_v, planeGen_one_left, planeGen_one_left, this, mul_assoc X, ← pow_add]
    · have := plane_comm (Z := X * Y) (W := X * (X * Y) ^ a) hq hc hcq (by
        rw [← mul_assoc, hXYX, mul_assoc, mul_assoc, mul_assoc X _ (X * Y), ← pow_succ', pow_succ]) n
      rw [planeGen_d, planeGen_next, planeGen_next, this, mul_assoc X, ← pow_add]
  -- the part of vertical degree `b`: `x X = q^b X x`
  let V : ℕ → AddSubgroup A := fun b =>
    { carrier := {x | x * X = q ^ b * (X * x)}
      add_mem' := fun {x y} hx hy => by
        simp only [Set.mem_ofPred_eq] at *; rw [add_mul, hx, hy, mul_add, mul_add]
      zero_mem' := by simp
      neg_mem' := fun {x} hx => by
        simp only [Set.mem_ofPred_eq] at *; rw [neg_mul, hx, mul_neg, mul_neg] }
  have hQ : ∀ b (r : ℚ), ∀ x ∈ V b, r • x ∈ V b := fun b r x hx => by
    change r • x * X = q ^ b * (X * (r • x))
    have hx' : x * X = q ^ b * (X * x) := hx
    rw [smul_mul_assoc, hx', mul_smul_comm, mul_smul_comm]
  have hV : ∀ {a b x y}, x ∈ V a → y ∈ V b → x * y ∈ V (a + b) := fun {a b x y} hx hy => by
    change x * y * X = q ^ (a + b) * (X * (x * y))
    have hx' : x * X = q ^ a * (X * x) := hx
    have hy' : y * X = q ^ b * (X * y) := hy
    rw [mul_assoc, hy', ← mul_assoc, ((hq x).pow_left b).symm.eq, mul_assoc, ← mul_assoc x, hx',
      pow_add, ((Commute.refl q).pow_pow a b).eq]
    simp only [mul_assoc]
  have hVpow : ∀ {d x}, x ∈ V d → ∀ n, x ^ n ∈ V (n * d) := fun {d x} hx n => by
    induction n with
    | zero => change x ^ 0 * X = q ^ (0 * d) * (X * x ^ 0); simp
    | succ n ih => rw [pow_succ, add_mul, one_mul]; exact hV ih hx
  have vc : ∀ n, c n ∈ V 0 := fun n => by
    change c n * X = q ^ 0 * (X * c n); rw [pow_zero, one_mul, (hc n X).eq]
  have vX : X ∈ V 0 := by change X * X = q ^ 0 * (X * X); rw [pow_zero, one_mul]
  have vY : Y ∈ V 1 := by change Y * X = q ^ 1 * (X * Y); rw [pow_one, hXY]
  have vXY : X * Y ∈ V 1 := by simpa using hV vX vY
  have heV : ∀ a b, planeGen X Y c a b ∈ V b := fun a b => by
    unfold planeGen
    split_ifs with h1 h2 h3 h4 h5 h6
    · subst h1; simpa using hV (vc _) (hVpow vX a)
    · simpa using hV (vc _) (hVpow vY b)
    · subst h3; simpa using hV (vc _) (hVpow vXY a)
    · subst h4; simpa using hV (vc _) (hV (hVpow vX a) vY)
    · simpa using hV (vc _) (hV vX (hVpow vY b))
    · simpa using hV (vc _) (hV vX (hVpow vXY b))
    · exact zero_mem _
  have := pentagon he V (by simpa using hVpow vX 0) hQ hV heV fun b x hx h => by
    have h10 : planeGen X Y c 1 0 = c 0 * X := by simpa using planeGen_h (X := X) (Y := Y) (c := c) 0
    have hx' : x * X = q ^ (b + 1) * (X * x) := hx
    rw [h10, ← mul_assoc, (hc 0 x).symm.eq, mul_assoc, mul_assoc] at h
    have cancel : ∀ n y, c n * y = 0 → y = 0 := fun n y hy => by
      have := congrArg (· * y) (hcq n)
      simp only [one_mul] at this
      rw [← this, (hc n _).eq, mul_assoc, hy, mul_zero]
    have h2 : x * X = X * x := sub_eq_zero.mp (cancel 0 _ (by rw [mul_sub, h, sub_self]))
    refine hX x ?_
    have h3 : (q ^ (b + 1) - 1) * (X * x) = 0 := by rw [sub_mul, one_mul, ← hx', h2, sub_self]
    have := congrArg (· * (X * x)) (hcq b)
    simp only [mul_assoc, h3, mul_zero, one_mul] at this
    exact this.symm
  simpa only [planeGen_h, planeGen_v, planeGen_d] using this

end Plane

end QOU.BraidsAndKnots.EllipticHallPentagon
