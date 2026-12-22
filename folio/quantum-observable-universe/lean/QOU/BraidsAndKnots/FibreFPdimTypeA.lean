/-
  The FPdim principle at every rank: a fibre functor on a type-A Hecke object has rank equal
  to the object's Frobenius–Perron dimension.

  `conj:fibre-preserves-fpdim` (`FibreCoamenability.lean`) is stated for the Temperley–Lieb
  object `V` (`m k = Cat_k`, `FPdim V = 2`). Here the same principle is stated for an object `W`
  of type `A_{N-1}`: its endomorphism counts `m k = dim End(W^{⊗k})` satisfy `m k ≤ N^{2k}`
  (the categorical input: for `Rep U_q(gl_N)` at generic `q`, `m k` is the number of pairs of
  standard Young tableaux with at most `N` rows, each at most `N^k`), so `FPdim W ≤ N`.
  The principle is the reverse comparison for the fibre rank `n`:
  `n^{2k} ≤ C (k+1)^e m k` (field `fp`), i.e. `dim F(W) ≤ FPdim W`.
  Together with `N ≤ n` (the fibre carries the volume form `Λ^N W ≅ 𝟙`, field `rank_ge`)
  it forces `n = N`.

  Proved here: `rank_le_of_fp` (exponential growth beats any polynomial, by the Bernoulli bound
  `2 (M+1)^{M+1} ≤ (M+2)^{M+1}`) and `rank_eq_of_FPdim`. Corollaries: the colour fibre has
  rank 3 and `3² − 1 = 8` gauge channels; with the weak fibre of rank 2 the strand count is 5.

  The class has NO instance: the principle is a premise, not a theorem.
  For a fusion category every fibre functor preserves FPdim (Etingof–Nikshych–Ostrik);
  `Rep U_q(gl_N)` at generic `q` has infinitely many simples, so here it is a genuine premise.
  What it removes: Hecke symmetries whose underlying space is larger than the length of their
  exterior algebra (Gurevich's non-standard Hecke symmetries).

  -- Ref: [egno2015] https://doi.org/10.1090/surv/205 §3.3 (Frobenius–Perron dimension).
  -- Ref: [kyed2008] https://arxiv.org/abs/0704.1582 Thm 4.3–4.4 (Kesten form).
  -- Ref: [leitner2026] `conj:fibre-preserves-fpdim`.
-/
import Mathlib.Tactic
import QOU.BraidsAndKnots.FibreRankGrowth

namespace QOU.BraidsAndKnots.FibreFPdimTypeA

open QOU.BraidsAndKnots.FibreRankGrowth

/-- Bernoulli in `ℕ`: `a^{m+1} + (m+1) b a^m ≤ (a+b)^{m+1}`. -/
theorem bernoulli (a b m : ℕ) : a ^ (m + 1) + (m + 1) * b * a ^ m ≤ (a + b) ^ (m + 1) := by
  induction m with
  | zero => simp
  | succ m ih =>
    have h0 : 0 ≤ b * (m + 1) * b * a ^ m := Nat.zero_le _
    calc a ^ (m + 1 + 1) + (m + 1 + 1) * b * a ^ (m + 1)
        = (a ^ (m + 1) + (m + 1) * b * a ^ m) * a + b * a ^ (m + 1) := by ring
      _ ≤ (a ^ (m + 1) + (m + 1) * b * a ^ m) * (a + b) := by
          have : b * a ^ (m + 1) ≤ (a ^ (m + 1) + (m + 1) * b * a ^ m) * b := by
            nlinarith [Nat.zero_le ((m + 1) * b * a ^ m * b)]
          nlinarith
      _ ≤ (a + b) ^ (m + 1) * (a + b) := Nat.mul_le_mul_right _ ih
      _ = (a + b) ^ (m + 1 + 1) := by ring

/-- `2 (M+1)^{M+1} ≤ (M+2)^{M+1}`: the ratio `((N+1)/N)^N` is at least 2. -/
theorem two_mul_pow_le (M : ℕ) : 2 * (M + 1) ^ (M + 1) ≤ (M + 2) ^ (M + 1) := by
  have h := bernoulli (M + 1) 1 M
  have e : (M + 1) * 1 * (M + 1) ^ M = (M + 1) ^ (M + 1) := by ring
  rw [e] at h
  have : M + 1 + 1 = M + 2 := rfl
  rw [this] at h
  omega

/-- **Exponential beats polynomial.** If `n^{2k} ≤ C (k+1)^e N^{2k}` for every `k`, and
`N ≥ 1`, then `n ≤ N`. -/
theorem rank_le_of_fp {n N C e : ℕ} (hN : 1 ≤ N)
    (h : ∀ k, n ^ (2 * k) ≤ C * (k + 1) ^ e * N ^ (2 * k)) : n ≤ N := by
  by_contra hlt
  push_neg at hlt
  obtain ⟨M, rfl⟩ : ∃ M, N = M + 1 := ⟨N - 1, by omega⟩
  obtain ⟨j, hj⟩ := exists_poly_lt_two_pow (C * (M + 1) ^ e) e
  set k := (M + 1) * j with hk
  set X := (M + 1) ^ (2 * k) with hX
  have hXpos : 0 < X := by positivity
  -- lower bound: n^{2k} ≥ (M+2)^{2k} ≥ 4^j X
  have hlow1 : (M + 2) ^ (2 * k) ≤ n ^ (2 * k) := Nat.pow_le_pow_left (by omega) _
  have hlow2 : 4 ^ j * X ≤ (M + 2) ^ (2 * k) := by
    have hb := two_mul_pow_le M
    have : (2 * (M + 1) ^ (M + 1)) ^ (2 * j) ≤ ((M + 2) ^ (M + 1)) ^ (2 * j) :=
      Nat.pow_le_pow_left hb _
    calc 4 ^ j * X = 2 ^ (2 * j) * (M + 1) ^ ((M + 1) * (2 * j)) := by
            rw [hX, hk, show (4 : ℕ) ^ j = 2 ^ (2 * j) by rw [pow_mul]; norm_num]
            congr 2; ring
      _ = (2 * (M + 1) ^ (M + 1)) ^ (2 * j) := by rw [mul_pow, ← pow_mul]
      _ ≤ ((M + 2) ^ (M + 1)) ^ (2 * j) := this
      _ = (M + 2) ^ (2 * k) := by rw [hk, ← pow_mul]; ring_nf
  -- upper bound: C (k+1)^e X ≤ C (M+1)^e (j+1)^e X < 2^j X ≤ 4^j X
  have hk1 : k + 1 ≤ (M + 1) * (j + 1) := by rw [hk]; nlinarith
  have hup1 : C * (k + 1) ^ e * X ≤ C * (M + 1) ^ e * (j + 1) ^ e * X := by
    have : (k + 1) ^ e ≤ (M + 1) ^ e * (j + 1) ^ e := by
      rw [← mul_pow]; exact Nat.pow_le_pow_left hk1 _
    calc C * (k + 1) ^ e * X ≤ C * ((M + 1) ^ e * (j + 1) ^ e) * X := by gcongr
      _ = C * (M + 1) ^ e * (j + 1) ^ e * X := by ring
  have hup2 : C * (M + 1) ^ e * (j + 1) ^ e * X < 2 ^ j * X :=
    Nat.mul_lt_mul_of_pos_right hj hXpos
  have h24 : 2 ^ j * X ≤ 4 ^ j * X :=
    Nat.mul_le_mul_right _ (Nat.pow_le_pow_left (by norm_num) _)
  have h1 := h k
  rw [← hX] at h1
  omega

/-- **The FPdim principle for a type-`A_{N-1}` object** (§3b-cond). `n` is the fibre rank,
`m k = dim End(W^{⊗k})`. No instance. -/
class FibrePreservesFPdimTypeA (N n : ℕ) (m : ℕ → ℕ) : Prop where
  /-- `N ≥ 1`. -/
  pos : 1 ≤ N
  /-- The fibre carries the volume form `Λ^N W ≅ 𝟙`, so its rank is at least `N`. -/
  rank_ge : N ≤ n
  /-- Categorical input: `dim End(W^{⊗k}) ≤ N^{2k}`, i.e. `FPdim W ≤ N`. -/
  homs_le : ∀ k, m k ≤ N ^ (2 * k)
  /-- The principle: `dim F(W) ≤ FPdim W`, in Kesten form without limits. -/
  fp : ∃ C e : ℕ, ∀ k, n ^ (2 * k) ≤ C * (k + 1) ^ e * m k

/-- **Rank `N`, conditional on the FPdim principle.** -/
theorem rank_eq_of_FPdim (N n : ℕ) (m : ℕ → ℕ) [h : FibrePreservesFPdimTypeA N n m] :
    n = N := by
  obtain ⟨C, e, hfp⟩ := h.fp
  have hle : n ≤ N := rank_le_of_fp h.pos (fun k =>
    le_trans (hfp k) (Nat.mul_le_mul_left _ (h.homs_le k)))
  exact le_antisymm hle h.rank_ge

/-- **Colour rank 3** for a type-`A₂` object (`Λ³W ≅ 𝟙`), conditional on the principle. -/
theorem colour_rank_three (n : ℕ) (m : ℕ → ℕ) [FibrePreservesFPdimTypeA 3 n m] : n = 3 :=
  rank_eq_of_FPdim 3 n m

/-- The colour gauge channels: `n² − 1 = 8`. -/
theorem colour_gauge_channels (n : ℕ) (m : ℕ → ℕ) [FibrePreservesFPdimTypeA 3 n m] :
    n ^ 2 - 1 = 8 := by
  rw [colour_rank_three n m]; norm_num

/-- **Strand count 5** from the colour object (type `A₂`) and the weak object (type `A₁`),
both under the principle. -/
theorem strand_count_five (nW nV : ℕ) (mW mV : ℕ → ℕ)
    [FibrePreservesFPdimTypeA 3 nW mW] [FibrePreservesFPdimTypeA 2 nV mV] : nW + nV = 5 := by
  rw [rank_eq_of_FPdim 3 nW mW, rank_eq_of_FPdim 2 nV mV]

/-- Non-vacuity: the fields are satisfiable at `N = n = 3` (with `m k = 9^k`, which meets the
bound; the true counts differ by a polynomial factor, so they satisfy `fp` with larger `e`). -/
theorem hypotheses_satisfiable : FibrePreservesFPdimTypeA 3 3 (fun k => 3 ^ (2 * k)) where
  pos := by norm_num
  rank_ge := le_rfl
  homs_le := fun _ => le_rfl
  fp := ⟨1, 0, fun k => by simp⟩

end QOU.BraidsAndKnots.FibreFPdimTypeA
