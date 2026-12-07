import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Module.Basic
import Mathlib.Tactic

/-!
# The four-dimensional ε–ε contraction behind the Palatini trace reversal

Owner ruling #10757 (relayed by the M_tower lead, 2026-12-01): prove the tetrad Palatini
trace-reversal identity as a statement of algebra. **No physics claim.** This file does not
derive an Einstein equation; the choice of the four-dimensional Palatini action is a named
choice (`Choice.PalatiniAction4D`, to be registered), and nothing here selects it.

Setting. `R` is a commutative ring in which `2` is invertible, and the curvature components
`Rm c d m n` (`R^{cd}_{mn}`) take values in an `R`-module `A`. This covers components in any ring
`A` that is an `R`-algebra (in particular a noncommutative one): only the additive structure and the
action of integer and `R`-scalars are used. `Rm` is antisymmetric in each index pair. Indices run
over `Fin 4`; `eps4` is the Levi-Civita symbol; `Ric f a = Σ_d R^{fd}_{ad}`,
`Scal = Σ_{c,d} R^{cd}_{cd}`.

* `epsEps_contract_one`: `Σ_b ε_{abcd} ε_{fbmn}` is the generalised Kronecker delta
  `δ^{fmn}_{acd}` (finite check, `decide`).
* `palatini_contraction`: `Σ_{b,c,d,m,n} ε_{abcd} ε_{fbmn} R^{cd}_{mn} = 2 δ^f_a Scal − 4 Ric^f_a`.
* `palatini_trace_reversal`: `¼ (…) = −(Ric^f_a − ½ δ^f_a Scal)`.

No `sorry`, no axiom. Indices are raised and lowered trivially (Euclidean convention). In
Lorentzian signature, raising all four indices of `ε` contributes one overall factor `-1` to the
contraction; that sign is not tracked here.
-/

namespace QOU.Gravity.PalatiniTraceReversal

open scoped BigOperators

/-- Levi-Civita symbol on `Fin 4`: the sign of the product of pairwise differences. -/
def eps4 (a b c d : Fin 4) : ℤ :=
  Int.sign (((b : ℤ) - a) * ((c : ℤ) - a) * ((d : ℤ) - a) * ((c : ℤ) - b) * ((d : ℤ) - b)
    * ((d : ℤ) - c))

/-- Kronecker delta with integer values. -/
def kron (i j : Fin 4) : ℤ := if i = j then 1 else 0

/-- `Σ_b ε_{abcd} ε_{fbmn} = δ^{fmn}_{acd}` (generalised Kronecker delta), checked over all
`4⁶` index values. -/
theorem epsEps_contract_one : ∀ a f c d m n : Fin 4,
    (∑ b : Fin 4, eps4 a b c d * eps4 f b m n) =
      kron f a * (kron m c * kron n d - kron m d * kron n c)
      - kron f c * (kron m a * kron n d - kron m d * kron n a)
      + kron f d * (kron m a * kron n c - kron m c * kron n a) := by
  decide

variable {A : Type*} [AddCommGroup A]

/-- Ricci contraction `Ric^c_m = Σ_d R^{cd}_{md}`. -/
def ric (Rm : Fin 4 → Fin 4 → Fin 4 → Fin 4 → A) (c m : Fin 4) : A := ∑ d, Rm c d m d

/-- Scalar contraction `Scal = Σ_{c,d} R^{cd}_{cd}`. -/
def scal (Rm : Fin 4 → Fin 4 → Fin 4 → Fin 4 → A) : A := ∑ c, ∑ d, Rm c d c d

/-- The left-hand contraction `Σ_{b,c,d,m,n} ε_{abcd} ε_{fbmn} R^{cd}_{mn}`. -/
def epsEpsR (Rm : Fin 4 → Fin 4 → Fin 4 → Fin 4 → A) (a f : Fin 4) : A :=
  ∑ b, ∑ c, ∑ d, ∑ m, ∑ n, (eps4 a b c d * eps4 f b m n) • Rm c d m n

variable (Rm : Fin 4 → Fin 4 → Fin 4 → Fin 4 → A)

/-- An element killed by `2` is zero when `2` is invertible in a scalar ring. -/
theorem eq_zero_of_eq_neg (R : Type*) [CommRing R] [Invertible (2 : R)] [Module R A] {x : A}
    (h : x = -x) : x = 0 := by
  have h2 : (2 : R) • x = 0 := by
    rw [two_smul]; nth_rewrite 1 [h]; exact neg_add_cancel _
  have := congrArg (fun y => (⅟2 : R) • y) h2
  simpa [smul_smul] using this

/-- Antisymmetry in the first pair kills the diagonal (uses `2` invertible). -/
theorem diag_zero (R : Type*) [CommRing R] [Invertible (2 : R)] [Module R A] (hA : ∀ c d m n, Rm d c m n = -Rm c d m n) (c m n : Fin 4) :
    Rm c c m n = 0 :=
  eq_zero_of_eq_neg R (hA c c m n)

theorem epsEpsR_eq_kernel (a f : Fin 4) :
    epsEpsR Rm a f = ∑ c, ∑ d, ∑ m, ∑ n,
      (kron f a * (kron m c * kron n d - kron m d * kron n c)
      - kron f c * (kron m a * kron n d - kron m d * kron n a)
      + kron f d * (kron m a * kron n c - kron m c * kron n a)) • Rm c d m n := by
  unfold epsEpsR
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun c _ => ?_
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun d _ => ?_
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun m _ => ?_
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun n _ => ?_
  rw [← Finset.sum_smul, epsEps_contract_one]

/-- Summing an indicator `kron i j` over its first index picks the value at `j`. -/
theorem sum_kron_smul_left (j : Fin 4) (g : Fin 4 → A) :
    ∑ i, kron i j • g i = g j := by
  simp [kron, ite_smul]

theorem sum_kron_smul_right (j : Fin 4) (g : Fin 4 → A) :
    ∑ i, kron j i • g i = g j := by
  simp [kron, ite_smul]

/-- **The contraction identity.** `Σ_{b,c,d,m,n} ε_{abcd} ε_{fbmn} R^{cd}_{mn}
= 2 δ^f_a Scal − 4 Ric^f_a` for `R` antisymmetric in both index pairs. -/
theorem palatini_contraction (R : Type*) [CommRing R] [Invertible (2 : R)] [Module R A]
    (hA : ∀ c d m n, Rm d c m n = -Rm c d m n)
    (hB : ∀ c d m n, Rm c d n m = -Rm c d m n) (a f : Fin 4) :
    epsEpsR Rm a f = (2 * kron f a) • scal Rm - (4 : ℤ) • ric Rm f a := by
  rw [epsEpsR_eq_kernel]
  -- split the generalised delta into its six products
  have split : ∀ c d m n : Fin 4,
      (kron f a * (kron m c * kron n d - kron m d * kron n c)
        - kron f c * (kron m a * kron n d - kron m d * kron n a)
        + kron f d * (kron m a * kron n c - kron m c * kron n a)) • Rm c d m n
      = kron f a • (kron m c • kron n d • Rm c d m n)
        - kron f a • (kron m d • kron n c • Rm c d m n)
        - kron f c • (kron m a • kron n d • Rm c d m n)
        + kron f c • (kron m d • kron n a • Rm c d m n)
        + kron f d • (kron m a • kron n c • Rm c d m n)
        - kron f d • (kron m c • kron n a • Rm c d m n) := by
    intro c d m n
    simp only [mul_sub, sub_smul, add_smul, mul_smul]
    abel
  simp only [split, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.smul_sum]
  -- collapse the indicators (inner sums over n, then m, then the outer free index)
  simp only [sum_kron_smul_left, sum_kron_smul_right]
  -- what is left, written with the contractions
  have t2 : ∑ c, ∑ d, Rm c d d c = -scal Rm := by
    unfold scal; simp only [← Finset.sum_neg_distrib]
    exact Finset.sum_congr rfl fun c _ => Finset.sum_congr rfl fun d _ => hB c d c d
  have t4 : ∑ d, Rm f d d a = -ric Rm f a := by
    unfold ric; rw [← Finset.sum_neg_distrib]
    exact Finset.sum_congr rfl fun d _ => hB f d a d
  have t5 : ∑ c, Rm c f a c = -ric Rm f a := by
    unfold ric; rw [← Finset.sum_neg_distrib]
    exact Finset.sum_congr rfl fun c _ => hA f c a c
  have t6 : ∑ c, Rm c f c a = ric Rm f a := by
    unfold ric
    refine Finset.sum_congr rfl fun c _ => ?_
    rw [hA f c c a, hB f c a c, neg_neg]
  have e1 : ∑ x, ∑ y, Rm x y x y = scal Rm := rfl
  have e3 : ∑ x, Rm f x a x = ric Rm f a := rfl
  rw [e1, e3, t2, t4, t5, t6, mul_smul]
  simp only [smul_neg, sub_neg_eq_add]
  abel

/-- **Trace reversal.** `¼ Σ ε_{abcd} ε_{fbmn} R^{cd}_{mn} = −(Ric^f_a − ½ δ^f_a Scal)`. -/
theorem palatini_trace_reversal (R : Type*) [CommRing R] [Invertible (2 : R)] [Module R A]
    (hA : ∀ c d m n, Rm d c m n = -Rm c d m n)
    (hB : ∀ c d m n, Rm c d n m = -Rm c d m n) (a f : Fin 4) :
    ((⅟2 : R) * ⅟2) • epsEpsR Rm a f
      = -(ric Rm f a - ((⅟2 : R) * (kron f a : R)) • scal Rm) := by
  rw [palatini_contraction Rm R hA hB]
  have h2 : (2 : R) * ⅟2 = 1 := mul_invOf_self 2
  rw [smul_sub, ← Int.cast_smul_eq_zsmul R, ← Int.cast_smul_eq_zsmul R, smul_smul, smul_smul]
  push_cast
  have e1 : (⅟2 : R) * ⅟2 * (2 * (kron f a : R)) = ⅟2 * kron f a := by
    linear_combination (⅟2 * (kron f a : R)) * h2
  have e2 : (⅟2 : R) * ⅟2 * 4 = 1 := by linear_combination (1 + 2 * ⅟2) * h2
  rw [e1, e2, one_smul, neg_sub]

/-- **The Palatini density in frame components is `4 · Scal`.** Contracting the free indices of
`palatini_contraction` (`f = a`, summed) gives `Σ_{a,b,c,d,m,n} ε_{abcd} ε^{abmn} R^{cd}_{mn}
= 8 Scal − 4 Scal = 4 Scal`. This is the Palatini side of the comparison with the categorical gravity
term; it says nothing about `R_∫`. -/
theorem palatini_density_eq_four_scal (R : Type*) [CommRing R] [Invertible (2 : R)] [Module R A]
    (hA : ∀ c d m n, Rm d c m n = -Rm c d m n)
    (hB : ∀ c d m n, Rm c d n m = -Rm c d m n) :
    ∑ a, epsEpsR Rm a a = (4 : ℤ) • scal Rm := by
  simp only [palatini_contraction Rm R hA hB, Finset.sum_sub_distrib, ← Finset.sum_smul,
    ← Finset.smul_sum]
  have hk : ∑ a : Fin 4, 2 * kron a a = 8 := by decide
  have hr : ∑ a, ric Rm a a = scal Rm := rfl
  rw [hk, hr]
  abel

end QOU.Gravity.PalatiniTraceReversal
