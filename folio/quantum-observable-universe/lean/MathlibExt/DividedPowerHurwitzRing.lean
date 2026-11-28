/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Data.Rat.Lemmas
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Grothendieck–Berthelot Divided-Power (Hurwitz) Formal Series Ring (`qou-dfrg`)

Constructs over **any commutative ring `[CommRing R]`** (**zero `sorry`**, **zero custom axioms**,
**zero `[Field]` / `field_simp`**, **zero `Real.*`**, **zero `QOU.*` reservoir imports** per `BP008`)
the **Divided-Power (Hurwitz) Formal Series Ring** `HurwitzSeries R` ($R\langle\langle u\rangle\rangle$,
basis $\gamma_n = u^{[n]}$) with binomial Cauchy product
$$(f \star g)_n = \sum_{i = 0}^n \binom{n}{i}\, f_i\, g_{n - i},$$
requiring **no denominators** and remaining well-posed in arbitrary characteristic $p \ge 0$:

1. **Section 1 — Binomial Trinomial / Triangular Lemmas & `CommRing (HurwitzSeries R)`:**
   - Proves `choose_mul_trinomial` (`C(n, a) C(a, i) = C(n, i) C(n - i, a - i)`) and finite
     triangular double-sum swap `sum_triangle_swap`, assembling a diamond-free
     `CommRing (HurwitzSeries R)` instance over arbitrary `[CommRing R]`.
   - Defines divided-power basis elements `dpGamma n` ($\gamma_n = u^{[n]}$) and constant embedding
     `C : R →+* HurwitzSeries R`, proving `C_mul` (`(C c * f)_n = c * f_n`) and the
     Grothendieck–Berthelot divided-power multiplication law `dpGamma_mul_dpGamma`:
     $\gamma_i \star \gamma_j = \binom{i + j}{i}\,\gamma_{i + j}$.

2. **Section 2 — Divided-Power Derivative `dpDeriv`, Leibniz Rule, & Denominator-Free `expDP`:**
   - Defines $\partial_{\mathrm{DP}}(f)_n = f_{n + 1}$, proving $\partial_{\mathrm{DP}}(\gamma_0) = 0$,
     $\partial_{\mathrm{DP}}(\gamma_{n + 1}) = \gamma_n$, and the exact Leibniz rule
     `dpDeriv_mul` ($\partial_{\mathrm{DP}}(f \star g) = \partial_{\mathrm{DP}} f \star g + f \star \partial_{\mathrm{DP}} g$).
   - Defines `expDPScaled a` (`coeff n = a^n`) and `expDP R := expDPScaled 1` (`coeff n = 1` for all
     $n \ge 0$ — **zero $1/n!$ denominators**), proving $\partial_{\mathrm{DP}}(\mathrm{expDP}) = \mathrm{expDP}$,
     the addition law `expDPScaled a * expDPScaled b = expDPScaled (a + b)` (`expDPScaled_mul`), and
     explicit invertibility `expDPUnit R : (HurwitzSeries R)ˣ` over **every** `[CommRing R]`.

3. **Section 3 — Factorial Ring Homomorphism `toHurwitz` & Pure-Integer $4_1$ Kashaev Cumulant Series:**
   - Constructs the canonical ring homomorphism `toHurwitz : PowerSeries R →+* HurwitzSeries R`
     sending $f_n \mapsto n!\,f_n$, together with `HurwitzSeries.map : (R →+* S) → HurwitzSeries R →+* HurwitzSeries S`.
   - Defines `fourOneEvenKashaevHurwitz : HurwitzSeries ℤ` (`1 · γ₂ + 147 · γ₄ + 155919 · γ₆ + 627382323 · γ₈`)
     and proves (`toHurwitz_fourOneEvenScaled_eq_int`) that `toHurwitz ℚ` maps the $(27/4)^m$-scaled
     even $4_1$ Kashaev cumulant series in `PowerSeries ℚ` onto `map (Int.castRingHom ℚ) fourOneEvenKashaevHurwitz`.

-- Ref: [berthelot1974] Berthelot, Cohomologie cristalline des schémas de caractéristique p > 0, LNM 407, Springer (1974)
-- Ref: [keigher1997] Keigher, On the ring of Hurwitz series, Comm. Algebra 25 (1997) 1845-1859
-- Ref: [garoufalidis-zagier2023] Garoufalidis & Zagier, Knots, perturbative series and quantum modularity, Res. Math. Sci. 10 (2023)
-/

set_option autoImplicit false

namespace MathlibExt
namespace DividedPowerHurwitzRing

open scoped BigOperators

/-! ## Section 1: Combinatorial Identities & `CommRing (HurwitzSeries R)` -/

/-- Exact `ℕ` trinomial identity: for `i ≤ a ≤ n`, `C(n, a) * C(a, i) = C(n, i) * C(n - i, a - i)`. -/
theorem choose_mul_trinomial {n a i : ℕ} (hia : i ≤ a) (han : a ≤ n) :
    Nat.choose n a * Nat.choose a i = Nat.choose n i * Nat.choose (n - i) (a - i) := by
  have hin : i ≤ n := le_trans hia han
  have hsub_le : a - i ≤ n - i := Nat.sub_le_sub_right han i
  have hsub_sub : n - i - (a - i) = n - a := by omega
  have hpos : 0 < i.factorial * (a - i).factorial * (n - a).factorial :=
    Nat.mul_pos (Nat.mul_pos (Nat.factorial_pos i) (Nat.factorial_pos (a - i)))
      (Nat.factorial_pos (n - a))
  apply Nat.eq_of_mul_eq_mul_right hpos
  have lhs_eq :
      Nat.choose n a * Nat.choose a i * (i.factorial * (a - i).factorial * (n - a).factorial) =
        n.factorial := by
    calc Nat.choose n a * Nat.choose a i * (i.factorial * (a - i).factorial * (n - a).factorial)
        = Nat.choose n a * (Nat.choose a i * i.factorial * (a - i).factorial) * (n - a).factorial := by
            ring
      _ = Nat.choose n a * a.factorial * (n - a).factorial := by
            rw [Nat.choose_mul_factorial_mul_factorial hia]
      _ = n.factorial := Nat.choose_mul_factorial_mul_factorial han
  have rhs_eq :
      Nat.choose n i * Nat.choose (n - i) (a - i) *
          (i.factorial * (a - i).factorial * (n - a).factorial) =
        n.factorial := by
    calc Nat.choose n i * Nat.choose (n - i) (a - i) *
            (i.factorial * (a - i).factorial * (n - a).factorial)
        = Nat.choose n i * i.factorial *
            (Nat.choose (n - i) (a - i) * (a - i).factorial * (n - i - (a - i)).factorial) := by
            rw [hsub_sub]; ring
      _ = Nat.choose n i * i.factorial * (n - i).factorial := by
            rw [Nat.choose_mul_factorial_mul_factorial hsub_le]
      _ = n.factorial := Nat.choose_mul_factorial_mul_factorial hin
  exact lhs_eq.trans rhs_eq.symm

/-- Finite triangular double-sum reindexing over any `AddCommMonoid M`:
`∑_{a=0}^n ∑_{i=0}^a T(i, a - i) = ∑_{i=0}^n ∑_{j=0}^{n-i} T(i, j)`. -/
theorem sum_triangle_swap {M : Type*} [AddCommMonoid M] (n : ℕ) (T : ℕ → ℕ → M) :
    (∑ a ∈ Finset.range (n + 1), ∑ i ∈ Finset.range (a + 1), T i (a - i)) =
      ∑ i ∈ Finset.range (n + 1), ∑ j ∈ Finset.range (n - i + 1), T i j := by
  induction n with
  | zero => simp
  | succ k ih =>
    rw [Finset.sum_range_succ, ih, Finset.sum_range_succ (fun i => T i (k + 1 - i)),
      ← add_assoc, ← Finset.sum_add_distrib]
    have hcomb :
        (∑ x ∈ Finset.range (k + 1),
            ((∑ j ∈ Finset.range (k - x + 1), T x j) + T x (k + 1 - x))) =
          ∑ x ∈ Finset.range (k + 1), ∑ j ∈ Finset.range (k + 1 - x + 1), T x j := by
      refine Finset.sum_congr rfl fun x hx => ?_
      have _ : x ≤ k := Nat.lt_succ_iff.mp (Finset.mem_range.mp hx)
      have hsub : k + 1 - x = k - x + 1 := by omega
      rw [hsub, ← Finset.sum_range_succ]
    rw [hcomb]
    symm
    rw [Finset.sum_range_succ]
    simp

/-- **Grothendieck–Berthelot Divided-Power (Hurwitz) Formal Series** over `R`:
formal series $\sum_{n \ge 0} f_n \gamma_n(u)$ with basis $\gamma_n(u) = u^{[n]}$. -/
@[ext]
structure HurwitzSeries (R : Type*) where
  /-- Divided-power coefficient of $\gamma_n(u) = u^{[n]}$. -/
  coeff : ℕ → R

namespace HurwitzSeries

section CommRingStructure

variable {R : Type*} [CommRing R]

/-- Divided-power basis element $\gamma_n = u^{[n]}$. -/
def dpGamma (n : ℕ) : HurwitzSeries R :=
  ⟨fun k => if k = n then 1 else 0⟩

@[simp]
theorem coeff_dpGamma (n k : ℕ) :
    (dpGamma n : HurwitzSeries R).coeff k = if k = n then 1 else 0 := rfl

/-- Constant embedding `c ↦ c · γ₀`. -/
def C (c : R) : HurwitzSeries R :=
  ⟨fun k => if k = 0 then c else 0⟩

@[simp]
theorem coeff_C (c : R) (k : ℕ) :
    (C c : HurwitzSeries R).coeff k = if k = 0 then c else 0 := rfl

instance : Zero (HurwitzSeries R) := ⟨⟨fun _ => 0⟩⟩
instance : One (HurwitzSeries R) := ⟨dpGamma 0⟩
instance : Add (HurwitzSeries R) := ⟨fun f g => ⟨fun n => f.coeff n + g.coeff n⟩⟩
instance : Neg (HurwitzSeries R) := ⟨fun f => ⟨fun n => -f.coeff n⟩⟩
instance : Sub (HurwitzSeries R) := ⟨fun f g => ⟨fun n => f.coeff n - g.coeff n⟩⟩

/-- Binomial Cauchy product $(f \star g)_n = \sum_{i=0}^n \binom{n}{i} f_i g_{n-i}$ (zero division!). -/
instance : Mul (HurwitzSeries R) :=
  ⟨fun f g =>
    ⟨fun n => ∑ i ∈ Finset.range (n + 1), (Nat.choose n i : R) * f.coeff i * g.coeff (n - i)⟩⟩

@[simp] theorem coeff_zero (n : ℕ) : (0 : HurwitzSeries R).coeff n = 0 := rfl
@[simp] theorem coeff_one (n : ℕ) : (1 : HurwitzSeries R).coeff n = if n = 0 then 1 else 0 := rfl
@[simp] theorem coeff_add (f g : HurwitzSeries R) (n : ℕ) :
    (f + g).coeff n = f.coeff n + g.coeff n := rfl
@[simp] theorem coeff_neg (f : HurwitzSeries R) (n : ℕ) : (-f).coeff n = -f.coeff n := rfl
@[simp] theorem coeff_sub (f g : HurwitzSeries R) (n : ℕ) :
    (f - g).coeff n = f.coeff n - g.coeff n := rfl
@[simp] theorem coeff_mul (f g : HurwitzSeries R) (n : ℕ) :
    (f * g).coeff n =
      ∑ i ∈ Finset.range (n + 1), (Nat.choose n i : R) * f.coeff i * g.coeff (n - i) := rfl

private theorem hurwitz_mul_comm (f g : HurwitzSeries R) : f * g = g * f := by
  ext n
  rw [coeff_mul, coeff_mul, ← Finset.sum_range_reflect]
  refine Finset.sum_congr rfl fun i hi => ?_
  have hle : i ≤ n := Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
  simp only [Nat.add_sub_cancel]
  rw [Nat.sub_sub_self hle, Nat.choose_symm hle]
  ring

private theorem hurwitz_one_mul (f : HurwitzSeries R) : 1 * f = f := by
  ext n
  rw [coeff_mul]
  rw [Finset.sum_eq_single 0]
  · simp
  · intro b _ hb0
    simp [hb0]
  · intro h0
    exact absurd (Finset.mem_range.mpr (Nat.zero_lt_succ n)) h0

private theorem hurwitz_mul_assoc (f g h : HurwitzSeries R) : f * g * h = f * (g * h) := by
  ext n
  simp only [coeff_mul]
  let T : ℕ → ℕ → R := fun i j =>
    (Nat.choose n i : R) * (Nat.choose (n - i) j : R) *
      f.coeff i * g.coeff j * h.coeff (n - i - j)
  have lhs_rw :
      (∑ a ∈ Finset.range (n + 1),
          (Nat.choose n a : R) *
            (∑ i ∈ Finset.range (a + 1), (Nat.choose a i : R) * f.coeff i * g.coeff (a - i)) *
            h.coeff (n - a)) =
        ∑ a ∈ Finset.range (n + 1), ∑ i ∈ Finset.range (a + 1), T i (a - i) := by
    refine Finset.sum_congr rfl fun a ha => ?_
    have han : a ≤ n := Nat.lt_succ_iff.mp (Finset.mem_range.mp ha)
    rw [Finset.mul_sum, Finset.sum_mul]
    refine Finset.sum_congr rfl fun i hi => ?_
    have hia : i ≤ a := Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
    have htri := congrArg (Nat.cast (R := R)) (choose_mul_trinomial hia han)
    push_cast at htri
    have hsub : n - a = n - i - (a - i) := by omega
    dsimp only [T]
    rw [hsub]
    calc (Nat.choose n a : R) * ((Nat.choose a i : R) * f.coeff i * g.coeff (a - i)) *
            h.coeff (n - i - (a - i))
        = ((Nat.choose n a : R) * (Nat.choose a i : R)) *
            f.coeff i * g.coeff (a - i) * h.coeff (n - i - (a - i)) := by ring
      _ = (Nat.choose n i : R) * (Nat.choose (n - i) (a - i) : R) *
            f.coeff i * g.coeff (a - i) * h.coeff (n - i - (a - i)) := by rw [htri]
  rw [lhs_rw, sum_triangle_swap n T]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun j _ => by
    dsimp only [T]
    ring

/-- **`HurwitzSeries R` forms a `CommRing` over every `[CommRing R]` (zero denominators!).** -/
instance commRing : CommRing (HurwitzSeries R) where
  add := (· + ·)
  add_assoc a b c := by ext n; exact add_assoc _ _ _
  zero := 0
  zero_add a := by ext n; exact zero_add _
  add_zero a := by ext n; exact add_zero _
  nsmul m a := ⟨fun n => m • a.coeff n⟩
  nsmul_zero a := by ext n; exact zero_nsmul (a.coeff n)
  nsmul_succ m a := by ext n; exact succ_nsmul (a.coeff n) m
  neg := Neg.neg
  sub := Sub.sub
  sub_eq_add_neg a b := by ext n; exact sub_eq_add_neg _ _
  zsmul m a := ⟨fun n => m • a.coeff n⟩
  zsmul_zero' a := by ext n; exact zero_zsmul (a.coeff n)
  zsmul_succ' m a := by ext n; exact SubNegMonoid.zsmul_succ' m (a.coeff n)
  zsmul_neg' m a := by ext n; exact SubNegMonoid.zsmul_neg' m (a.coeff n)
  neg_add_cancel a := by ext n; exact neg_add_cancel _
  add_comm a b := by ext n; exact add_comm _ _
  mul := (· * ·)
  left_distrib a b c := by
    ext n
    simp only [coeff_mul, coeff_add, mul_add, Finset.sum_add_distrib]
  right_distrib a b c := by
    ext n
    simp only [coeff_mul, coeff_add]
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i _ => by ring
  zero_mul a := by ext n; simp [coeff_mul]
  mul_zero a := by ext n; simp [coeff_mul]
  mul_assoc := hurwitz_mul_assoc
  one := 1
  one_mul := hurwitz_one_mul
  mul_one a := (hurwitz_mul_comm a 1).trans (hurwitz_one_mul a)
  natCast m := C (m : R)
  natCast_zero := by
    ext n
    change (if n = 0 then ((0 : ℕ) : R) else 0) = 0
    simp
  natCast_succ m := by
    ext n
    change (if n = 0 then ((m + 1 : ℕ) : R) else 0) =
      (if n = 0 then (m : R) else 0) + (if n = 0 then 1 else 0)
    cases n <;> simp
  intCast z := C (z : R)
  intCast_ofNat m := by
    ext n
    change (if n = 0 then ((m : ℤ) : R) else 0) = if n = 0 then (m : R) else 0
    cases n <;> simp
  intCast_negSucc m := by
    ext n
    change (if n = 0 then ((Int.negSucc m : ℤ) : R) else 0) =
      -(if n = 0 then ((m + 1 : ℕ) : R) else 0)
    cases n <;> simp [Int.negSucc_eq]
  mul_comm := hurwitz_mul_comm

/-- Scalar multiplication via `C c * f` acts coefficientwise (`(C c * f)_n = c * f_n`). -/
theorem C_mul (c : R) (f : HurwitzSeries R) :
    C c * f = ⟨fun n => c * f.coeff n⟩ := by
  ext n
  rw [coeff_mul, Finset.sum_eq_single 0]
  · simp
  · intro b _ hb0
    simp [hb0]
  · intro h0
    exact absurd (Finset.mem_range.mpr (Nat.zero_lt_succ n)) h0

@[simp]
theorem coeff_C_mul (c : R) (f : HurwitzSeries R) (n : ℕ) :
    (C c * f).coeff n = c * f.coeff n := by
  rw [C_mul]

/-- **Grothendieck–Berthelot Divided-Power Basis Product Law:**
$\gamma_i \star \gamma_j = \binom{i + j}{i}\,\gamma_{i + j}$ over every `[CommRing R]`. -/
theorem dpGamma_mul_dpGamma (i j : ℕ) :
    (dpGamma i : HurwitzSeries R) * dpGamma j =
      C (Nat.choose (i + j) i : R) * dpGamma (i + j) := by
  ext n
  rw [coeff_mul, coeff_C_mul, coeff_dpGamma]
  by_cases hn : n = i + j
  · subst hn
    rw [if_pos rfl, mul_one, Finset.sum_eq_single i]
    · simp
    · intro k _ hki
      simp [hki]
    · intro hi_not
      exact absurd (Finset.mem_range.mpr (by omega)) hi_not
  · rw [if_neg hn, mul_zero]
    refine Finset.sum_eq_zero fun k hk => ?_
    have _ : k ≤ n := Nat.lt_succ_iff.mp (Finset.mem_range.mp hk)
    by_cases hki : k = i
    · subst hki
      have hnej : n - k ≠ j := by omega
      simp [hnej]
    · simp [hki]

end CommRingStructure

/-! ## Section 2: Divided-Power Derivative `dpDeriv`, Leibniz Rule, & Denominator-Free `expDP` -/

section DerivativeAndExponential

/-- Divided-power derivative $\partial_{\mathrm{DP}}(f)_n = f_{n+1}$ (`∂_DP(u^{[n+1]}) = u^{[n]}`). -/
def dpDeriv {R : Type*} (f : HurwitzSeries R) : HurwitzSeries R :=
  ⟨fun n => f.coeff (n + 1)⟩

@[simp]
theorem coeff_dpDeriv {R : Type*} (f : HurwitzSeries R) (n : ℕ) :
    (dpDeriv f).coeff n = f.coeff (n + 1) := rfl

variable {R : Type*} [CommRing R]

theorem dpDeriv_dpGamma_zero : dpDeriv (dpGamma 0 : HurwitzSeries R) = 0 := by
  ext n
  simp

theorem dpDeriv_dpGamma_succ (n : ℕ) :
    dpDeriv (dpGamma (n + 1) : HurwitzSeries R) = dpGamma n := by
  ext k
  simp [Nat.add_right_cancel_iff]

/-- **Exact Divided-Power Leibniz Rule (`dpDeriv_mul`):**
$\partial_{\mathrm{DP}}(f \star g) = \partial_{\mathrm{DP}} f \star g + f \star \partial_{\mathrm{DP}} g$
over every `[CommRing R]`. -/
theorem dpDeriv_mul (f g : HurwitzSeries R) :
    dpDeriv (f * g) = dpDeriv f * g + f * dpDeriv g := by
  ext n
  simp only [coeff_dpDeriv, coeff_add, coeff_mul]
  rw [Finset.sum_range_succ' _ (n + 1)]
  simp only [Nat.choose_zero_right, Nat.cast_one, one_mul, Nat.sub_zero]
  have hpascal :
      (∑ k ∈ Finset.range (n + 1),
          (Nat.choose (n + 1) (k + 1) : R) * f.coeff (k + 1) * g.coeff (n + 1 - (k + 1))) =
        (∑ k ∈ Finset.range (n + 1), (Nat.choose n k : R) * f.coeff (k + 1) * g.coeff (n - k)) +
          ∑ k ∈ Finset.range (n + 1), (Nat.choose n (k + 1) : R) * f.coeff (k + 1) * g.coeff (n - k) := by
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [Nat.succ_sub_succ_eq_sub, Nat.choose_succ_succ n k, Nat.cast_add]
    ring
  rw [hpascal, add_assoc]
  congr 1
  rw [Finset.sum_range_succ _ n]
  have hlast : (Nat.choose n (n + 1) : R) = 0 := by
    rw [Nat.choose_eq_zero_of_lt (Nat.lt_succ_self n), Nat.cast_zero]
  rw [hlast, zero_mul, zero_mul, add_zero]
  symm
  rw [Finset.sum_range_succ' _ n]
  simp only [Nat.choose_zero_right, Nat.cast_one, one_mul, Nat.sub_zero]
  congr 1
  refine Finset.sum_congr rfl fun k hk => ?_
  have _ : k < n := Finset.mem_range.mp hk
  have hsub : n - (k + 1) + 1 = n - k := by omega
  rw [hsub]

/-- Scaled divided-power exponential $\exp_{\mathrm{DP}}(a u) = \sum_{n \ge 0} a^n \gamma_n(u)$
with **pure ring powers $a^n$ and zero $1/n!$ denominators**. -/
def expDPScaled (a : R) : HurwitzSeries R :=
  ⟨fun n => a ^ n⟩

/-- Canonical denominator-free exponential `expDP R := ∑_{n ≥ 0} 1 · γ_n(u)` over **any** `[CommRing R]`. -/
def expDP (R : Type*) [CommRing R] : HurwitzSeries R :=
  expDPScaled 1

@[simp]
theorem coeff_expDPScaled (a : R) (n : ℕ) :
    (expDPScaled a).coeff n = a ^ n := rfl

@[simp]
theorem coeff_expDP (n : ℕ) :
    (expDP R).coeff n = 1 := by
  simp [expDP]

/-- **Differential Eigenvalue Identity (`∂_DP(expDPScaled a) = C a * expDPScaled a`, `∂_DP(expDP) = expDP`):** -/
theorem dpDeriv_expDPScaled (a : R) :
    dpDeriv (expDPScaled a) = C a * expDPScaled a := by
  ext n
  simp [pow_succ']

theorem dpDeriv_expDP :
    dpDeriv (expDP R) = expDP R := by
  ext n
  simp

/-- **Denominator-Free Exponential Addition Law (`expDPScaled a * expDPScaled b = expDPScaled (a + b)`):**
Proved directly from `add_pow` over **every** `[CommRing R]` (including positive characteristic!). -/
theorem expDPScaled_mul (a b : R) :
    expDPScaled a * expDPScaled b = expDPScaled (a + b) := by
  ext n
  rw [coeff_mul, coeff_expDPScaled, add_pow]
  refine Finset.sum_congr rfl fun i _ => by
    simp only [coeff_expDPScaled]
    ring

theorem expDPScaled_zero : expDPScaled (0 : R) = 1 := by
  ext n
  cases n <;> simp

/-- **`expDP R` is an Explicit Unit in `(HurwitzSeries R)ˣ` with Inverse `expDPScaled (-1)`:** -/
def expDPUnit (R : Type*) [CommRing R] : (HurwitzSeries R)ˣ where
  val := expDP R
  inv := expDPScaled (-1 : R)
  val_inv := by
    change expDPScaled (1 : R) * expDPScaled (-1 : R) = 1
    rw [expDPScaled_mul, add_neg_cancel, expDPScaled_zero]
  inv_val := by
    change expDPScaled (-1 : R) * expDPScaled (1 : R) = 1
    rw [expDPScaled_mul, neg_add_cancel, expDPScaled_zero]

end DerivativeAndExponential

/-! ## Section 3: Factorial Ring Homomorphism `toHurwitz` & Pure-Integer $4_1$ Kashaev Series -/

section FactorialBridgeAndFourOne

/-- Functorial base-change ring homomorphism `HurwitzSeries R →+* HurwitzSeries S`. -/
def map {R S : Type*} [CommRing R] [CommRing S] (φ : R →+* S) :
    HurwitzSeries R →+* HurwitzSeries S where
  toFun f := ⟨fun n => φ (f.coeff n)⟩
  map_one' := by
    ext n
    cases n <;> simp
  map_mul' f g := by
    ext n
    simp [coeff_mul, map_sum, map_mul, map_natCast]
  map_zero' := by ext n; simp
  map_add' f g := by ext n; simp

@[simp]
theorem coeff_map {R S : Type*} [CommRing R] [CommRing S] (φ : R →+* S)
    (f : HurwitzSeries R) (n : ℕ) :
    (map φ f).coeff n = φ (f.coeff n) := rfl

/-- **Canonical Factorial Ring Homomorphism `toHurwitz : PowerSeries R →+* HurwitzSeries R`:**
Sends $f = \sum f_n X^n \in R[[X]]$ to $\sum (n!\,f_n)\,\gamma_n(u) \in R\langle\langle u\rangle\rangle$. -/
noncomputable def toHurwitz (R : Type*) [CommRing R] :
    PowerSeries R →+* HurwitzSeries R where
  toFun f := ⟨fun n => (n.factorial : R) * PowerSeries.coeff n f⟩
  map_one' := by
    ext n
    cases n <;> simp [PowerSeries.coeff_one]
  map_mul' f g := by
    ext n
    simp only [coeff_mul]
    rw [PowerSeries.coeff_mul,
      Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun i j => PowerSeries.coeff i f * PowerSeries.coeff j g) n,
      Finset.mul_sum]
    refine Finset.sum_congr rfl fun i hi => ?_
    have hle : i ≤ n := Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
    have hfact := congrArg (Nat.cast (R := R)) (Nat.choose_mul_factorial_mul_factorial hle).symm
    push_cast at hfact
    rw [hfact]
    ring
  map_zero' := by ext n; simp
  map_add' f g := by
    ext n
    simp [mul_add]

@[simp]
theorem coeff_toHurwitz {R : Type*} [CommRing R] (f : PowerSeries R) (n : ℕ) :
    (toHurwitz R f).coeff n = (n.factorial : R) * PowerSeries.coeff n f := rfl

/-- Over `ℚ`, `toHurwitz` sends $\sum X^n / n!$ onto the denominator-free `expDP ℚ`. -/
theorem toHurwitz_rat_expSeries :
    toHurwitz ℚ (PowerSeries.mk fun n => 1 / (n.factorial : ℚ)) = expDP ℚ := by
  ext n
  have hne : (n.factorial : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero n)
  simp only [coeff_toHurwitz, PowerSeries.coeff_mk, one_div, coeff_expDP]
  exact mul_inv_cancel₀ hne

/-- **Pure-Integer Divided-Power $4_1$ Even Kashaev Cumulant Series (`fourOneEvenKashaevHurwitz ∈ HurwitzSeries ℤ`):**
In the natural tetrahedral step variable $v = \frac{3\sqrt{3}\,\pi}{2 N}$ ($v^2 = \frac{27}{4}\frac{\pi^2}{N^2}$),
all factorial, $2$-adic, $3$-adic, $5$-adic, and $7$-adic denominators in $\omega_{2m}(4_1)$ (`m = 1..4`)
cancel identically, yielding the pure integer Hurwitz series
$$1\,\gamma_2 + 147\,\gamma_4 + 155919\,\gamma_6 + 627382323\,\gamma_8 \in \mathbb{Z}\langle\langle v\rangle\rangle.$$ -/
def fourOneEvenKashaevHurwitz : HurwitzSeries ℤ :=
  C 1 * dpGamma 2 + C 147 * dpGamma 4 +
    C 155919 * dpGamma 6 + C 627382323 * dpGamma 8

/-- Scaled rational $4_1$ even Kashaev formal series through order $8$ in `PowerSeries ℚ`. -/
noncomputable def fourOneEvenScaledPowerSeries : PowerSeries ℚ :=
  PowerSeries.mk fun n =>
    match n with
    | 2 => (2 / 27 : ℚ) * (27 / 4 : ℚ) ^ 1
    | 4 => (98 / 729 : ℚ) * (27 / 4 : ℚ) ^ 2
    | 6 => (207892 / 295245 : ℚ) * (27 / 4 : ℚ) ^ 3
    | 8 => (139418294 / 18600435 : ℚ) * (27 / 4 : ℚ) ^ 4
    | _ => 0

/-- **Exact Denominator-Clearing Theorem (`toHurwitz_fourOneEvenScaled_eq_int`):**
`toHurwitz ℚ` maps `fourOneEvenScaledPowerSeries` identically onto the integer Hurwitz series
`fourOneEvenKashaevHurwitz` (`1, 147, 155919, 627382323 ∈ ℤ`). -/
theorem toHurwitz_fourOneEvenScaled_eq_int :
    toHurwitz ℚ fourOneEvenScaledPowerSeries =
      map (Int.castRingHom ℚ) fourOneEvenKashaevHurwitz ∧
      fourOneEvenKashaevHurwitz.coeff 2 = 1 ∧
      fourOneEvenKashaevHurwitz.coeff 4 = 147 ∧
      fourOneEvenKashaevHurwitz.coeff 6 = 155919 ∧
      fourOneEvenKashaevHurwitz.coeff 8 = 627382323 := by
  have hcoeff : ∀ n : ℕ, fourOneEvenKashaevHurwitz.coeff n =
      (if n = 2 then 1 else 0) + (if n = 4 then 147 else 0) +
        (if n = 6 then 155919 else 0) + (if n = 8 then 627382323 else 0) := by
    intro n
    simp only [fourOneEvenKashaevHurwitz, coeff_add, coeff_C_mul, coeff_dpGamma,
      mul_ite, mul_one, mul_zero]
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · ext n
    rw [coeff_toHurwitz, coeff_map, hcoeff]
    match n with
    | 0 | 1 | 3 | 5 | 7 =>
      norm_num [fourOneEvenScaledPowerSeries, Nat.factorial]
    | 2 =>
      norm_num [fourOneEvenScaledPowerSeries, Nat.factorial]
    | 4 =>
      norm_num [fourOneEvenScaledPowerSeries, Nat.factorial]
    | 6 =>
      norm_num [fourOneEvenScaledPowerSeries, Nat.factorial]
    | 8 =>
      norm_num [fourOneEvenScaledPowerSeries, Nat.factorial]
    | k + 9 =>
      have h2 : k + 9 ≠ 2 := by omega
      have h4 : k + 9 ≠ 4 := by omega
      have h6 : k + 9 ≠ 6 := by omega
      have h8 : k + 9 ≠ 8 := by omega
      simp [fourOneEvenScaledPowerSeries, h2, h4, h6, h8]
  · rw [hcoeff]; decide
  · rw [hcoeff]; decide
  · rw [hcoeff]; decide
  · rw [hcoeff]; decide

end FactorialBridgeAndFourOne

end HurwitzSeries

end DividedPowerHurwitzRing
end MathlibExt
