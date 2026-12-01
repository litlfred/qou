import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# General orbit sum at every depth: algebraic cyclotomic parity dichotomy

Compiled formalisation of `prop:cyclotomic-orbit-sum-all-depths` over any
characteristic-zero field `K` carrying a primitive `N`-th root of unity `ζ`.

Cyclotomic angles `2πk/N` enter purely algebraically through powers of `ζ`:
* `cycCos ξ m = (ξ^m + ξ^{-m}) / 2` (odd-depth cosine kernel),
* `cycSinScaled ξ m = (ξ^m - ξ^{-m}) / 2` (even-depth scaled sine kernel `i · sin`).

From character orthogonality on `Finset.Ioo 0 N` (`cycCos_orbit_sum`,
`cycSinScaled_orbit_sum_eq_zero`), we prove both:
1. `orbit_sum_partial_all_depths` — the exact finite-horizon identity on `1 ≤ m ≤ M * N`,
2. `orbit_sum_all_depths` — the stabilized parity dichotomy
   `∑_{k=1}^{N-1} G_n(ζ^k) = (N^{1-n} - 1) Z(n)` (odd `n`) and `0` (even `n`)
   for any `K`-linear `N`-dilation-invariant Dirichlet series evaluation.

-- Ref: [lewin1981] Lewin, Polylogarithms and Associated Functions, Ch. 4
-- Ref: [bloch2000] Bloch, Higher Regulators, Algebraic K-Theory, and Zeta Functions of Elliptic Curves
-- Ref: [zagier1986] Zagier, Hyperbolic manifolds and special values of Dedekind zeta-functions
-/

namespace QOU.BraidKnot.CyclotomicOrbitSumAllDepths

open scoped BigOperators

/-- Algebraic cyclotomic cosine `(ξ^m + (ξ^m)⁻¹) / 2` at harmonic `m`. -/
def cycCos {K : Type*} [Field K] (ξ : K) (m : ℕ) : K :=
  (ξ ^ m + (ξ ^ m)⁻¹) / 2

/-- Algebraic scaled cyclotomic sine `(ξ^m - (ξ^m)⁻¹) / 2` at harmonic `m`. -/
def cycSinScaled {K : Type*} [Field K] (ξ : K) (m : ℕ) : K :=
  (ξ ^ m - (ξ ^ m)⁻¹) / 2

/-- Parity-selected cyclotomic harmonic numerator (`cycCos` for odd `n`, `cycSinScaled` for even `n`). -/
def cycHarmonic {K : Type*} [Field K] (n : ℕ) (ξ : K) (m : ℕ) : K :=
  if n % 2 = 1 then cycCos ξ m else cycSinScaled ξ m

/-- Finite-horizon Glaisher cyclotomic sum `∑_{m=1}^H cycHarmonic n ξ m / m^n`. -/
def glaisherPartial {K : Type*} [Field K] (ξ : K) (n H : ℕ) : K :=
  ∑ m ∈ Finset.Icc 1 H, cycHarmonic n ξ m / (m : K) ^ n

/-- Finite-horizon zeta partial sum `∑_{m=1}^H 1 / m^n`. -/
def zetaPartial (K : Type*) [Field K] (n H : ℕ) : K :=
  ∑ m ∈ Finset.Icc 1 H, (1 : K) / (m : K) ^ n

private lemma pow_eq_one_iff_dvd_of_primRoot {K : Type*} [Field K] {ζ : K} {N : ℕ}
    (hζ : IsPrimitiveRoot ζ N) (m : ℕ) :
    ζ ^ m = 1 ↔ N ∣ m := by
  rw [hζ.eq_orderOf, orderOf_dvd_iff_pow_eq_one]

/-- Full cyclotomic character orthogonality `∑_{k=0}^{N-1} (ζ^m)^k = N · [N ∣ m]`. -/
theorem primRoot_pow_range_sum {K : Type*} [Field K] {ζ : K} {N : ℕ}
    (hζ : IsPrimitiveRoot ζ N) (m : ℕ) :
    ∑ k ∈ Finset.range N, (ζ ^ m) ^ k = if N ∣ m then (N : K) else 0 := by
  by_cases hdiv : N ∣ m
  · have hm1 : ζ ^ m = 1 := (pow_eq_one_iff_dvd_of_primRoot hζ m).mpr hdiv
    simp [hdiv, hm1]
  · have hm_ne : ζ ^ m ≠ 1 := fun h1 => hdiv ((pow_eq_one_iff_dvd_of_primRoot hζ m).mp h1)
    rw [if_neg hdiv]
    have hN1 : (ζ ^ m) ^ N = 1 := by
      rw [← pow_mul, mul_comm, pow_mul, hζ.pow_eq_one, one_pow]
    have hmul : (∑ k ∈ Finset.range N, (ζ ^ m) ^ k) * (ζ ^ m - 1) = 0 := by
      rw [geom_sum_mul, hN1, sub_self]
    exact (mul_eq_zero.mp hmul).resolve_right (sub_ne_zero.mpr hm_ne)

/-- Reduced cyclotomic character sum on `1 ≤ k ≤ N - 1`. -/
theorem primRoot_pow_orbit_sum {K : Type*} [Field K] {ζ : K} {N : ℕ}
    (hN : 1 ≤ N) (hζ : IsPrimitiveRoot ζ N) (m : ℕ) :
    ∑ k ∈ Finset.Ioo 0 N, (ζ ^ k) ^ m = (if N ∣ m then (N : K) else 0) - 1 := by
  have hrange : Finset.range N = insert 0 (Finset.Ioo 0 N) := by
    ext k
    simp only [Finset.mem_range, Finset.mem_insert, Finset.mem_Ioo]
    omega
  have h0not : (0 : ℕ) ∉ Finset.Ioo 0 N := by simp
  have hswap : ∀ k : ℕ, (ζ ^ k) ^ m = (ζ ^ m) ^ k := fun k => by
    rw [← pow_mul, mul_comm, pow_mul]
  have htot := primRoot_pow_range_sum hζ m
  rw [hrange, Finset.sum_insert h0not, pow_zero] at htot
  calc ∑ k ∈ Finset.Ioo 0 N, (ζ ^ k) ^ m
      = ∑ k ∈ Finset.Ioo 0 N, (ζ ^ m) ^ k := Finset.sum_congr rfl fun k _ => hswap k
    _ = (if N ∣ m then (N : K) else 0) - 1 := by linear_combination htot

/-- Inverse-power orbit sum on `1 ≤ k ≤ N - 1` matches `primRoot_pow_orbit_sum`. -/
theorem primRoot_inv_pow_orbit_sum {K : Type*} [Field K] {ζ : K} {N : ℕ}
    (hN : 1 ≤ N) (hζ : IsPrimitiveRoot ζ N) (m : ℕ) :
    ∑ k ∈ Finset.Ioo 0 N, ((ζ ^ k) ^ m)⁻¹ = (if N ∣ m then (N : K) else 0) - 1 := by
  have hinv_prim : IsPrimitiveRoot ζ⁻¹ N := hζ.inv
  have hrew : ∀ k : ℕ, ((ζ ^ k) ^ m)⁻¹ = ((ζ⁻¹) ^ k) ^ m := fun k => by
    rw [inv_pow ζ k, inv_pow (ζ ^ k) m]
  calc ∑ k ∈ Finset.Ioo 0 N, ((ζ ^ k) ^ m)⁻¹
      = ∑ k ∈ Finset.Ioo 0 N, ((ζ⁻¹) ^ k) ^ m := Finset.sum_congr rfl fun k _ => hrew k
    _ = (if N ∣ m then (N : K) else 0) - 1 :=
        primRoot_pow_orbit_sum hN hinv_prim m

/-- **Even-depth antisymmetry:** `∑_{k=1}^{N-1} cycSinScaled (ζ^k) m = 0` at every harmonic `m`. -/
theorem cycSinScaled_orbit_sum_eq_zero {K : Type*} [Field K] {ζ : K} {N : ℕ}
    (hN : 1 ≤ N) (hζ : IsPrimitiveRoot ζ N) (m : ℕ) :
    ∑ k ∈ Finset.Ioo 0 N, cycSinScaled (ζ ^ k) m = 0 := by
  unfold cycSinScaled
  rw [← Finset.sum_div, Finset.sum_sub_distrib,
    primRoot_pow_orbit_sum hN hζ m, primRoot_inv_pow_orbit_sum hN hζ m, sub_self, zero_div]

/-- **Odd-depth character orthogonality:** `∑_{k=1}^{N-1} cycCos (ζ^k) m = N · [N ∣ m] - 1`. -/
theorem cycCos_orbit_sum {K : Type*} [Field K] [CharZero K] {ζ : K} {N : ℕ}
    (hN : 1 ≤ N) (hζ : IsPrimitiveRoot ζ N) (m : ℕ) :
    ∑ k ∈ Finset.Ioo 0 N, cycCos (ζ ^ k) m = (if N ∣ m then (N : K) else 0) - 1 := by
  have h2 : (2 : K) ≠ 0 := two_ne_zero
  unfold cycCos
  rw [← Finset.sum_div, Finset.sum_add_distrib,
    primRoot_pow_orbit_sum hN hζ m, primRoot_inv_pow_orbit_sum hN hζ m]
  field_simp [h2]
  ring

/-- **Finite-horizon orbit sum at all depths:** on any `N`-aligned partial sum `1 ≤ m ≤ M * N`,
even depths vanish identically and odd depths evaluate to `N^{1-n} Z_M(n) - Z_{MN}(n)`. -/
theorem orbit_sum_partial_all_depths {K : Type*} [Field K] [CharZero K]
    {ζ : K} (n N M : ℕ) (hN : 2 ≤ N) (hζ : IsPrimitiveRoot ζ N) :
    ∑ k ∈ Finset.Ioo 0 N, glaisherPartial (ζ ^ k) n (M * N) =
      if n % 2 = 1 then
        (N : K) ^ (1 - (n : ℤ)) * zetaPartial K n M - zetaPartial K n (M * N)
      else 0 := by
  have hN1 : 1 ≤ N := by omega
  have hN0 : (N : K) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  unfold glaisherPartial cycHarmonic
  rw [Finset.sum_comm]
  by_cases hodd : n % 2 = 1
  · simp only [hodd, ↓reduceIte]
    have hinner : ∀ m ∈ Finset.Icc 1 (M * N),
        (∑ k ∈ Finset.Ioo 0 N, cycCos (ζ ^ k) m / (m : K) ^ n) =
          (if N ∣ m then (N : K) / (m : K) ^ n else 0) - (1 : K) / (m : K) ^ n := by
      intro m _
      rw [← Finset.sum_div, cycCos_orbit_sum hN1 hζ m, sub_div]
      split_ifs <;> simp
    rw [Finset.sum_congr rfl hinner, Finset.sum_sub_distrib]
    congr 1
    rw [← Finset.sum_filter]
    unfold zetaPartial
    rw [Finset.mul_sum]
    symm
    refine Finset.sum_bij (fun q _ => q * N) ?_ ?_ ?_ ?_
    · intro q hq
      simp only [Finset.mem_Icc] at hq
      simp only [Finset.mem_filter, Finset.mem_Icc]
      refine ⟨⟨Nat.mul_pos hq.1 (by omega : 0 < N), Nat.mul_le_mul_right N hq.2⟩, dvd_mul_left N q⟩
    · intro q₁ _ q₂ _ hmul
      exact Nat.eq_of_mul_eq_mul_right (by omega : 0 < N) hmul
    · intro m hm
      simp only [Finset.mem_filter, Finset.mem_Icc] at hm
      obtain ⟨⟨hm1, hm2⟩, q, rfl⟩ := hm
      refine ⟨q, ?_, Nat.mul_comm q N⟩
      simp only [Finset.mem_Icc]
      have hq_pos : 1 ≤ q := by
        by_contra hq0
        have : q = 0 := by omega
        subst this
        omega
      have hq_le : q ≤ M := by
        rw [Nat.mul_comm] at hm2
        exact Nat.le_of_mul_le_mul_right hm2 (by omega : 0 < N)
      exact ⟨hq_pos, hq_le⟩
    · intro q hq
      simp only [Finset.mem_Icc] at hq
      have hq0 : (q : K) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
      have hzpow : (N : K) ^ (1 - (n : ℤ)) = (N : K) / (N : K) ^ n := by
        rw [zpow_sub₀ hN0, zpow_one, zpow_natCast]
      rw [hzpow, Nat.cast_mul, mul_pow]
      field_simp [hN0, hq0]
  · simp only [hodd, ↓reduceIte]
    refine Finset.sum_eq_zero fun m _ => ?_
    rw [← Finset.sum_div, cycSinScaled_orbit_sum_eq_zero hN1 hζ m, zero_div]

/-- A `K`-linear sequence evaluation functional invariant under `N`-dilation reindexing
`m ↦ m / N` on multiples of `N` (satisfied by formal Dirichlet series projections and
convergent summation functionals alike). -/
structure DirichletEval (K : Type*) [Field K] (N : ℕ) where
  eval : (ℕ → K) → K
  map_zero : eval (fun _ => 0) = 0
  map_add : ∀ f g : ℕ → K, eval (fun m => f m + g m) = eval f + eval g
  map_smul : ∀ (c : K) (f : ℕ → K), eval (fun m => c * f m) = c * eval f
  map_dilate : ∀ f : ℕ → K, f 0 = 0 →
    eval (fun m => if N ∣ m then f (m / N) else 0) = eval f

/-- `DirichletEval` commutes with arbitrary finite sums. -/
theorem DirichletEval.map_finset_sum {K : Type*} [Field K] {N : ℕ}
    (E : DirichletEval K N) {ι : Type*} (s : Finset ι) (F : ι → ℕ → K) :
    ∑ i ∈ s, E.eval (F i) = E.eval (fun m => ∑ i ∈ s, F i m) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
      simpa using E.map_zero.symm
  | @insert a s ha ih =>
      rw [Finset.sum_insert ha, ih, ← E.map_add]
      congr 1
      funext m
      rw [Finset.sum_insert ha]

/-- Evaluated Glaisher cyclotomic series at root `ξ` under `E`. -/
def glaisherEval {K : Type*} [Field K] {N : ℕ} (E : DirichletEval K N) (n : ℕ) (ξ : K) : K :=
  E.eval (fun m => if m = 0 then 0 else cycHarmonic n ξ m / (m : K) ^ n)

/-- Evaluated zeta series `∑_{m ≥ 1} 1 / m^n` under `E`. -/
def zetaEval {K : Type*} [Field K] {N : ℕ} (E : DirichletEval K N) (n : ℕ) : K :=
  E.eval (fun m => if m = 0 then 0 else (1 : K) / (m : K) ^ n)

/-- **Proposition (`prop:cyclotomic-orbit-sum-all-depths`).**
For `N ≥ 2`, primitive `N`-th root of unity `ζ ∈ K`, and any `N`-dilation-invariant
linear Dirichlet functional `E`,
`∑_{k=1}^{N-1} glaisherEval E n (ζ^k) = (N^{1-n} - 1) · zetaEval E n` for odd `n`,
and `0` for even `n`. -/
theorem orbit_sum_all_depths {K : Type*} [Field K] [CharZero K]
    {ζ : K} (n N : ℕ) (_hn : 2 ≤ n) (hN : 2 ≤ N) (hζ : IsPrimitiveRoot ζ N)
    (E : DirichletEval K N) :
    ∑ k ∈ Finset.Ioo 0 N, glaisherEval E n (ζ ^ k) =
      if n % 2 = 1 then ((N : K) ^ (1 - (n : ℤ)) - 1) * zetaEval E n else 0 := by
  have hN1 : 1 ≤ N := by omega
  have hN0 : (N : K) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  unfold glaisherEval
  rw [E.map_finset_sum]
  by_cases hodd : n % 2 = 1
  · simp only [hodd, ↓reduceIte]
    let zSeq : ℕ → K := fun m => if m = 0 then 0 else (1 : K) / (m : K) ^ n
    have hz0 : zSeq 0 = 0 := by simp [zSeq]
    have hpt : (fun m => ∑ k ∈ Finset.Ioo 0 N,
          if m = 0 then (0 : K) else cycHarmonic n (ζ ^ k) m / (m : K) ^ n)
        = (fun m => (N : K) ^ (1 - (n : ℤ)) * (if N ∣ m then zSeq (m / N) else 0)
            + (-1 : K) * zSeq m) := by
      funext m
      by_cases hm0 : m = 0
      · subst hm0
        simp [zSeq]
      · simp only [hm0, ↓reduceIte, cycHarmonic, hodd, zSeq]
        rw [← Finset.sum_div, cycCos_orbit_sum hN1 hζ m]
        by_cases hdiv : N ∣ m
        · have hq0 : m / N ≠ 0 := by
            intro hq
            have hmul := Nat.div_mul_cancel hdiv
            rw [hq, zero_mul] at hmul
            exact hm0 hmul.symm
          simp only [hdiv, ↓reduceIte, hq0]
          have hm_eq : (m : K) = ((m / N : ℕ) : K) * (N : K) := by
            exact_mod_cast (Nat.div_mul_cancel hdiv).symm
          have hqK : ((m / N : ℕ) : K) ≠ 0 := Nat.cast_ne_zero.mpr hq0
          have hzpow : (N : K) ^ (1 - (n : ℤ)) = (N : K) / (N : K) ^ n := by
            rw [zpow_sub₀ hN0, zpow_one, zpow_natCast]
          rw [hzpow, hm_eq, mul_pow]
          field_simp [hN0, hqK]
          ring
        · simp only [hdiv, ↓reduceIte]
          ring
    rw [hpt, E.map_add, E.map_smul, E.map_smul, E.map_dilate zSeq hz0]
    unfold zetaEval
    change (N : K) ^ (1 - (n : ℤ)) * E.eval zSeq + (-1 : K) * E.eval zSeq =
      ((N : K) ^ (1 - (n : ℤ)) - 1) * E.eval zSeq
    ring
  · simp only [hodd, ↓reduceIte]
    have hpt0 : (fun m => ∑ k ∈ Finset.Ioo 0 N,
          if m = 0 then (0 : K) else cycHarmonic n (ζ ^ k) m / (m : K) ^ n)
        = (fun _ => (0 : K)) := by
      funext m
      by_cases hm0 : m = 0
      · subst hm0; simp
      · simp only [hm0, ↓reduceIte, cycHarmonic, hodd]
        rw [← Finset.sum_div, cycSinScaled_orbit_sum_eq_zero hN1 hζ m, zero_div]
    rw [hpt0, E.map_zero]

end QOU.BraidKnot.CyclotomicOrbitSumAllDepths
