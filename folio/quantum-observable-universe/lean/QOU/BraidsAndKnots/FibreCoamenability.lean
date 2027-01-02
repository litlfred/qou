/-
  N46 by coamenability: Kesten's criterion on the Catalan moments forces rank 2.

  Setting. A rank-`n` fibre functor on the Temperley–Lieb category gives Banica's free
  orthogonal quantum group `A_o(F)` with `F ∈ GL_n`, `n ≥ 2`. Its fusion rules are those of
  `SU(2)` for every `n`, so the Haar moments of the fundamental character are
  `h(χ^{2k}) = dim Hom(1, u^{⊗2k}) = Cat_k` (the number of non-crossing pairings), the same for
  every `n` (Banica 1996). By the Kesten criterion of Skandalis, proved by Banica 1999 (see
  Kyed 2008, Thm 4.3–4.4), the quantum group is coamenable iff `n ∈ σ(Re χ)`, i.e. iff
  `n = ‖χ‖ = lim_k h(χ^{2k})^{1/2k}`. Since `‖χ‖ ≤ n` always, coamenability says the
  dimension does not grow exponentially faster than the return moments.

  Only the integral is used, no C*-structure (owner, 2026-12-13: "we just have the ∫_A").
  The moments `∫_A χ^{2k}` are the dimensions of the invariants of `u^{⊗2k}`, i.e. of the
  Temperley–Lieb hom-spaces `Hom(1, V^{⊗2k})`, which are `Cat_k`; that is algebra, not
  analysis. Kesten's equivalence of the moment-rate condition with coamenability of the
  C*-algebra is the one step that uses norms, and it is NOT used here: the moment-rate
  condition below is taken as the definition (the algebraic Kesten form).

  This file states that exponential-rate condition in exact arithmetic, with no limits:
  `KestenCoamenable n :⇔ ∃ C m, ∀ k, n^{2k} ≤ C·(k+1)^m·Cat_k`, and proves
  `KestenCoamenable n ↔ n ≤ 2` (`kestenCoamenable_iff_le_two`). With admissibility
  (`n ≥ 2`, from `FibreRankMinimality.admissible_iff_two_le`) this gives `n = 2`
  (`kestenCoamenable_iff_eq_two`), and it agrees with polynomial growth of the fibre ranks
  (Banica–Vergnioux 2009, Prop 2.1 and Thm 4.1), `kestenCoamenable_iff_polyBounded`.

  Status: the identification of the moments with `Cat_k` and Kesten's criterion are cited
  inputs, not formalised here. Coamenability itself is a PRINCIPLE (a premise on the symmetry),
  not a theorem; this file proves that the principle forces rank 2, not that it holds.
  -- Ref: [kyed2008] https://arxiv.org/abs/0704.1582 Thm 4.3, 4.4, §7 (Banica's fusion rules
  --   and Banica's proof of the Kesten–Skandalis criterion are cited there).
  -- Ref: [banicavergnioux2009] https://arxiv.org/abs/math/0611232 Prop 2.1, Thm 4.1.
  -- Ref: [egno2015] Tensor categories, §3.3 (Frobenius–Perron dimension).
-/
import QOU.BraidsAndKnots.FibreRankMinimality
import Mathlib.Combinatorics.Enumerative.Catalan.Basic
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Data.Nat.Choose.Bounds

namespace QOU.BraidsAndKnots.FibreCoamenability

open QOU.BraidsAndKnots.FibreRankGrowth QOU.BraidsAndKnots.FibreRankMinimality

/-- **Kesten coamenability** for rank `n` with Catalan return moments: `n^{2k}` is at most a
polynomial in `k` times `Cat_k`, i.e. `n` is not exponentially above `‖χ‖`. -/
def KestenCoamenable (n : ℕ) : Prop :=
  ∃ C m : ℕ, ∀ k, n ^ (2 * k) ≤ C * (k + 1) ^ m * catalan k

/-- `Cat_k ≤ 4^k`. -/
theorem catalan_le_four_pow (k : ℕ) : catalan k ≤ 4 ^ k := by
  have h := succ_mul_catalan_eq_centralBinom k
  have h2 : k.centralBinom ≤ 4 ^ k := by
    rw [Nat.centralBinom_eq_two_mul_choose]
    calc (2 * k).choose k ≤ 2 ^ (2 * k) := Nat.choose_le_two_pow _ _
      _ = 4 ^ k := by rw [pow_mul]; norm_num
  have h3 : catalan k ≤ (k + 1) * catalan k := Nat.le_mul_of_pos_left _ (Nat.succ_pos k)
  omega

/-- `4^k ≤ 2(k+1)²·Cat_k`. -/
theorem four_pow_le_catalan (k : ℕ) : 4 ^ k ≤ 2 * (k + 1) ^ 2 * catalan k := by
  have h1 := Nat.four_pow_le_two_mul_add_one_mul_central_binom k
  have h2 := succ_mul_catalan_eq_centralBinom k
  rw [Nat.centralBinom_eq_two_mul_choose] at h2
  rw [← h2] at h1
  calc 4 ^ k ≤ (2 * k + 1) * ((k + 1) * catalan k) := h1
    _ ≤ 2 * (k + 1) ^ 2 * catalan k := by
      have : (2 * k + 1) * (k + 1) ≤ 2 * (k + 1) ^ 2 := by nlinarith
      calc (2 * k + 1) * ((k + 1) * catalan k) = ((2 * k + 1) * (k + 1)) * catalan k := by ring
        _ ≤ 2 * (k + 1) ^ 2 * catalan k := Nat.mul_le_mul_right _ this

/-- Every `n ≤ 2` is Kesten coamenable. -/
theorem kestenCoamenable_of_le_two {n : ℕ} (hn : n ≤ 2) : KestenCoamenable n := by
  refine ⟨2, 2, fun k => ?_⟩
  calc n ^ (2 * k) ≤ 2 ^ (2 * k) := Nat.pow_le_pow_left hn _
    _ = 4 ^ k := by rw [pow_mul]; norm_num
    _ ≤ 2 * (k + 1) ^ 2 * catalan k := four_pow_le_catalan k

/-- No `n ≥ 3` is Kesten coamenable: `n^{2k} ≥ 8^k = 2^k·4^k` outgrows `poly(k)·Cat_k`. -/
theorem not_kestenCoamenable_of_three_le {n : ℕ} (hn : 3 ≤ n) : ¬ KestenCoamenable n := by
  rintro ⟨C, m, h⟩
  obtain ⟨k, hk⟩ := exists_poly_lt_two_pow C m
  have h1 := h k
  have h8 : 8 ^ k ≤ n ^ (2 * k) := by
    rw [pow_mul]
    exact Nat.pow_le_pow_left (by nlinarith) _
  have h4 : C * (k + 1) ^ m * catalan k ≤ C * (k + 1) ^ m * 4 ^ k :=
    Nat.mul_le_mul_left _ (catalan_le_four_pow k)
  have hpos : 0 < 4 ^ k := by positivity
  have hlt : C * (k + 1) ^ m * 4 ^ k < 2 ^ k * 4 ^ k := Nat.mul_lt_mul_of_pos_right hk hpos
  have h84 : 8 ^ k = 2 ^ k * 4 ^ k := by rw [← mul_pow]; norm_num
  omega

/-- **Kesten coamenability holds exactly for `n ≤ 2`.** -/
theorem kestenCoamenable_iff_le_two (n : ℕ) : KestenCoamenable n ↔ n ≤ 2 := by
  refine ⟨fun h => ?_, kestenCoamenable_of_le_two⟩
  by_contra hn
  exact not_kestenCoamenable_of_three_le (by omega) h

/-- **N46 from coamenability.** For an admissible rank (`n ≥ 2`, the Clebsch–Gordan ranks
are non-negative), coamenability holds iff `n = 2`. -/
theorem kestenCoamenable_iff_eq_two {n : ℕ} (hadm : Admissible (n : ℤ)) :
    KestenCoamenable n ↔ n = 2 := by
  have h2 : 2 ≤ n := by exact_mod_cast (admissible_iff_two_le _).mp hadm
  rw [kestenCoamenable_iff_le_two]; omega

/-- Coamenability and polynomial growth of the fibre ranks pick out the same rank
(Banica–Vergnioux: polynomial growth implies coamenability; `A_o(n)`, `n ≥ 3`, has
exponential growth). -/
theorem kestenCoamenable_iff_polyBounded {n : ℕ} (hadm : Admissible (n : ℤ)) :
    KestenCoamenable n ↔ PolyBounded (ranks (n : ℤ)) := by
  rw [kestenCoamenable_iff_eq_two hadm,
    polyBounded_iff_eq_two (ranks_fibreRanks _) (fun k => hadm k)]
  omega

/-- **Growth dichotomy for the fibre ranks** (`prop:fibre-polynomial-growth`). Let `2 ≤ n` and let
`d 0 = 1`, `d 1 = n`, `d (k + 2) = n * d (k + 1) - d k`. Then `d` is bounded by a polynomial in `k`
exactly when `n = 2`; in that case `d k = k + 1`; for `3 ≤ n` it is at least `2 ^ k`; and the
inequality `n ^ (2 * k) ≤ C * (k + 1) ^ m * catalan k` holds for some `C`, `m` exactly when `n = 2`.
Non-negativity of the ranks is derived from `2 ≤ n`, not assumed. -/
theorem fibreRanks_growth_dichotomy {n : ℕ} (hn : 2 ≤ n) {d : ℕ → ℤ}
    (h : FibreRanks (n : ℤ) d) :
    (PolyBounded d ↔ n = 2) ∧ (n = 2 → ∀ k : ℕ, d k = (k : ℤ) + 1) ∧
      (3 ≤ n → ∀ k : ℕ, (2 : ℤ) ^ k ≤ d k) ∧ (KestenCoamenable n ↔ n = 2) := by
  have hsucc : n = 2 → ∀ k : ℕ, d k = (k : ℤ) + 1 := by
    rintro rfl
    exact eq_succ_of_two h
  have hpow : 3 ≤ n → ∀ k : ℕ, (2 : ℤ) ^ k ≤ d k := fun h3 =>
    two_pow_le_of_three_le h (by exact_mod_cast h3)
  have hd : ∀ k, 0 ≤ d k := by
    intro k
    rcases Nat.eq_or_lt_of_le hn with h2 | h3
    · rw [hsucc h2.symm k]; positivity
    · exact le_trans (by positivity) (hpow h3 k)
  refine ⟨(polyBounded_iff_eq_two h hd).trans (by norm_cast), hsucc, hpow, ?_⟩
  rw [kestenCoamenable_iff_le_two]
  omega

/-- Rank 3 is admissible and not coamenable. -/
theorem three_admissible_not_coamenable :
    Admissible ((3 : ℕ) : ℤ) ∧ ¬ KestenCoamenable 3 :=
  ⟨(admissible_iff_two_le _).mpr (by norm_num), not_kestenCoamenable_of_three_le le_rfl⟩

/-- **The coamenability principle** as a conditional class (§3b-cond). It has NO instance:
coamenability of the symmetry is a premise, a named principle that replaces N46. Downstream
results that need only rank 2 take `[FibreKestenCoamenable n]` as a hypothesis. -/
class FibreKestenCoamenable (n : ℕ) : Prop where
  admissible : Admissible (n : ℤ)
  kesten : KestenCoamenable n

/-- **Rank 2, conditional on the coamenability principle.** -/
theorem rank_eq_two (n : ℕ) [h : FibreKestenCoamenable n] : n = 2 :=
  (kestenCoamenable_iff_eq_two h.admissible).mp h.kesten

/-- **The principle in categorical form: the fibre functor preserves Frobenius–Perron
dimension.** `m k = dim Hom(𝟙, V^{⊗2k})` is a categorical count (for Temperley–Lieb it is
`Cat_k` at every `q`, field `homs`), and `FPdim V = lim (m k)^{1/2k}`. A fibre functor `F` of
rank `n` always has `m k ≤ n^{2k}` (the invariants are a subspace of `F(V)^{⊗2k}`, field
`invariants_le`), i.e. `FPdim V ≤ n`. The principle is the reverse bound, stated without limits:
`n^{2k}` is at most a polynomial in `k` times `m k` (field `fp`), i.e. `dim F(V) = FPdim V`.
In a fusion category (finitely many simples) every fibre functor preserves FPdim
(Etingof–Nikshych–Ostrik 2005, §8); Temperley–Lieb at generic `q` has infinitely many simples,
and there the principle is a genuine premise. No instance. -/
class FibrePreservesFPdim (n : ℕ) (m : ℕ → ℕ) : Prop where
  admissible : Admissible (n : ℤ)
  homs : ∀ k, m k = catalan k
  invariants_le : ∀ k, m k ≤ n ^ (2 * k)
  fp : ∃ C e : ℕ, ∀ k, n ^ (2 * k) ≤ C * (k + 1) ^ e * m k

/-- The categorical principle is the Kesten form of coamenability. -/
theorem kesten_of_FPdim (n : ℕ) (m : ℕ → ℕ) [h : FibrePreservesFPdim n m] :
    FibreKestenCoamenable n where
  admissible := h.admissible
  kesten := by
    obtain ⟨C, e, hfp⟩ := h.fp
    exact ⟨C, e, fun k => by rw [← h.homs k]; exact hfp k⟩

/-- **Rank 2 from "the fibre functor preserves FPdim".** -/
theorem rank_eq_two_of_FPdim (n : ℕ) (m : ℕ → ℕ) [FibrePreservesFPdim n m] : n = 2 :=
  haveI := kesten_of_FPdim n m
  rank_eq_two n

/-- Non-vacuity: rank 2 with the Catalan hom-counts satisfies every field. -/
theorem FPdim_hypotheses_satisfiable : FibrePreservesFPdim 2 catalan where
  admissible := (admissible_iff_two_le _).mpr (by norm_num)
  homs := fun _ => rfl
  invariants_le := fun k => by
    calc catalan k ≤ 4 ^ k := catalan_le_four_pow k
      _ = 2 ^ (2 * k) := by rw [pow_mul]; norm_num
  fp := ⟨2, 2, fun k => by
    calc 2 ^ (2 * k) = 4 ^ k := by rw [pow_mul]; norm_num
      _ ≤ 2 * (k + 1) ^ 2 * catalan k := four_pow_le_catalan k⟩

end QOU.BraidsAndKnots.FibreCoamenability
