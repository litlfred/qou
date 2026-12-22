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

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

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

/-- **Uniqueness of limits**, from `Located.eq_of_contains`. -/
theorem ConvergesTo.unique {a : ℕ → K} {L M : K}
    (hL : ConvergesTo a L) (hM : ConvergesTo a M) : L = M :=
  hL.1.eq_of_contains hL.2 hM.2

/-- **Comparison lemma.** If `a ≤ b` eventually, `a → L` and `b → M`, then
`L ≤ M`. -/
theorem ConvergesTo.le_of_eventuallyLE {a b : ℕ → K} {L M : K}
    (ha : ConvergesTo a L) (hb : ConvergesTo b M) (hab : EventuallyLE a b) :
    L ≤ M := by
  by_contra hlt
  push_neg at hlt
  have hε : 0 < (L - M) / 3 := div_pos (sub_pos.mpr hlt) (by norm_num)
  obtain ⟨x, y, hx, hy, hxy⟩ := ha.1 ((L - M) / 3) hε
  obtain ⟨x', y', hx', hy', hxy'⟩ := hb.1 ((L - M) / 3) hε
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
  -- x ≤ a n ≤ b n ≤ y', with x ≥ L - (L-M)/3 and y' ≤ M + (L-M)/3
  have : L - (L - M) / 3 ≤ x := by linarith
  have : y' ≤ M + (L - M) / 3 := by linarith
  linarith

/-- **Squeeze.** If `a ≤ b ≤ c` eventually, `a → L`, `c → L` and `b → M`,
then `M = L`. -/
theorem ConvergesTo.squeeze {a b c : ℕ → K} {L M : K}
    (ha : ConvergesTo a L) (hb : ConvergesTo b M) (hc : ConvergesTo c L)
    (hab : EventuallyLE a b) (hbc : EventuallyLE b c) : M = L :=
  le_antisymm (hb.le_of_eventuallyLE hc hbc) (ha.le_of_eventuallyLE hb hab)

/-- The usual ε–N convergence, stated in `K`. Kept only as a bridge for
existing statements; new statements use `ConvergesTo`. -/
def TendstoEps (a : ℕ → K) (L : K) : Prop :=
  ∀ ε : K, 0 < ε → ∃ N : ℕ, ∀ n, N ≤ n → |a n - L| < ε

/-- ε–N convergence gives the located cut. -/
theorem convergesTo_of_tendstoEps {a : ℕ → K} {L : K} (h : TendstoEps a L) :
    ConvergesTo a L := by
  refine ⟨fun ε hε => ?_, ?_, ?_⟩
  · obtain ⟨N, hN⟩ := h (ε / 2) (half_pos hε)
    refine ⟨L - ε / 2, L + ε / 2, ⟨N, fun n hn => ?_⟩, ⟨N, fun n hn => ?_⟩, by linarith⟩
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
theorem tendstoEps_of_convergesTo {a : ℕ → K} {L : K} (h : ConvergesTo a L) :
    TendstoEps a L := by
  intro ε hε
  obtain ⟨x, y, ⟨N, hN⟩, ⟨M, hM⟩, hxy⟩ := h.1 (ε / 2) (half_pos hε)
  have hxL := h.2.1 x ⟨N, hN⟩
  have hLy := h.2.2 y ⟨M, hM⟩
  refine ⟨max N M, fun n hn => abs_lt.mpr ⟨?_, ?_⟩⟩
  · have := hN n (le_trans (le_max_left _ _) hn); linarith
  · have := hM n (le_trans (le_max_right _ _) hn); linarith

theorem convergesTo_iff_tendstoEps {a : ℕ → K} {L : K} :
    ConvergesTo a L ↔ TendstoEps a L :=
  ⟨tendstoEps_of_convergesTo, convergesTo_of_tendstoEps⟩

/-! ### Located cuts from explicit rates

Owner rulings 2026-11-30 ("push coev": locatedness comes from an explicit rate)
and 2026-12-04 (per-theorem strangler: algebraic lemmas live in Core). These
are the algebraic halves of the routes in
`QOU/Transcendental/Core/InvSquareSeriesLocatedCut.lean` and
`QOU/Transcendental/Core/JacobiThetaLocatedCut.lean`. -/

/-- **An explicit rate gives the located cut** (route (a) of the owner ruling
2026-11-30). A sequence within `C/(n+1)` of `L` at every stage converges to `L`
as a located cut; the modulus is `N > C/ε`. -/
theorem convergesTo_of_rate [Archimedean K] {a : ℕ → K} {L C : K}
    (h : ∀ n : ℕ, |a n - L| ≤ C / ((n : K) + 1)) : ConvergesTo a L := by
  refine convergesTo_of_tendstoEps fun ε hε => ?_
  obtain ⟨N, hN⟩ := exists_nat_gt (C / ε)
  refine ⟨N, fun n hn => lt_of_le_of_lt (h n) ?_⟩
  have hn1 : (0 : K) < (n : K) + 1 := by positivity
  have hNn : (N : K) ≤ n := by exact_mod_cast hn
  rw [div_lt_iff₀ hn1]
  rw [div_lt_iff₀ hε] at hN
  nlinarith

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

/-- **A geometric rate gives the located cut.** If `|sₙ − L| ≤ C·r^{n−K₀}` for
`n ≥ K₀`, with `0 ≤ r < 1`, the sequence converges to `L` as a located cut. -/
theorem convergesTo_of_geometric [Archimedean K] {s : ℕ → K} {L r C : K} {K₀ : ℕ}
    (hr0 : 0 ≤ r) (hr : r < 1)
    (h : ∀ n, K₀ ≤ n → |s n - L| ≤ C * r ^ (n - K₀)) : ConvergesTo s L := by
  refine convergesTo_of_tendstoEps fun ε hε => ?_
  obtain ⟨N₀, hN₀⟩ := exists_pow_lt_of_lt_one (div_pos hε (by positivity : (0 : K) < |C| + 1)) hr
  refine ⟨N₀ + K₀, fun n hn => ?_⟩
  have hpow : r ^ (n - K₀) ≤ r ^ N₀ := pow_le_pow_of_le_one hr0 hr.le (by omega)
  have hC : C * r ^ (n - K₀) ≤ (|C| + 1) * r ^ N₀ := by
    have h1 : C * r ^ (n - K₀) ≤ |C| * r ^ (n - K₀) :=
      mul_le_mul_of_nonneg_right (le_abs_self C) (pow_nonneg hr0 _)
    have h2 : |C| * r ^ (n - K₀) ≤ (|C| + 1) * r ^ N₀ :=
      mul_le_mul (by linarith) hpow (pow_nonneg hr0 _) (by positivity)
    linarith
  have hlt : (|C| + 1) * r ^ N₀ < ε := by
    rw [lt_div_iff₀ (by positivity)] at hN₀
    linarith [mul_comm (r ^ N₀) (|C| + 1)]
  exact lt_of_le_of_lt ((h n (by omega)).trans hC) hlt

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

/-! ### Sequence evaluations: locatedness per observable, no axiom -/

/-- A cut evaluation whose cuts are sequence cuts (`E.cut r = seqCut (seq r)`),
for instance the Cauchy sequences presenting a completion. -/
structure SeqEvaluation (R : Type*) (K : Type*) [Field K] [LinearOrder K]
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
