/-
  N46 as co-amenability, stated for any generating object of any rigid braided category.

  Owner, 2026-12-13: "try to work on braided monoidal for many... it is clearer/cleaner".

  Setting. Let `X` be an object of a rigid braided monoidal category, linear over a field, and
  let `F` be a fibre functor (a faithful monoidal functor to finite-dimensional vector spaces) of
  rank `n = dim F(X)`. Only two integer data of the category are used:

  * the invariant counts `m k = dim Hom(𝟙, X^{⊗pk})`, with a period `p ≥ 1` (`p = 2` for the
    Temperley–Lieb generator `V`, `p = 3` for a colour object `W` with `Λ³W ≅ 𝟙`, `p = 1` for a
    trivalent generator);
  * an integer `d` with `m k ≤ d^{pk}` and `d^{pk} ≤ P(k)·m k` for a polynomial `P`
    (`FPdimData`). This is the limit-free statement that the Frobenius–Perron dimension of `X`
    is `d` (EGNO §3.3: FPdim is the growth rate of the tensor powers).

  Faithfulness gives `m k ≤ n^{pk}` (`InvariantsFit`): the invariants of `X^{⊗pk}` embed in
  `F(X)^{⊗pk}`. Co-amenability of `F` in Kesten's form (Kyed 2008, Thm 4.3–4.4) is the reverse
  comparison up to a polynomial: `n^{pk} ≤ C(k+1)^e·m k` (`Coamenable`).

  Results, over `ℕ`, with no `q`, no reals and no C*-algebras:

  * `le_rank_of_FPdim`: `d ≤ n` always (FPdim never exceeds the fibre rank);
  * `coamenable_iff_eq_FPdim`: `F` is co-amenable iff `n = d`, i.e. iff `F` preserves FPdim.
    One theorem for every category and every generator;
  * `tl_coamenable_iff_eq_two`: the Temperley–Lieb instance (`p = 2`, `m = Cat_k`, `d = 2`) is
    N46 (rank 2);
  * `adjoint_coamenable_iff`: a rank-`n` TL fibre restricts to rank `n² − 1` on `V₂`, the
    generator of the even part `SO(3)_q`; co-amenability there (with `FPdim V₂ = 3`) holds iff
    `n = 2`. So the rank-3 Morrison–Peters–Snyder survivor is the adjoint shadow of rank 2, not
    a rival rank;
  * `survivor_rank`: in any category whose generator has FPdim `d` (3 for `SO(3)_q`, 7 for
    `(G₂)_q`), co-amenability forces rank `d`. It never chooses between categories.

  So co-amenability turns N46 into "the fibre functor preserves FPdim", and the number 2 comes
  from the category (Temperley–Lieb, whose generator has FPdim 2), not from the functor. The
  Morrison–Peters–Snyder list does not narrow the TL rank: each of its categories has its own
  forced rank.

  Formalised inputs (owner, 2026-12-13: "formalize and elan prove"):
  * `so3Hom`: `dim Hom(𝟙, V₂^{⊗k})` from the spin fusion rule (Riordan numbers), with
    `so3Hom k ≤ 3^k` and `9^k ≤ 4(k+1)⁴·so3Hom (2k)` proved (`so3_FPdim`), so
    `adjoint_coamenable_iff_two` (co-amenable on `V₂` ⇔ `n = 2`) has no hypothesis on the counts;
  * `g2Hom`: `dim Hom(𝟙, V₇^{⊗k})` for the 7-dimensional `(G₂)_q` object, from its fusion graph
    (`g2Nbrs`), with `g2Hom (2k) ≤ 49^k` and `49^k ≤ (k+1)^16·g2Hom (2k)` proved (`g2_FPdim`,
    via the Weyl dimension `g2Dim` as a 7-eigenvector of the graph), so `g2_coamenable_iff`
    (co-amenable on `V₇` ⇔ `n = 7`) has no hypothesis on the counts;
  * `pieriCount`: sl₃ invariant counts from the Pieri rule; `colour_not_selfDual`,
    `colour_volume`, `adjoint_trivalent_two` (the adjoint has `dim Hom(𝟙, 8^{⊗3}) = 2`).

  Status: co-amenability is a premise (no instance), as in PR 14108. Still hypotheses, cited:
  the fusion rules of `SO(3)_q` and `(G₂)_q` and the sl₃ Pieri rule themselves (taken as
  definitions), and `W ⊗ W̄ ≅ 𝟙 ⊕ 8` with additivity of `Hom(𝟙, –)`.
  -- Ref: [kyed2008-l2-betti-coamenable] https://arxiv.org/abs/0704.1582 Thm 4.3, 4.4.
  -- Ref: [neshveyev-tuset2014-cqg] Compact quantum groups and their representation categories,
  --   §2.7 (co-amenability and the dimension function).
  -- Ref: [egno2015] Tensor categories, §3.3 (Frobenius–Perron dimension).
  -- Ref: [bichon2003] fibre functors of every rank n ≥ 2 on Temperley–Lieb.
  -- Ref: [morrison-peters-snyder2017] https://arxiv.org/abs/1501.06869 (trivalent categories).
-/
import QOU.BraidsAndKnots.FibreRankGrowth
import Mathlib.Combinatorics.Enumerative.Catalan.Basic
import Mathlib.Data.Nat.Choose.Bounds
import Mathlib.Data.Nat.Choose.Central

namespace QOU.BraidsAndKnots.FibreCoamenabilityBraided

open QOU.BraidsAndKnots.FibreRankGrowth

/-- **FPdim of the generator is `d`**, without limits: the invariant counts `m k` of
`X^{⊗pk}` lie between `d^{pk}` divided by a polynomial and `d^{pk}`. -/
structure FPdimData (p d : ℕ) (m : ℕ → ℕ) : Prop where
  upper : ∀ k, m k ≤ d ^ (p * k)
  lower : ∃ C e : ℕ, ∀ k, d ^ (p * k) ≤ C * (k + 1) ^ e * m k

/-- A faithful fibre functor of rank `n`: the invariants embed in `F(X)^{⊗pk}`. -/
def InvariantsFit (p n : ℕ) (m : ℕ → ℕ) : Prop :=
  ∀ k, m k ≤ n ^ (p * k)

/-- **Kesten co-amenability** of a fibre functor of rank `n`: `n^{pk}` is at most a polynomial
in `k` times the invariant count. -/
def Coamenable (p n : ℕ) (m : ℕ → ℕ) : Prop :=
  ∃ C e : ℕ, ∀ k, n ^ (p * k) ≤ C * (k + 1) ^ e * m k

/-- Bernoulli over `ℕ`: `a^{n+1} + (n+1)·a^n ≤ (a+1)^{n+1}`. -/
theorem bernoulli_nat (a n : ℕ) : a ^ (n + 1) + (n + 1) * a ^ n ≤ (a + 1) ^ (n + 1) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have e1 : (a + 1) ^ (n + 2) = (a + 1) ^ (n + 1) * (a + 1) := pow_succ _ _
    have e2 : a ^ (n + 2) = a ^ (n + 1) * a := pow_succ _ _
    have e3 : a ^ (n + 1) = a ^ n * a := pow_succ _ _
    rw [e1, e2]
    calc a ^ (n + 1) * a + (n + 1 + 1) * a ^ (n + 1)
        ≤ (a ^ (n + 1) + (n + 1) * a ^ n) * (a + 1) := by rw [e3]; nlinarith [Nat.zero_le (a ^ n)]
      _ ≤ (a + 1) ^ (n + 1) * (a + 1) := Nat.mul_le_mul_right _ ih

/-- `2·a^a ≤ (a+1)^a` for `a ≥ 1`. -/
theorem two_mul_pow_self_le {a : ℕ} (ha : 1 ≤ a) : 2 * a ^ a ≤ (a + 1) ^ a := by
  obtain ⟨b, rfl⟩ : ∃ b, a = b + 1 := ⟨a - 1, by omega⟩
  have h := bernoulli_nat (b + 1) b
  have : (b + 1) * (b + 1) ^ b = (b + 1) ^ (b + 1) := (pow_succ' _ _).symm
  omega

/-- **The exponential gap.** If `a < b` and `p ≥ 1`, no polynomial bound
`b^{pk} ≤ C(k+1)^e·a^{pk}` holds for every `k`. -/
theorem not_pow_le_poly_mul_pow {a b p : ℕ} (hab : a < b) (hp : 1 ≤ p) (C e : ℕ) :
    ¬ ∀ k, b ^ (p * k) ≤ C * (k + 1) ^ e * a ^ (p * k) := by
  intro h
  rcases Nat.eq_zero_or_pos a with rfl | ha
  · have h1 := h 1
    have hb : 0 < b ^ (p * 1) := Nat.pow_pos (by omega : 0 < b)
    rw [zero_pow (by omega)] at h1
    omega
  obtain ⟨j, hj⟩ := exists_poly_lt_two_pow (C * a ^ e) e
  have hk := h (a * j)
  -- polynomial side
  have hpoly : C * (a * j + 1) ^ e ≤ C * a ^ e * (j + 1) ^ e := by
    have : a * j + 1 ≤ a * (j + 1) := by nlinarith
    calc C * (a * j + 1) ^ e ≤ C * (a * (j + 1)) ^ e :=
          Nat.mul_le_mul_left _ (Nat.pow_le_pow_left this _)
      _ = C * a ^ e * (j + 1) ^ e := by rw [mul_pow]; ring
  -- exponential side: (a+1)^{p a j} ≥ 2^{pj} a^{p a j} ≥ 2^j a^{p a j}
  have hexp : 2 ^ j * a ^ (p * (a * j)) ≤ b ^ (p * (a * j)) := by
    have h1 : (a + 1) ^ (p * (a * j)) = ((a + 1) ^ a) ^ (p * j) := by
      rw [← pow_mul]; congr 1; ring
    have h2 : (2 * a ^ a) ^ (p * j) ≤ ((a + 1) ^ a) ^ (p * j) :=
      Nat.pow_le_pow_left (two_mul_pow_self_le ha) _
    have h3 : (2 * a ^ a) ^ (p * j) = 2 ^ (p * j) * a ^ (p * (a * j)) := by
      rw [mul_pow, ← pow_mul]; congr 2; ring
    have h4 : 2 ^ j ≤ 2 ^ (p * j) := Nat.pow_le_pow_right (by norm_num) (by nlinarith)
    have h5 : (a + 1) ^ (p * (a * j)) ≤ b ^ (p * (a * j)) := Nat.pow_le_pow_left hab _
    calc 2 ^ j * a ^ (p * (a * j)) ≤ 2 ^ (p * j) * a ^ (p * (a * j)) :=
          Nat.mul_le_mul_right _ h4
      _ = (2 * a ^ a) ^ (p * j) := h3.symm
      _ ≤ ((a + 1) ^ a) ^ (p * j) := h2
      _ = (a + 1) ^ (p * (a * j)) := h1.symm
      _ ≤ b ^ (p * (a * j)) := h5
  have hapos : 0 < a ^ (p * (a * j)) := Nat.pow_pos ha
  have hlt : C * a ^ e * (j + 1) ^ e * a ^ (p * (a * j)) < 2 ^ j * a ^ (p * (a * j)) :=
    Nat.mul_lt_mul_of_pos_right hj hapos
  have hle : C * (a * j + 1) ^ e * a ^ (p * (a * j)) ≤
      C * a ^ e * (j + 1) ^ e * a ^ (p * (a * j)) := Nat.mul_le_mul_right _ hpoly
  omega

/-- **FPdim never exceeds the fibre rank:** `d ≤ n`. -/
theorem le_rank_of_FPdim {p d n : ℕ} {m : ℕ → ℕ} (hp : 1 ≤ p) (hd : FPdimData p d m)
    (hfit : InvariantsFit p n m) : d ≤ n := by
  by_contra hlt
  push_neg at hlt
  obtain ⟨C, e, hC⟩ := hd.lower
  exact not_pow_le_poly_mul_pow hlt hp C e fun k =>
    (hC k).trans (Nat.mul_le_mul_left _ (hfit k))

/-- **Co-amenability is preservation of FPdim.** For any generator of any rigid braided
category, with FPdim `d`, a faithful fibre functor of rank `n` is co-amenable iff `n = d`. -/
theorem coamenable_iff_eq_FPdim {p d n : ℕ} {m : ℕ → ℕ} (hp : 1 ≤ p) (hd : FPdimData p d m)
    (hfit : InvariantsFit p n m) : Coamenable p n m ↔ n = d := by
  constructor
  · rintro ⟨C, e, hC⟩
    have h1 : d ≤ n := le_rank_of_FPdim hp hd hfit
    by_contra hne
    have hlt : d < n := lt_of_le_of_ne h1 (Ne.symm hne)
    exact not_pow_le_poly_mul_pow hlt hp C e fun k =>
      (hC k).trans (Nat.mul_le_mul_left _ (hd.upper k))
  · rintro rfl
    exact hd.lower

/-! ## Temperley–Lieb: N46 -/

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

/-- The Temperley–Lieb generator has FPdim 2: `Cat_k = dim Hom(𝟙, V^{⊗2k})` lies between
`4^k/(2(k+1)²)` and `4^k`. That `Cat_k` is the invariant count of `V^{⊗2k}` for `U_q(sl₂)` is
proved in `QOU.BraidsAndKnots.FibreCoamenabilityTL` (`tlHom_eq_catalan`, `tl_FPdim_rep`). -/
theorem tl_FPdim : FPdimData 2 2 catalan where
  upper k := by rw [pow_mul]; norm_num; exact catalan_le_four_pow k
  lower := ⟨2, 2, fun k => by rw [pow_mul]; norm_num; exact four_pow_le_catalan k⟩

/-- Every rank `n ≥ 2` fits the TL invariants (Bichon: all these fibre functors exist). -/
theorem tl_invariantsFit {n : ℕ} (hn : 2 ≤ n) : InvariantsFit 2 n catalan := fun k =>
  (tl_FPdim.upper k).trans (Nat.pow_le_pow_left hn _)

/-- **N46 as co-amenability.** A rank-`n` fibre functor on Temperley–Lieb (`n ≥ 2`) is
co-amenable iff `n = 2`. -/
theorem tl_coamenable_iff_eq_two {n : ℕ} (hn : 2 ≤ n) : Coamenable 2 n catalan ↔ n = 2 :=
  coamenable_iff_eq_FPdim (by norm_num) tl_FPdim (tl_invariantsFit hn)

/-- Rank 3 exists on TL (Bichon) and is not co-amenable. -/
theorem tl_three_not_coamenable : ¬ Coamenable 2 3 catalan := by
  rw [tl_coamenable_iff_eq_two (by norm_num)]; norm_num

/-! ## The rank-3 survivor is the adjoint shadow of rank 2 -/

/-- `n² − 1 = 3` only at `n = 2`. -/
theorem sq_sub_one_eq_three_iff (n : ℕ) : n ^ 2 - 1 = 3 ↔ n = 2 := by
  constructor
  · intro h
    have h4 : n ^ 2 = 4 := by have : 1 ≤ n ^ 2 := by
                                  rcases Nat.eq_zero_or_pos n with rfl | hp
                                  · simp at h
                                  · exact Nat.one_le_pow _ _ hp
                              omega
    have : n ≤ 2 := by nlinarith
    interval_cases n <;> simp_all
  · rintro rfl; norm_num

/-- **Restriction to the even part.** A rank-`n` TL fibre functor sends `V₂` (the generator of
`SO(3)_q ⊂ TL`) to a space of rank `n² − 1` (`V ⊗ V ≅ 𝟙 ⊕ V₂`). If the counts
`r k = dim Hom(𝟙, V₂^{⊗k})` have FPdim 3 (cited: Riordan-type growth `3^k`) and fit that
rank, then co-amenability on `SO(3)_q` holds iff `n = 2`. -/
theorem adjoint_coamenable_iff {n : ℕ} {r : ℕ → ℕ} (h3 : FPdimData 1 3 r)
    (hfit : InvariantsFit 1 (n ^ 2 - 1) r) : Coamenable 1 (n ^ 2 - 1) r ↔ n = 2 := by
  rw [coamenable_iff_eq_FPdim le_rfl h3 hfit, sq_sub_one_eq_three_iff]

/-! ## Morrison–Peters–Snyder survivors -/

/-- **Each survivor has its own forced rank.** In any category whose generator has FPdim `d`
(`SO(3)_q`: 3; `(G₂)_q`: 7), co-amenability of a faithful fibre functor forces rank `d`.
Co-amenability fixes the rank inside a category and never chooses the category. -/
theorem survivor_rank {d n : ℕ} {g : ℕ → ℕ} (hd : FPdimData 1 d g) (hfit : InvariantsFit 1 n g)
    (hc : Coamenable 1 n g) : n = d :=
  (coamenable_iff_eq_FPdim le_rfl hd hfit).mp hc


/-! ## `SO(3)_q` formalised: the counts of `V₂` from the spin fusion rule

`V_{2i} ⊗ V₂ ≅ V_{2i−2} ⊕ V_{2i} ⊕ V_{2i+2}` for `i ≥ 1`, and `V₀ ⊗ V₂ ≅ V₂` (Clebsch–Gordan,
valid in TL at generic `q`). `adjMult k i` is the multiplicity of `V_{2i}` in `V₂^{⊗k}`, and
`so3Hom k = adjMult k 0 = dim Hom(𝟙, V₂^{⊗k})` (the Riordan numbers 1, 0, 1, 1, 3, 6, 15, 36, …). -/

/-- Multiplicity of `V_{2i}` in `V₂^{⊗k}`, from the fusion rule. -/
def adjMult : ℕ → ℕ → ℕ
  | 0, i => if i = 0 then 1 else 0
  | k + 1, 0 => adjMult k 1
  | k + 1, i + 1 => adjMult k i + adjMult k (i + 1) + adjMult k (i + 2)

/-- `dim Hom(𝟙, V₂^{⊗k})`. -/
def so3Hom (k : ℕ) : ℕ := adjMult k 0

/-- The first values are the Riordan numbers. -/
theorem so3Hom_values :
    [so3Hom 0, so3Hom 1, so3Hom 2, so3Hom 3, so3Hom 4, so3Hom 5, so3Hom 6, so3Hom 7] =
      [1, 0, 1, 1, 3, 6, 15, 36] := by rfl

/-- Every multiplicity in `V₂^{⊗k}` is at most `3^k`. -/
theorem adjMult_le_three_pow (k : ℕ) : ∀ i, adjMult k i ≤ 3 ^ k := by
  induction k with
  | zero => intro i; unfold adjMult; split <;> simp
  | succ k ih =>
    intro i
    cases i with
    | zero =>
      show adjMult k 1 ≤ 3 ^ (k + 1)
      calc adjMult k 1 ≤ 3 ^ k := ih 1
        _ ≤ 3 ^ (k + 1) := Nat.pow_le_pow_right (by norm_num) (Nat.le_succ k)
    | succ i =>
      show adjMult k i + adjMult k (i + 1) + adjMult k (i + 2) ≤ 3 ^ (k + 1)
      have := ih i; have := ih (i + 1); have := ih (i + 2)
      rw [pow_succ]; omega

/-- The upper half of `FPdim V₂ = 3`, proved: `dim Hom(𝟙, V₂^{⊗k}) ≤ 3^k`. -/
theorem so3Hom_le (k : ℕ) : so3Hom k ≤ 3 ^ (1 * k) := by
  rw [one_mul]; exact adjMult_le_three_pow k 0

/-- **Co-amenability on `SO(3)_q` forces rank 2, with no hypothesis on the counts.** A rank-`n`
TL fibre functor (`n ≥ 2`) has rank `n² − 1` on `V₂`; if it is co-amenable there against the
formalised counts `so3Hom`, then `n = 2`. -/
theorem adjoint_coamenable_forces_two {n : ℕ} (hn : 2 ≤ n)
    (h : Coamenable 1 (n ^ 2 - 1) so3Hom) : n = 2 := by
  obtain ⟨C, e, hC⟩ := h
  have hle : n ^ 2 - 1 ≤ 3 := by
    by_contra hlt
    push_neg at hlt
    exact not_pow_le_poly_mul_pow hlt le_rfl C e fun k =>
      (hC k).trans (Nat.mul_le_mul_left _ (so3Hom_le k))
  have : n ^ 2 ≤ 4 := by omega
  have : n ≤ 2 := by nlinarith
  omega


/-! ### The lower bound: `dim Hom(𝟙, V₂^{⊗2k}) ≥ 9^k / 4(k+1)⁴`

Three steps, all over `ℕ`: the dimension identity `Σ_i (2i+1)·adjMult k i = 3^k`
(`V₂^{⊗k}` has dimension `3^k`); pigeonhole to one summand `V_{2i}` of multiplicity at least
`3^k/((k+1)(2k+1))`; and `Hom(𝟙, V₂^{⊗2k}) ⊇ Hom(V_{2i}, V₂^{⊗k})^{⊗2}`, i.e. walk
concatenation with the symmetry of the fusion graph (`V_{2i}` is self-dual). -/

/-- The fusion-graph neighbour sum of `V₂`: `(nb f) i = Σ_{j ~ i} f j`. -/
def nb (f : ℕ → ℕ) : ℕ → ℕ
  | 0 => f 1
  | i + 1 => f i + f (i + 1) + f (i + 2)

theorem adjMult_succ (k i : ℕ) : adjMult (k + 1) i = nb (adjMult k) i := by
  cases i <;> rfl

/-- `adjMult k i = 0` for `i > k`. -/
theorem adjMult_eq_zero (k : ℕ) : ∀ i, k < i → adjMult k i = 0 := by
  induction k with
  | zero => intro i hi; simp [adjMult, Nat.pos_iff_ne_zero.mp hi]
  | succ k ih =>
    intro i hi
    obtain ⟨j, rfl⟩ : ∃ j, i = j + 1 := ⟨i - 1, by omega⟩
    show adjMult k j + adjMult k (j + 1) + adjMult k (j + 2) = 0
    rw [ih j (by omega), ih (j + 1) (by omega), ih (j + 2) (by omega)]

/-- Weighted neighbour sum with boundary terms (dimensions `2i+1` of `V_{2i}`). -/
theorem weighted_nb (f : ℕ → ℕ) (m : ℕ) :
    ∑ i ∈ Finset.range (m + 2), (2 * i + 1) * nb f i =
      3 * ∑ i ∈ Finset.range (m + 1), (2 * i + 1) * f i +
        ((2 * m + 1) + (2 * m + 3)) * f (m + 1) + (2 * m + 3) * f (m + 2) := by
  induction m with
  | zero => simp [Finset.sum_range_succ, nb]; ring
  | succ m ih =>
    rw [Finset.sum_range_succ, ih, Finset.sum_range_succ (n := m + 1)]
    simp only [nb]
    ring

/-- **Dimension identity:** `Σ_{i ≤ k} (2i+1)·adjMult k i = 3^k`. -/
theorem dim_identity (k : ℕ) :
    ∑ i ∈ Finset.range (k + 1), (2 * i + 1) * adjMult k i = 3 ^ k := by
  induction k with
  | zero => simp [adjMult]
  | succ k ih =>
    have h := weighted_nb (adjMult k) k
    rw [adjMult_eq_zero k (k + 1) (by omega), adjMult_eq_zero k (k + 2) (by omega)] at h
    simp only [mul_zero, add_zero] at h
    rw [show ∑ i ∈ Finset.range (k + 1 + 1), (2 * i + 1) * adjMult (k + 1) i =
        ∑ i ∈ Finset.range (k + 2), (2 * i + 1) * nb (adjMult k) i from
        Finset.sum_congr rfl fun i _ => by rw [adjMult_succ], h, ih, pow_succ]
    ring

/-- **Pigeonhole:** some `V_{2i}` with `i ≤ k` has `3^k ≤ (k+1)(2k+1)·adjMult k i`. -/
theorem exists_large_mult (k : ℕ) :
    ∃ i, i < k + 1 ∧ 3 ^ k ≤ (k + 1) * (2 * k + 1) * adjMult k i := by
  have hsum : ∑ _i ∈ Finset.range (k + 1), 3 ^ k ≤
      ∑ i ∈ Finset.range (k + 1), (k + 1) * ((2 * i + 1) * adjMult k i) := by
    rw [← Finset.mul_sum, dim_identity, Finset.sum_const, Finset.card_range, smul_eq_mul]
  obtain ⟨i, hi, h⟩ := Finset.exists_le_of_sum_le ⟨0, by simp⟩ hsum
  rw [Finset.mem_range] at hi
  refine ⟨i, hi, h.trans ?_⟩
  have : 2 * i + 1 ≤ 2 * k + 1 := by omega
  calc (k + 1) * ((2 * i + 1) * adjMult k i) = (k + 1) * (2 * i + 1) * adjMult k i := by ring
    _ ≤ (k + 1) * (2 * k + 1) * adjMult k i :=
      Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ this)

/-- Walks on the `V₂` fusion graph: `walk a j i` paths from `V_{2j}` to `V_{2i}` in `a` steps. -/
def walk : ℕ → ℕ → ℕ → ℕ
  | 0, j, i => if i = j then 1 else 0
  | a + 1, j, i => nb (walk a j) i

theorem walk_zero_start (a i : ℕ) : walk a 0 i = adjMult a i := by
  induction a generalizing i with
  | zero => simp [walk, adjMult]
  | succ a ih =>
    show nb (walk a 0) i = adjMult (a + 1) i
    rw [adjMult_succ]; cases i <;> simp [nb, ih]

/-- The two neighbour sums commute (the fusion graph is undirected). -/
theorem nb_comm (Q : ℕ → ℕ → ℕ) (j i : ℕ) :
    nb (fun i' => nb (fun j' => Q j' i') j) i = nb (fun j' => nb (fun i' => Q j' i') i) j := by
  cases j <;> cases i <;> simp only [nb] <;> ring

/-- First-step recursion. -/
theorem walk_succ_first (a j i : ℕ) : walk (a + 1) j i = nb (fun j' => walk a j' i) j := by
  induction a generalizing i with
  | zero =>
    show nb (walk 0 j) i = nb (fun j' => walk 0 j' i) j
    cases j <;> cases i <;> simp only [nb, walk] <;> split_ifs <;> simp_all <;> omega
  | succ a ih =>
    show nb (walk (a + 1) j) i = nb (fun j' => walk (a + 1) j' i) j
    have : walk (a + 1) j = fun i' => nb (fun j' => walk a j' i') j := funext ih
    rw [this, nb_comm]
    rfl

/-- **Symmetry:** `walk a j i = walk a i j` (each `V_{2i}` is self-dual). -/
theorem walk_symm (a : ℕ) : ∀ j i, walk a j i = walk a i j := by
  induction a with
  | zero => intro j i; simp only [walk]; split_ifs <;> omega
  | succ a ih =>
    intro j i
    rw [walk_succ_first]
    show nb (fun j' => walk a j' i) j = nb (walk a i) j
    congr 1; funext j'; exact ih j' i

/-- **Concatenation:** `walk (a+b) j i ≥ walk a j l · walk b l i`. -/
theorem walk_concat (a l : ℕ) : ∀ b j i, walk a j l * walk b l i ≤ walk (a + b) j i := by
  intro b
  induction b with
  | zero =>
    intro j i
    simp only [walk, Nat.add_zero]
    split_ifs with h
    · subst h; simp
    · simp
  | succ b ih =>
    intro j i
    show walk a j l * nb (walk b l) i ≤ nb (walk (a + b) j) i
    cases i with
    | zero => exact ih j 1
    | succ i =>
      simp only [nb, Nat.mul_add]
      have := ih j i; have := ih j (i + 1); have := ih j (i + 2)
      omega

/-- `adjMult k i ^ 2 ≤ dim Hom(𝟙, V₂^{⊗2k})`. -/
theorem mult_sq_le (k i : ℕ) : adjMult k i ^ 2 ≤ so3Hom (2 * k) := by
  have h := walk_concat k i k 0 0
  rw [walk_symm k i 0, walk_zero_start, ← two_mul] at h
  unfold so3Hom
  rw [sq, ← walk_zero_start (2 * k) 0]
  exact h

/-- **Lower bound:** `9^k ≤ 4(k+1)⁴ · dim Hom(𝟙, V₂^{⊗2k})`. -/
theorem nine_pow_le (k : ℕ) : 9 ^ k ≤ 4 * (k + 1) ^ 4 * so3Hom (2 * k) := by
  obtain ⟨i, -, hi⟩ := exists_large_mult k
  have h2 : (3 ^ k) ^ 2 ≤ ((k + 1) * (2 * k + 1)) ^ 2 * adjMult k i ^ 2 := by
    rw [← mul_pow]; exact Nat.pow_le_pow_left hi 2
  have h3 : ((k + 1) * (2 * k + 1)) ^ 2 ≤ 4 * (k + 1) ^ 4 := by
    have : 2 * k + 1 ≤ 2 * (k + 1) := by omega
    calc ((k + 1) * (2 * k + 1)) ^ 2 ≤ ((k + 1) * (2 * (k + 1))) ^ 2 :=
          Nat.pow_le_pow_left (Nat.mul_le_mul_left _ this) 2
      _ = 4 * (k + 1) ^ 4 := by ring
  calc 9 ^ k = (3 ^ k) ^ 2 := by rw [← pow_mul, mul_comm, pow_mul]; norm_num
    _ ≤ ((k + 1) * (2 * k + 1)) ^ 2 * adjMult k i ^ 2 := h2
    _ ≤ 4 * (k + 1) ^ 4 * so3Hom (2 * k) :=
      Nat.mul_le_mul h3 (mult_sq_le k i)

/-- **FPdim `V₂ = 3`, proved:** the even counts lie between `9^k / 4(k+1)⁴` and `9^k`. -/
theorem so3_FPdim : FPdimData 2 3 (fun k => so3Hom (2 * k)) where
  upper k := by have := so3Hom_le (2 * k); rwa [one_mul] at this
  lower := ⟨4, 4, fun k => by
    rw [pow_mul]; norm_num; exact nine_pow_le k⟩

/-- **Co-amenability on `SO(3)_q` ⇔ rank 2, with no hypothesis.** A rank-`n` TL fibre functor
(`n ≥ 2`) has rank `n² − 1` on `V₂`; it is co-amenable there (against the formalised counts of
`V₂^{⊗2k}`) iff `n = 2`. -/
theorem adjoint_coamenable_iff_two {n : ℕ} (hn : 2 ≤ n) :
    Coamenable 2 (n ^ 2 - 1) (fun k => so3Hom (2 * k)) ↔ n = 2 := by
  have h3 : 3 ≤ n ^ 2 - 1 := by have : 4 ≤ n ^ 2 := by nlinarith
                                omega
  have hfit : InvariantsFit 2 (n ^ 2 - 1) (fun k => so3Hom (2 * k)) := fun k =>
    (so3_FPdim.upper k).trans (Nat.pow_le_pow_left h3 _)
  rw [coamenable_iff_eq_FPdim (by norm_num) so3_FPdim hfit, sq_sub_one_eq_three_iff]

/-! ## `(G₂)_q` formalised: the counts of the 7-dimensional object

`V_{(a,b)} ⊗ V₇` is the sum of `V_{(a,b)+μ}` over the seven weights `μ` of `V₇`
(`±(1,0)`, `±(2,−1)`, `±(1,−1)`, `0`) that stay dominant, the zero weight counting only when
`a ≥ 1` (Brauer–Klimyk for `G₂`, generic `q`). `g2Walk k j i` counts walks of length `k` on this
fusion graph, so `g2Hom k = dim Hom(𝟙, V₇^{⊗k})` (1, 0, 1, 1, 4, 10, 35, 120, …). The proof of
`FPdim V₇ = 7` repeats the `SO(3)_q` argument on a two-dimensional graph: the Weyl dimension
`g2Dim` (times 120) is a 7-eigenvector of the graph, pigeonhole gives one large multiplicity, and
walk concatenation with the symmetry of the graph squares it into `Hom(𝟙, V₇^{⊗2k})`. -/

section ListSums

variable {α : Type*}

theorem lsum_congr {L : List α} {f g : α → ℕ} (h : ∀ x ∈ L, f x = g x) :
    (L.map f).sum = (L.map g).sum := by
  induction L with
  | nil => rfl
  | cons x L ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [h x (by simp), ih fun y hy => h y (by simp [hy])]

theorem lsum_mono {L : List α} {f g : α → ℕ} (h : ∀ x, f x ≤ g x) :
    (L.map f).sum ≤ (L.map g).sum := by
  induction L with
  | nil => exact le_rfl
  | cons x L ih =>
    simp only [List.map_cons, List.sum_cons]
    exact Nat.add_le_add (h x) ih

theorem lsum_zero (L : List α) : (L.map fun _ => (0 : ℕ)).sum = 0 := by
  induction L with
  | nil => rfl
  | cons x L ih => simp only [List.map_cons, List.sum_cons, ih]

theorem lsum_add (L : List α) (f g : α → ℕ) :
    (L.map fun x => f x + g x).sum = (L.map f).sum + (L.map g).sum := by
  induction L with
  | nil => rfl
  | cons x L ih => simp only [List.map_cons, List.sum_cons, ih]; ring

theorem lsum_mul_left (L : List α) (c : ℕ) (f : α → ℕ) :
    (L.map fun x => c * f x).sum = c * (L.map f).sum := by
  induction L with
  | nil => simp
  | cons x L ih => simp only [List.map_cons, List.sum_cons, ih]; ring

theorem lsum_mul_right (L : List α) (c : ℕ) (f : α → ℕ) :
    (L.map fun x => f x * c).sum = (L.map f).sum * c := by
  induction L with
  | nil => simp
  | cons x L ih => simp only [List.map_cons, List.sum_cons, ih]; ring

theorem lsum_finset {ι : Type*} (L : List α) (s : Finset ι) (F : α → ι → ℕ) :
    (L.map fun x => ∑ i ∈ s, F x i).sum = ∑ i ∈ s, (L.map fun x => F x i).sum := by
  induction L with
  | nil => simp
  | cons x L ih => simp only [List.map_cons, List.sum_cons, ih, Finset.sum_add_distrib]

theorem lsum_comm (L M : List α) (F : α → α → ℕ) :
    (L.map fun x => (M.map fun y => F x y).sum).sum =
      (M.map fun y => (L.map fun x => F x y).sum).sum := by
  induction L with
  | nil => simp only [List.map_nil, List.sum_nil]; exact (lsum_zero M).symm
  | cons x L ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [ih, lsum_add]

theorem lsum_indicator [DecidableEq α] {L : List α} (hL : L.Nodup) (i : α) :
    (L.map fun v => if v = i then 1 else 0).sum = if i ∈ L then 1 else 0 := by
  induction L with
  | nil => simp
  | cons x L ih =>
    rw [List.nodup_cons] at hL
    simp only [List.map_cons, List.sum_cons, ih hL.2]
    by_cases hx : x = i
    · subst hx; simp [hL.1]
    · have : i ≠ x := fun h => hx h.symm
      simp [hx, this]

theorem lsum_le_length {L : List α} {f : α → ℕ} {B : ℕ} (h : ∀ x, f x ≤ B) :
    (L.map f).sum ≤ L.length * B := by
  induction L with
  | nil => simp
  | cons x L ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.succ_mul]
    have := h x
    omega

end ListSums

/-- The level `a + 2b`; one step on the `V₇` graph changes it by at most 1. -/
def lev (p : ℕ × ℕ) : ℕ := p.1 + 2 * p.2

/-- The neighbours of `V_{(a,b)}` in the `V₇` fusion graph. -/
def g2Nbrs (p : ℕ × ℕ) : List (ℕ × ℕ) :=
  (p.1 + 1, p.2) :: ((if 1 ≤ p.1 then [(p.1 - 1, p.2), (p.1 - 1, p.2 + 1), p] else []) ++
    (if 1 ≤ p.2 then [(p.1 + 2, p.2 - 1), (p.1 + 1, p.2 - 1)] else []) ++
    (if 2 ≤ p.1 then [(p.1 - 2, p.2 + 1)] else []))

/-- The neighbour sum of `V₇`. -/
def nb7 (f : ℕ × ℕ → ℕ) (p : ℕ × ℕ) : ℕ := ((g2Nbrs p).map f).sum

/-- `120 · dim V_{(a,b)}` (Weyl dimension formula for `G₂`). -/
def g2Dim (p : ℕ × ℕ) : ℕ :=
  (p.1 + 1) * (p.2 + 1) * (p.1 + p.2 + 2) * (p.1 + 2 * p.2 + 3) * (p.1 + 3 * p.2 + 4) *
    (2 * p.1 + 3 * p.2 + 5)

theorem g2Nbrs_lev {p q : ℕ × ℕ} (hq : q ∈ g2Nbrs p) : lev q ≤ lev p + 1 := by
  obtain ⟨a, b⟩ := p
  obtain ⟨c, d⟩ := q
  unfold g2Nbrs at hq
  simp only [lev]
  split_ifs at hq <;> simp [Prod.ext_iff] at hq <;> omega

theorem g2Nbrs_length (p : ℕ × ℕ) : (g2Nbrs p).length ≤ 7 := by
  unfold g2Nbrs; split_ifs <;> simp

theorem g2Nbrs_nodup (p : ℕ × ℕ) : (g2Nbrs p).Nodup := by
  obtain ⟨a, b⟩ := p
  unfold g2Nbrs
  split_ifs <;> simp [Prod.ext_iff] <;> omega

/-- Adjacency in the `V₇` graph, as linear arithmetic. -/
def g2Adj (p q : ℕ × ℕ) : Prop :=
  (q.1 = p.1 + 1 ∧ q.2 = p.2) ∨ (q.1 + 1 = p.1 ∧ q.2 = p.2) ∨
    (q.1 + 1 = p.1 ∧ q.2 = p.2 + 1) ∨ (1 ≤ p.1 ∧ q.1 = p.1 ∧ q.2 = p.2) ∨
    (q.1 = p.1 + 2 ∧ q.2 + 1 = p.2) ∨ (q.1 = p.1 + 1 ∧ q.2 + 1 = p.2) ∨
    (q.1 + 2 = p.1 ∧ q.2 = p.2 + 1)

set_option maxHeartbeats 4000000 in
/-- Membership in `g2Nbrs` is `g2Adj`. The case split is large, hence the heartbeat budget. -/
theorem mem_g2Nbrs {p q : ℕ × ℕ} : q ∈ g2Nbrs p ↔ g2Adj p q := by
  obtain ⟨a, b⟩ := p
  obtain ⟨c, d⟩ := q
  unfold g2Nbrs g2Adj
  split_ifs with h1 h2 h3 <;> dsimp only at * <;>
    simp only [List.mem_cons, List.mem_append, List.not_mem_nil, Prod.ext_iff, or_false,
      false_or, or_assoc] at * <;>
    constructor <;> intro h <;>
    rcases h with h | h | h | h | h | h | h <;>
    first | (left; omega) | (right; left; omega) | (iterate 2 right; left; omega) | (iterate 3 right; left; omega) | (iterate 4 right; left; omega) | (iterate 5 right; left; omega) | (iterate 6 right; omega) | (iterate 5 right; omega) | (iterate 4 right; omega) | (iterate 3 right; omega) | (iterate 2 right; omega) | (right; omega) | omega
/-- The `V₇` graph is undirected (every `G₂` irreducible is self-dual). -/
theorem g2Nbrs_symm {i j : ℕ × ℕ} : i ∈ g2Nbrs j ↔ j ∈ g2Nbrs i := by
  rw [mem_g2Nbrs, mem_g2Nbrs]
  obtain ⟨a, b⟩ := j
  obtain ⟨c, d⟩ := i
  unfold g2Adj
  constructor <;> intro h <;> rcases h with h | h | h | h | h | h | h <;>
    first | (left; omega) | (right; left; omega) | (iterate 2 right; left; omega) | (iterate 3 right; left; omega) | (iterate 4 right; left; omega) | (iterate 5 right; left; omega) | (iterate 6 right; omega) | (iterate 5 right; omega) | (iterate 4 right; omega) | (iterate 3 right; omega) | (iterate 2 right; omega) | (right; omega)

/-- **`g2Dim` is a 7-eigenvector of the graph** (`dim (V_λ ⊗ V₇) = 7 dim V_λ`). -/
theorem nb7_g2Dim (p : ℕ × ℕ) : nb7 g2Dim p = 7 * g2Dim p := by
  obtain ⟨a, b⟩ := p
  rcases a with _ | _ | a <;> rcases b with _ | b <;>
    simp [nb7, g2Nbrs, g2Dim] <;> ring

theorem nb7_congr {f g : ℕ × ℕ → ℕ} {p : ℕ × ℕ} (h : ∀ q ∈ g2Nbrs p, f q = g q) :
    nb7 f p = nb7 g p := lsum_congr h

theorem nb7_mono {f g : ℕ × ℕ → ℕ} {p : ℕ × ℕ} (h : ∀ q, f q ≤ g q) : nb7 f p ≤ nb7 g p :=
  lsum_mono h

theorem nb7_le {f : ℕ × ℕ → ℕ} {B : ℕ} (p : ℕ × ℕ) (h : ∀ q, f q ≤ B) : nb7 f p ≤ 7 * B :=
  (lsum_le_length h).trans (Nat.mul_le_mul_right _ (g2Nbrs_length p))

theorem nb7_mul_left (c : ℕ) (f : ℕ × ℕ → ℕ) (p : ℕ × ℕ) :
    nb7 (fun q => c * f q) p = c * nb7 f p := lsum_mul_left _ _ _

theorem nb7_mul_right (f : ℕ × ℕ → ℕ) (c : ℕ) (p : ℕ × ℕ) :
    nb7 (fun q => f q * c) p = nb7 f p * c := lsum_mul_right _ _ _

theorem nb7_comm (Q : ℕ × ℕ → ℕ × ℕ → ℕ) (i j : ℕ × ℕ) :
    nb7 (fun v => nb7 (fun w => Q v w) i) j = nb7 (fun w => nb7 (fun v => Q v w) j) i :=
  lsum_comm (g2Nbrs j) (g2Nbrs i) Q

/-- Walks on the `V₇` graph, by first step: `g2Walk k j i` paths from `V_j` to `V_i`. -/
def g2Walk : ℕ → ℕ × ℕ → ℕ × ℕ → ℕ
  | 0, j, i => if j = i then 1 else 0
  | k + 1, j, i => nb7 (fun v => g2Walk k v i) j

/-- `dim Hom(𝟙, V₇^{⊗k})`. -/
def g2Hom (k : ℕ) : ℕ := g2Walk k (0, 0) (0, 0)

/-- The first values. -/
theorem g2Hom_values : [g2Hom 0, g2Hom 1, g2Hom 2, g2Hom 3, g2Hom 4, g2Hom 5] =
    [1, 0, 1, 1, 4, 10] := by decide

/-- The upper half of `FPdim V₇ = 7`: every walk count is at most `7^k`. -/
theorem g2Walk_le : ∀ k j i, g2Walk k j i ≤ 7 ^ k := by
  intro k
  induction k with
  | zero => intro j i; simp only [g2Walk]; split_ifs <;> simp
  | succ k ih =>
    intro j i
    show nb7 (fun v => g2Walk k v i) j ≤ 7 ^ (k + 1)
    rw [pow_succ, mul_comm]
    exact nb7_le j fun v => ih v i

theorem g2Walk_eq_zero : ∀ k j i, lev j + k < lev i → g2Walk k j i = 0 := by
  intro k
  induction k with
  | zero =>
    intro j i h
    simp only [g2Walk]
    rw [if_neg]
    rintro rfl
    omega
  | succ k ih =>
    intro j i h
    show nb7 (fun v => g2Walk k v i) j = 0
    rw [nb7_congr (g := fun _ => 0)]
    · exact lsum_zero _
    · intro q hq
      exact ih q i (by have := g2Nbrs_lev hq; omega)

/-- The box `[0,N]²`, which holds every vertex of level at most `N`. -/
def g2Box (N : ℕ) : Finset (ℕ × ℕ) := Finset.range (N + 1) ×ˢ Finset.range (N + 1)

/-- Dimension-weighted walk sums over the box. -/
def g2Sum (N k : ℕ) (p : ℕ × ℕ) : ℕ := ∑ ν ∈ g2Box N, g2Walk k p ν * g2Dim ν

/-- **Dimension identity:** `Σ_ν g2Walk k p ν · g2Dim ν = 7^k · g2Dim p` once the box holds
every endpoint (`dim (V_p ⊗ V₇^{⊗k}) = 7^k dim V_p`). -/
theorem g2Sum_eq (N : ℕ) : ∀ k p, lev p + k ≤ N → g2Sum N k p = 7 ^ k * g2Dim p := by
  intro k
  induction k with
  | zero =>
    intro p hp
    simp only [g2Sum, g2Walk, ite_mul, one_mul, zero_mul, pow_zero]
    rw [Finset.sum_ite_eq, if_pos]
    obtain ⟨a, b⟩ := p
    simp only [g2Box, Finset.mem_product, Finset.mem_range]
    simp only [lev] at hp
    omega
  | succ k ih =>
    intro p hp
    have e1 : g2Sum N (k + 1) p = nb7 (fun v => g2Sum N k v) p := by
      simp only [g2Sum, g2Walk]
      unfold nb7
      rw [lsum_finset]
      apply Finset.sum_congr rfl
      intro ν _
      exact (lsum_mul_right (g2Nbrs p) (g2Dim ν) (fun v => g2Walk k v ν)).symm
    rw [e1, nb7_congr (g := fun v => 7 ^ k * g2Dim v), nb7_mul_left (7 ^ k) g2Dim p,
      nb7_g2Dim, pow_succ]
    · ring
    · intro q hq
      exact ih q (by have := g2Nbrs_lev hq; omega)

theorem g2Dim_le {k : ℕ} {ν : ℕ × ℕ} (h : ν ∈ g2Box k) : g2Dim ν ≤ 120 * (k + 1) ^ 6 := by
  obtain ⟨a, b⟩ := ν
  simp only [g2Box, Finset.mem_product, Finset.mem_range] at h
  obtain ⟨ha, hb⟩ := h
  have h1 : a + 1 ≤ k + 1 := by omega
  have h2 : b + 1 ≤ k + 1 := by omega
  have h3 : a + b + 2 ≤ 2 * (k + 1) := by omega
  have h4 : a + 2 * b + 3 ≤ 3 * (k + 1) := by omega
  have h5 : a + 3 * b + 4 ≤ 4 * (k + 1) := by omega
  have h6 : 2 * a + 3 * b + 5 ≤ 5 * (k + 1) := by omega
  calc g2Dim (a, b) =
        (a + 1) * (b + 1) * (a + b + 2) * (a + 2 * b + 3) * (a + 3 * b + 4) *
          (2 * a + 3 * b + 5) := rfl
    _ ≤ (k + 1) * (k + 1) * (2 * (k + 1)) * (3 * (k + 1)) * (4 * (k + 1)) * (5 * (k + 1)) := by
        gcongr
    _ = 120 * (k + 1) ^ 6 := by ring

/-- **Pigeonhole:** some `V_ν` in the box has `7^k ≤ (k+1)⁸ · mult(V_ν, V₇^{⊗k})`. -/
theorem g2_exists_large (k : ℕ) :
    ∃ ν ∈ g2Box k, 7 ^ k ≤ (k + 1) ^ 8 * g2Walk k (0, 0) ν := by
  have hS := g2Sum_eq k k (0, 0) (by simp [lev])
  have hD0 : g2Dim (0, 0) = 120 := by rfl
  have hc : (g2Box k).card = (k + 1) ^ 2 := by simp [g2Box, Finset.card_product, sq]
  have hsum : ∑ _ν ∈ g2Box k, 7 ^ k * 120 ≤
      ∑ ν ∈ g2Box k, (k + 1) ^ 2 * (g2Walk k (0, 0) ν * g2Dim ν) := by
    apply le_of_eq
    rw [Finset.sum_const, smul_eq_mul, hc, ← Finset.mul_sum]
    unfold g2Sum at hS
    rw [hS, hD0]
  obtain ⟨ν, hν, h⟩ := Finset.exists_le_of_sum_le ⟨(0, 0), by simp [g2Box]⟩ hsum
  refine ⟨ν, hν, ?_⟩
  have hb := g2Dim_le hν
  have : 7 ^ k * 120 ≤ ((k + 1) ^ 8 * g2Walk k (0, 0) ν) * 120 :=
    calc 7 ^ k * 120 ≤ (k + 1) ^ 2 * (g2Walk k (0, 0) ν * g2Dim ν) := h
      _ ≤ (k + 1) ^ 2 * (g2Walk k (0, 0) ν * (120 * (k + 1) ^ 6)) :=
        Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ hb)
      _ = ((k + 1) ^ 8 * g2Walk k (0, 0) ν) * 120 := by ring
  exact Nat.le_of_mul_le_mul_right this (by norm_num)

/-- **Concatenation:** `g2Walk (a+b) j i ≥ g2Walk a j l · g2Walk b l i`. -/
theorem g2Walk_concat (b : ℕ) (l i : ℕ × ℕ) :
    ∀ a j, g2Walk a j l * g2Walk b l i ≤ g2Walk (a + b) j i := by
  intro a
  induction a with
  | zero =>
    intro j
    simp only [g2Walk, Nat.zero_add]
    split_ifs with h
    · subst h; simp
    · simp
  | succ a ih =>
    intro j
    rw [show a + 1 + b = (a + b) + 1 by omega]
    show nb7 (fun v => g2Walk a v l) j * g2Walk b l i ≤ nb7 (fun v => g2Walk (a + b) v i) j
    rw [← nb7_mul_right]
    exact nb7_mono fun v => ih v

theorem g2Walk_one (j i : ℕ × ℕ) : g2Walk 1 j i = if i ∈ g2Nbrs j then 1 else 0 := by
  show ((g2Nbrs j).map fun v => if v = i then 1 else 0).sum = _
  convert lsum_indicator (g2Nbrs_nodup j) i

/-- Last-step recursion. -/
theorem g2Walk_succ_last : ∀ k j i, g2Walk (k + 1) j i = nb7 (fun v => g2Walk k j v) i := by
  intro k
  induction k with
  | zero =>
    intro j i
    rw [g2Walk_one]
    show _ = ((g2Nbrs i).map fun v => if j = v then 1 else 0).sum
    have : (fun v => if j = v then (1 : ℕ) else 0) = fun v => if v = j then 1 else 0 := by
      funext v; by_cases h : v = j
      · simp [h]
      · simp [h, Ne.symm h]
    rw [this, lsum_indicator (g2Nbrs_nodup i) j]
    by_cases h : i ∈ g2Nbrs j
    · rw [if_pos h, if_pos (g2Nbrs_symm.1 h)]
    · rw [if_neg h, if_neg (fun h' => h (g2Nbrs_symm.1 h'))]
  | succ k ih =>
    intro j i
    show nb7 (fun v => g2Walk (k + 1) v i) j = nb7 (fun v => g2Walk (k + 1) j v) i
    have h1 : (fun v => g2Walk (k + 1) v i) = fun v => nb7 (fun w => g2Walk k v w) i :=
      funext fun v => ih v i
    have h2 : (fun v => g2Walk (k + 1) j v) = fun w => nb7 (fun v => g2Walk k v w) j := rfl
    rw [h1, h2]
    exact nb7_comm (g2Walk k) i j

/-- **Symmetry:** `g2Walk k j i = g2Walk k i j`. -/
theorem g2Walk_symm : ∀ k j i, g2Walk k j i = g2Walk k i j := by
  intro k
  induction k with
  | zero =>
    intro j i
    simp only [g2Walk]
    by_cases h : j = i
    · subst h; rfl
    · rw [if_neg h, if_neg (fun h' => h h'.symm)]
  | succ k ih =>
    intro j i
    rw [g2Walk_succ_last k i j]
    show nb7 (fun v => g2Walk k v i) j = nb7 (fun v => g2Walk k i v) j
    congr 1
    funext v
    exact ih v i

theorem g2_mult_sq_le (k : ℕ) (ν : ℕ × ℕ) : g2Walk k (0, 0) ν ^ 2 ≤ g2Hom (2 * k) := by
  have h := g2Walk_concat k ν (0, 0) k (0, 0)
  rw [g2Walk_symm k ν (0, 0), ← two_mul] at h
  rw [sq]
  exact h

/-- **Lower bound:** `49^k ≤ (k+1)^16 · dim Hom(𝟙, V₇^{⊗2k})`. -/
theorem fortynine_pow_le (k : ℕ) : 49 ^ k ≤ (k + 1) ^ 16 * g2Hom (2 * k) := by
  obtain ⟨ν, -, h⟩ := g2_exists_large k
  calc 49 ^ k = (7 ^ k) ^ 2 := by rw [← pow_mul, mul_comm, pow_mul]; norm_num
    _ ≤ ((k + 1) ^ 8 * g2Walk k (0, 0) ν) ^ 2 := Nat.pow_le_pow_left h 2
    _ = (k + 1) ^ 16 * g2Walk k (0, 0) ν ^ 2 := by ring
    _ ≤ (k + 1) ^ 16 * g2Hom (2 * k) := Nat.mul_le_mul_left _ (g2_mult_sq_le k ν)

/-- **FPdim `V₇ = 7`, proved.** -/
theorem g2_FPdim : FPdimData 2 7 (fun k => g2Hom (2 * k)) where
  upper k := g2Walk_le (2 * k) (0, 0) (0, 0)
  lower := ⟨1, 16, fun k => by
    rw [pow_mul, one_mul]; norm_num; exact fortynine_pow_le k⟩

/-- **Co-amenability on `(G₂)_q` ⇔ rank 7, with no hypothesis on the counts.** A fibre functor
of rank `n ≥ 7` on the 7-dimensional generator is co-amenable iff `n = 7`. -/
theorem g2_coamenable_iff {n : ℕ} (hn : 7 ≤ n) :
    Coamenable 2 n (fun k => g2Hom (2 * k)) ↔ n = 7 := by
  have hfit : InvariantsFit 2 n (fun k => g2Hom (2 * k)) := fun k =>
    (g2_FPdim.upper k).trans (Nat.pow_le_pow_left hn _)
  rw [coamenable_iff_eq_FPdim (by norm_num) g2_FPdim hfit]

/-! ## Colour (B5) formalised: sl₃ invariant counts from the Pieri rule

Highest weights `(a, b)`; `W = (1,0)`, `W̄ = (0,1)`. Pieri rule (classical, and at generic `q`):
`V_{(a,b)} ⊗ W = V_{(a+1,b)} ⊕ V_{(a−1,b+1)} ⊕ V_{(a,b−1)}` (terms with a negative entry
dropped), and the dual rule for `W̄`. `pieriCount s p` counts the paths that a word `s` in
`W` (`true`) and `W̄` (`false`) takes from `p` back to `(0,0)`; from `(0,0)` it is
`dim Hom(𝟙, ⊗ s)`. -/

/-- One Pieri step by `W` (`true`) or `W̄` (`false`). -/
def pieriStep : Bool → ℕ × ℕ → List (ℕ × ℕ)
  | true, (a, b) =>
      [(a + 1, b)] ++ (if 0 < a then [(a - 1, b + 1)] else []) ++
        (if 0 < b then [(a, b - 1)] else [])
  | false, (a, b) =>
      [(a, b + 1)] ++ (if 0 < b then [(a + 1, b - 1)] else []) ++
        (if 0 < a then [(a - 1, b)] else [])

/-- Number of Pieri paths along the word `s` from `p` back to the trivial weight. -/
def pieriCount : List Bool → ℕ × ℕ → ℕ
  | [], p => if p = (0, 0) then 1 else 0
  | c :: s, p => ((pieriStep c p).map (pieriCount s)).sum

/-- `dim Hom(𝟙, W ⊗ W) = 0` while `dim Hom(𝟙, W ⊗ W̄) = 1`: `W` is not self-dual. -/
theorem colour_not_selfDual :
    pieriCount [true, true] (0, 0) = 0 ∧ pieriCount [true, false] (0, 0) = 1 := by
  constructor <;> rfl

/-- `dim Hom(𝟙, W^{⊗3}) = 1` (the volume form `Λ³W ≅ 𝟙`). -/
theorem colour_volume : pieriCount [true, true, true] (0, 0) = 1 := by rfl

/-- The walk counts of `(W ⊗ W̄)^{⊗j}` for `j = 1, 2, 3`. -/
theorem colour_adjoint_walks :
    pieriCount [true, false] (0, 0) = 1 ∧
    pieriCount [true, false, true, false] (0, 0) = 2 ∧
    pieriCount [true, false, true, false, true, false] (0, 0) = 6 := by
  refine ⟨rfl, rfl, rfl⟩

/-- **The adjoint `8` has a two-dimensional trivalent space.** With `W ⊗ W̄ ≅ 𝟙 ⊕ 8`, so that
`dim Hom(𝟙, (𝟙 ⊕ 8)^{⊗j}) = Σ_i C(j,i)·h_i` with `h_i = dim Hom(𝟙, 8^{⊗i})`, the walk counts
1, 2, 6 force `h₁ = 0`, `h₂ = 1` (self-dual) and `h₃ = 2`, above the Morrison–Peters–Snyder bound
`dim Hom(𝟙, X^{⊗3}) = 1`. So neither `W` (not self-dual) nor `8` meets their hypotheses. -/
theorem adjoint_trivalent_two {h₁ h₂ h₃ : ℕ}
    (e1 : pieriCount [true, false] (0, 0) = 1 + h₁)
    (e2 : pieriCount [true, false, true, false] (0, 0) = 1 + 2 * h₁ + h₂)
    (e3 : pieriCount [true, false, true, false, true, false] (0, 0) =
      1 + 3 * h₁ + 3 * h₂ + h₃) :
    h₁ = 0 ∧ h₂ = 1 ∧ h₃ = 2 := by
  obtain ⟨w1, w2, w3⟩ := colour_adjoint_walks
  omega

/-- Non-vacuity of the general theorem: the TL data satisfy every hypothesis at `n = 2`. -/
theorem tl_hypotheses_satisfiable :
    FPdimData 2 2 catalan ∧ InvariantsFit 2 2 catalan ∧ Coamenable 2 2 catalan :=
  ⟨tl_FPdim, tl_invariantsFit le_rfl, (tl_coamenable_iff_eq_two le_rfl).mpr rfl⟩

end QOU.BraidsAndKnots.FibreCoamenabilityBraided
