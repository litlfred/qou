import Mathlib.Algebra.Order.Archimedean.Basic
import QOU.Core.LawvereCut

/-!
# QOU.Core.CutLimit — sequential limits as located cuts

Bean `qou-134z` (item 7 of epic `qou-dk7p`, the surreal/hyperreal limit
transfer), strangler step 1. Owner ruling 2026-11-27: limits are tracked by
cuts, not by ε–δ, and only the comparison with a completed field may use the
one non-constructive axiom `[Coev E]` of `QOU.Core.LawvereCut`.

A sequence `a : ℕ → K` in an ordered field `K` (typically `ℚ`, or any ordered
field in which QOU quantities are compared) determines a cut `seqCut a`:

* a lower probe `x` is accepted when `a` is **eventually ≥ x**;
* an upper probe `y` is accepted when `a` is **eventually ≤ y**.

Lawvere `ev` (interval soundness) holds outright, so `seqCut a` is a `Cut K`
with no hypothesis. **Convergence to `L` is then purely order-algebraic:** the
cut is located (`coev = 0`) and contains `L`. Uniqueness of limits, the
comparison lemma and the squeeze follow from `Cut.Located.eq_of_contains` with
no analytic hypothesis and no axiom.

No theorem here takes `[Coev E]` (owner ruling 2026-11-30, "push coev"):
`convergesTo_of_located` asks for the locatedness of the one sequence cut in
question, which an explicit modulus supplies (`convergesTo_of_tendstoEps`).

This replaces the private hypothesis class `SurrealLimitTransfer` as the
carrier of the three consequence theorems in
`QOU.Observations.SurrealLimitTransfer`; see that file.

No empirical value enters this file.
-/

namespace QOU.Core.CutLimit

open QOU.Core.LawvereCut

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- `a` is eventually at least `x`. -/
def EventuallyGE (a : ℕ → K) (x : K) : Prop := ∃ N : ℕ, ∀ n, N ≤ n → x ≤ a n

/-- `a` is eventually at most `y`. -/
def EventuallyLEc (a : ℕ → K) (y : K) : Prop := ∃ N : ℕ, ∀ n, N ≤ n → a n ≤ y

/-- Eventual pointwise domination of sequences. -/
def EventuallyLE (a b : ℕ → K) : Prop := ∃ N : ℕ, ∀ n, N ≤ n → a n ≤ b n

/-- The cut of a sequence: eventual lower and upper bounds. `ev` holds with
no hypothesis. -/
def seqCut (a : ℕ → K) : Cut K where
  lower x := EventuallyGE a x
  upper y := EventuallyLEc a y
  lower_down _ _ h := fun ⟨N, hN⟩ => ⟨N, fun n hn => le_trans h (hN n hn)⟩
  upper_up _ _ h := fun ⟨N, hN⟩ => ⟨N, fun n hn => le_trans (hN n hn) h⟩
  ev _ _ := fun ⟨N, hN⟩ ⟨M, hM⟩ =>
    le_trans (hN (max N M) (le_max_left _ _)) (hM (max N M) (le_max_right _ _))

/-- **Convergence as a located cut.** `a` converges to `L` when its cut is
located and contains `L`. No ε–N clause and no completed field appear. -/
def ConvergesTo (a : ℕ → K) (L : K) : Prop :=
  (seqCut a).Located ∧ (seqCut a).Contains L

/-- In a densely ordered ring every positive element exceeds the double of a positive one. This
replaces `ε / 2`, so the limit theory below needs no division. -/
theorem exists_pos_add_self_lt [DenselyOrdered K] {ε : K} (hε : 0 < ε) :
    ∃ δ, 0 < δ ∧ δ + δ < ε := by
  obtain ⟨c, hc, hcε⟩ := exists_between hε
  obtain ⟨d, hd, hdc⟩ := exists_between hc
  refine ⟨min d (c - d), lt_min hd (sub_pos.mpr hdc), ?_⟩
  linarith [min_le_left d (c - d), min_le_right d (c - d)]

/-- **Uniqueness of limits**, from `Located.eq_of_contains`. -/
theorem ConvergesTo.unique [DenselyOrdered K] {a : ℕ → K} {L M : K}
    (hL : ConvergesTo a L) (hM : ConvergesTo a M) : L = M :=
  hL.1.eq_of_contains hL.2 hM.2

/-- **Comparison lemma.** If `a ≤ b` eventually, `a → L` and `b → M`, then
`L ≤ M`. -/
theorem ConvergesTo.le_of_eventuallyLE [DenselyOrdered K] {a b : ℕ → K} {L M : K}
    (ha : ConvergesTo a L) (hb : ConvergesTo b M) (hab : EventuallyLE a b) :
    L ≤ M := by
  by_contra hlt
  push_neg at hlt
  obtain ⟨δ, hδ, hδLM⟩ := exists_pos_add_self_lt (sub_pos.mpr hlt)
  obtain ⟨x, y, hx, hy, hxy⟩ := ha.1 δ hδ
  obtain ⟨x', y', hx', hy', hxy'⟩ := hb.1 δ hδ
  have hyL : L ≤ y := ha.2.2 y hy
  have hMx : x' ≤ M := hb.2.1 x' hx'
  obtain ⟨N₁, h₁⟩ := hx
  obtain ⟨N₂, h₂⟩ := hy'
  obtain ⟨N₃, h₃⟩ := hab
  have hxL : x ≤ L := ha.2.1 x ⟨N₁, h₁⟩
  have hMy : M ≤ y' := hb.2.2 y' ⟨N₂, h₂⟩
  set n := max N₁ (max N₂ N₃)
  have e1 := h₁ n (le_max_left _ _)
  have e2 := h₂ n (le_trans (le_max_left _ _) (le_max_right _ _))
  have e3 := h₃ n (le_trans (le_max_right _ _) (le_max_right _ _))
  -- x ≤ a n ≤ b n ≤ y', with x ≥ L - δ and y' ≤ M + δ
  have : L - δ ≤ x := by linarith
  have : y' ≤ M + δ := by linarith
  linarith

/-- **Squeeze.** If `a ≤ b ≤ c` eventually, `a → L`, `c → L` and `b → M`,
then `M = L`. -/
theorem ConvergesTo.squeeze [DenselyOrdered K] {a b c : ℕ → K} {L M : K}
    (ha : ConvergesTo a L) (hb : ConvergesTo b M) (hc : ConvergesTo c L)
    (hab : EventuallyLE a b) (hbc : EventuallyLE b c) : M = L :=
  le_antisymm (hb.le_of_eventuallyLE hc hbc) (ha.le_of_eventuallyLE hb hab)

/-- The usual ε–N convergence, stated in `K`. Kept only as a bridge for
existing statements; new statements use `ConvergesTo`. -/
def TendstoEps (a : ℕ → K) (L : K) : Prop :=
  ∀ ε : K, 0 < ε → ∃ N : ℕ, ∀ n, N ≤ n → |a n - L| < ε

/-- ε–N convergence gives the located cut. -/
theorem convergesTo_of_tendstoEps [DenselyOrdered K] {a : ℕ → K} {L : K} (h : TendstoEps a L) :
    ConvergesTo a L := by
  refine ⟨fun ε hε => ?_, ?_, ?_⟩
  · obtain ⟨δ, hδ, hδε⟩ := exists_pos_add_self_lt hε
    obtain ⟨N, hN⟩ := h δ hδ
    refine ⟨L - δ, L + δ, ⟨N, fun n hn => ?_⟩, ⟨N, fun n hn => ?_⟩, by linarith⟩
    · have := (abs_lt.mp (hN n hn)).1; linarith
    · have := (abs_lt.mp (hN n hn)).2; linarith
  · rintro x ⟨N, hN⟩
    by_contra hlt
    push_neg at hlt
    obtain ⟨M, hM⟩ := h (x - L) (sub_pos.mpr hlt)
    have h1 := hN (max N M) (le_max_left _ _)
    have h2 := (abs_lt.mp (hM (max N M) (le_max_right _ _))).2
    linarith
  · rintro y ⟨N, hN⟩
    by_contra hlt
    push_neg at hlt
    obtain ⟨M, hM⟩ := h (L - y) (sub_pos.mpr hlt)
    have h1 := hN (max N M) (le_max_left _ _)
    have h2 := (abs_lt.mp (hM (max N M) (le_max_right _ _))).1
    linarith

/-- The located cut gives ε–N convergence. -/
theorem tendstoEps_of_convergesTo [DenselyOrdered K] {a : ℕ → K} {L : K} (h : ConvergesTo a L) :
    TendstoEps a L := by
  intro ε hε
  obtain ⟨δ, hδ, hδε⟩ := exists_between hε
  obtain ⟨x, y, ⟨N, hN⟩, ⟨M, hM⟩, hxy⟩ := h.1 δ hδ
  have hxL := h.2.1 x ⟨N, hN⟩
  have hLy := h.2.2 y ⟨M, hM⟩
  refine ⟨max N M, fun n hn => abs_lt.mpr ⟨?_, ?_⟩⟩
  · have := hN n (le_trans (le_max_left _ _) hn); linarith
  · have := hM n (le_trans (le_max_right _ _) hn); linarith

theorem convergesTo_iff_tendstoEps [DenselyOrdered K] {a : ℕ → K} {L : K} :
    ConvergesTo a L ↔ TendstoEps a L :=
  ⟨tendstoEps_of_convergesTo, convergesTo_of_tendstoEps⟩

/-! ### Located cuts from explicit rates

Owner rulings 2026-11-30 ("push coev": locatedness comes from an explicit rate)
and 2026-12-04 (per-theorem strangler: algebraic lemmas live in Core). These
are the algebraic halves of the routes in
`QOU/Transcendental/Core/InvSquareSeriesLocatedCut.lean` and
`QOU/Transcendental/Core/JacobiThetaLocatedCut.lean`. -/

/-- **An explicit rate gives the located cut** (route (a) of the owner ruling
2026-11-30). If `(n+1)·|aₙ − L| ≤ C` at every stage, then `a` converges to `L`
as a located cut; the modulus is any `N` with `C ≤ N·ε`. -/
theorem convergesTo_of_mul_rate [Archimedean K] [DenselyOrdered K] {a : ℕ → K} {L C : K}
    (h : ∀ n : ℕ, ((n : K) + 1) * |a n - L| ≤ C) : ConvergesTo a L := by
  refine convergesTo_of_tendstoEps fun ε hε => ?_
  obtain ⟨N, hN⟩ := Archimedean.arch C hε
  rw [nsmul_eq_mul] at hN
  refine ⟨N, fun n hn => ?_⟩
  have hNn : (N : K) ≤ n := by exact_mod_cast hn
  have hn1 : (0 : K) < (n : K) + 1 := by positivity
  by_contra hlt
  push_neg at hlt
  nlinarith [h n, mul_le_mul_of_nonneg_left hlt hn1.le, mul_le_mul_of_nonneg_right hNn hε.le]

/-- **A geometric rate gives the located cut.** If `|sₙ − L| ≤ C·r^{n−K₀}` for
`n ≥ K₀`, with `0 ≤ r < 1`, the sequence converges to `L` as a located cut. The
only input on `r` is `(1 + n(1−r))·rⁿ ≤ 1`, so no inverse of `r` is used. -/
theorem convergesTo_of_geometric [Archimedean K] [DenselyOrdered K] {s : ℕ → K} {L r C : K}
    {K₀ : ℕ} (hr0 : 0 ≤ r) (hr : r < 1)
    (h : ∀ n, K₀ ≤ n → |s n - L| ≤ C * r ^ (n - K₀)) : ConvergesTo s L := by
  have hB : ∀ n : ℕ, (1 + n * (1 - r)) * r ^ n ≤ 1 := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      have h1 : (1 + ((n + 1 : ℕ) : K) * (1 - r)) * r ≤ 1 + n * (1 - r) := by
        push_cast
        nlinarith [mul_nonneg (by positivity : (0 : K) ≤ (n : K) + 1) (mul_self_nonneg (1 - r))]
      calc (1 + ((n + 1 : ℕ) : K) * (1 - r)) * r ^ (n + 1)
          = ((1 + ((n + 1 : ℕ) : K) * (1 - r)) * r) * r ^ n := by ring
        _ ≤ (1 + n * (1 - r)) * r ^ n := mul_le_mul_of_nonneg_right h1 (pow_nonneg hr0 n)
        _ ≤ 1 := ih
  refine convergesTo_of_tendstoEps fun ε hε => ?_
  have hr' : 0 < 1 - r := sub_pos.mpr hr
  obtain ⟨N, hN⟩ := Archimedean.arch |C| (mul_pos hr' hε)
  rw [nsmul_eq_mul] at hN
  refine ⟨N + K₀, fun n hn => ?_⟩
  set m := n - K₀ with hm
  have hNm : (N : K) ≤ m := by exact_mod_cast (by omega : N ≤ m)
  have hpos : 0 < 1 + (m : K) * (1 - r) := by positivity
  refine lt_of_le_of_lt ((h n (by omega)).trans
    (mul_le_mul_of_nonneg_right (le_abs_self C) (pow_nonneg hr0 _))) ?_
  by_contra hlt
  push_neg at hlt
  have h1 := mul_le_mul_of_nonneg_left hlt hpos.le
  have h2 := mul_le_mul_of_nonneg_left (hB m) (abs_nonneg C)
  have h3 := mul_le_mul_of_nonneg_right hNm (mul_pos hr' hε).le
  nlinarith

/-! ### Quotients

The statements of this section are about genuine quotients `1/(k+1)²`, `aₙ/bₙ`, so `K` is an
ordered field here. -/

section Field

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- `convergesTo_of_mul_rate` for a rate written as a quotient `C/(n+1)`. -/
theorem convergesTo_of_rate [Archimedean K] {a : ℕ → K} {L C : K}
    (h : ∀ n : ℕ, |a n - L| ≤ C / ((n : K) + 1)) : ConvergesTo a L := by
  refine convergesTo_of_mul_rate (C := C) fun n => ?_
  rw [mul_comm]
  exact (le_div_iff₀ (by positivity)).mp (h n)

/-- **A relative rate gives the located cut of a quotient.** If `n·|aₙ − L bₙ| ≤ C bₙ`
with `bₙ > 0` for `n ≥ 1`, then `aₙ / bₙ` converges to `L` as a located cut. The
hypothesis has no division, so it can be proved over an ordered ring. -/
theorem convergesTo_div_of_rate [Archimedean K] {a b : ℕ → K} {L C : K}
    (hb : ∀ n : ℕ, 1 ≤ n → 0 < b n)
    (h : ∀ n : ℕ, 1 ≤ n → (n : K) * |a n - L * b n| ≤ C * b n) :
    ConvergesTo (fun n => a n / b n) L := by
  refine convergesTo_of_rate (C := 2 * |C| + |a 0 / b 0 - L|) fun n => ?_
  have hn0 : (0 : K) < (n : K) + 1 := by positivity
  rw [le_div_iff₀ hn0]
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · rw [Nat.cast_zero, zero_add, mul_one]
    linarith [abs_nonneg C]
  · have hn1 : (1 : K) ≤ n := by exact_mod_cast hn
    have hbn := hb n hn
    have e : a n / b n - L = (a n - L * b n) / b n := by
      rw [sub_div, mul_div_cancel_right₀ _ hbn.ne']
    have h1 : (n : K) * |a n / b n - L| ≤ |C| := by
      rw [e, abs_div, abs_of_pos hbn, ← mul_div_assoc, div_le_iff₀ hbn]
      exact (h n hn).trans (mul_le_mul_of_nonneg_right (le_abs_self C) hbn.le)
    have h2 : |a n / b n - L| ≤ (n : K) * |a n / b n - L| :=
      le_mul_of_one_le_left (abs_nonneg _) hn1
    linarith [abs_nonneg (a 0 / b 0 - L)]

/-- `1/(k+1)² ≤ 2/(k+1) − 2/(k+2)`: the telescoping majorant. -/
theorem inv_sq_le_telescope (k : K) (hk : 0 ≤ k) :
    1 / (k + 1) ^ 2 ≤ 2 / (k + 1) - 2 / (k + 2) := by
  have h1 : 0 < k + 1 := by linarith
  have h2 : 0 < k + 2 := by linarith
  rw [div_sub_div _ _ h1.ne' h2.ne', div_le_div_iff₀ (by positivity) (by positivity)]
  nlinarith

/-! ### Term bounds `|termₖ| ≤ 1/(k+1)²` -/

/-- Dilogarithm term on the closed disc. -/
theorem abs_liTwoTerm_le {x : K} (hx : |x| ≤ 1) (k : ℕ) :
    |x ^ (k + 1) / ((k : K) + 1) ^ 2| ≤ 1 / ((k : K) + 1) ^ 2 := by
  have hk : (0 : K) < ((k : K) + 1) ^ 2 := by positivity
  rw [abs_div, abs_of_pos hk, abs_pow]
  gcongr
  exact pow_le_one₀ (abs_nonneg x) hx

/-- Catalan term `(−1)^k/(2k+1)²`. -/
theorem abs_catalanTerm_le (k : ℕ) :
    |(-1 : K) ^ k / (2 * k + 1) ^ 2| ≤ 1 / ((k : K) + 1) ^ 2 := by
  have hk : (0 : K) < (2 * (k : K) + 1) ^ 2 := by positivity
  rw [abs_div, abs_of_pos hk, abs_pow, abs_neg, abs_one, one_pow]
  gcongr
  linarith [(Nat.cast_nonneg k : (0 : K) ≤ k)]

/-- `L(χ₋₃, 2)` term `1/(3k+1)² − 1/(3k+2)²`. -/
theorem abs_lChiMinus3Term_le (k : ℕ) :
    |1 / ((3 * (k : K) + 1) ^ 2) - 1 / ((3 * (k : K) + 2) ^ 2)| ≤ 1 / ((k : K) + 1) ^ 2 := by
  have hk : (0 : K) ≤ k := Nat.cast_nonneg k
  have h1 : 1 / ((3 * (k : K) + 2) ^ 2) ≤ 1 / ((3 * (k : K) + 1) ^ 2) := by
    gcongr; linarith
  have h2 : 1 / ((3 * (k : K) + 1) ^ 2) ≤ 1 / ((k : K) + 1) ^ 2 := by
    gcongr; linarith
  have h3 : 0 ≤ 1 / ((3 * (k : K) + 2) ^ 2) := by positivity
  rw [abs_of_nonneg (by linarith)]
  linarith

/-- Six-tail term `1/(6k+b)²`, every `b`. -/
theorem abs_sixTailTerm_le (b k : ℕ) :
    |1 / ((6 * (k : K) + b) ^ 2)| ≤ 1 / ((k : K) + 1) ^ 2 := by
  rw [abs_of_nonneg (by positivity)]
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · rcases Nat.eq_zero_or_pos b with rfl | hb
    · simp
    · have hb1 : (1 : K) ≤ b := by exact_mod_cast hb
      simp only [Nat.cast_zero, mul_zero, zero_add]
      gcongr
  · have hk1 : (1 : K) ≤ k := by exact_mod_cast hk
    have hb0 : (0 : K) ≤ b := Nat.cast_nonneg b
    apply one_div_le_one_div_of_le (by positivity)
    exact pow_le_pow_left₀ (by positivity) (by linarith) 2

end Field

/-! ### Sequence evaluations: locatedness per observable, no axiom -/

/-- A cut evaluation whose cuts are sequence cuts (`E.cut r = seqCut (seq r)`),
for instance the Cauchy sequences presenting a completion. -/
structure SeqEvaluation (R : Type*) (K : Type*) [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] where
  seq : R → ℕ → K

/-- The cut evaluation of a `SeqEvaluation`. -/
def SeqEvaluation.toCutEvaluation {R : Type*} (S : SeqEvaluation R K) :
    CutEvaluation R K :=
  ⟨fun r => seqCut (S.seq r)⟩

/-- Every presented sequence whose cut is located (for instance from an explicit
modulus, `convergesTo_of_tendstoEps`) and contains `L` converges to `L`. Replaces the
former `convergesTo_of_coev`: the locatedness is asked of this one observable, not of
every observable through `[Coev E]`. -/
theorem convergesTo_of_located {R : Type*} (S : SeqEvaluation R K) (r : R) {L : K}
    (hloc : (S.toCutEvaluation.cut r).Located) (hL : (seqCut (S.seq r)).Contains L) :
    ConvergesTo (S.seq r) L :=
  ⟨hloc, hL⟩

end QOU.Core.CutLimit
