import Mathlib.Algebra.FreeAlgebra
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Tactic

/-!
# Natural denominators for the rational associator tower (Alekseev–Podkopaeva–Ševera)

Bean `qou-rat8` (Dec 2026). Literature: A. Alekseev, M. Podkopaeva, P. Ševera,
*On rational Drinfeld associators*, Selecta Math. 17 (2011), arXiv:1002.2331, §1 and Thm 4.2.

## The bound

For a prime `p` and a degree `n ≥ 1` put `b_p(n) = ⌊(p n − (p − 1)) / (p − 1)²⌋` (their
`⌊p n/(p−1)² − 1/(p−1)⌋`) and `D(n) = ∏_{p ≤ n+1 prime} p^{b_p(n)}`. APŠ call a rational
associator **natural** when, for every `n`, its degree-`n` coefficients have denominators dividing
`D(n)`; their Thm 4.2 says natural associators exist and every natural truncation lifts. Their proof
uses a `p`-adic associator fixed by an element of `GT_p` for each `p`, and Drinfeld's surjectivity
of the cyclotomic character on `GT_p`, which goes through the KZ associator. So it does **not**
remove the one archimedean step of the tower (see `GeneralStep.lean`, audit §17s); it gives exact
**non-archimedean** data per degree. That theorem is not formalised here.

## What is proved here (no analysis, no `axiom`, no `sorry`)

* `D_two`, `D_four`, `D_six`, `D_eight`: `D(2) = 24`, `D(4) = 5760`, `D(6) = 5806080`,
  `D(8) = 1393459200`.
* `b_eq_zero_of_lt`, `b_sub_one`: a prime `p` first enters `D` in degree `p − 1`, to the first
  power (APŠ say this part of the estimate is optimal).
* `b_superadditive`, `D_mul_dvd`: `D(m) · D(n) ∣ D(m + n)` for `m, n ≥ 1`; hence
  `NaturalDeg.mul`: the product of a degree-`m` and a degree-`n` element with natural denominators
  has natural denominators. So the natural elements form a graded ring.
* `phiDeg2 … phiDeg8` with `natural_phiDeg2 … natural_phiDeg8`: the homogeneous parts of an even
  rational associator through degree `8`, written as `(1/c) · (integer polynomial)`, and the
  statement that each has denominators dividing `D(n)`. In degrees `2`, `4` and `8` the common
  denominator **equals** `D(n)` (the bound is attained); in degree `6` it is `D(6)/2`.

That these parts form an associator modulo degree `9` (pentagon in `U(𝔱₄)`, hexagon with
`exp(X/2)` in `U(𝔱₃)`, inversion) is checked exactly over `ℚ` by
`computations/rational_associator/even_natural/even_associator.py`; the degrees `2`, `4` agree
with `phi5Poly` (`ExplicitLevelFive.lean`), see `NaturalDenominatorsLink.lean`. The Lean
pentagon/hexagon at degree `≥ 6` is the open step of `GeneralStep.lean` and is not claimed here.
-/

namespace QOU.BraidsAndKnots.RationalAssociator.Natural

open FreeAlgebra

local notation "F2" => FreeAlgebra ℚ (Fin 2)

/-! ### The exponents `b_p(n)` and the bound `D(n)` -/

/-- `b_p(n) = ⌊(p n − (p − 1)) / (p − 1)²⌋`, the APŠ exponent of `p` in degree `n`. -/
def b (p n : ℕ) : ℕ := (p * n - (p - 1)) / (p - 1) ^ 2

/-- The primes `≤ N + 1`. -/
def primesTo (N : ℕ) : Finset ℕ := (Finset.range (N + 2)).filter Nat.Prime

/-- **The APŠ denominator bound** `D(n) = ∏_{p ≤ n + 1} p^{b_p(n)}`. -/
def D (n : ℕ) : ℕ := ∏ p ∈ primesTo n, p ^ b p n

theorem D_two : D 2 = 24 := by decide
theorem D_four : D 4 = 5760 := by decide
theorem D_six : D 6 = 5806080 := by decide
theorem D_eight : D 8 = 1393459200 := by decide

/-- Below degree `p − 1` the prime `p` does not occur. -/
theorem b_eq_zero_of_lt {p n : ℕ} (hp : 2 ≤ p) (hn : n < p - 1) : b p n = 0 := by
  unfold b
  apply Nat.div_eq_of_lt
  have h1 : p * n < p * (p - 1) := Nat.mul_lt_mul_of_pos_left hn (by omega)
  have h2 : p * (p - 1) - (p - 1) = (p - 1) ^ 2 := by
    obtain ⟨k, rfl⟩ : ∃ k, p = k + 1 := ⟨p - 1, by omega⟩
    simp only [Nat.add_sub_cancel, pow_two]
    rw [Nat.add_mul, one_mul, Nat.add_sub_cancel]
  have h3 : p * n - (p - 1) < p * (p - 1) - (p - 1) ∨ p * n ≤ p - 1 := by omega
  rcases h3 with h3 | h3
  · omega
  · have : p * n - (p - 1) = 0 := by omega
    rw [this]; exact pow_pos (by omega) 2

/-- In degree `p − 1` the prime `p` occurs to the first power. -/
theorem b_sub_one {p : ℕ} (hp : 2 ≤ p) : b p (p - 1) = 1 := by
  unfold b
  have h2 : p * (p - 1) - (p - 1) = (p - 1) ^ 2 := by
    obtain ⟨k, rfl⟩ : ∃ k, p = k + 1 := ⟨p - 1, by omega⟩
    simp only [Nat.add_sub_cancel, pow_two]
    rw [Nat.add_mul, one_mul, Nat.add_sub_cancel]
  rw [h2, Nat.div_self (pow_pos (by omega) 2)]

/-- **Superadditivity** of `b_p`. -/
theorem b_superadditive {p m n : ℕ} (hp : 2 ≤ p) (hm : 1 ≤ m) (hn : 1 ≤ n) :
    b p m + b p n ≤ b p (m + n) := by
  unfold b
  refine le_trans (Nat.add_div_le_add_div _ _ _) (Nat.div_le_div_right ?_)
  have : p ≤ p * m := Nat.le_mul_of_pos_right p hm
  have : p ≤ p * n := Nat.le_mul_of_pos_right p hn
  rw [Nat.mul_add]
  omega

/-- `D(n)` computed over any larger range of primes. -/
theorem D_eq_prod {n N : ℕ} (h : n ≤ N) : D n = ∏ p ∈ primesTo N, p ^ b p n := by
  unfold D
  apply Finset.prod_subset
  · intro p hp
    simp only [primesTo, Finset.mem_filter, Finset.mem_range] at hp ⊢
    exact ⟨by omega, hp.2⟩
  · intro p hpN hpn
    simp only [primesTo, Finset.mem_filter, Finset.mem_range, not_and] at hpN hpn
    have h2 := hpN.2.two_le
    have : ¬ p < n + 2 := fun hlt => hpn hlt hpN.2
    rw [b_eq_zero_of_lt h2 (by omega), pow_zero]

/-- **`D(m) · D(n)` divides `D(m + n)`.** -/
theorem D_mul_dvd {m n : ℕ} (hm : 1 ≤ m) (hn : 1 ≤ n) : D m * D n ∣ D (m + n) := by
  rw [D_eq_prod (show m ≤ m + n by omega), D_eq_prod (show n ≤ m + n by omega), D,
    ← Finset.prod_mul_distrib]
  apply Finset.prod_dvd_prod_of_dvd
  intro p hp
  simp only [primesTo, Finset.mem_filter] at hp
  rw [← pow_add]
  exact pow_dvd_pow p (b_superadditive hp.2.two_le hm hn)

/-! ### The integral form `ℤ⟨X, Y⟩ ⊂ ℚ⟨X, Y⟩` and natural elements -/

/-- The integral form: polynomials in `X, Y` with integer coefficients. -/
def ZForm : Subalgebra ℤ F2 :=
  (FreeAlgebra.lift ℤ (fun i : Fin 2 => FreeAlgebra.ι ℚ i)).range

theorem ι_mem_ZForm (i : Fin 2) : FreeAlgebra.ι ℚ i ∈ ZForm :=
  ⟨FreeAlgebra.ι ℤ i, by simp⟩

/-- `x` (thought of as homogeneous of degree `n`) has all denominators dividing `D(n)`. -/
def NaturalDeg (n : ℕ) (x : F2) : Prop := ((D n : ℤ) • x) ∈ ZForm

/-- **Natural elements multiply.** -/
theorem NaturalDeg.mul {m n : ℕ} (hm : 1 ≤ m) (hn : 1 ≤ n) {x y : F2}
    (hx : NaturalDeg m x) (hy : NaturalDeg n y) : NaturalDeg (m + n) (x * y) := by
  obtain ⟨k, hk⟩ := D_mul_dvd hm hn
  unfold NaturalDeg at *
  have e : ((D (m + n) : ℤ) • (x * y)) = (k : ℤ) • (((D m : ℤ) • x) * ((D n : ℤ) • y)) := by
    rw [hk, smul_mul_smul_comm, smul_smul]
    push_cast; ring_nf
  rw [e]
  exact Subalgebra.smul_mem _ (Subalgebra.mul_mem _ hx hy) _

/-! ### Words and integer polynomials -/

/-- The monomial of a word in `X = 0`, `Y = 1`. -/
noncomputable def word (l : List (Fin 2)) : F2 := (l.map (FreeAlgebra.ι ℚ)).prod

theorem word_mem_ZForm (l : List (Fin 2)) : word l ∈ ZForm := by
  unfold word
  induction l with
  | nil => simp
  | cons i l ih =>
    simp only [List.map_cons, List.prod_cons]
    exact Subalgebra.mul_mem _ (ι_mem_ZForm i) ih

/-- The monomial of a string in the letters `X`, `Y` (any other letter is read as `Y`). -/
noncomputable def wordS (s : String) : F2 := word (s.toList.map fun c => if c = 'X' then 0 else 1)

/-- The polynomial `Σ k · w` of a list of (integer, word) pairs. -/
noncomputable def ofInt (L : List (ℤ × String)) : F2 :=
  (L.map fun kw => (kw.1 : ℤ) • wordS kw.2).sum

theorem ofInt_mem_ZForm (L : List (ℤ × String)) : ofInt L ∈ ZForm := by
  unfold ofInt
  induction L with
  | nil => simp
  | cons kw L ih =>
    simp only [List.map_cons, List.sum_cons]
    exact Subalgebra.add_mem _ (Subalgebra.smul_mem _ (word_mem_ZForm _) _) ih

/-- If `c ∣ D(n)` then `(1/c) · (integer polynomial)` is natural in degree `n`. -/
theorem natural_of_dvd {n c : ℕ} (hc : 0 < c) (h : c ∣ D n) (L : List (ℤ × String)) :
    NaturalDeg n ((c : ℚ)⁻¹ • ofInt L) := by
  obtain ⟨k, hk⟩ := h
  unfold NaturalDeg
  have e : ((D n : ℤ) • ((c : ℚ)⁻¹ • ofInt L)) = (k : ℤ) • ofInt L := by
    rw [hk, ← Int.cast_smul_eq_zsmul ℚ, ← Int.cast_smul_eq_zsmul ℚ, smul_smul]
    congr 1
    have hc0 : (c : ℚ) ≠ 0 := by exact_mod_cast hc.ne'
    push_cast
    rw [mul_comm (c : ℚ), mul_assoc, mul_inv_cancel₀ hc0, mul_one]
  rw [e]
  exact Subalgebra.smul_mem _ (ofInt_mem_ZForm L) _

/-! ### The even rational associator through degree `8`

`Φ = 1 + Φ₂ + Φ₄ + Φ₆ + Φ₈ + O(9)`, `Φ = exp ψ` with `ψ` a Lie series with only even
parts. `Φ₂ = [X, Y]/24` and `Φ₄` are the parts of `phi5Poly`. `Φ₆` is forced (unique given
`Φ₂, Φ₄`); `Φ₈` is one point of a line (the `grt₁` direction `[σ₃, σ₅]`), chosen natural. -/

/-- Integer numerators of `Φ_2` over the common denominator `24`. -/
def numDeg2 : List (ℤ × String) :=
  [(1, "XY"),
    (-1, "YX")]

/-- The degree-`2` part `Φ_2` of the even rational associator. -/
noncomputable def phiDeg2 : F2 := ((24 : ℕ) : ℚ)⁻¹ • ofInt numDeg2

/-- Integer numerators of `Φ_4` over the common denominator `5760`. -/
def numDeg4 : List (ℤ × String) :=
  [(-4, "XXXY"),
    (12, "XXYX"),
    (1, "XXYY"),
    (-12, "XYXX"),
    (3, "XYXY"),
    (-5, "XYYX"),
    (-4, "XYYY"),
    (4, "YXXX"),
    (-5, "YXXY"),
    (7, "YXYX"),
    (12, "YXYY"),
    (-1, "YYXX"),
    (-12, "YYXY"),
    (4, "YYYX")]

/-- The degree-`4` part `Φ_4` of the even rational associator. -/
noncomputable def phiDeg4 : F2 := ((5760 : ℕ) : ℚ)⁻¹ • ofInt numDeg4

/-- Integer numerators of `Φ_6` over the common denominator `2903040`. -/
def numDeg6 : List (ℤ × String) :=
  [(48, "XXXXXY"),
    (-240, "XXXXYX"),
    (-36, "XXXXYY"),
    (480, "XXXYXX"),
    (64, "XXXYXY"),
    (80, "XXXYYX"),
    (69, "XXXYYY"),
    (-480, "XXYXXX"),
    (24, "XXYXXY"),
    (-240, "XXYXYX"),
    (-203, "XXYXYY"),
    (106, "XXYYXY"),
    (-110, "XXYYYX"),
    (-36, "XXYYYY"),
    (240, "XYXXXX"),
    (-100, "XYXXXY"),
    (252, "XYXXYX"),
    (106, "XYXXYY"),
    (-12, "XYXYXX"),
    (9, "XYXYXY"),
    (185, "XYXYYX"),
    (64, "XYXYYY"),
    (4, "XYYXXX"),
    (-39, "XYYXXY"),
    (-143, "XYYXYX"),
    (24, "XYYXYY"),
    (89, "XYYYXX"),
    (-100, "XYYYXY"),
    (84, "XYYYYX"),
    (48, "XYYYYY"),
    (-48, "YXXXXX"),
    (84, "YXXXXY"),
    (-236, "YXXXYX"),
    (-110, "YXXXYY"),
    (228, "YXXYXX"),
    (185, "YXXYXY"),
    (39, "YXXYYX"),
    (80, "YXXYYY"),
    (-148, "YXYXXX"),
    (-143, "YXYXXY"),
    (-93, "YXYXYX"),
    (-240, "YXYXYY"),
    (-85, "YXYYXX"),
    (252, "YXYYXY"),
    (-236, "YXYYYX"),
    (-240, "YXYYYY"),
    (36, "YYXXXX"),
    (89, "YYXXXY"),
    (-85, "YYXXYX"),
    (203, "YYXYXX"),
    (-12, "YYXYXY"),
    (228, "YYXYYX"),
    (480, "YYXYYY"),
    (-69, "YYYXXX"),
    (4, "YYYXXY"),
    (-148, "YYYXYX"),
    (-480, "YYYXYY"),
    (36, "YYYYXX"),
    (240, "YYYYXY"),
    (-48, "YYYYYX")]

/-- The degree-`6` part `Φ_6` of the even rational associator. -/
noncomputable def phiDeg6 : F2 := ((2903040 : ℕ) : ℚ)⁻¹ • ofInt numDeg6

/-- Integer numerators of `Φ_8` over the common denominator `1393459200`. -/
def numDeg8 : List (ℤ × String) :=
  [(-576, "XXXXXXXY"),
    (4032, "XXXXXXYX"),
    (720, "XXXXXXYY"),
    (-12096, "XXXXXYXX"),
    (-22298256, "XXXXXYXY"),
    (22293936, "XXXXXYYX"),
    (-1464, "XXXXXYYY"),
    (20160, "XXXXYXXX"),
    (55742112, "XXXXYXXY"),
    (7056, "XXXXYXYX"),
    (39023104, "XXXXYXYY"),
    (-55738368, "XXXXYYXX"),
    (-22297096, "XXXXYYXY"),
    (-16718688, "XXXXYYYX"),
    (1497, "XXXXYYYY"),
    (-20160, "XXXYXXXX"),
    (48, "XXXYXXXY"),
    (-222968592, "XXXYXXYX"),
    (-139355976, "XXXYXXYY"),
    (222954480, "XXXYXYXX"),
    (100331984, "XXXYXYXY"),
    (22287552, "XXXYXYYX"),
    (-33448247, "XXXYXYYY"),
    (-336, "XXXYYXXX"),
    (55740976, "XXXYYXXY"),
    (-122625552, "XXXYYXYX"),
    (83611249, "XXXYYXYY"),
    (83606376, "XXXYYYXX"),
    (-66889043, "XXXYYYXY"),
    (16720053, "XXXYYYYX"),
    (-1464, "XXXYYYYY"),
    (12096, "XXYXXXXX"),
    (-55742688, "XXYXXXXY"),
    (222970608, "XXYXXXYX"),
    (83615768, "XXYXXXYY"),
    (-3024, "XXYXXYXX"),
    (72459048, "XXYXXYXY"),
    (94761576, "XXYXXYYX"),
    (83611249, "XXYXXYYY"),
    (-222952464, "XXYXYXXX"),
    (-222959040, "XXYXYXXY"),
    (4032, "XXYXYXYX"),
    (-200660199, "XXYXYXYY"),
    (-128194920, "XXYXYYXX"),
    (150498085, "XXYXYYXY"),
    (-16715643, "XXYXYYYX"),
    (39023104, "XXYXYYYY"),
    (55738368, "XXYYXXXX"),
    (-1928, "XXYYXXXY"),
    (55741896, "XXYYXXYX"),
    (3, "XXYYXXYY"),
    (128194416, "XXYYXYXX"),
    (100330107, "XXYYXYXY"),
    (-150503661, "XXYYXYYX"),
    (-139355976, "XXYYXYYY"),
    (-83606208, "XXYYYXXX"),
    (-83610125, "XXYYYXXY"),
    (117059187, "XXYYYXYX"),
    (83615768, "XXYYYXYY"),
    (-21, "XXYYYYXX"),
    (39016104, "XXYYYYXY"),
    (-22294608, "XXYYYYYX"),
    (720, "XXYYYYYY"),
    (-4032, "XYXXXXXX"),
    (22298640, "XYXXXXXY"),
    (-7824, "XYXXXXYX"),
    (39016104, "XYXXXXYY"),
    (-222954960, "XYXXXYXX"),
    (-222960896, "XYXXXYXY"),
    (-100335056, "XYXXXYYX"),
    (-66889043, "XYXXXYYY"),
    (222956976, "XYXXYXXX"),
    (150499896, "XYXXYXXY"),
    (222964800, "XYXXYXYX"),
    (150498085, "XYXXYXYY"),
    (-55741392, "XYXXYYXX"),
    (-300996155, "XYXXYYXY"),
    (183942701, "XYXXYYYX"),
    (-22297096, "XYXXYYYY"),
    (-2256, "XYXYXXXX"),
    (122628792, "XYXYXXXY"),
    (-222968088, "XYXYXXYX"),
    (100330107, "XYXYXXYY"),
    (-744, "XYXYXYXX"),
    (15, "XYXYXYXY"),
    (-100336001, "XYXYXYYX"),
    (100331984, "XYXYXYYY"),
    (122624456, "XYXYYXXX"),
    (150500007, "XYXYYXXY"),
    (-3889, "XYXYYXYX"),
    (72459048, "XYXYYXYY"),
    (-117057113, "XYXYYYXX"),
    (-222960896, "XYXYYYXY"),
    (16717848, "XYXYYYYX"),
    (-22298256, "XYXYYYYY"),
    (-22294896, "XYYXXXXX"),
    (-55739848, "XYYXXXXY"),
    (100334456, "XYYXXXYX"),
    (-83610125, "XYYXXXYY"),
    (-94759536, "XYYXXYXX"),
    (150500007, "XYYXXYXY"),
    (255, "XYYXXYYX"),
    (55740976, "XYYXXYYY"),
    (-22289672, "XYYXYXXX"),
    (-300999777, "XYYXYXXY"),
    (100339311, "XYYXYXYX"),
    (-222959040, "XYYXYXYY"),
    (150501751, "XYYXYYXX"),
    (150499896, "XYYXYYXY"),
    (139357160, "XYYXYYYX"),
    (55742112, "XYYXYYYY"),
    (16719408, "XYYYXXXX"),
    (167222879, "XYYYXXXY"),
    (-183948617, "XYYYXXYX"),
    (-1928, "XYYYXXYY"),
    (16721719, "XYYYXYXX"),
    (122628792, "XYYYXYXY"),
    (-139356480, "XYYYXYYX"),
    (48, "XYYYXYYY"),
    (-16722105, "XYYYYXXX"),
    (-55739848, "XYYYYXXY"),
    (-16720304, "XYYYYXYX"),
    (-55742688, "XYYYYXYY"),
    (22295496, "XYYYYYXX"),
    (22298640, "XYYYYYXY"),
    (-1296, "XYYYYYYX"),
    (-576, "XYYYYYYY"),
    (576, "YXXXXXXX"),
    (-1296, "YXXXXXXY"),
    (-22290864, "YXXXXXYX"),
    (-22294608, "YXXXXXYY"),
    (55731072, "YXXXXYXX"),
    (16717848, "YXXXXYXY"),
    (55739088, "YXXXXYYX"),
    (16720053, "YXXXXYYY"),
    (10224, "YXXXYXXX"),
    (139357160, "YXXXYXXY"),
    (-122624816, "YXXXYXYX"),
    (-16715643, "YXXXYXYY"),
    (1760, "YXXXYYXX"),
    (183942701, "YXXXYYXY"),
    (-167218227, "YXXXYYYX"),
    (-16718688, "YXXXYYYY"),
    (-55746912, "YXXYXXXX"),
    (-139356480, "YXXYXXXY"),
    (-150501936, "YXXYXXYX"),
    (-150503661, "YXXYXXYY"),
    (222956760, "YXXYXYXX"),
    (-100336001, "YXXYXYXY"),
    (300992167, "YXXYXYYX"),
    (22287552, "YXXYXYYY"),
    (-55740216, "YXXYYXXX"),
    (255, "YXXYYXXY"),
    (-150496457, "YXXYYXYX"),
    (94761576, "YXXYYXYY"),
    (83608135, "YXXYYYXX"),
    (-100335056, "YXXYYYXY"),
    (55739088, "YXXYYYYX"),
    (22293936, "YXXYYYYY"),
    (22299216, "YXYXXXXX"),
    (-16720304, "YXYXXXXY"),
    (222965384, "YXYXXXYX"),
    (117059187, "YXYXXXYY"),
    (-72462096, "YXYXXYXX"),
    (-3889, "YXYXXYXY"),
    (-150496457, "YXYXXYYX"),
    (-122625552, "YXYXXYYY"),
    (-100329528, "YXYXYXXX"),
    (100339311, "YXYXYXXY"),
    (1143, "YXYXYXYX"),
    (4032, "YXYXYXYY"),
    (-100328281, "YXYXYYXX"),
    (222964800, "YXYXYYXY"),
    (-122624816, "YXYXYYYX"),
    (7056, "YXYXYYYY"),
    (22296376, "YXYYXXXX"),
    (-183948617, "YXYYXXXY"),
    (301006023, "YXYYXXYX"),
    (55741896, "YXYYXXYY"),
    (-150508193, "YXYYXYXX"),
    (-222968088, "YXYYXYXY"),
    (-150501936, "YXYYXYYX"),
    (-222968592, "YXYYXYYY"),
    (66892439, "YXYYYXXX"),
    (100334456, "YXYYYXXY"),
    (222965384, "YXYYYXYX"),
    (222970608, "YXYYYXYY"),
    (-39017328, "YXYYYYXX"),
    (-7824, "YXYYYYXY"),
    (-22290864, "YXYYYYYX"),
    (4032, "YXYYYYYY"),
    (-720, "YYXXXXXX"),
    (22295496, "YYXXXXXY"),
    (-39017328, "YYXXXXYX"),
    (-21, "YYXXXXYY"),
    (-83615264, "YYXXXYXX"),
    (-117057113, "YYXXXYXY"),
    (83608135, "YYXXXYYX"),
    (83606376, "YYXXXYYY"),
    (139355808, "YYXXYXXX"),
    (150501751, "YYXXYXXY"),
    (-100328281, "YYXXYXYX"),
    (-128194920, "YYXXYXYY"),
    (39, "YYXXYYXX"),
    (-55741392, "YYXXYYXY"),
    (1760, "YYXXYYYX"),
    (-55738368, "YYXXYYYY"),
    (-39023104, "YYXYXXXX"),
    (16721719, "YYXYXXXY"),
    (-150508193, "YYXYXXYX"),
    (128194416, "YYXYXXYY"),
    (200666247, "YYXYXYXX"),
    (-744, "YYXYXYXY"),
    (222956760, "YYXYXYYX"),
    (222954480, "YYXYXYYY"),
    (-83613265, "YYXYYXXX"),
    (-94759536, "YYXYYXXY"),
    (-72462096, "YYXYYXYX"),
    (-3024, "YYXYYXYY"),
    (-83615264, "YYXYYYXX"),
    (-222954960, "YYXYYYXY"),
    (55731072, "YYXYYYYX"),
    (-12096, "YYXYYYYY"),
    (1464, "YYYXXXXX"),
    (-16722105, "YYYXXXXY"),
    (66892439, "YYYXXXYX"),
    (-83606208, "YYYXXXYY"),
    (-83613265, "YYYXXYXX"),
    (122624456, "YYYXXYXY"),
    (-55740216, "YYYXXYYX"),
    (-336, "YYYXXYYY"),
    (33448919, "YYYXYXXX"),
    (-22289672, "YYYXYXXY"),
    (-100329528, "YYYXYXYX"),
    (-222952464, "YYYXYXYY"),
    (139355808, "YYYXYYXX"),
    (222956976, "YYYXYYXY"),
    (10224, "YYYXYYYX"),
    (20160, "YYYXYYYY"),
    (-1497, "YYYYXXXX"),
    (16719408, "YYYYXXXY"),
    (22296376, "YYYYXXYX"),
    (55738368, "YYYYXXYY"),
    (-39023104, "YYYYXYXX"),
    (-2256, "YYYYXYXY"),
    (-55746912, "YYYYXYYX"),
    (-20160, "YYYYXYYY"),
    (1464, "YYYYYXXX"),
    (-22294896, "YYYYYXXY"),
    (22299216, "YYYYYXYX"),
    (12096, "YYYYYXYY"),
    (-720, "YYYYYYXX"),
    (-4032, "YYYYYYXY"),
    (576, "YYYYYYYX")]

/-- The degree-`8` part `Φ_8` of the even rational associator. -/
noncomputable def phiDeg8 : F2 := ((1393459200 : ℕ) : ℚ)⁻¹ • ofInt numDeg8

/-- **`Φ_2` has denominators dividing `D(2)`.** -/
theorem natural_phiDeg2 : NaturalDeg 2 phiDeg2 :=
  natural_of_dvd (by norm_num) ⟨1, by rw [D_two]⟩ numDeg2

/-- **`Φ_4` has denominators dividing `D(4)`.** -/
theorem natural_phiDeg4 : NaturalDeg 4 phiDeg4 :=
  natural_of_dvd (by norm_num) ⟨1, by rw [D_four]⟩ numDeg4

/-- **`Φ_6` has denominators dividing `D(6)`.** -/
theorem natural_phiDeg6 : NaturalDeg 6 phiDeg6 :=
  natural_of_dvd (by norm_num) ⟨2, by rw [D_six]⟩ numDeg6

/-- **`Φ_8` has denominators dividing `D(8)`.** -/
theorem natural_phiDeg8 : NaturalDeg 8 phiDeg8 :=
  natural_of_dvd (by norm_num) ⟨1, by rw [D_eight]⟩ numDeg8

/-- The bound is attained in degree `8`: `D(8)` is exactly the common denominator of `Φ₈`. -/
theorem D_eight_eq_den : D 8 = 1393459200 := D_eight

end QOU.BraidsAndKnots.RationalAssociator.Natural
