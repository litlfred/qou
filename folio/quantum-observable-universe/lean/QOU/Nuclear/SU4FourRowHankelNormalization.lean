import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Algebra.Polynomial.BigOperators
import MathlibExt.CauchyBinet
import BraidKnotOctonion.SYTBetaGapVandermonde
import MathlibExt.UqSl2Modules

/-!
# The `q`-Plancherel weights of the shapes with at most four rows

Let `R` be a commutative ring and `q` a unit of `R`, `[m] = q^{m-1} + q^{m-3} + ⋯ + q^{1-m}` and
`h = q - q⁻¹`, so that `h [m] = q^m - q^{-m}`. For a partition `λ` of `n` with at most four rows put
`W_λ = [n]! / ∏ [hook]²` (`w4`), and let `Z_n` be the sum of these weights (`z4`). Suppose `[m]` is a
unit for `1 ≤ m ≤ n + 3`.

* `z4_eq_hankel_det_coeff`: `h^12 Z_n = [n]! [X^{n+6}] det (F_{j+k})`, `0 ≤ j, k ≤ 3`, where
  `F_m = Σ_{s ≤ n+3} q^{(2m-6)s} ([s]!)⁻² X^s` (`hankelSeries`).
* `w4_pos`, `w4_lt_z4`: in an ordered ring with `q > 0` every `W_λ` is positive, and `W_λ < Z_n` for
  `n ≥ 2`. So the quotients `W_λ / Z_n` lie between `0` and `1` when `Z_n` is a unit
  (`w4Norm_mem_Ioo`), and they add up to `1` (`sum_w4Norm_eq_one`). In an ordered field every `[m]`,
  `m ≥ 1`, is a unit for `q > 0`.

*Proof.* The shapes correspond to the four-element subsets `{ℓ₁, …, ℓ₄}` of `{0, …, n + 3}` with sum
`n + 6` (`FourRowPartition.equivSelector`), and `∏ [hook] · ∏_{i<j} [ℓᵢ - ℓⱼ] = ∏ [ℓᵢ]!`
(`fourRow_hook_shiftedPart_identity`). By Vandermonde the minor of `(q^{(2j-3)s} / [s]!)` in the columns
`ℓᵢ` is `h⁶ / ∏ [hook]` (`det_minor_mul_hooks`), and the sum over the minors is the determinant, by
Cauchy and Binet. ∎
-/

set_option autoImplicit false

namespace QOU.Nuclear.SU4FourRowHankelNormalization

open Matrix Finset Polynomial
open UqSl2Mod (qInt sub_mul_qInt qInt_succ qInt_zero)
open CauchyBinet (Selector minorA minorB det_mul_eq_sum_minors)
open QOU.Mathlib.SYTBeta (prodHooksF descFactF betaNum prodHooksF_mul_pair_prod)

/-! ## §1. Four-Row Partitions and the Frobenius Shifted-Part Selector Bijection -/

/-- A partition `λ = (λ₁, λ₂, λ₃, λ₄)` of `n` into at most four parts (`λ₁ ≥ λ₂ ≥ λ₃ ≥ λ₄ ≥ 0`),
padded with trailing zeros to length `4`. -/
structure FourRowPartition (n : ℕ) where
  lam1 : ℕ
  lam2 : ℕ
  lam3 : ℕ
  lam4 : ℕ
  h12 : lam2 ≤ lam1
  h23 : lam3 ≤ lam2
  h34 : lam4 ≤ lam3
  hsum : lam1 + lam2 + lam3 + lam4 = n
  deriving DecidableEq

namespace FourRowPartition

@[ext]
theorem ext {n : ℕ} {p q : FourRowPartition n}
    (h1 : p.lam1 = q.lam1) (h2 : p.lam2 = q.lam2)
    (h3 : p.lam3 = q.lam3) (h4 : p.lam4 = q.lam4) : p = q := by
  cases p; cases q; simp_all

/-- Underlying 4-element `List ℕ` `[λ₁, λ₂, λ₃, λ₄]`. Trailing zeros contribute empty row
products (`List.range 0 = []`) and zero column-length increments (`0 > j` is false), so
`prodHooksF` agrees with the unpadded partition. -/
def toList {n : ℕ} (p : FourRowPartition n) : List ℕ :=
  [p.lam1, p.lam2, p.lam3, p.lam4]

theorem toList_sorted {n : ℕ} (p : FourRowPartition n) :
    List.Pairwise (· ≥ ·) p.toList := by
  simp [toList, p.h12, p.h23, p.h34, le_trans p.h23 p.h12,
    le_trans p.h34 p.h23, le_trans p.h34 (le_trans p.h23 p.h12)]

/-- Strictly increasing Frobenius shifted-part map `Fin 4 → Fin (n + 4)`:
`(λ₄, λ₃ + 1, λ₂ + 2, λ₁ + 3)`. -/
def selFun {n : ℕ} (p : FourRowPartition n) : Fin 4 → Fin (n + 4) :=
  ![⟨p.lam4, by have := p.hsum; omega⟩,
    ⟨p.lam3 + 1, by have := p.hsum; omega⟩,
    ⟨p.lam2 + 2, by have := p.hsum; omega⟩,
    ⟨p.lam1 + 3, by have := p.hsum; omega⟩]

theorem strictMono_selFun {n : ℕ} (p : FourRowPartition n) :
    StrictMono (selFun p) := by
  intro a b hab
  have h12 := p.h12
  have h23 := p.h23
  have h34 := p.h34
  fin_cases a <;> fin_cases b <;> simp_all [selFun, Fin.lt_def] <;> omega

/-- The `Selector 4 (n + 4)` associated to a 4-row partition of `n`. -/
def toSelector {n : ℕ} (p : FourRowPartition n) : Selector 4 (n + 4) :=
  ⟨selFun p, strictMono_selFun p⟩

@[simp]
theorem toSelector_val_0 {n : ℕ} (p : FourRowPartition n) :
    (p.toSelector.1 0).val = p.lam4 := rfl

@[simp]
theorem toSelector_val_1 {n : ℕ} (p : FourRowPartition n) :
    (p.toSelector.1 1).val = p.lam3 + 1 := rfl

@[simp]
theorem toSelector_val_2 {n : ℕ} (p : FourRowPartition n) :
    (p.toSelector.1 2).val = p.lam2 + 2 := rfl

@[simp]
theorem toSelector_val_3 {n : ℕ} (p : FourRowPartition n) :
    (p.toSelector.1 3).val = p.lam1 + 3 := rfl

theorem sum_toSelector {n : ℕ} (p : FourRowPartition n) :
    (∑ r : Fin 4, (p.toSelector.1 r).val) = n + 6 := by
  have hs := p.hsum
  rw [Fin.sum_univ_four]
  simp only [toSelector_val_0, toSelector_val_1, toSelector_val_2, toSelector_val_3]
  omega

/-- Inverse map reconstructing a `FourRowPartition n` from any `Selector 4 (n + 4)` whose
four entries sum to `n + 6`. -/
def ofSelectorSum {n : ℕ} (f : Selector 4 (n + 4))
    (hsum : (∑ r : Fin 4, (f.1 r).val) = n + 6) : FourRowPartition n :=
  have h01 : (f.1 0).val < (f.1 1).val := f.2 (by decide : (0 : Fin 4) < 1)
  have h12 : (f.1 1).val < (f.1 2).val := f.2 (by decide : (1 : Fin 4) < 2)
  have h23 : (f.1 2).val < (f.1 3).val := f.2 (by decide : (2 : Fin 4) < 3)
  have hs4 : (f.1 0).val + (f.1 1).val + (f.1 2).val + (f.1 3).val = n + 6 := by
    simpa [Fin.sum_univ_four, add_assoc] using hsum
  { lam1 := (f.1 3).val - 3
    lam2 := (f.1 2).val - 2
    lam3 := (f.1 1).val - 1
    lam4 := (f.1 0).val
    h12 := by omega
    h23 := by omega
    h34 := by omega
    hsum := by omega }

theorem ofSelectorSum_toSelector {n : ℕ} (p : FourRowPartition n) :
    ofSelectorSum p.toSelector p.sum_toSelector = p := by
  ext <;> simp [ofSelectorSum]

theorem toSelector_ofSelectorSum {n : ℕ} (f : Selector 4 (n + 4))
    (hsum : (∑ r : Fin 4, (f.1 r).val) = n + 6) :
    (ofSelectorSum f hsum).toSelector = f := by
  have h01 : (f.1 0).val < (f.1 1).val := f.2 (by decide : (0 : Fin 4) < 1)
  have h12 : (f.1 1).val < (f.1 2).val := f.2 (by decide : (1 : Fin 4) < 2)
  have h23 : (f.1 2).val < (f.1 3).val := f.2 (by decide : (2 : Fin 4) < 3)
  apply Subtype.ext
  funext r
  fin_cases r <;> apply Fin.ext <;> simp [ofSelectorSum, toSelector, selFun] <;> omega

/-- Exact bijection between 4-row partitions of `n` and strictly increasing 4-element subsets
of `{0, …, n + 6}` with sum `n + 6`. -/
def equivSelector (n : ℕ) :
    FourRowPartition n ≃ {f : Selector 4 (n + 4) // (∑ r : Fin 4, (f.1 r).val) = n + 6} where
  toFun p := ⟨p.toSelector, p.sum_toSelector⟩
  invFun f := ofSelectorSum f.1 f.2
  left_inv p := ofSelectorSum_toSelector p
  right_inv f := Subtype.ext (toSelector_ofSelectorSum f.1 f.2)

instance (n : ℕ) : Fintype (FourRowPartition n) :=
  Fintype.ofEquiv _ (equivSelector n).symm

end FourRowPartition

/-! ## §2. Divisor-Free Frobenius Shifted-Part Hook Identity (`[CommMonoid M]`) -/

/-- **Divisor-free Frobenius shifted-part hook identity for 4-row Young diagrams.**
Over any commutative monoid `M` and weight `w : ℕ → M`, for every `p : FourRowPartition n` with
shifted parts `ℓ₁ = λ₁ + 3 > ℓ₂ = λ₂ + 2 > ℓ₃ = λ₃ + 1 > ℓ₄ = λ₄`:
`∏_{□ ∈ p} w(h(□)) · ∏_{1 ≤ i < j ≤ 4} w(ℓ_i - ℓ_j) = ∏_{i=1}^4 descFactF w ℓ_i`. -/
theorem fourRow_hook_shiftedPart_identity {M : Type*} [CommMonoid M] {n : ℕ}
    (w : ℕ → M) (p : FourRowPartition n) :
    prodHooksF w p.toList *
      (w ((p.lam1 + 3) - (p.lam2 + 2)) *
       w ((p.lam1 + 3) - (p.lam3 + 1)) *
       w ((p.lam1 + 3) - p.lam4) *
       w ((p.lam2 + 2) - (p.lam3 + 1)) *
       w ((p.lam2 + 2) - p.lam4) *
       w ((p.lam3 + 1) - p.lam4))
      = descFactF w (p.lam1 + 3) *
        descFactF w (p.lam2 + 2) *
        descFactF w (p.lam3 + 1) *
        descFactF w p.lam4 := by
  have h := prodHooksF_mul_pair_prod w p.toList p.toList_sorted
  have hr4 : List.range 4 = [0, 1, 2, 3] := rfl
  simp only [FourRowPartition.toList, List.length_cons, List.length_nil] at h
  rw [hr4] at h
  simpa [betaNum, Finset.prod_range_succ, mul_assoc, FourRowPartition.toList] using h

/-! ## §3. 4×4 Vandermonde & Column/Row Scaling Determinant Lemmas (`[CommRing R]`) -/

section CommRingDet

variable {R : Type*} [CommRing R]

/-- Explicit `4 × 4` Vandermonde determinant over any commutative ring `R`. -/
theorem det_vandermonde_four (u0 u1 u2 u3 : R) :
    (Matrix.of fun j r : Fin 4 => (![u0, u1, u2, u3] r) ^ (j : ℕ)).det =
      (u1 - u0) * (u2 - u0) * (u3 - u0) * (u2 - u1) * (u3 - u1) * (u3 - u2) := by
  simp [Matrix.det_succ_row_zero, Fin.sum_univ_succ, Fin.succAbove]
  ring

/-- Column-scaling of a `4 × 4` determinant over any commutative ring `R`. -/
theorem det_colScale_four (M : Matrix (Fin 4) (Fin 4) R) (c : Fin 4 → R) :
    (Matrix.of fun j r : Fin 4 => c r * M j r).det =
      (c 0 * c 1 * c 2 * c 3) * M.det := by
  simp [Matrix.det_succ_row_zero, Fin.sum_univ_succ, Fin.succAbove]
  ring

/-- Row-scaling of a `4 × 4` determinant over any commutative ring `R`. -/
theorem det_rowScale_four (M : Matrix (Fin 4) (Fin 4) R) (c : Fin 4 → R) :
    (Matrix.of fun r k : Fin 4 => M r k * c r).det =
      M.det * (c 0 * c 1 * c 2 * c 3) := by
  simp [Matrix.det_succ_row_zero, Fin.sum_univ_succ, Fin.succAbove]
  ring

end CommRingDet

/-! ## §4. The weights and the Hankel determinant -/

section Weights

variable {R : Type*} [CommRing R] (q : Rˣ)

/-- `[m]! = [m] [m-1] ⋯ [1]`. -/
def qFact (m : ℕ) : R := descFactF (qInt q) m

@[simp] theorem qFact_zero : qFact q 0 = 1 := rfl

theorem isUnit_qFact {N : ℕ} (hu : ∀ m, 1 ≤ m → m ≤ N → IsUnit (qInt q m)) {m : ℕ} (hm : m ≤ N) :
    IsUnit (qFact q m) := by
  unfold qFact descFactF
  refine IsUnit.prod_iff.2 fun j hj => ?_
  rw [Finset.mem_range] at hj
  exact hu _ (by omega) (by omega)

/-- The product of the hook quantum integers. -/
def hooks {n : ℕ} (p : FourRowPartition n) : R := prodHooksF (qInt q) p.toList

/-- The weight `W_λ = [n]! / ∏ [hook]²`. -/
noncomputable def w4 {n : ℕ} (p : FourRowPartition n) : R := qFact q n * Ring.inverse (hooks q p) ^ 2

/-- `Z_n`, the sum of the weights over the shapes with at most four rows. -/
noncomputable def z4 (n : ℕ) : R := ∑ p : FourRowPartition n, w4 q p

/-- `W_λ / Z_n`. -/
noncomputable def w4Norm {n : ℕ} (p : FourRowPartition n) : R := w4 q p * Ring.inverse (z4 q n)

/-- The entry `q^{(2j-3)s} / [s]!`. -/
noncomputable def hankelFactorEntry (j : Fin 4) (s : ℕ) : R :=
  ((q ^ ((2 * (j : ℤ) - 3) * s) : Rˣ) : R) * Ring.inverse (qFact q s)

/-- `F_m = Σ_{s ≤ N} q^{(2m-6)s} ([s]!)⁻² X^s`. -/
noncomputable def hankelSeries (N m : ℕ) : R[X] :=
  ∑ s ∈ Finset.range (N + 1),
    C (((q ^ ((2 * (m : ℤ) - 6) * s) : Rˣ) : R) * Ring.inverse (qFact q s) ^ 2) * X ^ s

/-- `h [b - a] q^a q^b = q^{2b} - q^{2a}` for `a ≤ b`. -/
theorem qInt_sub_eq {a b : ℕ} (hab : a ≤ b) :
    ((q : R) - ((q⁻¹ : Rˣ) : R)) * qInt q (b - a) * ((q : R) ^ a * (q : R) ^ b)
      = ((q : R) ^ b) ^ 2 - ((q : R) ^ a) ^ 2 := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hab
  have h1 : (q : R) ^ d * ((q⁻¹ : Rˣ) : R) ^ d = 1 := by rw [← mul_pow, Units.mul_inv, one_pow]
  rw [Nat.add_sub_cancel_left, sub_mul_qInt, pow_add]
  linear_combination (-((q : R) ^ a) ^ 2) * h1

/-- Vandermonde: the minor of the entries `q^{(2j-3)s} / [s]!` in the columns `f`. -/
theorem det_hankelFactor_minor {N : ℕ} (hu : ∀ m, 1 ≤ m → m ≤ N → IsUnit (qInt q m)) (f : Selector 4 (N + 1)) :
    (of fun j r : Fin 4 => hankelFactorEntry q j (f.1 r).val).det
        * (qFact q (f.1 0).val * qFact q (f.1 1).val * qFact q (f.1 2).val * qFact q (f.1 3).val)
      = ((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 6 *
        (qInt q ((f.1 1).val - (f.1 0).val) * qInt q ((f.1 2).val - (f.1 0).val) *
         qInt q ((f.1 3).val - (f.1 0).val) * qInt q ((f.1 2).val - (f.1 1).val) *
         qInt q ((f.1 3).val - (f.1 1).val) * qInt q ((f.1 3).val - (f.1 2).val)) := by
  have hle : ∀ {a b : Fin 4}, a < b → (f.1 a).val ≤ (f.1 b).val := fun hab => le_of_lt (f.2 hab)
  have hF : ∀ r, Ring.inverse (qFact q (f.1 r).val) * qFact q (f.1 r).val = 1 := fun r =>
    Ring.inverse_mul_cancel _ (isUnit_qFact q hu (Nat.lt_succ_iff.1 (f.1 r).2))
  have hAB : ∀ r, ((q⁻¹ : Rˣ) : R) ^ (f.1 r).val * (q : R) ^ (f.1 r).val = 1 := fun r => by
    rw [← mul_pow, Units.inv_mul, one_pow]
  let c : Fin 4 → R := fun r => (((q⁻¹ : Rˣ) : R) ^ (f.1 r).val) ^ 3 * Ring.inverse (qFact q (f.1 r).val)
  have hM : (of fun j r : Fin 4 => hankelFactorEntry q j (f.1 r).val)
      = of fun j r : Fin 4 => c r * (of fun j r : Fin 4 =>
          (![((q : R) ^ (f.1 0).val) ^ 2, ((q : R) ^ (f.1 1).val) ^ 2, ((q : R) ^ (f.1 2).val) ^ 2,
            ((q : R) ^ (f.1 3).val) ^ 2] r) ^ (j : ℕ)) j r := by
    ext j r
    have h1 : ![((q : R) ^ (f.1 0).val) ^ 2, ((q : R) ^ (f.1 1).val) ^ 2, ((q : R) ^ (f.1 2).val) ^ 2,
        ((q : R) ^ (f.1 3).val) ^ 2] r = ((q : R) ^ (f.1 r).val) ^ 2 := by fin_cases r <;> rfl
    have h2 : (q ^ ((2 * (j : ℤ) - 3) * ((f.1 r).val : ℤ)) : Rˣ)
        = (q⁻¹ ^ (f.1 r).val) ^ 3 * ((q ^ (f.1 r).val) ^ 2) ^ (j : ℕ) := by
      rw [← pow_mul, ← pow_mul, ← pow_mul, inv_pow, ← zpow_natCast, ← zpow_natCast, ← zpow_neg, ← zpow_add]
      congr 1; push_cast; ring
    simp only [Matrix.of_apply, hankelFactorEntry, h1, h2, c]
    push_cast; ring
  rw [hM, det_colScale_four, det_vandermonde_four, ← qInt_sub_eq q (hle (by decide : (0 : Fin 4) < 1)),
    ← qInt_sub_eq q (hle (by decide : (0 : Fin 4) < 2)), ← qInt_sub_eq q (hle (by decide : (0 : Fin 4) < 3)),
    ← qInt_sub_eq q (hle (by decide : (1 : Fin 4) < 2)), ← qInt_sub_eq q (hle (by decide : (1 : Fin 4) < 3)),
    ← qInt_sub_eq q (hle (by decide : (2 : Fin 4) < 3))]
  have k0 := hF 0; have k1 := hF 1; have k2 := hF 2; have k3 := hF 3
  have l0 := hAB 0; have l1 := hAB 1; have l2 := hAB 2; have l3 := hAB 3
  simp only [c]
  generalize Ring.inverse (qFact q (f.1 0).val) = i0 at *
  generalize Ring.inverse (qFact q (f.1 1).val) = i1 at *
  generalize Ring.inverse (qFact q (f.1 2).val) = i2 at *
  generalize Ring.inverse (qFact q (f.1 3).val) = i3 at *
  generalize qFact q (f.1 0).val = F0 at *
  generalize qFact q (f.1 1).val = F1 at *
  generalize qFact q (f.1 2).val = F2 at *
  generalize qFact q (f.1 3).val = F3 at *
  generalize ((q⁻¹ : Rˣ) : R) ^ (f.1 0).val = B0 at *
  generalize ((q⁻¹ : Rˣ) : R) ^ (f.1 1).val = B1 at *
  generalize ((q⁻¹ : Rˣ) : R) ^ (f.1 2).val = B2 at *
  generalize ((q⁻¹ : Rˣ) : R) ^ (f.1 3).val = B3 at *
  generalize (q : R) ^ (f.1 0).val = A0 at *
  generalize (q : R) ^ (f.1 1).val = A1 at *
  generalize (q : R) ^ (f.1 2).val = A2 at *
  generalize (q : R) ^ (f.1 3).val = A3 at *
  generalize (q : R) - ((q⁻¹ : Rˣ) : R) = h
  generalize qInt q ((f.1 1).val - (f.1 0).val) = g1
  generalize qInt q ((f.1 2).val - (f.1 0).val) = g2
  generalize qInt q ((f.1 3).val - (f.1 0).val) = g3
  generalize qInt q ((f.1 2).val - (f.1 1).val) = g4
  generalize qInt q ((f.1 3).val - (f.1 1).val) = g5
  generalize qInt q ((f.1 3).val - (f.1 2).val) = g6
  calc _ = h ^ 6 * (g1 * g2 * g3 * g4 * g5 * g6) * ((B0 * A0) ^ 3 * (B1 * A1) ^ 3 * (B2 * A2) ^ 3 * (B3 * A3) ^ 3)
        * ((i0 * F0) * (i1 * F1) * (i2 * F2) * (i3 * F3)) := by ring
    _ = _ := by rw [k0, k1, k2, k3, l0, l1, l2, l3]; ring

variable {n : ℕ} {q} (hu : ∀ m, 1 ≤ m → m ≤ n + 3 → IsUnit (qInt q m)) (p : FourRowPartition n)
include hu

/-- The hook product is a unit. -/
theorem isUnit_hooks : IsUnit (hooks q p) := by
  have hs := p.hsum
  have h12 := p.h12
  have h23 := p.h23
  have h34 := p.h34
  have h := ((isUnit_qFact q hu (m := p.lam1 + 3) (by omega)).mul (isUnit_qFact q hu (m := p.lam2 + 2) (by omega))).mul
    (isUnit_qFact q hu (m := p.lam3 + 1) (by omega)) |>.mul (isUnit_qFact q hu (m := p.lam4) (by omega))
  unfold qFact at h
  rw [← fourRow_hook_shiftedPart_identity (qInt q) p] at h
  exact isUnit_of_mul_isUnit_left h

/-- The minor in the columns of `λ` is `h⁶ / ∏ [hook]`. -/
theorem det_minor_mul_hooks :
    (of fun j r : Fin 4 => hankelFactorEntry q j (p.toSelector.1 r).val).det * hooks q p
      = ((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 6 := by
  have hhook := fourRow_hook_shiftedPart_identity (qInt q) p
  have h := det_hankelFactor_minor q hu p.toSelector
  simp only [FourRowPartition.toSelector_val_0, FourRowPartition.toSelector_val_1,
    FourRowPartition.toSelector_val_2, FourRowPartition.toSelector_val_3] at h
  have hs := p.hsum
  have h12 := p.h12
  have h23 := p.h23
  have h34 := p.h34
  have hG : IsUnit (qInt q ((p.lam1 + 3) - (p.lam2 + 2)) * qInt q ((p.lam1 + 3) - (p.lam3 + 1)) *
      qInt q ((p.lam1 + 3) - p.lam4) * qInt q ((p.lam2 + 2) - (p.lam3 + 1)) *
      qInt q ((p.lam2 + 2) - p.lam4) * qInt q ((p.lam3 + 1) - p.lam4)) :=
    ((((((hu _ (by omega) (by omega)).mul (hu _ (by omega) (by omega))).mul (hu _ (by omega) (by omega))).mul
      (hu _ (by omega) (by omega))).mul (hu _ (by omega) (by omega))).mul (hu _ (by omega) (by omega)))
  refine hG.mul_right_cancel ?_
  rw [mul_assoc]
  change _ * (prodHooksF (qInt q) p.toList * _) = _
  rw [hhook]
  unfold qFact at h
  linear_combination h

/-- **The weight as a square**: `h^12 W_λ = [n]! det²`. -/
theorem w4_eq_minor_sq : ((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 12 * w4 q p = qFact q n *
    ((of fun j r : Fin 4 => hankelFactorEntry q j (p.toSelector.1 r).val).det) ^ 2 := by
  have h1 := det_minor_mul_hooks hu p
  have h2 := Ring.mul_inverse_cancel _ (isUnit_hooks hu p)
  set D := (of fun j r : Fin 4 => hankelFactorEntry q j (p.toSelector.1 r).val).det
  rw [w4, show ((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 12 = (D * hooks q p) ^ 2 by rw [h1]; ring]
  calc _ = qFact q n * D ^ 2 * (hooks q p * Ring.inverse (hooks q p)) ^ 2 := by ring
    _ = _ := by rw [h2, one_pow, mul_one]

omit hu p in
/-- The Cauchy–Binet expansion of the determinant. -/
theorem hankel_det_eq (N : ℕ) : (of fun j k : Fin 4 => hankelSeries q N ((j : ℕ) + (k : ℕ))).det
    = ∑ f : Selector 4 (N + 1), C (((of fun j r : Fin 4 => hankelFactorEntry q j (f.1 r).val).det) ^ 2)
        * X ^ (∑ r : Fin 4, (f.1 r).val) := by
  let A : Matrix (Fin 4) (Fin (N + 1)) R[X] := of fun j s => C (hankelFactorEntry q j s.val)
  let B : Matrix (Fin (N + 1)) (Fin 4) R[X] := of fun s k => C (hankelFactorEntry q k s.val) * X ^ s.val
  have hAB : A * B = of fun j k : Fin 4 => hankelSeries q N ((j : ℕ) + (k : ℕ)) := by
    ext1 j k
    rw [Matrix.mul_apply, Matrix.of_apply, hankelSeries]
    simp only [A, B, Matrix.of_apply]
    rw [Fin.sum_univ_eq_sum_range (fun s => C (hankelFactorEntry q j s) * (C (hankelFactorEntry q k s) * X ^ s))
      (N + 1)]
    refine Finset.sum_congr rfl fun s _ => ?_
    rw [← mul_assoc, ← C_mul]
    congr 2
    rw [hankelFactorEntry, hankelFactorEntry, show (2 * (((j : ℕ) + (k : ℕ) : ℕ) : ℤ) - 6) * (s : ℤ)
      = (2 * (j : ℤ) - 3) * s + (2 * (k : ℤ) - 3) * s by push_cast; ring, zpow_add, Units.val_mul]
    ring
  rw [← hAB, det_mul_eq_sum_minors]
  refine Finset.sum_congr rfl fun f _ => ?_
  let M : Matrix (Fin 4) (Fin 4) R := of fun j r : Fin 4 => hankelFactorEntry q j (f.1 r).val
  have hA : (minorA A f).det = C M.det := by
    rw [show minorA A f = C.mapMatrix M from rfl, ← RingHom.map_det]
  have hB : (minorB B f).det = C M.det * (X ^ (f.1 0).val * X ^ (f.1 1).val * X ^ (f.1 2).val * X ^ (f.1 3).val) := by
    rw [show minorB B f = of fun r k : Fin 4 => (C.mapMatrix Mᵀ) r k * X ^ (f.1 r).val from rfl,
      det_rowScale_four (C.mapMatrix Mᵀ) (fun r => X ^ (f.1 r).val), ← RingHom.map_det, det_transpose]
  rw [hA, hB, ← mul_assoc, ← C_mul, sq, Fin.sum_univ_four]
  simp only [pow_add, mul_assoc]
  rfl

omit p in
/-- **The sum of the weights is a coefficient of a `4 × 4` Hankel determinant**:
`h^12 Z_n = [n]! [X^{n+6}] det (F_{j+k})`, for a unit `q` of a commutative ring in which `[m]` is a unit
for `1 ≤ m ≤ n + 3`. -/
theorem z4_eq_hankel_det_coeff : ((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 12 * z4 q n = qFact q n *
    ((of fun j k : Fin 4 => hankelSeries q (n + 3) ((j : ℕ) + (k : ℕ))).det).coeff (n + 6) := by
  rw [hankel_det_eq, finset_sum_coeff]
  simp_rw [coeff_C_mul_X_pow]
  rw [← Finset.sum_filter, Finset.mul_sum, z4, Finset.mul_sum]
  rw [Fintype.sum_equiv (FourRowPartition.equivSelector n) _
        (fun s => qFact q n * ((of fun j r : Fin 4 => hankelFactorEntry q j (s.1.1 r).val).det) ^ 2)
        (fun p => w4_eq_minor_sq hu p)]
  symm
  exact Finset.sum_bij' (fun f hf => ⟨f, (Finset.mem_filter.mp hf).2.symm⟩) (fun s _ => s.1)
    (fun _ _ => Finset.mem_univ _) (fun s _ => Finset.mem_filter.mpr ⟨Finset.mem_univ _, s.2.symm⟩)
    (fun _ _ => rfl) (fun _ _ => rfl) (fun _ _ => rfl)

omit p in
/-- The quotient form, when `q - q⁻¹` is a unit. -/
theorem z4_eq_hankel_det_coeff_of_isUnit (hh : IsUnit ((q : R) - ((q⁻¹ : Rˣ) : R))) :
    z4 q n = qFact q n * Ring.inverse ((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 12 *
      ((of fun j k : Fin 4 => hankelSeries q (n + 3) ((j : ℕ) + (k : ℕ))).det).coeff (n + 6) := by
  have h1 : ((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 12 * Ring.inverse ((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 12 = 1 := by
    rw [← mul_pow, Ring.mul_inverse_cancel _ hh, one_pow]
  refine (hh.pow 12).mul_left_cancel ?_
  rw [z4_eq_hankel_det_coeff hu]
  linear_combination (-(qFact q n *
    ((of fun j k : Fin 4 => hankelSeries q (n + 3) ((j : ℕ) + (k : ℕ))).det).coeff (n + 6))) * h1

end Weights

/-! ## §5. Positivity -/

/-- The shape `(n)`. -/
def oneRowPartition (n : ℕ) : FourRowPartition n where
  lam1 := n
  lam2 := 0
  lam3 := 0
  lam4 := 0
  h12 := Nat.zero_le n
  h23 := le_rfl
  h34 := le_rfl
  hsum := by omega

/-- The shape `(n - 1, 1)`, for `n ≥ 2`. -/
def twoRowHookPartition (n : ℕ) (hn : 2 ≤ n) : FourRowPartition n where
  lam1 := n - 1
  lam2 := 1
  lam3 := 0
  lam4 := 0
  h12 := by omega
  h23 := by omega
  h34 := le_rfl
  hsum := by omega

theorem oneRowPartition_ne_twoRowHookPartition {n : ℕ} (hn : 2 ≤ n) :
    oneRowPartition n ≠ twoRowHookPartition n hn := by
  intro h
  have h2 := congrArg FourRowPartition.lam2 h
  simp [oneRowPartition, twoRowHookPartition] at h2

section Order

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {q : Rˣ} (hq : 0 < (q : R))
include hq

theorem qInt_pos {m : ℕ} (hm : 1 ≤ m) : 0 < qInt q m := by
  have hi : 0 < ((q⁻¹ : Rˣ) : R) := Units.inv_pos.2 hq
  induction m, hm using Nat.le_induction with
  | base => simp
  | succ m _ ih => rw [qInt_succ]; exact add_pos (pow_pos hq m) (mul_pos hi ih)

theorem qFact_pos (m : ℕ) : 0 < qFact q m := by
  unfold qFact descFactF
  refine Finset.prod_pos fun j hj => ?_
  rw [Finset.mem_range] at hj
  exact qInt_pos hq (by omega)

variable {n : ℕ} (hu : ∀ m, 1 ≤ m → m ≤ n + 3 → IsUnit (qInt q m)) (p : FourRowPartition n)
include hu

/-- The weights are positive. -/
theorem w4_pos : 0 < w4 q p := by
  have h : Ring.inverse (hooks q p) ≠ 0 := (isUnit_hooks hu p).ringInverse.ne_zero
  exact mul_pos (qFact_pos hq n) (sq_pos_of_ne_zero h)

omit p in
theorem z4_pos : 0 < z4 q n :=
  Finset.sum_pos (fun p _ => w4_pos hq hu p) ⟨oneRowPartition n, Finset.mem_univ _⟩

/-- For `n ≥ 2` every weight is less than the sum. -/
theorem w4_lt_z4 (hn : 2 ≤ n) : w4 q p < z4 q n := by
  obtain ⟨p', hp'⟩ : ∃ p' : FourRowPartition n, p' ≠ p := by
    by_cases h : p = oneRowPartition n
    · exact ⟨twoRowHookPartition n hn, fun e => oneRowPartition_ne_twoRowHookPartition hn (h.symm.trans e.symm)⟩
    · exact ⟨oneRowPartition n, Ne.symm h⟩
  exact Finset.single_lt_sum hp' (Finset.mem_univ p) (Finset.mem_univ p') (w4_pos hq hu p')
    fun x _ _ => (w4_pos hq hu x).le

omit hq hu p [LinearOrder R] [IsStrictOrderedRing R] in
/-- The quotients add up to `1`. -/
theorem sum_w4Norm_eq_one (hZ : IsUnit (z4 q n)) : ∑ p : FourRowPartition n, w4Norm q p = 1 := by
  unfold w4Norm
  rw [← Finset.sum_mul]
  exact Ring.mul_inverse_cancel _ hZ

/-- **`0 < W_λ / Z_n < 1`** for `n ≥ 2` and `q > 0`. -/
theorem w4Norm_mem_Ioo (hZ : IsUnit (z4 q n)) (hn : 2 ≤ n) : 0 < w4Norm q p ∧ w4Norm q p < 1 := by
  have h1 := Ring.mul_inverse_cancel _ hZ
  have h2 : 0 < Ring.inverse (z4 q n) := (mul_pos_iff_of_pos_left (z4_pos hq hu)).1 (h1 ▸ one_pos)
  exact ⟨mul_pos (w4_pos hq hu p) h2, h1 ▸ mul_lt_mul_of_pos_right (w4_lt_z4 hq hu p hn) h2⟩

end Order

section OrderedField

variable {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F] {q : Fˣ} (hq : 0 < (q : F))
include hq

/-- In an ordered field with `q > 0` all hypotheses hold. -/
theorem w4Norm_mem_Ioo_field {n : ℕ} (hn : 2 ≤ n) (p : FourRowPartition n) :
    0 < w4Norm q p ∧ w4Norm q p < 1 :=
  have hu : ∀ m, 1 ≤ m → m ≤ n + 3 → IsUnit (qInt q m) := fun _ hm _ => (qInt_pos hq hm).ne'.isUnit
  w4Norm_mem_Ioo hq hu p (z4_pos hq hu).ne'.isUnit hn

end OrderedField

end QOU.Nuclear.SU4FourRowHankelNormalization
