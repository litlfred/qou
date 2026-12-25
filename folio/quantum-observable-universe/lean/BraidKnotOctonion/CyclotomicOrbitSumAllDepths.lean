import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Tactic.Ring
import Mathlib.Algebra.GroupWithZero.NonZeroDivisors
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# General orbit sum at every depth: algebraic cyclotomic parity dichotomy

Compiled formalisation of `prop:cyclotomic-orbit-sum-all-depths` over any
integral domain `R` carrying a primitive `N`-th root of unity `ζ` (inverses are `Ring.inverse`;
the odd-depth identities also take `2` to be a unit). The forms over a characteristic-zero field
`K`, with `⁻¹`, `/` and `N^{1-n}`, are corollaries in the last section.

Cyclotomic angles `2πk/N` enter purely algebraically through powers of `ζ`:
* `cycCos ξ m = (ξ^m + ξ^{-m}) · 2⁻¹` (odd-depth cosine kernel),
* `cycSinScaled ξ m = (ξ^m - ξ^{-m}) · 2⁻¹` (even-depth scaled sine kernel `i · sin`).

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

section Ring

variable {R : Type*} [CommRing R]

local notation "ri" => Ring.inverse

/-- Algebraic cyclotomic cosine `(ξ^m + (ξ^m)⁻¹) · 2⁻¹` at harmonic `m`. -/
noncomputable def cycCos (ξ : R) (m : ℕ) : R :=
  (ξ ^ m + ri (ξ ^ m)) * ri 2

/-- Algebraic scaled cyclotomic sine `(ξ^m - (ξ^m)⁻¹) · 2⁻¹` at harmonic `m`. -/
noncomputable def cycSinScaled (ξ : R) (m : ℕ) : R :=
  (ξ ^ m - ri (ξ ^ m)) * ri 2

/-- Parity-selected cyclotomic harmonic numerator (`cycCos` for odd `n`, `cycSinScaled` for even `n`). -/
noncomputable def cycHarmonic (n : ℕ) (ξ : R) (m : ℕ) : R :=
  if n % 2 = 1 then cycCos ξ m else cycSinScaled ξ m

/-- Finite-horizon Glaisher cyclotomic sum `∑_{m=1}^H cycHarmonic n ξ m · (m^n)⁻¹`. -/
noncomputable def glaisherPartial (ξ : R) (n H : ℕ) : R :=
  ∑ m ∈ Finset.Icc 1 H, cycHarmonic n ξ m * ri ((m : R) ^ n)

variable (R) in
/-- Finite-horizon zeta partial sum `∑_{m=1}^H (m^n)⁻¹`. -/
noncomputable def zetaPartial (n H : ℕ) : R :=
  ∑ m ∈ Finset.Icc 1 H, ri ((m : R) ^ n)

private lemma pow_eq_one_iff_dvd_of_primRoot {ζ : R} {N : ℕ}
    (hζ : IsPrimitiveRoot ζ N) (m : ℕ) :
    ζ ^ m = 1 ↔ N ∣ m := by
  rw [hζ.eq_orderOf, orderOf_dvd_iff_pow_eq_one]

/-- Full cyclotomic character orthogonality `∑_{k=0}^{N-1} (ζ^m)^k = N · [N ∣ m]`. -/
theorem primRoot_pow_range_sum [IsDomain R] {ζ : R} {N : ℕ}
    (hζ : IsPrimitiveRoot ζ N) (m : ℕ) :
    ∑ k ∈ Finset.range N, (ζ ^ m) ^ k = if N ∣ m then (N : R) else 0 := by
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
theorem primRoot_pow_orbit_sum [IsDomain R] {ζ : R} {N : ℕ}
    (hN : 1 ≤ N) (hζ : IsPrimitiveRoot ζ N) (m : ℕ) :
    ∑ k ∈ Finset.Ioo 0 N, (ζ ^ k) ^ m = (if N ∣ m then (N : R) else 0) - 1 := by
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
    _ = (if N ∣ m then (N : R) else 0) - 1 := by linear_combination htot

/-- Inverse-power orbit sum on `1 ≤ k ≤ N - 1` matches `primRoot_pow_orbit_sum`. -/
theorem primRoot_inv_pow_orbit_sum [IsDomain R] {ζ : R} {N : ℕ}
    (hN : 1 ≤ N) (hζ : IsPrimitiveRoot ζ N) (m : ℕ) :
    ∑ k ∈ Finset.Ioo 0 N, ri ((ζ ^ k) ^ m) = (if N ∣ m then (N : R) else 0) - 1 := by
  obtain ⟨M, rfl⟩ : ∃ M, N = M + 1 := ⟨N - 1, by omega⟩
  have hinv_prim : IsPrimitiveRoot (ζ ^ M) (M + 1) :=
    hζ.pow_of_coprime M (by simp)
  have hrew : ∀ k : ℕ, ri ((ζ ^ k) ^ m) = ((ζ ^ M) ^ k) ^ m := fun k => by
    have h : (ζ ^ k) ^ m * ((ζ ^ M) ^ k) ^ m = 1 := by
      rw [← mul_pow, ← mul_pow, ← pow_succ', ← pow_mul, mul_comm, pow_mul, hζ.pow_eq_one,
        one_pow, one_pow]
    exact Ring.inverse_unit ⟨_, _, h, by rw [mul_comm]; exact h⟩
  calc ∑ k ∈ Finset.Ioo 0 (M + 1), ri ((ζ ^ k) ^ m)
      = ∑ k ∈ Finset.Ioo 0 (M + 1), ((ζ ^ M) ^ k) ^ m := Finset.sum_congr rfl fun k _ => hrew k
    _ = (if M + 1 ∣ m then ((M + 1 : ℕ) : R) else 0) - 1 :=
        primRoot_pow_orbit_sum hN hinv_prim m

/-- **Even-depth antisymmetry:** `∑_{k=1}^{N-1} cycSinScaled (ζ^k) m = 0` at every harmonic `m`. -/
theorem cycSinScaled_orbit_sum_eq_zero [IsDomain R] {ζ : R} {N : ℕ}
    (hN : 1 ≤ N) (hζ : IsPrimitiveRoot ζ N) (m : ℕ) :
    ∑ k ∈ Finset.Ioo 0 N, cycSinScaled (ζ ^ k) m = 0 := by
  unfold cycSinScaled
  rw [← Finset.sum_mul, Finset.sum_sub_distrib,
    primRoot_pow_orbit_sum hN hζ m, primRoot_inv_pow_orbit_sum hN hζ m, sub_self, zero_mul]

/-- **Odd-depth character orthogonality:** `∑_{k=1}^{N-1} cycCos (ζ^k) m = N · [N ∣ m] - 1`. -/
theorem cycCos_orbit_sum [IsDomain R] (h2 : IsUnit (2 : R)) {ζ : R} {N : ℕ}
    (hN : 1 ≤ N) (hζ : IsPrimitiveRoot ζ N) (m : ℕ) :
    ∑ k ∈ Finset.Ioo 0 N, cycCos (ζ ^ k) m = (if N ∣ m then (N : R) else 0) - 1 := by
  have e2 : (2 : R) * ri 2 = 1 := Ring.mul_inverse_cancel _ h2
  unfold cycCos
  rw [← Finset.sum_mul, Finset.sum_add_distrib,
    primRoot_pow_orbit_sum hN hζ m, primRoot_inv_pow_orbit_sum hN hζ m]
  linear_combination ((if N ∣ m then (N : R) else 0) - 1) * e2

/-- `N · (N^n)⁻¹ · (q^n)⁻¹ = N · ((q N)^n)⁻¹`. -/
private lemma mul_ri_pow (N q : R) (n : ℕ) :
    N * ri (N ^ n) * ri (q ^ n) = N * ri ((q * N) ^ n) := by
  rw [mul_pow, Ring.mul_inverse_rev]; ring

/-- **Finite-horizon orbit sum at all depths:** on any `N`-aligned partial sum `1 ≤ m ≤ M * N`,
even depths vanish identically and odd depths evaluate to `N^{1-n} Z_M(n) - Z_{MN}(n)`,
with `N^{1-n} = N · (N^n)⁻¹`. -/
theorem orbit_sum_partial_all_depths [IsDomain R] (h2 : IsUnit (2 : R))
    {ζ : R} (n N M : ℕ) (hN : 2 ≤ N) (hζ : IsPrimitiveRoot ζ N) :
    ∑ k ∈ Finset.Ioo 0 N, glaisherPartial (ζ ^ k) n (M * N) =
      if n % 2 = 1 then
        (N : R) * ri ((N : R) ^ n) * zetaPartial R n M - zetaPartial R n (M * N)
      else 0 := by
  have hN1 : 1 ≤ N := by omega
  unfold glaisherPartial cycHarmonic
  rw [Finset.sum_comm]
  by_cases hodd : n % 2 = 1
  · simp only [hodd, ↓reduceIte]
    have hinner : ∀ m ∈ Finset.Icc 1 (M * N),
        (∑ k ∈ Finset.Ioo 0 N, cycCos (ζ ^ k) m * ri ((m : R) ^ n)) =
          (if N ∣ m then (N : R) * ri ((m : R) ^ n) else 0) - ri ((m : R) ^ n) := by
      intro m _
      rw [← Finset.sum_mul, cycCos_orbit_sum h2 hN1 hζ m, sub_mul]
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
    · intro q _
      rw [Nat.cast_mul, mul_ri_pow]
  · simp only [hodd, ↓reduceIte]
    refine Finset.sum_eq_zero fun m _ => ?_
    rw [← Finset.sum_mul, cycSinScaled_orbit_sum_eq_zero hN1 hζ m, zero_mul]

variable (R) in
/-- An `R`-linear sequence evaluation functional invariant under `N`-dilation reindexing
`m ↦ m / N` on multiples of `N` (satisfied by formal Dirichlet series projections and
convergent summation functionals alike). -/
structure DirichletEval (N : ℕ) where
  eval : (ℕ → R) → R
  map_zero : eval (fun _ => 0) = 0
  map_add : ∀ f g : ℕ → R, eval (fun m => f m + g m) = eval f + eval g
  map_smul : ∀ (c : R) (f : ℕ → R), eval (fun m => c * f m) = c * eval f
  map_dilate : ∀ f : ℕ → R, f 0 = 0 →
    eval (fun m => if N ∣ m then f (m / N) else 0) = eval f

/-- `DirichletEval` commutes with arbitrary finite sums. -/
theorem DirichletEval.map_finset_sum {N : ℕ}
    (E : DirichletEval R N) {ι : Type*} (s : Finset ι) (F : ι → ℕ → R) :
    ∑ i ∈ s, E.eval (F i) = E.eval (fun m => ∑ i ∈ s, F i m) := by
  induction s using Finset.cons_induction with
  | empty =>
      simpa using E.map_zero.symm
  | cons a s ha ih =>
      rw [Finset.sum_cons, ih, ← E.map_add]
      congr 1
      funext m
      rw [Finset.sum_cons]

/-- Evaluated Glaisher cyclotomic series at root `ξ` under `E`. -/
noncomputable def glaisherEval {N : ℕ} (E : DirichletEval R N) (n : ℕ) (ξ : R) : R :=
  E.eval (fun m => if m = 0 then 0 else cycHarmonic n ξ m * ri ((m : R) ^ n))

/-- Evaluated zeta series `∑_{m ≥ 1} (m^n)⁻¹` under `E`. -/
noncomputable def zetaEval {N : ℕ} (E : DirichletEval R N) (n : ℕ) : R :=
  E.eval (fun m => if m = 0 then 0 else ri ((m : R) ^ n))

/-- **Proposition (`prop:cyclotomic-orbit-sum-all-depths`), over an integral domain.**
For `N ≥ 2`, primitive `N`-th root of unity `ζ ∈ R`, `2` a unit, and any `N`-dilation-invariant
linear Dirichlet functional `E`,
`∑_{k=1}^{N-1} glaisherEval E n (ζ^k) = (N · (N^n)⁻¹ - 1) · zetaEval E n` for odd `n`,
and `0` for even `n`. -/
theorem orbit_sum_all_depths [IsDomain R] (h2 : IsUnit (2 : R))
    {ζ : R} (n N : ℕ) (_hn : 2 ≤ n) (hN : 2 ≤ N) (hζ : IsPrimitiveRoot ζ N)
    (E : DirichletEval R N) :
    ∑ k ∈ Finset.Ioo 0 N, glaisherEval E n (ζ ^ k) =
      if n % 2 = 1 then ((N : R) * ri ((N : R) ^ n) - 1) * zetaEval E n else 0 := by
  have hN1 : 1 ≤ N := by omega
  unfold glaisherEval
  rw [E.map_finset_sum]
  by_cases hodd : n % 2 = 1
  · simp only [hodd, ↓reduceIte]
    let zSeq : ℕ → R := fun m => if m = 0 then 0 else ri ((m : R) ^ n)
    have hz0 : zSeq 0 = 0 := by simp [zSeq]
    have hpt : (fun m => ∑ k ∈ Finset.Ioo 0 N,
          if m = 0 then (0 : R) else cycHarmonic n (ζ ^ k) m * ri ((m : R) ^ n))
        = (fun m => (N : R) * ri ((N : R) ^ n) * (if N ∣ m then zSeq (m / N) else 0)
            + (-1 : R) * zSeq m) := by
      funext m
      by_cases hm0 : m = 0
      · subst hm0
        simp [zSeq]
      · simp only [hm0, ↓reduceIte, cycHarmonic, hodd, zSeq]
        rw [← Finset.sum_mul, cycCos_orbit_sum h2 hN1 hζ m]
        by_cases hdiv : N ∣ m
        · have hq0 : m / N ≠ 0 := by
            intro hq
            have hmul := Nat.div_mul_cancel hdiv
            rw [hq, zero_mul] at hmul
            exact hm0 hmul.symm
          simp only [hdiv, ↓reduceIte, hq0]
          have hm_eq : (m : R) = ((m / N : ℕ) : R) * (N : R) := by
            rw [← Nat.cast_mul, Nat.div_mul_cancel hdiv]
          rw [mul_ri_pow, ← hm_eq]
          ring
        · simp only [hdiv, ↓reduceIte]
          ring
    rw [hpt, E.map_add, E.map_smul, E.map_smul, E.map_dilate zSeq hz0]
    unfold zetaEval
    change (N : R) * ri ((N : R) ^ n) * E.eval zSeq + (-1 : R) * E.eval zSeq =
      ((N : R) * ri ((N : R) ^ n) - 1) * E.eval zSeq
    ring
  · simp only [hodd, ↓reduceIte]
    have hpt0 : (fun m => ∑ k ∈ Finset.Ioo 0 N,
          if m = 0 then (0 : R) else cycHarmonic n (ζ ^ k) m * ri ((m : R) ^ n))
        = (fun _ => (0 : R)) := by
      funext m
      by_cases hm0 : m = 0
      · subst hm0; simp
      · simp only [hm0, ↓reduceIte, cycHarmonic, hodd]
        rw [← Finset.sum_mul, cycSinScaled_orbit_sum_eq_zero hN1 hζ m, zero_mul]
    rw [hpt0, E.map_zero]

end Ring

/-! ## Over a characteristic-zero field -/

section FieldForm

variable {K : Type*} [Field K] [CharZero K]

omit [CharZero K] in
theorem cycCos_eq_div (ξ : K) (m : ℕ) : cycCos ξ m = (ξ ^ m + (ξ ^ m)⁻¹) / 2 := by
  rw [cycCos, Ring.inverse_eq_inv', div_eq_mul_inv]

omit [CharZero K] in
theorem cycSinScaled_eq_div (ξ : K) (m : ℕ) : cycSinScaled ξ m = (ξ ^ m - (ξ ^ m)⁻¹) / 2 := by
  rw [cycSinScaled, Ring.inverse_eq_inv', div_eq_mul_inv]

omit [CharZero K] in
theorem glaisherPartial_eq_div (ξ : K) (n H : ℕ) :
    glaisherPartial ξ n H = ∑ m ∈ Finset.Icc 1 H, cycHarmonic n ξ m / (m : K) ^ n := by
  simp only [glaisherPartial, Ring.inverse_eq_inv', div_eq_mul_inv]

omit [CharZero K] in
theorem zetaPartial_eq_div (n H : ℕ) :
    zetaPartial K n H = ∑ m ∈ Finset.Icc 1 H, (1 : K) / (m : K) ^ n := by
  simp only [zetaPartial, Ring.inverse_eq_inv', one_div]

omit [CharZero K] in
theorem glaisherEval_eq_div {N : ℕ} (E : DirichletEval K N) (n : ℕ) (ξ : K) :
    glaisherEval E n ξ = E.eval (fun m => if m = 0 then 0 else cycHarmonic n ξ m / (m : K) ^ n) := by
  simp only [glaisherEval, Ring.inverse_eq_inv', div_eq_mul_inv]

omit [CharZero K] in
theorem zetaEval_eq_div {N : ℕ} (E : DirichletEval K N) (n : ℕ) :
    zetaEval E n = E.eval (fun m => if m = 0 then 0 else (1 : K) / (m : K) ^ n) := by
  simp only [zetaEval, Ring.inverse_eq_inv', one_div]

private lemma natCast_mul_inv_pow {N : ℕ} (hN : N ≠ 0) (n : ℕ) :
    (N : K) * Ring.inverse ((N : K) ^ n) = (N : K) ^ (1 - (n : ℤ)) := by
  rw [Ring.inverse_eq_inv', zpow_sub₀ (Nat.cast_ne_zero.mpr hN), zpow_one, zpow_natCast,
    div_eq_mul_inv]

/-- Odd-depth character orthogonality over a characteristic-zero field. -/
theorem cycCos_orbit_sum_field {ζ : K} {N : ℕ}
    (hN : 1 ≤ N) (hζ : IsPrimitiveRoot ζ N) (m : ℕ) :
    ∑ k ∈ Finset.Ioo 0 N, cycCos (ζ ^ k) m = (if N ∣ m then (N : K) else 0) - 1 :=
  cycCos_orbit_sum (isUnit_iff_ne_zero.2 two_ne_zero) hN hζ m

/-- The finite-horizon orbit sum over a characteristic-zero field, with `N^{1-n}`. -/
theorem orbit_sum_partial_all_depths_field
    {ζ : K} (n N M : ℕ) (hN : 2 ≤ N) (hζ : IsPrimitiveRoot ζ N) :
    ∑ k ∈ Finset.Ioo 0 N, glaisherPartial (ζ ^ k) n (M * N) =
      if n % 2 = 1 then
        (N : K) ^ (1 - (n : ℤ)) * zetaPartial K n M - zetaPartial K n (M * N)
      else 0 := by
  rw [orbit_sum_partial_all_depths (isUnit_iff_ne_zero.2 two_ne_zero) n N M hN hζ,
    natCast_mul_inv_pow (by omega)]

/-- **Proposition (`prop:cyclotomic-orbit-sum-all-depths`)** over a characteristic-zero field:
`∑_{k=1}^{N-1} glaisherEval E n (ζ^k) = (N^{1-n} - 1) · zetaEval E n` for odd `n`, `0` for even `n`. -/
theorem orbit_sum_all_depths_field
    {ζ : K} (n N : ℕ) (hn : 2 ≤ n) (hN : 2 ≤ N) (hζ : IsPrimitiveRoot ζ N)
    (E : DirichletEval K N) :
    ∑ k ∈ Finset.Ioo 0 N, glaisherEval E n (ζ ^ k) =
      if n % 2 = 1 then ((N : K) ^ (1 - (n : ℤ)) - 1) * zetaEval E n else 0 := by
  rw [orbit_sum_all_depths (isUnit_iff_ne_zero.2 two_ne_zero) n N hn hN hζ E,
    natCast_mul_inv_pow (by omega)]

end FieldForm

end QOU.BraidKnot.CyclotomicOrbitSumAllDepths
