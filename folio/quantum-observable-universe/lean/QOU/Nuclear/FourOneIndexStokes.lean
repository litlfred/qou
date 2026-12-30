import QCalculus.FigureEightStokesDeterminant
import QOU.Nuclear.FourOneLatticeSum
import QOU.Nuclear.TetBlockFactorisation
import QOU.Nuclear.TetColumnSeries
import Mathlib.RingTheory.HahnSeries.PowerSeries

/-!
# QOU.QBeta.FourOneIndexStokes: the 3D index of the figure-eight knot is a Stokes entry

Bean `qou-s5qs`. The Dimofte, Gaiotto and Gukov index of the figure-eight knot is a sum of products
of two tetrahedron indices; at magnetic flux `0` and fugacity `1` it is

`Ind^rot(0, 1; q) = Σ_{a, b ∈ ℤ} I_Δ(a, b) I_Δ(b, a) = Σ_{a, b} q^{-ab} F(a, b) F(b, a)`.

Garoufalidis, Gu and Mariño (2012.00062, eq. (21)) observe that it equals the entry `S⁺₁₁` of their
Stokes matrix, `S⁺₁₁(q) = G⁰₀(q) G¹₀(q)`. This file proves the equality **for every power of `q`**
(`rotIndex_eq_stokes`). It was checked before through `q¹²`
(`QCalculus.FigureEightRotated3DIndexConvention`).

## Why it holds

Shift the first tetrahedron: `L_i = Σ_{a, b} q^{-ab} F(a - i, b) F(b, a)` (`SS (-i) 0`).

1. `L_{i+1} + L_{i-1} = (2 - q^i) L_i` (`FourOneLatticeSum.SS_rec`): one recursion of `F` and one
   shift of the lattice, twice. The series `G⁰_i`, `G¹_i` satisfy the same recursion.
2. Below a fixed power `q^K` and for `i ≥ 2K` the sum is explicit (`two_finPart`). Triality turns
   the `(a, b)` term into `(-1)^b q^{b(b+1)/2} F(a - i, b) F(-a - b, b)`. The two first arguments add
   up to `-(i + b)`, so along the sum over `a` at least one factor sits at its limit `1/(q)_b`, and
   for `i + b + 1 - 2K` values of `a` both do. That count is the origin of the term linear in `i`,
   that is, of the `2m` in the weight of `G¹_m`. The two ends of the sum give the Eisenstein series
   `E₁` and the harmonic sums `Σ_{l ≤ b} q^l/(1 - q^l)` (`TetColumnSum.W_closed`).
3. The result is `2 L_i ≡ G⁰₀ G¹_i + G¹₀ G⁰_i` for large `i`, and the recursion carries it down to
   `i = 0` (`two_SS`), where it reads `L₀ = G⁰₀ G¹₀`.

The same family gives the rest of the top row: `S⁺₁₂ = 2 L₀ - L₋₁` (`stokes_m01`).

The coefficient of `q` is `-8` (`coeff_one_stokes`), so the full series has a negative coefficient and
is not a `q`-dimension (`stokes_ne_of_nonneg`).

Formal power series over `ℤ` throughout. No analysis, and no numerical input. That these series are
the Stokes matrices of a resummed perturbative series is a statement of analysis; it is cited in
`QCalculus.FigureEightStokesQSeries` and not used here.

-- Ref: [garoufalidis-gu-marino2023peacock] 2012.00062, eqs. (19) to (21), (51), (59), (61)
-- Ref: [dimofte-gaiotto-gukov2013] 1112.5179, eq. (4.18)
-- Ref: [garoufalidis2012] 1208.1663 (the two recursions and triality)
-/

namespace QOU.QBeta.FourOneIndex
open Finset PowerSeries QOU.QBeta.TetIndexDegree QOU.QBeta.TetIndexTriality
open QOU.QBeta.TetColumnSum QOU.QBeta.FourOneLatticeSum
open QCalculus.FigureEightStokesQSeries

/-! ### The terms with `b ≥ 0`, as power series -/

theorem ofPowerSeries_coeff (x : PowerSeries ℤ) (j : ℤ) :
    (HahnSeries.ofPowerSeries ℤ ℤ x).coeff j = cz x j := by
  unfold cz
  split_ifs with h
  · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le h
    exact HahnSeries.ofPowerSeries_apply_coeff x n
  · rw [HahnSeries.ofPowerSeries_apply, HahnSeries.embDomain_notin_range]
    rintro ⟨n, hn⟩
    exact h (hn ▸ Int.natCast_nonneg n)

theorem Fs_eq (m : ℤ) (e : ℕ) : Fs m e = HahnSeries.ofPowerSeries ℤ ℤ (Fp m e) := by
  ext j; rw [ofPowerSeries_coeff, cz_Fp, Fs_coeff]

/-- Triality, twice: `F(b, a) = (-1)^b q^{b(b+1)/2 + ab} F(-a-b, b)`. -/
theorem Fs_swap (a : ℤ) (b : ℕ) :
    Fs b a = Q (tri b + a * b) * ((-1) ^ b * Fs (-a - b) b) := by
  have hs : ((-1 : HahnSeries ℤ ℤ) ^ b) = HahnSeries.C ((-1 : ℤ) ^ b) := by simp
  ext j
  rw [Q_coeff, hs, HahnSeries.C_mul_eq_smul, HahnSeries.coeff_smul, smul_eq_mul, Fs_coeff,
    Fs_coeff, Fc_triality, Fc_triality a (-a - b)]
  have h1 := two_triZ a
  have h2 := two_triZ (-a - b)
  have h3 := two_tri b
  have e1 : j - sig b a - sig a (-a - b) = j - (tri b + a * b) := by
    unfold sig; linarith
  have e2 : -(-a - (b : ℤ)) - a = b := by ring
  have e3 : ((-1 : ℤ) ^ a.natAbs) * (-1) ^ (-a - (b : ℤ)).natAbs = (-1) ^ b := by
    rw [← pow_add]
    rcases Nat.even_or_odd b with hb | hb
    · rw [hb.neg_one_pow, Even.neg_one_pow]
      obtain ⟨c, hc⟩ := hb; rw [Nat.even_iff]; omega
    · rw [hb.neg_one_pow, Odd.neg_one_pow]
      obtain ⟨c, hc⟩ := hb; rw [Nat.odd_iff]; omega
  rw [e1, e2, ← mul_assoc, e3]

theorem tri_eq (b : ℕ) : tri b = expo 1 b := by
  have h : ∀ n : ℕ, expo 1 (n + 1) = expo 1 n + (n + 1) := fun n => by
    rw [expo_shift, expo_succ]; ring
  induction b with
  | zero => simp [tri, expo]
  | succ b ih => rw [h, tri, ih]; push_cast; ring

theorem tt_coeff (i a : ℤ) (b : ℕ) (j : ℕ) :
    (tt (-i) 0 (a, (b : ℤ))).coeff j =
      coeff j ((-1) ^ b * X ^ expo 1 b * (Fp (a - i) b * Fp (-a - b) b)) := by
  have : tt (-i) 0 (a, (b : ℤ)) = HahnSeries.ofPowerSeries ℤ ℤ
      ((-1) ^ b * X ^ expo 1 b * (Fp (a - i) b * Fp (-a - b) b)) := by
    have hq : (HahnSeries.ofPowerSeries ℤ ℤ X) ^ expo 1 b = Q (tri b) := by
      rw [← map_pow, HahnSeries.ofPowerSeries_X_pow, tri_eq, Q]
    simp only [tt, add_zero]
    rw [Fs_swap, map_mul, map_mul, map_mul, map_pow, map_pow, map_neg, map_one, hq, ← Fs_eq,
      ← Fs_eq, Q_add]
    have q0 : Q (-(a * b)) * Q (a * b) = 1 := by
      rw [← Q_add, neg_add_cancel]; rfl
    rw [← sub_eq_add_neg]
    linear_combination (Fs (a - i) b * (Q (tri b) * ((-1) ^ b * Fs (-a - b) b))) * q0
  rw [this, ofPowerSeries_coeff, cz, if_pos (Int.natCast_nonneg j), Int.toNat_natCast]

theorem tt_neg {i : ℕ} {a b j : ℤ} (hb : b < 0) (hj : 2 * j < i) :
    (tt (-i) 0 (a, b)).coeff j = 0 := by
  by_contra h
  rw [tt, Q_coeff] at h
  have h1 := mul_coeff_ne (fun _ h => Fc_bound h) (fun _ h => Fc_bound h) h
  have h2 := deg2_nonneg (a + -i) b
  have h3 := deg2_nonneg (b + 0) a
  simp only at h1
  nlinarith

theorem tt_neg_j {i : ℕ} {a b j : ℤ} (hj : j < 0) : (tt (-i) 0 (a, b)).coeff j = 0 := by
  rcases lt_or_ge b 0 with hb | hb
  · exact tt_neg hb (by omega)
  · obtain ⟨b, rfl⟩ := Int.eq_ofNat_of_zero_le hb
    by_contra h
    rw [tt, Q_coeff] at h
    simp only [add_zero, Fs_swap] at h
    rw [mul_left_comm, Q_coeff, Fs_eq, Fs_eq] at h
    have hs : ((-1 : HahnSeries ℤ ℤ) ^ b) = HahnSeries.ofPowerSeries ℤ ℤ ((-1) ^ b) := by simp
    rw [hs, ← map_mul, ← map_mul, ofPowerSeries_coeff, cz_neg] at h
    · exact h rfl
    · have := two_tri b; nlinarith [Int.natCast_nonneg b]

/-! ### The sum for large `i` -/

/-- The finite sum that carries the coefficients below `q^K`. -/
noncomputable def finPart (K i : ℕ) : PowerSeries ℤ :=
  ∑ b ∈ range (K + 1), (-1) ^ b * X ^ expo 1 b *
    ∑ t ∈ range (i + b + 2 * K - 1),
      Fp ((t : ℤ) - (((i + b : ℕ) : ℤ) + K - 1)) b * Fp (K - 1 - t) b

set_option maxHeartbeats 1600000 in
theorem SS_eq_finPart {K i j : ℕ} (hi : 2 * K ≤ i) (hj : j < K) :
    SS (-i) 0 j = coeff j (finPart K i) := by
  set S : Finset (Σ _ : ℕ, ℕ) := (range (K + 1)).sigma fun b => range (i + b + 2 * K - 1)
  set g : (Σ _ : ℕ, ℕ) → ℤ × ℤ := fun p => ((p.2 : ℤ) - (p.1 + K - 1), (p.1 : ℤ))
  have hg : Set.InjOn g S := by
    rintro ⟨b, t⟩ - ⟨b', t'⟩ - h
    simp only [g, Prod.mk.injEq] at h
    obtain rfl : b = b' := by omega
    obtain rfl : t = t' := by omega
    rfl
  have hsub : (Function.support fun p => (tt (-i) 0 p).coeff (j : ℤ)) ⊆ ↑(S.image g) := by
    rintro ⟨a, b⟩ h
    rw [Function.mem_support] at h
    rcases lt_or_ge b 0 with hb | hb
    · exact absurd (tt_neg hb (by omega)) h
    obtain ⟨b, rfl⟩ := Int.eq_ofNat_of_zero_le hb
    rw [tt_coeff] at h
    have dvd : ∀ {y : PowerSeries ℤ}, X ^ K ∣ y → coeff j y ≠ 0 → False := fun hy h0 =>
      h0 (X_pow_dvd_iff.1 hy j hj)
    have top : ∀ m : ℤ, (K : ℤ) ≤ m → X ^ K ∣ Fp m b := fun m hm => by
      simpa using dvd_Fp (a := 0) (m := m) (e := b) (K := K) fun j hj =>
        Fc_low_nonneg (Int.natCast_nonneg b) (Or.inr ⟨by omega, Or.inl (by omega)⟩)
    have h1 : a - i < K := by
      by_contra hc
      exact dvd (Dvd.dvd.mul_left (Dvd.dvd.mul_right (top _ (not_lt.1 hc)) _) _) h
    have h2 : -a - b < K := by
      by_contra hc
      exact dvd (Dvd.dvd.mul_left (Dvd.dvd.mul_left (top _ (not_lt.1 hc)) _) _) h
    have h3 : b < K + 1 := by
      by_contra hc
      refine dvd (Dvd.dvd.mul_right (Dvd.dvd.mul_left (pow_dvd_pow _ ?_) _) _) h
      have := le_expo 1 b; omega
    simp only [coe_image, Set.mem_image]
    refine ⟨⟨b, (a + (b + K - 1)).toNat⟩, ?_, ?_⟩
    · simp only [S, coe_sigma, Set.mem_sigma_iff, coe_range, Set.mem_Iio]
      exact ⟨h3, by omega⟩
    · simp only [g, Prod.mk.injEq, and_true]; omega
  rw [SS, finsum_eq_sum_of_support_subset _ hsub, sum_image hg, sum_sigma, finPart, map_sum]
  refine sum_congr rfl fun b _ => ?_
  rw [mul_sum, map_sum]
  refine sum_congr rfl fun t _ => ?_
  simp only [g]
  rw [tt_coeff]
  congr 4
  · push_cast; ring
  · ring

/-! ### Comparison with the `q`-series -/

theorem invQPoch_eq (n : ℕ) : invQPoch ℤ n = iqp n := by
  have h : ∀ n, qPoch ℤ n = qp n := by
    intro n
    induction n with
    | zero => simp [qPoch, qp]
    | succ n ih => rw [qp, ← ih, qPoch, prod_range_succ, ← qPoch]
  rw [invQPoch, h, iqp]

theorem ratio_eq (n : ℕ) : ratio ℤ n = 1 + 2 * (X ^ (n + 1) * lam n) := by
  rw [ratio, ← lam]; linear_combination lam_mul n

/-- `E₁ ≡ 1 - 4 Σ_{1 ≤ l ≤ K} q^l/(1 - q^l)` modulo `q^K`. -/
theorem E1_eq (K : ℕ) : X ^ K ∣ E1 ℤ - (1 - 4 * hsum X lam K) := by
  have hc : ∀ l n, coeff n (X ^ (l + 1) * lam l) = if n ≠ 0 ∧ (l + 1) ∣ n then (1 : ℤ) else 0 := by
    intro l n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      have r : X ^ (l + 1) * lam l = X ^ (l + 1) + X ^ (l + 1) * (X ^ (l + 1) * lam l) := by
        linear_combination X ^ (l + 1) * lam_mul l
      rw [r, map_add, coeff_X_pow, coeff_X_pow_mul']
      rcases lt_trichotomy n (l + 1) with h | h | h
      · rw [if_neg (by omega), if_neg (by omega), if_neg, add_zero]
        rintro ⟨h0, hd⟩; exact absurd (Nat.le_of_dvd (by omega) hd) (by omega)
      · subst h
        rw [if_pos rfl, if_pos le_rfl, ih _ (by omega), if_neg (by simp), if_pos (by simp)]; rfl
      · rw [if_neg (by omega), if_pos h.le, ih _ (by omega), zero_add]
        congr 1
        rw [Nat.dvd_sub_iff_left h.le (dvd_refl _)]
        apply propext
        constructor
        · rintro ⟨-, h2⟩; exact ⟨by omega, h2⟩
        · rintro ⟨-, h2⟩; exact ⟨by omega, h2⟩
  rw [X_pow_dvd_iff]
  intro n hn
  rw [map_sub, sub_eq_zero, E1, coeff_mk, map_sub, show (4 : PowerSeries ℤ) = C (4 : ℤ) from
    (map_ofNat C 4).symm, coeff_C_mul, hsum, map_sum, coeff_one]
  simp only [hc]
  rcases Nat.eq_zero_or_pos n with rfl | h0
  · simp
  · rw [if_neg h0.ne', if_neg h0.ne', ← sum_filter, sum_const, nsmul_eq_mul, mul_one, zero_sub,
      neg_mul]
    congr 3
    refine card_bij' (fun d _ => d - 1) (fun l _ => l + 1) ?_ ?_ ?_ ?_
    · intro d hd
      have hd := Nat.mem_divisors.1 hd
      have h1 := Nat.pos_of_dvd_of_pos hd.1 h0
      have h2 := Nat.le_of_dvd h0 hd.1
      simp only [mem_filter, mem_range]
      exact ⟨by omega, h0.ne', by rw [Nat.sub_add_cancel h1]; exact hd.1⟩
    · intro l hl
      exact Nat.mem_divisors.2 ⟨(mem_filter.1 hl).2.2, h0.ne'⟩
    · intro d hd
      exact Nat.sub_add_cancel (Nat.pos_of_dvd_of_pos (Nat.mem_divisors.1 hd).1 h0)
    · intro l _; rfl

/-- `G⁰₀ G¹_i + G¹₀ G⁰_i`. -/
noncomputable def B (i : ℕ) : PowerSeries ℤ :=
  G ℤ 0 1 * G ℤ 1 (i + 1) + G ℤ 1 1 * G ℤ 0 (i + 1)

theorem G_trunc (j k K : ℕ) : X ^ K ∣ G ℤ j k - ∑ n ∈ range (K + 1), term ℤ j k n := by
  rw [X_pow_dvd_iff]
  intro i hi
  rw [map_sub, coeff_G_eq_sum_of_le ℤ j k i (K + 1) (by omega), sub_self]

theorem pr_hsum (K e : ℕ) :
    pr K (hsum X lam e) = hsum (pr K X) (fun n => pr K (lam n)) e := by
  simp only [hsum, map_sum, map_mul, map_pow]

theorem two_finPart {K i : ℕ} (hK : 1 ≤ K) (hi : 2 * K ≤ i) :
    pr K (2 * finPart K i) = pr K (B i) := by
  have hE := pr_eq_iff.2 (E1_eq K)
  have h0 := pr_eq_iff.2 (G_trunc 0 1 K)
  have h1 := pr_eq_iff.2 (G_trunc 1 1 K)
  have t0 := pr_eq_iff.2 ((pow_dvd_pow (X : PowerSeries ℤ) (show K ≤ i + 1 by omega)).trans
    (pow_dvd_G_sub_term_zero ℤ 0 (i + 1)))
  have t1 := pr_eq_iff.2 ((pow_dvd_pow (X : PowerSeries ℤ) (show K ≤ i + 1 by omega)).trans
    (pow_dvd_G_sub_term_zero ℤ 1 (i + 1)))
  rw [term_zero_left] at t0
  rw [term_one_left] at t1
  have hw : ∀ k n, weight1 ℤ k n = 2 * ((k : PowerSeries ℤ) - 1) + E1 ℤ + 2 * n +
      4 * hsum X lam n := by
    intro k n
    rw [weight1, hsum, show C (2 * ((k : ℤ) - 1)) = 2 * ((k : PowerSeries ℤ) - 1) by simp]
    simp only [ratio_eq, sum_add_distrib, ← mul_sum]
    rw [sum_const, card_range, nsmul_eq_mul]; ring
  unfold B
  simp only [map_add, map_mul]
  rw [h0, h1, t0, t1, hw, finPart]
  simp only [map_sum, map_mul, map_pow, map_neg, map_one, mul_one, sum_mul, mul_sum]
  rw [← sum_add_distrib]
  refine sum_congr rfl fun b _ => ?_
  have cc := conv_closed (col_Fp hK) b (i + b) (by omega)
  beta_reduce at cc
  rw [← mul_sum, ← mul_sum, cc]
  simp only [term, hw, invQPoch_eq, map_mul, map_add, map_sub, map_pow, map_neg, map_one, hE,
    pr_hsum, map_ofNat, map_natCast, if_true, one_ne_zero, if_false]
  simp only [hsum, range_zero, sum_empty]
  push_cast
  ring

/-! ### Descent to `i = 0` -/

theorem cz_sub (a b : PowerSeries ℤ) (j : ℤ) : cz (a - b) j = cz a j - cz b j := by
  unfold cz; split_ifs <;> simp

theorem cz_X_pow_mul' (n : ℕ) (a : PowerSeries ℤ) (j : ℤ) :
    cz (X ^ n * a) j = cz a (j - n) := TetBlockFactorisation.cz_X_pow_mul n a j

theorem B_rec (i : ℕ) : B (i + 2) + B i = 2 * B (i + 1) - X ^ (i + 1) * B (i + 1) := by
  unfold B
  rw [G_recursion ℤ 0 (i + 1), G_recursion ℤ 1 (i + 1)]; ring

theorem two_SS (i : ℕ) (j : ℤ) : 2 * SS (-i) 0 j = cz (B i) j := by
  suffices h : ∀ K : ℕ, 1 ≤ K → ∀ d i : ℕ, 2 * K ≤ i + d → ∀ j : ℤ, j < K →
      2 * SS (-i) 0 j = cz (B i) j by
    exact h (j.toNat + 1) (by omega) (2 * (j.toNat + 1)) i (by omega) j (by omega)
  intro K hK
  have large : ∀ i : ℕ, 2 * K ≤ i → ∀ j : ℤ, j < K → 2 * SS (-i) 0 j = cz (B i) j := by
    intro i hi j hj
    rcases lt_or_ge j 0 with h | h
    · rw [cz_neg _ h, SS, finsum_eq_zero_of_forall_eq_zero, mul_zero]
      rintro ⟨a, b⟩; exact tt_neg_j h
    · obtain ⟨j, rfl⟩ := Int.eq_ofNat_of_zero_le h
      rw [SS_eq_finPart hi (by omega), cz, if_pos h, Int.toNat_natCast]
      have := X_pow_dvd_iff.1 (pr_eq_iff.1 (two_finPart hK hi)) j (by omega)
      rw [map_sub, show (2 : PowerSeries ℤ) = C (2 : ℤ) from (map_ofNat C 2).symm,
        coeff_C_mul] at this
      linarith
  intro d
  induction d using Nat.strong_induction_on with
  | _ d ih =>
    intro i hi j hj
    rcases Nat.lt_or_ge i (2 * K) with h | h
    · have h1 := fun j hj => ih (d - 1) (by omega) (i + 1) (by omega) j hj
      have h2 : ∀ j : ℤ, j < K → 2 * SS (-((i + 2 : ℕ) : ℤ)) 0 j = cz (B (i + 2)) j := by
        rcases Nat.lt_or_ge d 2 with hd | hd
        · exact large _ (by omega)
        · exact ih (d - 2) (by omega) (i + 2) (by omega)
      have r := SS_rec (i + 1) j
      have b := congrArg (fun a => cz a j) (B_rec i)
      beta_reduce at b
      have add : ∀ a b : PowerSeries ℤ, cz (a + b) j = cz a j + cz b j := fun a b => by
        unfold cz; split_ifs <;> simp
      rw [add, cz_sub, two_mul, add, cz_X_pow_mul', ← h2 j hj, ← h1 j hj,
        ← h1 (j - _) (by push_cast; omega)] at b
      push_cast at b r ⊢
      rw [show (i : ℤ) + 1 + 1 = i + 2 by ring, show (i : ℤ) + 1 - 1 = i by ring] at r
      linarith
    · exact large i h j hj

/-- **The lattice sum of the figure-eight knot, to all orders.** -/
theorem SS_zero (j : ℤ) : SS 0 0 j = cz (G ℤ 0 1 * G ℤ 1 1) j := by
  have h := two_SS 0 j
  have : cz (B 0) j = 2 * cz (G ℤ 0 1 * G ℤ 1 1) j := by
    unfold B cz
    rw [zero_add, mul_comm (G ℤ 1 1)]
    split_ifs
    · rw [map_add]; ring
    · rfl
  rw [this] at h
  simpa using h

/-- The row `i = -1` of the same family. -/
theorem two_SS_one (j : ℤ) :
    2 * SS 1 0 j = cz (G ℤ 0 1 * G ℤ 1 0 + G ℤ 1 1 * G ℤ 0 0) j := by
  have r := SS_rec 0 j
  have h0 := two_SS 0 j
  have h1 := two_SS 1 j
  have hb : G ℤ 0 1 * G ℤ 1 0 + G ℤ 1 1 * G ℤ 0 0 = B 0 - B 1 := by
    unfold B
    rw [G_recursion ℤ 0 0, G_recursion ℤ 1 0]; ring
  rw [hb, cz_sub, ← h0, ← h1]
  simp only [zero_add, zero_sub, neg_neg, neg_zero, sub_zero, Nat.cast_zero, Nat.cast_one] at r ⊢
  linarith

/-! ### The index in the tetrahedron coefficients -/

/-- The coefficients of a product, as a sum over all integers. -/
theorem coeff_mul_finsum (x y : HahnSeries ℤ ℤ) (n : ℤ) :
    ∑ᶠ r : ℤ, x.coeff r * y.coeff (n - r) = (x * y).coeff n := by
  rw [HahnSeries.coeff_mul]
  set T := addAntidiagonal x.isPWO_support y.isPWO_support n
  have hinj : Set.InjOn (Prod.fst : ℤ × ℤ → ℤ) T := by
    rintro ⟨a, b⟩ h ⟨a', b'⟩ h' e
    have h := (Finset.mem_addAntidiagonal.1 h).2.2
    have h' := (Finset.mem_addAntidiagonal.1 h').2.2
    simp only at h h' e
    ext <;> simp only <;> omega
  rw [finsum_eq_sum_of_support_subset (s := T.image Prod.fst), sum_image hinj]
  · refine sum_congr rfl fun p hp => ?_
    have h := (Finset.mem_addAntidiagonal.1 hp).2.2
    rw [show n - p.1 = p.2 by omega]
  · intro r hr
    rw [Function.mem_support] at hr
    refine Finset.mem_coe.2 (mem_image.2 ⟨(r, n - r), Finset.mem_addAntidiagonal.2
      ⟨left_ne_zero_of_mul hr, right_ne_zero_of_mul hr, by simp⟩, rfl⟩)

theorem tetCoeff_two_mul (a b r : ℤ) : tetCoeff a b (2 * r - b * a) = Fc a b r := by
  rw [tetCoeff_eq, show 2 * r - b * a + b * a = 2 * r by ring, if_pos (even_two_mul r),
    Int.mul_ediv_cancel_left _ two_ne_zero]

/-- One term of the two-tetrahedron sum at even degree. -/
theorem term_even (a b j : ℤ) :
    ∑ᶠ c : ℤ, tetCoeff a b c * tetCoeff b a (2 * j - c) = (tt 0 0 (a, b)).coeff j := by
  rw [tt, Q_coeff, ← coeff_mul_finsum]
  have hinj : Function.Injective fun r : ℤ => 2 * r - b * a := fun r r' h => by
    simp only at h; omega
  rw [← finsum_mem_univ, ← finsum_mem_inter_support, Set.univ_inter]
  rw [show (Function.support fun c => tetCoeff a b c * tetCoeff b a (2 * j - c)) =
      (Function.support fun c => tetCoeff a b c * tetCoeff b a (2 * j - c)) ∩
        Set.range (fun r : ℤ => 2 * r - b * a) from ?_]
  · rw [Set.inter_comm, finsum_mem_inter_support, finsum_mem_range hinj]
    refine finsum_congr fun r => ?_
    simp only [add_zero, Fs_coeff]
    rw [tetCoeff_two_mul, show 2 * j - (2 * r - b * a) = 2 * (j - -(a * b) - r) - a * b by ring,
      tetCoeff_two_mul]
  · refine (Set.inter_eq_left.2 fun c hc => ?_).symm
    have h := left_ne_zero_of_mul (Function.mem_support.1 hc)
    rw [tetCoeff_eq] at h
    have h' : Even (c + b * a) := by by_contra hn; rw [if_neg hn] at h; exact h rfl
    obtain ⟨r, hr⟩ := h'
    exact ⟨r, by simp only; omega⟩

/-- At odd degree every term of the two-tetrahedron sum vanishes. -/
theorem term_odd (a b k c : ℤ) (hk : ¬ Even k) : tetCoeff a b c * tetCoeff b a (k - c) = 0 := by
  rw [tetCoeff_eq, tetCoeff_eq]
  split_ifs with h1 h2
  · exact absurd (by have := h1.add h2; rw [show c + b * a + (k - c + a * b) = k + 2 * (a * b) by
      ring] at this; exact (Int.even_add.1 this).2 (even_two_mul _)) hk
  all_goals simp

/-- The coefficient of `q^{k/2}` in the rotated index `Ind^rot(0, 1; q) = Σ_e I₄₁(0, e)(q)` of the
figure-eight knot, with `I₄₁(0, e) = Σ_{e₂} I_Δ(-e₂, e - e₂) I_Δ(e - e₂, -e₂)`. -/
noncomputable def rotIndex (k : ℤ) : ℤ := ∑ᶠ p : ℤ × ℤ, ∑ᶠ c : ℤ, term41 0 p.1 p.2 c k

/-- **The 3D index of the figure-eight knot is a Stokes entry, to all orders in `q`**
(Garoufalidis, Gu and Mariño, eq. (21), at `x = 1`): `Ind^rot(0, 1; q) = S⁺₁₁(q) = G⁰₀(q) G¹₀(q)`,
coefficient by coefficient. -/
theorem rotIndex_eq_stokes (j : ℤ) : rotIndex (2 * j) = cz (stokesPlus ℤ).m00 j := by
  have hs : (stokesPlus ℤ).m00 = G ℤ 0 1 * G ℤ 1 1 := by
    simp only [stokesPlus, halfGram, QCalculus.FigureEightRotated3DIndexConvention.Mat2.mul]; ring
  rw [hs, ← SS_zero, SS, rotIndex]
  let e : ℤ × ℤ ≃ ℤ × ℤ :=
    { toFun := fun p => (-p.2, p.1 - p.2)
      invFun := fun p => (p.2 - p.1, -p.1)
      left_inv := fun p => by ext <;> simp
      right_inv := fun p => by ext <;> simp }
  refine Eq.trans ?_ (finsum_comp_equiv e)
  refine finsum_congr fun ⟨x, y⟩ => ?_
  rw [show e (x, y) = (-y, x - y) from rfl, ← term_even]
  refine finsum_congr fun c => ?_
  simp [term41]

/-- There are no half-integral powers of `q`. -/
theorem rotIndex_odd {k : ℤ} (hk : ¬ Even k) : rotIndex k = 0 := by
  unfold rotIndex
  refine finsum_eq_zero_of_forall_eq_zero fun p => finsum_eq_zero_of_forall_eq_zero fun c => ?_
  have := term_odd (0 - p.2) (0 + p.1 - p.2) k c hk
  simpa [term41] using this

/-- **The second entry of the top row of `S⁺`**, from the same family of lattice sums:
`S⁺₁₂ = 2 L₀ - L₋₁`. -/
theorem stokes_m01 (j : ℤ) : cz (stokesPlus ℤ).m01 j = 2 * SS 0 0 j - SS 1 0 j := by
  have h : (2 : PowerSeries ℤ) * (stokesPlus ℤ).m01 =
      2 * (2 * (G ℤ 0 1 * G ℤ 1 1)) - (G ℤ 0 1 * G ℤ 1 0 + G ℤ 1 1 * G ℤ 0 0) := by
    simp only [stokesPlus, halfGram, QCalculus.FigureEightRotated3DIndexConvention.Mat2.mul,
      G_one_eq]
    ring
  have two : ∀ a : PowerSeries ℤ, cz (2 * a) j = 2 * cz a j := fun a => by
    unfold cz
    split_ifs
    · rw [show (2 : PowerSeries ℤ) = C (2 : ℤ) from (map_ofNat C 2).symm, coeff_C_mul]
    · rfl
  have h' := congrArg (fun a => cz a j) h
  simp only [cz_sub, two, ← two_SS_one, ← SS_zero] at h'
  linarith

/-! ### The series is not a `q`-dimension -/

/-- Modulo `q²`, `G⁰₀ ≡ 1 - q`. -/
theorem G_zero_low : X ^ 2 ∣ G ℤ 0 1 - (1 - X) := by
  obtain ⟨u, hu⟩ := G_trunc 0 1 2
  have h1 : invQPoch ℤ 1 * (1 - X) = 1 := by
    simpa [invQPoch_eq, QOU.QBeta.TetIndexTriality.iqp_zero] using
      (QOU.QBeta.TetIndexTriality.iqp_pred 0).symm
  have h0 : invQPoch ℤ 0 = 1 := by rw [invQPoch_eq, QOU.QBeta.TetIndexTriality.iqp_zero]
  have e : ∑ n ∈ range (2 + 1), term ℤ 0 1 n =
      1 - X * invQPoch ℤ 1 ^ 2 + X ^ 3 * invQPoch ℤ 2 ^ 2 := by
    simp [sum_range_succ, term, expo, h0]; ring
  rw [e] at hu
  refine ⟨u + X * invQPoch ℤ 2 ^ 2 - (invQPoch ℤ 1 ^ 2 + invQPoch ℤ 1), ?_⟩
  linear_combination hu - (X * invQPoch ℤ 1 + X) * h1

/-- Modulo `q²`, `G¹₀ ≡ 1 - 7q`. -/
theorem G_one_low : X ^ 2 ∣ G ℤ 1 1 - (1 - 7 * X) := by
  obtain ⟨u, hu⟩ := G_trunc 1 1 2
  have h1 : invQPoch ℤ 1 * (1 - X) = 1 := by
    simpa [invQPoch_eq, QOU.QBeta.TetIndexTriality.iqp_zero] using
      (QOU.QBeta.TetIndexTriality.iqp_pred 0).symm
  have h0 : invQPoch ℤ 0 = 1 := by rw [invQPoch_eq, QOU.QBeta.TetIndexTriality.iqp_zero]
  have hE : X ^ 2 ∣ E1 ℤ - (1 - 4 * X) := by
    rw [X_pow_dvd_iff]
    intro n hn
    rw [show (4 : PowerSeries ℤ) = C (4 : ℤ) from (map_ofNat C 4).symm]
    rw [map_sub, map_sub, coeff_C_mul, coeff_X, coeff_one, E1, coeff_mk]
    interval_cases n <;> simp
  obtain ⟨v, hv⟩ := hE
  have hr : ratio ℤ 0 = 1 + 2 * X * invQPoch ℤ 1 := by
    have := one_sub_mul_ratio ℤ 0
    simp only [zero_add, pow_one] at this
    linear_combination invQPoch ℤ 1 * this - (ratio ℤ 0 - 1 ) * h1
  have w0 : weight1 ℤ 1 0 = E1 ℤ := by simp [weight1]
  have w1 : weight1 ℤ 1 1 = E1 ℤ + 2 * ratio ℤ 0 := by simp [weight1]
  have e : ∑ n ∈ range (2 + 1), term ℤ 1 1 n = E1 ℤ
      - X * invQPoch ℤ 1 ^ 2 * (E1 ℤ + 2 * ratio ℤ 0)
      + X ^ 3 * invQPoch ℤ 2 ^ 2 * weight1 ℤ 1 2 := by
    simp [sum_range_succ, term, expo, h0, w0, w1]; ring
  rw [e, hr] at hu
  set a := invQPoch ℤ 1
  refine ⟨u + v + X * invQPoch ℤ 2 ^ 2 * weight1 ℤ 1 2 - a ^ 2 * (X * v - 4 + 4 * a)
    - 3 * (a ^ 2 + a), ?_⟩
  linear_combination hu + (1 - X * a ^ 2) * hv - 3 * (X * a + X) * h1

/-- The coefficient of `q` in `S⁺₁₁` is `-8`. -/
theorem coeff_one_stokes : coeff 1 (stokesPlus ℤ).m00 = -8 := by
  have hs : (stokesPlus ℤ).m00 = G ℤ 0 1 * G ℤ 1 1 := by
    simp only [stokesPlus, halfGram, QCalculus.FigureEightRotated3DIndexConvention.Mat2.mul]; ring
  obtain ⟨u, hu⟩ := G_zero_low
  obtain ⟨v, hv⟩ := G_one_low
  have h : X ^ 2 ∣ (stokesPlus ℤ).m00 - (1 - C (8 : ℤ) * X) := by
    refine ⟨u * G ℤ 1 1 + (1 - X) * v + 7, ?_⟩
    rw [hs, show C (8 : ℤ) = (8 : PowerSeries ℤ) from map_ofNat C 8]
    linear_combination G ℤ 1 1 * hu + (1 - X) * hv
  have := X_pow_dvd_iff.1 h 1 (by norm_num)
  rw [map_sub, map_sub, coeff_C_mul, coeff_X, coeff_one, if_neg one_ne_zero, if_pos rfl] at this
  linarith

/-- **`S⁺₁₁` is not a `q`-dimension**: no series with nonnegative coefficients equals it. This is
the full series, where `StokesConstantQDimCategoricity.stokesDesc` is its truncation at `q⁴`. -/
theorem stokes_ne_of_nonneg {p : PowerSeries ℤ} (hp : ∀ k, 0 ≤ coeff k p) :
    p ≠ (stokesPlus ℤ).m00 := by
  rintro rfl
  have := hp 1
  rw [coeff_one_stokes] at this
  omega

/-! ### Every item in one statement -/

/-- The sum that gives a coefficient of the product of two tetrahedron indices is finite. -/
theorem finite_support_mul (m e m' e' k : ℤ) : (Function.support fun x => tetCoeff m e x * tetCoeff m' e' (k - x)).Finite := by
  refine (Finset.Icc (0 : ℤ) k).finite_toSet.subset fun x hx => ?_
  rw [Function.mem_support] at hx
  rw [Finset.coe_Icc, Set.mem_Icc]
  constructor <;> by_contra h
  · exact hx (by rw [tet_degree_bound_proved m e x (lt_of_lt_of_le (not_le.1 h) (deg2_nonneg m e)), zero_mul])
  · exact hx (by rw [tet_degree_bound_proved m' e' (k - x) (lt_of_lt_of_le (by omega) (deg2_nonneg m' e')), mul_zero])

/-- For a fixed power only finitely many pairs `(m, e)` contribute. -/
theorem finite_support_pairs (k : ℤ) :
    (Function.support fun p : ℤ × ℤ => ∑ᶠ c : ℤ, tetCoeff p.1 p.2 c * tetCoeff p.2 p.1 (k - c)).Finite := by
  by_cases hk : Even k
  · obtain ⟨j, rfl⟩ := hk
    rw [← two_mul]
    exact (tt_fin 0 0 j).subset fun p hp => by rwa [Function.mem_support, term_even] at hp
  · convert Set.finite_empty (α := ℤ × ℤ)
    exact Function.support_eq_empty_iff.2 (funext fun p => finsum_eq_zero_of_forall_eq_zero fun c => term_odd _ _ _ _ hk)

/-- The sum over all pairs is the rotated index `rotIndex`. -/
theorem sum_pairs_eq_rotIndex (k : ℤ) :
    ∑ᶠ p : ℤ × ℤ, ∑ᶠ c : ℤ, tetCoeff p.1 p.2 c * tetCoeff p.2 p.1 (k - c) = rotIndex k := by
  let e : ℤ × ℤ ≃ ℤ × ℤ :=
    { toFun := fun p => (-p.2, p.1 - p.2)
      invFun := fun p => (p.2 - p.1, -p.1)
      left_inv := fun p => by ext <;> simp
      right_inv := fun p => by ext <;> simp }
  rw [rotIndex, ← finsum_comp_equiv e]
  refine finsum_congr fun ⟨x, y⟩ => finsum_congr fun c => ?_
  simp [term41, e]

/-- In every sum `L i` each power of `q` receives finitely many terms. -/
theorem finite_support_L (i j : ℤ) :
    (Function.support fun p : ℤ × ℤ => (Q (-(p.1 * p.2)) * (Fs (p.1 - i) p.2 * Fs p.2 p.1)).coeff j).Finite := by
  simpa [tt, sub_eq_add_neg] using tt_fin (-i) 0 j

/-- **The index of the figure-eight knot is an entry of the Stokes matrix**, every item of
`prop:figure-eight-index-stokes-entry`. In Lean `G ℤ i (m + 1)` is `G^i_m`, `Fs m e` is `F(m,e)`, `Q n` is `q^n`, and
`cz s j` is the coefficient of `q^j` in `s`, which is `0` for `j < 0`. -/
theorem figure_eight_index_stokes_entry :
    let L := fun i j : ℤ => ∑ᶠ p : ℤ × ℤ, (Q (-(p.1 * p.2)) * (Fs (p.1 - i) p.2 * Fs p.2 p.1)).coeff j
    ((∀ m e m' e' k : ℤ, (Function.support fun x => tetCoeff m e x * tetCoeff m' e' (k - x)).Finite) ∧
      (∀ k : ℤ, (Function.support fun p : ℤ × ℤ => ∑ᶠ c : ℤ, tetCoeff p.1 p.2 c * tetCoeff p.2 p.1 (k - c)).Finite) ∧
      (∀ j : ℤ, ∑ᶠ p : ℤ × ℤ, ∑ᶠ c : ℤ, tetCoeff p.1 p.2 c * tetCoeff p.2 p.1 (2 * j - c) = cz (stokesPlus ℤ).m00 j) ∧
      (∀ k : ℤ, ¬ Even k → ∑ᶠ p : ℤ × ℤ, ∑ᶠ c : ℤ, tetCoeff p.1 p.2 c * tetCoeff p.2 p.1 (k - c) = 0) ∧
      (stokesPlus ℤ).m00 = G ℤ 0 1 * G ℤ 1 1) ∧
    ((∀ i j : ℤ, (Function.support fun p : ℤ × ℤ => (Q (-(p.1 * p.2)) * (Fs (p.1 - i) p.2 * Fs p.2 p.1)).coeff j).Finite) ∧
      (∀ i j : ℤ, L (i + 1) j + L (i - 1) j = 2 * L i j - L i (j - i)) ∧
      ∀ (i : ℕ) (j : ℤ), 2 * L i j = cz (G ℤ 0 1 * G ℤ 1 (i + 1) + G ℤ 1 1 * G ℤ 0 (i + 1)) j) ∧
    (∀ j : ℤ, cz (stokesPlus ℤ).m01 j = 2 * L 0 j - L (-1) j) ∧
    coeff 1 (stokesPlus ℤ).m00 = -8 ∧ ∀ p : PowerSeries ℤ, (∀ k, 0 ≤ coeff k p) → p ≠ (stokesPlus ℤ).m00 := by
  intro L
  have hL : ∀ i j : ℤ, SS (-i) 0 j = L i j := fun i j => by
    simp only [SS, tt, add_zero, L, sub_eq_add_neg]
  refine ⟨⟨finite_support_mul, finite_support_pairs, fun j => (sum_pairs_eq_rotIndex _).trans (rotIndex_eq_stokes j),
    fun k hk => (sum_pairs_eq_rotIndex _).trans (rotIndex_odd hk), ?_⟩, ⟨finite_support_L, fun i j => ?_, fun i j => ?_⟩, fun j => ?_,
    coeff_one_stokes, fun p hp => stokes_ne_of_nonneg hp⟩
  · simp only [stokesPlus, halfGram, QCalculus.FigureEightRotated3DIndexConvention.Mat2.mul]; ring
  · rw [← hL, ← hL, ← hL, ← hL]; exact SS_rec i j
  · rw [← hL]; exact two_SS i j
  · rw [← hL, ← hL, neg_zero, neg_neg]; exact stokes_m01 j

/-- One term of the sum with one shift, at even degree. -/
theorem term_shift (a b j : ℤ) :
    ∑ᶠ x : ℤ, tetCoeff (a + 1) b x * tetCoeff (b + -1) a (2 * j - b + a - x) = (tt 1 (-1) (a, b)).coeff j := by
  rw [tt, Q_coeff, ← coeff_mul_finsum]
  have hinj : Function.Injective fun r : ℤ => 2 * r - b * (a + 1) := fun r r' h => by
    simp only at h; omega
  rw [← finsum_mem_univ, ← finsum_mem_inter_support, Set.univ_inter]
  rw [show (Function.support fun x => tetCoeff (a + 1) b x * tetCoeff (b + -1) a (2 * j - b + a - x)) =
      (Function.support fun x => tetCoeff (a + 1) b x * tetCoeff (b + -1) a (2 * j - b + a - x)) ∩
        Set.range (fun r : ℤ => 2 * r - b * (a + 1)) from ?_]
  · rw [Set.inter_comm, finsum_mem_inter_support, finsum_mem_range hinj]
    refine finsum_congr fun r => ?_
    simp only [Fs_coeff]
    rw [tetCoeff_two_mul, show 2 * j - b + a - (2 * r - b * (a + 1)) = 2 * (j - -(a * b) - r) - a * (b + -1) by ring,
      tetCoeff_two_mul]
  · refine (Set.inter_eq_left.2 fun c hc => ?_).symm
    have h := left_ne_zero_of_mul (Function.mem_support.1 hc)
    rw [tetCoeff_eq] at h
    have h' : Even (c + b * (a + 1)) := by by_contra hn; rw [if_neg hn] at h; exact h rfl
    obtain ⟨r, hr⟩ := h'
    exact ⟨r, by simp only; omega⟩

/-- `finite_support_pairs` for the sum with one shift. -/
theorem finite_support_shift (k : ℤ) : (Function.support fun p : ℤ × ℤ =>
    ∑ᶠ x : ℤ, tetCoeff (1 - p.2) (1 + p.1 - p.2) x * tetCoeff (p.1 - p.2) (-p.2) (k - 1 - p.1 - x)).Finite := by
  have h0 : ∀ a b y c : ℤ, ¬ Even y → tetCoeff (a + 1) b c * tetCoeff (b + -1) a (y - b + a - c) = 0 := fun a b y c hy => by
    rw [tetCoeff_eq, tetCoeff_eq]
    split_ifs with h1 h2
    · refine absurd ?_ hy
      obtain ⟨r, hr⟩ := h1
      obtain ⟨s, hs⟩ := h2
      exact ⟨r + s - a * b, by linear_combination hr + hs⟩
    all_goals simp
  have hf : ∀ y : ℤ, (Function.support fun p : ℤ × ℤ =>
      ∑ᶠ x : ℤ, tetCoeff (p.1 + 1) p.2 x * tetCoeff (p.2 + -1) p.1 (y - p.2 + p.1 - x)).Finite := fun y => by
    by_cases hy : Even y
    · obtain ⟨j, rfl⟩ := hy
      rw [← two_mul]
      exact (tt_fin 1 (-1) j).subset fun p hp => by rwa [Function.mem_support, term_shift] at hp
    · convert Set.finite_empty (α := ℤ × ℤ)
      exact Function.support_eq_empty_iff.2 (funext fun p => finsum_eq_zero_of_forall_eq_zero fun c => h0 _ _ _ _ hy)
  have hi : Function.Injective fun p : ℤ × ℤ => ((-p.2, 1 + p.1 - p.2) : ℤ × ℤ) := fun p r h => by
    simp only [Prod.mk.injEq] at h
    ext <;> omega
  refine ((hf k).preimage hi.injOn).subset fun p hp => ?_
  rw [Set.mem_preimage, Function.mem_support]
  rw [Function.mem_support] at hp
  convert hp using 5 <;> ring

open QOU.QBeta.StokesIndexCount41 in
/-- **The number three from the index of the figure-eight knot**, every item of `prop:figure-eight-constant-from-index`. The
pairs `p = (e, c)` are the indices of the two sums of (c), and the sum over `x` is the coefficient of a product of two series.
In (d) `mul` is the product of `2 × 2` matrices, written as four entries. -/
theorem figure_eight_constant_from_index :
    (∀ m e m' e' k : ℤ, (Function.support fun x => tetCoeff m e x * tetCoeff m' e' (k - x)).Finite) ∧
    (∀ k : ℤ, (Function.support fun p : ℤ × ℤ =>
        ∑ᶠ x : ℤ, tetCoeff (-p.2) (p.1 - p.2) x * tetCoeff (p.1 - p.2) (-p.2) (k - x)).Finite ∧
      (Function.support fun p : ℤ × ℤ =>
        ∑ᶠ x : ℤ, tetCoeff (1 - p.2) (1 + p.1 - p.2) x * tetCoeff (p.1 - p.2) (-p.2) (k - 1 - p.1 - x)).Finite) ∧
    (∀ e c a : ℤ, (tetCoeff (-c) (e - c) a * tetCoeff (e - c) (-c) (-a) ≠ 0 → e = 0 ∧ c = 0 ∧ a = 0) ∧
      (tetCoeff (1 - c) (1 + e - c) a * tetCoeff (e - c) (-c) (-1 - e - a) ≠ 0 → e = -2 ∧ c = 0 ∧ a = 1)) ∧
    (tetCoeff 0 0 0 * tetCoeff 0 0 0 = 1 ∧ tetCoeff 1 (-1) 1 * tetCoeff (-2) 0 0 = -1) ∧
    ((∑ᶠ p : ℤ × ℤ, ∑ᶠ x : ℤ, tetCoeff (-p.2) (p.1 - p.2) x * tetCoeff (p.1 - p.2) (-p.2) (0 - x)) = 1 ∧
      (∑ᶠ p : ℤ × ℤ, ∑ᶠ x : ℤ, tetCoeff (1 - p.2) (1 + p.1 - p.2) x * tetCoeff (p.1 - p.2) (-p.2) (0 - 1 - p.1 - x)) = -1 ∧
      (2 * 1 - -1 : ℤ) = 3) ∧
    ∀ {R : Type*} [CommRing R] (x q : R), IsUnit x → IsUnit q → IsUnit (1 - q * x ^ 2) → ∀ N : M2 R,
      let v := Ring.inverse (1 - q * x ^ 2)
      let S := M2.mul (M2.mul ⟨-1, 0, -(Ring.inverse x) * (1 - q * x ^ 2 - q * x ^ 3) * v, q * x * v⟩ N)
        ⟨-1, -(1 + x - q * x ^ 3) * v, 0, -x * v⟩
      S.a = N.a ∧ S.b = ((1 + x - q * x ^ 3) * N.a + x * N.b) * v := by
  have h1 : ∀ e c a : ℤ, tetCoeff (-c) (e - c) a * tetCoeff (e - c) (-c) (-a) ≠ 0 → e = 0 ∧ c = 0 ∧ a = 0 := fun e c a h =>
    fourone_N11_support_proved e c a (by simpa [term41] using h)
  have h2 : ∀ e c a : ℤ, tetCoeff (1 - c) (1 + e - c) a * tetCoeff (e - c) (-c) (-1 - e - a) ≠ 0 → e = -2 ∧ c = 0 ∧ a = 1 :=
    fun e c a h => fourone_N12_support_proved e c a (by simpa [term41] using h)
  have v1 : tetCoeff 0 0 0 * tetCoeff 0 0 0 = 1 := by simpa [term41] using fourone_i00
  have v2 : tetCoeff 1 (-1) 1 * tetCoeff (-2) 0 0 = -1 := by simpa [term41] using fourone_i1 triality_holds
  refine ⟨finite_support_mul, fun k => ⟨?_, finite_support_shift k⟩, fun e c a => ⟨h1 e c a, h2 e c a⟩, ⟨v1, v2⟩, ⟨?_, ?_, by norm_num⟩,
    fun x q _ _ _ N => ⟨stokes11_eq_index x q N, stokes12_eq x q N⟩⟩
  · have hi : Function.Injective fun p : ℤ × ℤ => ((-p.2, p.1 - p.2) : ℤ × ℤ) := fun p r h => by
      simp only [Prod.mk.injEq] at h
      ext <;> omega
    exact (finite_support_pairs k).preimage hi.injOn
  · rw [finsum_eq_single _ ((0, 0) : ℤ × ℤ), finsum_eq_single _ (0 : ℤ)]
    · simpa using v1
    · intro x hx
      by_contra h
      exact hx (h1 0 0 x (by simpa using h)).2.2
    · intro p hp
      refine finsum_eq_zero_of_forall_eq_zero fun x => ?_
      by_contra h
      have := h1 p.1 p.2 x (by simpa using h)
      exact hp (Prod.ext this.1 this.2.1)
  · rw [finsum_eq_single _ ((-2, 0) : ℤ × ℤ), finsum_eq_single _ (1 : ℤ)]
    · simpa using v2
    · intro x hx
      by_contra h
      exact hx (h2 (-2) 0 x (by simpa using h)).2.2
    · intro p hp
      refine finsum_eq_zero_of_forall_eq_zero fun x => ?_
      by_contra h
      have := h2 p.1 p.2 x (by simpa using h)
      exact hp (Prod.ext this.1 this.2.1)

end QOU.QBeta.FourOneIndex
