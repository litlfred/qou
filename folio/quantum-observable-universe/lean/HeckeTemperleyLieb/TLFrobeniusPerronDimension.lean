import HeckeTemperleyLieb.TLRootOfUnitySMatrixNondegenerate
import Mathlib.RingTheory.IntegralClosure.IsIntegralClosure.Basic

/-!
# Frobenius–Perron data of the level-`k` Temperley–Lieb quotient

Etingof–Nikshych–Ostrik, *On fusion categories* (Ann. of Math. 162 (2005), arXiv math/0203060,
held at `library/arxiv-math-0203060v11/`): in a fusion category the Frobenius–Perron dimension
of a simple object is the Perron–Frobenius eigenvalue of its integer fusion matrix, hence an
algebraic integer (§8); the global dimension `dim 𝒞` is an algebraic integer, nonzero in
characteristic zero (§2.1, Theorem `posi`), totally positive over `ℂ` (remark after it), and
`dim 𝒞 / dim X` is an algebraic integer for every simple `X` (§8, `moddivi`). This file
proves the algebraic part of these statements for the level-`k` quotient of `Rep U_q 𝔰𝔩₂`
(simples `f_0, …, f_k`, `ζ` a primitive `2(k+2)`-th root of unity, quantum dimension
`d_j = [j+1]` = `qIntBal ζ (j+1)` of `TLRootOfUnitySMatrixNondegenerate`), over a commutative
ring or a domain. No analysis enters.

* `qIntBal_fusion`: `[n] + [n+2] = [2]·[n+1]`, the fusion rule `f_1 ⊗ f_j = f_{j−1} ⊕ f_{j+1}`
  on dimensions. With the boundary values `[0] = 0` and `[k+2] = 0` (`qIntBal_boundary`) this
  says `([1], …, [k+1])` is an eigenvector of the `A_{k+1}` fusion matrix `N_{f_1}` with
  eigenvalue `[2]` (`fusion_eigenvector`): the Frobenius–Perron vector, once its entries are
  positive in a real embedding.
* `qIntBal_simple_current`: `[k+1] = 1`, so `f_k` is invertible (the simple current).
* `isIntegral_qIntBal`: every `[n]` is an algebraic integer whenever `ζ` is a root of unity.
* `isIntegral_globalDim_quot`: `−(ζ − ζ⁻¹)²` is an algebraic integer and
  `−(ζ − ζ⁻¹)² · dim 𝒞 = 2(k+2)` (from `globalDimSq_eq`, already on main): `dim 𝒞` divides
  `2(k+2)` in the ring of algebraic integers, the shape of ENO `moddivi` for `X = f_0`.

Reading (cited, archimedean, not formalised): in the real embedding `ζ = e^{iπ/(k+2)}` all
`[j+1] = sin((j+1)π/(k+2))/sin(π/(k+2))` are positive, so `[2] = 2cos(π/(k+2))` is the FP
dimension of `f_1`; the other Galois conjugates `ζ^a` (`a` odd, coprime to `k+2`) give
`2cos(aπ/(k+2))`, smaller in absolute value. The identity `−(ζ−ζ⁻¹)²·dim 𝒞 = 2(k+2)` holds for
every conjugate at once (it is stated for every primitive root), and `−(ζ^a−ζ^{−a})² =
4 sin²(aπ/(k+2)) > 0` in each real embedding: this is the total positivity of `dim 𝒞`.
The Fibonacci case `k = 3` is done in an ordered field in
`QOU.BringsSurface.FibonacciOcneanuRigidity.fib_fp_unique`.
-/

namespace QOU.HeckeTemperleyLieb.TLFrobeniusPerron

open Finset QOU.HeckeTemperleyLieb.TLRootOfUnity

section CommRing

variable {R : Type*} [CommRing R]

theorem qIntBal_val_zpow_nat (ζ : Rˣ) (n : ℕ) : ((ζ ^ (n : ℤ) : Rˣ) : R) = (ζ : R) ^ n := by
  rw [zpow_natCast, Units.val_pow_eq_pow_val]

@[simp] theorem qIntBal_zero (ζ : Rˣ) : qIntBal ζ 0 = 0 := rfl

theorem qIntBal_one (ζ : Rˣ) : qIntBal ζ 1 = 1 := by
  simp [qIntBal]

theorem qIntBal_two (ζ : Rˣ) : qIntBal ζ 2 = (ζ : R) + ((ζ⁻¹ : Rˣ) : R) := by
  simp [qIntBal]

/-- **Fusion with `f_1` on dimensions**: `[n] + [n+2] = [2]·[n+1]`, for every unit `ζ`. -/
theorem qIntBal_fusion (ζ : Rˣ) (n : ℕ) :
    qIntBal ζ n + qIntBal ζ (n + 2) = qIntBal ζ 2 * qIntBal ζ (n + 1) := by
  have huv : (ζ : R) * ((ζ⁻¹ : Rˣ) : R) = 1 := Units.mul_inv ζ
  rw [qIntBal_two]
  simp only [qIntBal, qIntBal_val_zpow_nat, Nat.cast_add, Nat.cast_one]
  have hz : ((ζ ^ ((n : ℤ) + 1) : Rˣ) : R) = (ζ : R) ^ (n + 1) := by
    rw [← qIntBal_val_zpow_nat]; push_cast; rfl
  rw [hz]
  linear_combination (-(qIntBal ζ n)) * huv

/-- **Algebraic integrality.** If `ζ` is a root of unity, every quantum integer `[n]` is integral
over `ℤ`: the quantum dimensions of the level-`k` quotient are algebraic integers. -/
theorem isIntegral_qIntBal {ζ : Rˣ} {N : ℕ} (hN : 0 < N) (hζ : ζ ^ N = 1) (n : ℕ) :
    IsIntegral ℤ (qIntBal ζ n) := by
  have hpow : ∀ u : Rˣ, u ^ N = 1 → IsIntegral ℤ (u : R) := by
    intro u hu
    refine IsIntegral.of_pow hN ?_
    rw [← Units.val_pow_eq_pow_val, hu, Units.val_one]
    exact isIntegral_one
  have hz : IsIntegral ℤ (ζ : R) := hpow ζ hζ
  have hzi : IsIntegral ℤ ((ζ⁻¹ : Rˣ) : R) := hpow ζ⁻¹ (by rw [inv_pow, hζ, inv_one])
  induction n with
  | zero => exact isIntegral_zero
  | succ n ih =>
    simp only [qIntBal, qIntBal_val_zpow_nat]
    exact (hz.pow n).add (hzi.mul ih)

/-- `−(ζ − ζ⁻¹)²` is an algebraic integer when `ζ` is a root of unity. -/
theorem isIntegral_neg_qDelta_sq {ζ : Rˣ} {N : ℕ} (hN : 0 < N) (hζ : ζ ^ N = 1) :
    IsIntegral ℤ (-(qDelta ζ ^ 2)) := by
  have h2 := isIntegral_qIntBal hN hζ 2
  rw [qIntBal_two] at h2
  have hpow : ∀ u : Rˣ, u ^ N = 1 → IsIntegral ℤ (u : R) := by
    intro u hu
    refine IsIntegral.of_pow hN ?_
    rw [← Units.val_pow_eq_pow_val, hu, Units.val_one]
    exact isIntegral_one
  have hz : IsIntegral ℤ (ζ : R) := hpow ζ hζ
  have hzi : IsIntegral ℤ ((ζ⁻¹ : Rˣ) : R) := hpow ζ⁻¹ (by rw [inv_pow, hζ, inv_one])
  unfold qDelta
  exact ((hz.sub hzi).pow 2).neg

end CommRing

section Regular

variable {R : Type*} [CommRing R]

/-- **Boundary values.** At a primitive `2(k+2)`-th root, `[k+2] = 0`: `f_{k+1}` is negligible. -/
theorem qIntBal_boundary {ζ : Rˣ} (k : ℕ) (hζ : MathlibExt.RegularRoot ζ (2 * (k + 2))) :
    qIntBal ζ (k + 2) = 0 := by
  have hh := pow_half_eq_neg_one (by omega : 0 < k + 2) hζ
  have h := qDelta_mul_qInt ζ (k + 2)
  have e1 : ((ζ ^ ((k + 2 : ℕ) : ℤ) : Rˣ) : R) = -1 := by
    rw [zpow_natCast, hh]; simp
  have e2 : ((ζ ^ (-((k + 2 : ℕ) : ℤ)) : Rˣ) : R) = -1 := by
    rw [zpow_neg, zpow_natCast, hh]; simp
  rw [e1, e2, sub_self] at h
  exact cancel_regular (qDelta_regular k hζ) (h.trans (mul_zero _).symm)

/-- **Simple current.** At a primitive `2(k+2)`-th root, `[k+1] = 1`: `f_k` has quantum
dimension one, so it is invertible (FP dimension one). -/
theorem qIntBal_simple_current {ζ : Rˣ} (k : ℕ) (hζ : MathlibExt.RegularRoot ζ (2 * (k + 2))) :
    qIntBal ζ (k + 1) = 1 := by
  have hh := pow_half_eq_neg_one (by omega : 0 < k + 2) hζ
  have h := qDelta_mul_qInt ζ (k + 1)
  have hzk : (ζ : R) ^ (k + 2) = -1 := by
    rw [← Units.val_pow_eq_pow_val, hh]; simp
  have huv : (ζ : R) * ((ζ⁻¹ : Rˣ) : R) = 1 := Units.mul_inv ζ
  have e1 : ((ζ ^ ((k + 1 : ℕ) : ℤ) : Rˣ) : R) = -((ζ⁻¹ : Rˣ) : R) := by
    rw [zpow_natCast, Units.val_pow_eq_pow_val]
    have : (ζ : R) ^ (k + 1) * (ζ : R) = -1 := by rw [← pow_succ]; exact hzk
    linear_combination ((ζ⁻¹ : Rˣ) : R) * this - (ζ : R) ^ (k + 1) * huv
  have e2 : ((ζ ^ (-((k + 1 : ℕ) : ℤ)) : Rˣ) : R) = -(ζ : R) := by
    rw [zpow_neg, zpow_natCast, ← inv_pow, Units.val_pow_eq_pow_val]
    have hinv : ((ζ⁻¹ : Rˣ) : R) ^ (k + 2) = -1 := by
      rw [← Units.val_pow_eq_pow_val, inv_pow, hh]; simp
    have : ((ζ⁻¹ : Rˣ) : R) ^ (k + 1) * ((ζ⁻¹ : Rˣ) : R) = -1 := by rw [← pow_succ]; exact hinv
    linear_combination (ζ : R) * this - ((ζ⁻¹ : Rˣ) : R) ^ (k + 1) * huv
  rw [e1, e2] at h
  have hq : qDelta ζ * (qIntBal ζ (k + 1) - 1) = 0 := by
    unfold qDelta at h ⊢; linear_combination h
  exact sub_eq_zero.mp (cancel_regular (qDelta_regular k hζ) (hq.trans (mul_zero _).symm))

/-- The `A_{k+1}` fusion matrix of `f_1` on the simples `f_0, …, f_k`:
`N_{ij} = 1` iff `|i − j| = 1`. -/
def fusionOne (k : ℕ) (i j : Fin (k + 1)) : ℕ := if i.val + 1 = j.val ∨ j.val + 1 = i.val then 1 else 0

/-- **The quantum dimensions are a `[2]`-eigenvector of `N_{f_1}`.** For every `j ≤ k`,
`[j] + [j+2] = [2]·[j+1]` with the boundary terms `[0] = 0` and `[k+2] = 0` dropping out: the
vector `([1], …, [k+1])` satisfies `N_{f_1} d = [2] d`. -/
theorem fusion_eigenvector {ζ : Rˣ} (k : ℕ) (hζ : MathlibExt.RegularRoot ζ (2 * (k + 2)))
    (j : Fin (k + 1)) :
    ∑ i : Fin (k + 1), (fusionOne k j i : R) * qIntBal ζ (i.val + 1) =
      qIntBal ζ 2 * qIntBal ζ (j.val + 1) := by
  rw [← qIntBal_fusion]
  -- the sum picks out the neighbours `j - 1` and `j + 1` that exist
  have hsplit : ∀ i : Fin (k + 1), (fusionOne k j i : R) * qIntBal ζ (i.val + 1) =
      (if i.val + 1 = j.val then qIntBal ζ (i.val + 1) else 0) +
      (if j.val + 1 = i.val then qIntBal ζ (i.val + 1) else 0) := by
    intro i
    unfold fusionOne
    by_cases h1 : j.val + 1 = i.val
    · have h2 : ¬ i.val + 1 = j.val := by omega
      simp [h1, h2]
    · by_cases h2 : i.val + 1 = j.val
      · simp [h1, h2]
      · simp [h1, h2]
  simp only [hsplit, sum_add_distrib]
  congr 1
  · -- lower neighbour: contributes `[j]` (zero when `j = 0`)
    rcases Nat.eq_zero_or_pos j.val with h0 | hpos
    · rw [h0]
      apply sum_eq_zero
      intro i _
      simp
    · rw [sum_eq_single ⟨j.val - 1, by omega⟩]
      · simp [show j.val - 1 + 1 = j.val by omega]
      · intro i _ hi
        have : ¬ i.val + 1 = j.val := fun h => hi (Fin.ext (by simp; omega))
        simp [this]
      · simp
  · -- upper neighbour: contributes `[j+2]` (zero when `j = k`, by `qIntBal_boundary`)
    by_cases hk : j.val + 1 ≤ k
    · rw [sum_eq_single ⟨j.val + 1, by omega⟩]
      · simp
      · intro i _ hi
        have : ¬ j.val + 1 = i.val := fun h => hi (Fin.ext (by simp; omega))
        simp [this]
      · simp
    · have hj : j.val = k := by omega
      rw [hj, qIntBal_boundary k hζ]
      apply sum_eq_zero
      intro i _
      simp [show ¬ k + 1 = i.val by omega]

/-- **Global dimension divides `2(k+2)` among algebraic integers.** `−(ζ − ζ⁻¹)²` is an algebraic
integer and `−(ζ − ζ⁻¹)² · Σ_{j=0}^{k} [j+1]² = 2(k+2)` (`globalDimSq_eq`). -/
theorem globalDim_mul_eq {ζ : Rˣ} (k : ℕ) (hζ : MathlibExt.RegularRoot ζ (2 * (k + 2))) :
    IsIntegral ℤ (-(qDelta ζ ^ 2)) ∧ IsIntegral ℤ (∑ j ∈ range (k + 1), qIntBal ζ (j + 1) ^ 2) ∧
      -(qDelta ζ ^ 2) * ∑ j ∈ range (k + 1), qIntBal ζ (j + 1) ^ 2 = 2 * ((k : R) + 2) := by
  have hN : 0 < 2 * (k + 2) := by omega
  have hp : ζ ^ (2 * (k + 2)) = 1 := hζ.primitive.pow_eq_one
  refine ⟨isIntegral_neg_qDelta_sq hN hp, ?_, ?_⟩
  · exact IsIntegral.sum _ (fun j _ => (isIntegral_qIntBal hN hp (j + 1)).pow 2)
  · rw [neg_mul, globalDimSq_eq k hζ, neg_neg]

end Regular

end QOU.HeckeTemperleyLieb.TLFrobeniusPerron
