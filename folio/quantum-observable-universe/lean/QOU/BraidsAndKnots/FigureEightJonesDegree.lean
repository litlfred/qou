import QOU.BraidsAndKnots.FigureEightJones
import QOU.BraidsAndKnots.NguyenTranTorus
import Mathlib.Algebra.Polynomial.Roots

/-!
# The coloured Jones function of the figure eight knot grows quadratically

`deg_jones`: `J(n)` has degree `4n(n-1) + 2n` in `t`. The values `f(t, t^{2N})` of a fixed
`f ∈ k[t^{±1}][M^{±1}]` have degrees bounded by linear functions of `N` (`exists_bound`), so no nonzero
`f` satisfies `f(t, t^{2N}) J(N) = g(t, t^{2N})` for all large `N` (`eq_zero_of_mul_jones`).
-/

open LaurentPolynomial Finset QOU.BraidsAndKnots.NguyenTranTorus
open Polynomial (X toLaurent toLaurent_X_pow toLaurent_injective)

namespace QOU.BraidsAndKnots.FigureEightJones
variable {k : Type*} [CommRing k]

/-- `f` has degree exactly `d` in `t`: a shift of `f` is a polynomial of degree `d + m`. -/
def Deg (f : k[T;T⁻¹]) (d : ℤ) : Prop :=
  ∃ (m : ℕ) (p : Polynomial k), toLaurent p = f * T m ∧ p ≠ 0 ∧ (p.natDegree : ℤ) = d + m

/-- `f` has degree at most `d` in `t`. -/
def DegLE (f : k[T;T⁻¹]) (d : ℤ) : Prop :=
  ∃ (m : ℕ) (p : Polynomial k), toLaurent p = f * T m ∧ (p.natDegree : ℤ) ≤ d + m

theorem Deg.le {f : k[T;T⁻¹]} {d e : ℤ} (h : Deg f d) (he : d ≤ e) : DegLE f e := by
  obtain ⟨m, p, h1, -, h3⟩ := h
  exact ⟨m, p, h1, by omega⟩

theorem toLaurent_mul_X_pow {p : Polynomial k} {f : k[T;T⁻¹]} {m : ℕ} (h : toLaurent p = f * T m)
    (l : ℕ) : toLaurent (p * X ^ l) = f * T ((m + l : ℕ) : ℤ) := by
  rw [map_mul, h, toLaurent_X_pow, mul_assoc, ← T_add, Nat.cast_add]

theorem DegLE.add {f g : k[T;T⁻¹]} {d : ℤ} (hf : DegLE f d) (hg : DegLE g d) : DegLE (f + g) d := by
  obtain ⟨m, p, h1, h2⟩ := hf
  obtain ⟨m', p', h3, h4⟩ := hg
  refine ⟨m + m', p * X ^ m' + p' * X ^ m, ?_, ?_⟩
  · rw [map_add, toLaurent_mul_X_pow h1, toLaurent_mul_X_pow h3, add_comm m' m, add_mul]
  · have h5 := Polynomial.natDegree_mul_le (p := p) (q := X ^ m')
    have h6 := Polynomial.natDegree_mul_le (p := p') (q := X ^ m)
    have h7 := Polynomial.natDegree_X_pow_le (R := k) m
    have h8 := Polynomial.natDegree_X_pow_le (R := k) m'
    have h9 := Polynomial.natDegree_add_le (p * X ^ m') (p' * X ^ m)
    push_cast
    rcases le_total (p * X ^ m').natDegree (p' * X ^ m).natDegree with h | h
    · rw [max_eq_right h] at h9; omega
    · rw [max_eq_left h] at h9; omega

variable [IsDomain k]

theorem Deg.mul {f g : k[T;T⁻¹]} {d e : ℤ} (hf : Deg f d) (hg : Deg g e) : Deg (f * g) (d + e) := by
  obtain ⟨m, p, h1, h2, h3⟩ := hf
  obtain ⟨m', p', h4, h5, h6⟩ := hg
  refine ⟨m + m', p * p', ?_, mul_ne_zero h2 h5, ?_⟩
  · rw [map_mul, h1, h4, Nat.cast_add, T_add]; ring
  · rw [Polynomial.natDegree_mul h2 h5]; push_cast; omega

theorem Deg.add_le {f g : k[T;T⁻¹]} {d e : ℤ} (hf : DegLE f e) (hg : Deg g d) (h : e < d) :
    Deg (f + g) d := by
  obtain ⟨m, p, h1, h2⟩ := hf
  obtain ⟨m', p', h3, h4, h5⟩ := hg
  have h6 := Polynomial.natDegree_mul_le (p := p) (q := X ^ m')
  have h7 := Polynomial.natDegree_X_pow (R := k) m'
  have h8 : (p' * X ^ m).natDegree = p'.natDegree + m := Polynomial.natDegree_mul_X_pow m h4
  have h9 : (p * X ^ m').natDegree < (p' * X ^ m).natDegree := by omega
  have h10 := Polynomial.natDegree_add_eq_right_of_natDegree_lt h9
  refine ⟨m + m', p * X ^ m' + p' * X ^ m, ?_, fun h0 => ?_, ?_⟩
  · rw [map_add, toLaurent_mul_X_pow h1, toLaurent_mul_X_pow h3, add_comm m' m, add_mul]
  · rw [h0, Polynomial.natDegree_zero] at h10; omega
  · rw [h10, h8]; push_cast; omega

theorem deg_br {n : ℕ} (hn : 0 < n) : Deg (br n : k[T;T⁻¹]) (2 * n) := by
  refine ⟨2 * n, X ^ (4 * n) - 1, ?_, Polynomial.X_pow_sub_C_ne_zero (R := k) (by omega) 1, ?_⟩
  · rw [map_sub, toLaurent_X_pow, map_one, br, sub_mul, ← T_add, ← T_add, ← T_zero]
    congr 2 <;> push_cast <;> ring
  · rw [← Polynomial.C_1, Polynomial.natDegree_X_pow_sub_C]; push_cast; ring

omit [IsDomain k] in
theorem degLE_T {a d : ℤ} (h : a ≤ d) : DegLE (T a : k[T;T⁻¹]) d := by
  refine ⟨a.natAbs, X ^ (a + a.natAbs).toNat, ?_, ?_⟩
  · rw [toLaurent_X_pow, ← T_add, Int.toNat_of_nonneg (by omega)]
  · have := Polynomial.natDegree_X_pow_le (R := k) (a + a.natAbs).toNat
    omega

omit [IsDomain k] in
theorem DegLE.neg {f : k[T;T⁻¹]} {d : ℤ} (h : DegLE f d) : DegLE (-f) d := by
  obtain ⟨m, p, h1, h2⟩ := h
  exact ⟨m, -p, by rw [map_neg, h1, neg_mul], by rwa [Polynomial.natDegree_neg]⟩

theorem deg_fac {n i : ℕ} (hi : 0 < i) (h : i < n) : Deg (fac n i : k[T;T⁻¹]) (4 * n) := by
  have h1 : (fac n i : k[T;T⁻¹]) = T (-(4 * n)) + -T (4 * i) + -T (-(4 * i)) + T (4 * n) := by
    rw [fac]; ring
  rw [h1]
  refine Deg.add_le (e := 4 * n - 1) (((degLE_T ?_).add (degLE_T ?_).neg).add (degLE_T ?_).neg)
    ⟨0, X ^ (4 * n), ?_, pow_ne_zero _ Polynomial.X_ne_zero, ?_⟩ ?_
  · omega
  · omega
  · omega
  · rw [toLaurent_X_pow, Nat.cast_zero, T_zero, mul_one]; push_cast; rfl
  · rw [Polynomial.natDegree_X_pow]; push_cast; ring
  · omega

theorem deg_V {n : ℕ} (j : ℕ) (hj : j < n) : Deg (V n j : k[T;T⁻¹]) (2 * n + 4 * n * j) := by
  induction j with
  | zero => rw [V_zero]; simpa using deg_br (k := k) hj
  | succ j ih =>
    have h := (ih (by omega)).mul (deg_fac (k := k) (Nat.succ_pos j) hj)
    rw [show (V n (j + 1) : k[T;T⁻¹]) = V n j * fac n (j + 1 : ℕ) by
      rw [V, V, prod_range_succ, mul_assoc, Nat.cast_succ]]
    rwa [show (2 * n + 4 * n * (j + 1 : ℕ) : ℤ) = 2 * n + 4 * n * j + 4 * n by push_cast; ring]

/-- **The degree of the coloured Jones function grows quadratically.** -/
theorem deg_jones (n : ℕ) : Deg (jones (n + 1 : ℕ) : k[T;T⁻¹]) (2 * (n + 1) + 4 * (n + 1) * n) := by
  have h (j : ℕ) (hj : j < n + 1) :
      Deg (∑ i ∈ range (j + 1), V (n + 1 : ℕ) i : k[T;T⁻¹]) (2 * (n + 1) + 4 * (n + 1) * j) := by
    induction j with
    | zero => rw [sum_range_one]; simpa using deg_V (k := k) 0 hj
    | succ j ih =>
      rw [sum_range_succ]
      refine Deg.add_le ((ih (by omega)).le le_rfl) (by simpa using deg_V (k := k) (j + 1) hj) ?_
      push_cast; nlinarith
  exact h n (Nat.lt_succ_self n)

omit [IsDomain k] in
/-- The values `f(t, t^{2N})` have degrees between two linear functions of `N`. -/
theorem exists_bound (f : Coef k) : ∃ B : ℕ, ∀ N : ℕ, ∃ p : Polynomial k,
    toLaurent p = evM N f * T ((B * (N + 1) : ℕ) : ℤ) ∧ p.natDegree ≤ 2 * (B * (N + 1)) := by
  induction f using LaurentPolynomial.induction_on' with
  | add f g hf hg =>
    obtain ⟨B, hB⟩ := hf
    obtain ⟨B', hB'⟩ := hg
    refine ⟨B + B', fun N => ?_⟩
    obtain ⟨p, h1, h2⟩ := hB N
    obtain ⟨p', h3, h4⟩ := hB' N
    refine ⟨p * X ^ (B' * (N + 1)) + p' * X ^ (B * (N + 1)), ?_, ?_⟩
    · rw [map_add, toLaurent_mul_X_pow h1, toLaurent_mul_X_pow h3, map_add, add_mul (evM (N : ℤ) f),
        add_mul B, add_comm (B' * _)]
    · have h5 := Polynomial.natDegree_mul_le (p := p) (q := X ^ (B' * (N + 1)))
      have h6 := Polynomial.natDegree_mul_le (p := p') (q := X ^ (B * (N + 1)))
      have h7 := Polynomial.natDegree_X_pow_le (R := k) (B' * (N + 1))
      have h8 := Polynomial.natDegree_X_pow_le (R := k) (B * (N + 1))
      refine (Polynomial.natDegree_add_le _ _).trans (max_le ?_ ?_) <;> rw [add_mul] <;> omega
  | C_mul_T j a =>
    obtain ⟨m, p, hp⟩ := exists_T_pow a
    refine ⟨m + p.natDegree + 2 * j.natAbs, fun N => ?_⟩
    obtain ⟨l, hl⟩ : ∃ l : ℕ, (l : ℤ) = ((m + p.natDegree + 2 * j.natAbs) * (N + 1) : ℕ)
        + 2 * N * j - m := by
      refine Int.eq_ofNat_of_zero_le ?_ |>.imp fun _ h => h.symm
      have : -((N : ℤ) * j.natAbs) ≤ N * j := by
        rw [← mul_neg]; exact mul_le_mul_of_nonneg_left (by omega) (by positivity)
      rw [Int.natCast_natAbs] at this
      push_cast; nlinarith [mul_nonneg (Int.natCast_nonneg m) (Int.natCast_nonneg N),
        mul_nonneg (Int.natCast_nonneg p.natDegree) (Int.natCast_nonneg N), abs_nonneg j]
    refine ⟨p * X ^ l, ?_, ?_⟩
    · rw [map_mul, hp, toLaurent_X_pow, evM_C_mul_T, mul_assoc, mul_assoc, ← T_add, ← T_add, hl]
      congr 2; ring
    · have h5 := Polynomial.natDegree_mul_le (p := p) (q := X ^ l)
      have h7 := Polynomial.natDegree_X_pow_le (R := k) l
      have : (N : ℤ) * j ≤ N * j.natAbs := mul_le_mul_of_nonneg_left (by omega) (by positivity)
      zify at *
      nlinarith [mul_nonneg (Int.natCast_nonneg m) (Int.natCast_nonneg N),
        mul_nonneg (Int.natCast_nonneg p.natDegree) (Int.natCast_nonneg N), abs_nonneg j]

theorem exists_evM_ne_zero {f : Coef k} (hf : f ≠ 0) (N₀ : ℕ) :
    ∃ N₁, N₀ ≤ N₁ ∧ ∀ N : ℕ, N₁ ≤ N → evM N f ≠ 0 := by
  obtain ⟨m, p, hp⟩ := exists_T_pow f
  have hp0 : p ≠ 0 := by
    rintro rfl
    rw [map_zero] at hp
    exact hf ((isUnit_T (m : ℤ)).mul_left_eq_zero.1 hp.symm)
  have hinj : Function.Injective fun N : ℕ => (T (2 * N) : k[T;T⁻¹]) := fun a b h => by
    have := congrArg LaurentPolynomial.degree h
    simp only [degree_T] at this
    have := WithBot.coe_injective this
    omega
  have hfin : {N : ℕ | evM N f = 0}.Finite :=
    ((p.finite_setOf_isRoot hp0).preimage hinj.injOn).subset fun N hN => by
      have h1 := congrArg (evM (N : ℤ)) hp
      rw [map_mul, show evM (N : ℤ) f = 0 from hN, zero_mul, evM, eval₂_toLaurent, tU_zpow] at h1
      exact h1
  obtain ⟨B, hB⟩ := hfin.bddAbove
  exact ⟨max N₀ (B + 1), le_max_left _ _, fun N hN h => by
    have := hB h
    have := le_max_right N₀ (B + 1)
    omega⟩

/-- **No nonzero coefficient turns the coloured Jones function into a coefficient.** -/
theorem eq_zero_of_mul_jones (f g : Coef k) (N₀ : ℕ)
    (h : ∀ N : ℕ, N₀ ≤ N → evM N f * jones N = evM N g) : f = 0 := by
  by_contra hf
  obtain ⟨B, hB⟩ := exists_bound f
  obtain ⟨B', hB'⟩ := exists_bound g
  obtain ⟨N₁, h1, h2⟩ := exists_evM_ne_zero hf N₀
  let n := N₁ + B + B'
  have hn : N₁ ≤ n + 1 := by omega
  obtain ⟨p, h3, -⟩ := hB (n + 1)
  obtain ⟨p', h4, h5⟩ := hB' (n + 1)
  obtain ⟨m, q, h6, h7, h8⟩ := deg_jones (k := k) n
  have hp : p ≠ 0 := by
    rintro rfl
    rw [map_zero] at h3
    exact h2 _ hn ((isUnit_T _).mul_left_eq_zero.1 h3.symm)
  have h9 : p * q * X ^ (B' * (n + 1 + 1)) = p' * X ^ (B * (n + 1 + 1) + m) :=
    toLaurent_injective <| by
      rw [toLaurent_mul_X_pow h4, map_mul, map_mul, h3, h6, toLaurent_X_pow, ← h _ (h1.trans hn)]
      push_cast [T_add]; ring
  have h10 := congrArg Polynomial.natDegree h9
  rw [Polynomial.natDegree_mul_X_pow _ (mul_ne_zero hp h7), Polynomial.natDegree_mul hp h7] at h10
  have h11 := Polynomial.natDegree_mul_le (p := p') (q := X ^ (B * (n + 1 + 1) + m))
  have h12 := Polynomial.natDegree_X_pow_le (R := k) (B * (n + 1 + 1) + m)
  have h13 : B ≤ n := by omega
  have h14 : B' ≤ n := by omega
  have h15 : q.natDegree + B' * (n + 1 + 1) ≤ 2 * (B' * (n + 1 + 1)) + (B * (n + 1 + 1) + m) := by omega
  have h16 : (B + B') * (n + 1 + 1) ≤ n * (n + 1 + 1) := Nat.mul_le_mul_right _ (by omega)
  zify at h15 h16
  rw [h8] at h15
  nlinarith

end QOU.BraidsAndKnots.FigureEightJones
