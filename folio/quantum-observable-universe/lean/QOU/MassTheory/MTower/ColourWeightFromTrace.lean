import QOU.MassTheory.MTower.CableSymmetriserEq
import QOU.MassTheory.MTower.ColourWalkSortedWords
import HeckeTemperleyLieb.OcneanuExpectationHecke
import BraidKnotOctonion.LaurentHeckeMonodromy
import MathlibExt.QStep

/-!
# The colour weight `τ_k` from the Markov trace, and the colour cut on the Hecke tower

Pure algebra over a commutative ring; no measured value; no division. Owner, 2026-12-07:
"derive, dont assume". Follows `docs/audits/2026-12-07-mass-tower-colour-walk-and-cabled-cut.md`,
whose reading took two things as inputs: the colour weight `τ_k = [k+1]/[2]ᵏ` (the sorted-word law)
and a braided Markov tower with an Ocneanu expectation. Both are derived here.

**1. The symmetriser is a quasi-idempotent with an explicit scalar.**

* `mul_asc_of_absorbs`, `mul_sym_of_absorbs`: if `S · g_i = q · S` on the cable generators, then
  `S · Sym b k = c_k · S`, with `c_k = Π_{m<k} Σ_{j ≤ m+1} q^{2j}` (`symScalar`).
* `sym_mul_sym`: `Sym b k · Sym b k = c_k · Sym b k` (the scalar of `CableSymmetriser.sym_mul_self`,
  now explicit). `c_k = q^{k(k+1)/2} [k+1]!` (`symScalar_eq`).

**2. Its Markov trace is the sorted-word weight.**

* `tr_sym_conventionD`: if `[2] · z = q²` (convention D), then
  `[2]^{k+1} · tr(Sym b k) = [k+2] · c_k`.
  So the normalised projector `P = Sym/c_k` on `k+1` strands has `tr P = [k+2]/[2]^{k+1} = τ_{k+1}`.
* `tr_sym_sorted_words`: the same identity with `[k+2]` written as the sorted-word sum
  `Σ_{a+b=k+1} qᵃ q⁻ᵇ` (`ColourWalkSortedWords.bal_succ_eq_sum`). The colour weight is therefore
  the trace of the cable projector, not an input.

**3. The character and the antisymmetriser.**

* `tr_sym_hook_content`: at the `sl_N` parameter `[N] z = q^N`,
  `[N]^{k+1} tr(Sym)·Π_{c≤k}[c+1] = c_k·Π_{c≤k}[N+c]`: the trace of the normalised one-row
  projector is the hook-content (balanced Weyl-character) dimension of `Sym^{k+1}(ℂ^N)` over
  `[N]^{k+1}`. Matching this product to `WenzlWeightVanishing.schurPrincipal` for the one-row
  diagram (the `Q = q²` normalisation) is a rewrite of the hook-content product, not done here.
* The antisymmetriser is `Sym` at `−q⁻¹` (`alt_hqh`), so it absorbs every cable generator as
  `−q⁻¹` and the colour cut applies to it unchanged.
* `tr_alt_slN`: `[N]^k tr(Alt_k) = Π_{m<k} q̄^{m+1} [N−m−1]` for `k+1 ≤ N` strands;
  `tr_alt_rowCap`: it is `0` from `N+1` strands on (the row cap, from the Markov rule alone).
* `tr_singlet`: `N = 3`, three strands: `[3]² tr(Alt₂) = q̄³[2]`, and with `Alt₂² = c'·Alt₂`
  (`sym_mul_sym` at `−q̄`, `c' = q̄³[2][3]`) the singlet projector has trace `1/[3]³`.

**4. The concrete Hecke tower.**

* `hecke_colour_cable_cut`: the colour cut `tr(a P b) tr(P) = tr(a P) tr(P b)` on the
  Iwahori–Hecke colimit with **any** Markov trace family `U` (Ocneanu expectation
  `ocneanuExpectationHecke`, braided-tower instance `braidedTower_ocneanuMarkovTraceAt`).
* `laurent_colour_cable_cut`, `laurent_tr_sym`: on `LaurentHecke.tower`, the convention-D Ocneanu
  trace over `ℤ[q, q⁻¹, (q²+1)⁻¹]` (built, not assumed), both statements hold with no hypothesis.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.ColourWeightFromTrace

open QStep (qIntSym)

open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.OcneanuExpectationLadder
  QOU.MathlibExt.HeckeSandwichReduces QOU.MathlibExt.DisjointBlockTrace
  QOU.SchurWeyl.OcneanuExpectationHecke QOU.MassTheory.MTower.CableCut QOU.MassTheory.MTower.CableSymmetriser Finset

section Generic

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable {T : MarkovTrace R A}

/-- The scalar of the symmetriser: `c_k = Π_{m<k} Σ_{j ≤ m+1} q^{2j}`. -/
def symScalar (q : R) (k : ℕ) : R := ∏ m ∈ range k, ∑ j ∈ range (m + 2), q ^ (2 * j)

/-- An element absorbing the generators `b, …, b+j−1` absorbs `asc b j` as `qʲ`. -/
theorem mul_asc_of_absorbs (S : A) (q : R) (b : ℕ) :
    ∀ j, (∀ i, b ≤ i → i < b + j → S * T.g i = q • S) → S * asc T b j = q ^ j • S
  | 0, _ => by simp [asc]
  | j + 1, hS => by
    show S * (asc T b j * T.g (b + j)) = q ^ (j + 1) • S
    rw [← mul_assoc, mul_asc_of_absorbs S q b j (fun i h1 h2 => hS i h1 (by omega)),
      smul_mul_assoc, hS (b + j) (by omega) (by omega), smul_smul, pow_succ]

/-- An element absorbing the generators `b, …, b+k−1` absorbs `Sym b k` as `c_k`. -/
theorem mul_sym_of_absorbs (S : A) (q : R) :
    ∀ k b, (∀ i, b ≤ i → i < b + k → S * T.g i = q • S) → S * Sym T q b k = symScalar q k • S
  | 0, _, _ => by simp [CableSymmetriser.Sym, symScalar]
  | k + 1, b, hS => by
    show S * (Sym T q (b + 1) k * cosetSum T q b (k + 1)) = symScalar q (k + 1) • S
    rw [← mul_assoc, mul_sym_of_absorbs S q k (b + 1) (fun i h1 h2 => hS i (by omega) (by omega)),
      smul_mul_assoc, cosetSum, mul_sum]
    have : ∀ j ∈ range (k + 1 + 1), S * (q ^ j • asc T b j) = q ^ (2 * j) • S := by
      intro j hj
      rw [mul_smul_comm, mul_asc_of_absorbs S q b j
        (fun i h1 h2 => hS i h1 (by have := mem_range.1 hj; omega)), smul_smul, ← pow_add,
        two_mul]
    rw [sum_congr rfl this, ← sum_smul, smul_smul]
    simp only [symScalar, prod_range_succ]

/-- **The symmetriser is a quasi-idempotent with explicit scalar** `c_k`. -/
theorem sym_mul_sym [BraidedTower T] (q h : R) (hq : ∀ m, T.g m * T.g m = h • T.g m + 1)
    (hqh : q * h + 1 = q * q) (b k : ℕ) :
    Sym T q b k * Sym T q b k = symScalar q k • Sym T q b k :=
  mul_sym_of_absorbs _ q k b fun i h1 h2 => sym_mul_g q h hq hqh k b i h1 h2

/-- `q^n [n+1] = Σ_{j ≤ n} q^{2j}`. -/
theorem qpow_mul_qint (q qi : R) (hqq : q * qi = 1) :
    ∀ n, q ^ n * qIntSym q qi (n + 1) = ∑ j ∈ range (n + 1), q ^ (2 * j)
  | 0 => by simp [qIntSym]
  | n + 1 => by
    rw [qint_succ, sum_range_succ, ← qpow_mul_qint q qi hqq n]
    linear_combination q ^ n * qIntSym q qi (n + 1) * hqq

/-- `c_k = Π_{m<k} q^{m+1} [m+2]`, i.e. `q^{k(k+1)/2} [k+1]!`. -/
theorem symScalar_eq (q qi : R) (hqq : q * qi = 1) (k : ℕ) :
    symScalar q k = ∏ m ∈ range k, q ^ (m + 1) * qIntSym q qi (m + 2) :=
  prod_congr rfl fun m _ => (qpow_mul_qint q qi hqq (m + 1)).symm

/-- The arithmetic behind the trace: `[2] · Π_{m<k} q^{m+1}[m+3] = [k+2] · c_k`. -/
theorem qint_two_mul_prod (q qi : R) (hqq : q * qi = 1) :
    ∀ k, qIntSym q qi 2 * ∏ m ∈ range k, q ^ (m + 1) * qIntSym q qi (2 + m + 1)
      = qIntSym q qi (k + 2) * symScalar q k
  | 0 => by simp [symScalar]
  | k + 1 => by
    rw [prod_range_succ, ← mul_assoc, qint_two_mul_prod q qi hqq k,
      show symScalar q (k + 1) = symScalar q k * ∑ j ∈ range (k + 2), q ^ (2 * j) from
        prod_range_succ _ _, ← qpow_mul_qint q qi hqq (k + 1), show 2 + k + 1 = k + 1 + 2 by omega]
    ring

/-- **Derived colour weight.** Under convention D (`[2] · z = q²`), the Markov trace of the cable
symmetriser on `k+1` strands is `[2]^{k+1} tr(Sym) = [k+2] c_k`: with `P = Sym/c_k`,
`tr P = [k+2]/[2]^{k+1} = τ_{k+1}`. -/
theorem tr_sym_conventionD [BraidedTower T] (q qi h : R) (hqq : q * qi = 1)
    (hq : ∀ m, T.g m * T.g m = h • T.g m + 1) (hqh : q * h + 1 = q * q)
    (hz : qIntSym q qi 2 * T.z = q ^ 2) (b k : ℕ) :
    qIntSym q qi 2 ^ (k + 1) * T.tr (Sym T q b k) = qIntSym q qi (k + 2) * symScalar q k := by
  rw [pow_succ', mul_assoc, tr_sym_slN q qi h hqq hq hqh 2 hz b k, qint_two_mul_prod q qi hqq k]

/-- `[n+1]` is the sorted-word sum `Σ_{a+b=n} qᵃ q⁻ᵇ`. -/
theorem qint_eq_sortedSum (q qi : R) (n : ℕ) :
    qIntSym q qi (n + 1) = ColourWalkSortedWords.sortedSum q qi n := by
  calc qIntSym q qi (n + 1) = ∑ i ∈ range (n + 1), q ^ i * qi ^ (n - i) := by simp [qIntSym]
    _ = _ := by
      rw [ColourWalkSortedWords.sortedSum,
        Nat.sum_antidiagonal_eq_sum_range_succ_mk]

/-- **The colour weight is the trace of the cable projector.** Convention D and the sorted-word
form together: `[2]^{k+1} tr(Sym b k) = (Σ_{a+b=k+1} qᵃ q⁻ᵇ) · c_k`. Dividing by
`[2]^{k+1} c_k` gives `tr P = Σ_{a+b=k+1} αᵃ βᵇ = τ_{k+1}` (`ColourWalkSortedWords.tau_sorted_words`). -/
theorem tr_sym_sorted_words [BraidedTower T] (q qi h : R) (hqq : q * qi = 1)
    (hq : ∀ m, T.g m * T.g m = h • T.g m + 1) (hqh : q * h + 1 = q * q)
    (hz : qIntSym q qi 2 * T.z = q ^ 2) (b k : ℕ) :
    qIntSym q qi 2 ^ (k + 1) * T.tr (Sym T q b k)
      = ColourWalkSortedWords.sortedSum q qi (k + 1) * symScalar q k := by
  rw [tr_sym_conventionD q qi h hqq hq hqh hz, ← qint_eq_sortedSum]

/-- Convention D in the form `z (q² + 1) = q³` is `[2] z = q²`. -/
theorem conventionD_iff (q qi z : R) (hqq : q * qi = 1) :
    z * (q ^ 2 + 1) = q ^ 3 ↔ qIntSym q qi 2 * z = q ^ 2 := by
  have h2 : qIntSym q qi 2 = q + qi := QStep.qIntSym_two q qi
  rw [h2]
  constructor
  · intro h; linear_combination qi * h - (q * z - q ^ 2) * hqq
  · intro h; linear_combination q * h - z * hqq


/-! ### The character: hook-content form, and the antisymmetriser -/

/-- `[n+1] = q [n] + q̄ⁿ`. -/
theorem qint_succ' (q qi : R) (n : ℕ) : qIntSym q qi (n + 1) = q * qIntSym q qi n + qi ^ n := by
  unfold qIntSym
  rw [sum_range_succ', mul_sum, pow_zero, one_mul]
  congr 1
  refine sum_congr rfl fun i hi => ?_
  have := mem_range.1 hi
  rw [show n + 1 - 1 - (i + 1) = n - 1 - i by omega, pow_succ]
  ring

/-- `[M + m + 1] = q^M [m+1] + q̄^{m+1} [M]`. -/
theorem qint_add (q qi : R) (M : ℕ) :
    ∀ m, qIntSym q qi (M + m + 1) = q ^ M * qIntSym q qi (m + 1) + qi ^ (m + 1) * qIntSym q qi M
  | 0 => by rw [qint_succ]; simp [qIntSym]
  | m + 1 => by
    rw [show M + (m + 1) + 1 = (M + m + 1) + 1 by omega, qint_succ, qint_add q qi M m,
      qint_succ q qi (m + 1)]
    ring

/-- `q^{m+1} q̄ Σ_{j ≤ m} q̄^{2j} = [m+1]`. -/
theorem qpow_qi_sum (q qi : R) (hqq : q * qi = 1) :
    ∀ m, q ^ (m + 1) * qi * ∑ j ∈ range (m + 1), qi ^ (2 * j) = qIntSym q qi (m + 1)
  | 0 => by simp [qIntSym, hqq]
  | m + 1 => by
    rw [sum_range_succ, qint_succ', ← qpow_qi_sum q qi hqq m]
    have e : q ^ (m + 1 + 1) * qi * qi ^ (2 * (m + 1)) = qi ^ (m + 1) := by
      have : q ^ (m + 1 + 1) * qi ^ (m + 1 + 1) = 1 := by rw [← mul_pow, hqq, one_pow]
      linear_combination qi ^ (m + 1) * this
    linear_combination e

/-- **The one-row character (hook-content form).** At the `sl_N` parameter `[N] z = q^N`, the
cable symmetriser on `k+1` strands has `[N]^{k+1} tr(Sym)·Π_{c ≤ k}[c+1] = c_k·Π_{c ≤ k}[N+c]`.
So `tr(Sym/c_k) = (Π_{cells} [N + content]/[hook]) / [N]^{k+1}`: the balanced quantum dimension of
`Sym^{k+1}(ℂ^N)` (contents `0 … k`, hooks `k+1 … 1`), divided by `[N]^{k+1}`. -/
theorem tr_sym_hook_content [BraidedTower T] (q qi h : R) (hqq : q * qi = 1)
    (hq : ∀ m, T.g m * T.g m = h • T.g m + 1) (hqh : q * h + 1 = q * q) (N : ℕ)
    (hz : qIntSym q qi N * T.z = q ^ N) (b k : ℕ) :
    qIntSym q qi N ^ (k + 1) * T.tr (Sym T q b k) * ∏ c ∈ range (k + 1), qIntSym q qi (c + 1)
      = symScalar q k * ∏ c ∈ range (k + 1), qIntSym q qi (N + c) := by
  have h0 := tr_sym_slN q qi h hqq hq hqh N hz b k
  rw [symScalar_eq q qi hqq, prod_range_succ', prod_range_succ' (fun c => qIntSym q qi (N + c))]
  have h1 : qIntSym q qi (0 + 1) = 1 := by simp [qIntSym]
  rw [h1, add_zero, prod_mul_distrib] at *
  have e1 : ∀ m ∈ range k, qIntSym q qi (N + m + 1) = qIntSym q qi (N + (m + 1)) := fun m _ => by
    rw [add_assoc]
  rw [prod_congr rfl e1] at h0
  have e2 : ∀ m ∈ range k, qIntSym q qi (m + 1 + 1) = qIntSym q qi (m + 2) := fun _ _ => rfl
  rw [prod_congr rfl e2]
  rw [pow_succ]
  linear_combination (qIntSym q qi N * ∏ m ∈ range k, qIntSym q qi (m + 2)) * h0

/-- One factor of the antisymmetriser trace: `[N]·(1 − z q̄ Σ_{j≤m} q̄^{2j}) = q̄^{m+1} [M]` when
`N = M + m + 1`. -/
theorem alt_step (q qi z : R) (hqq : q * qi = 1) (M m : ℕ)
    (hz : qIntSym q qi (M + m + 1) * z = q ^ (M + m + 1)) :
    qIntSym q qi (M + m + 1) * (1 + z * (-qi) * ∑ j ∈ range (m + 1), (-qi) ^ (2 * j))
      = qi ^ (m + 1) * qIntSym q qi M := by
  have hs : ∑ j ∈ range (m + 1), (-qi) ^ (2 * j) = ∑ j ∈ range (m + 1), qi ^ (2 * j) :=
    sum_congr rfl fun j _ => by rw [pow_mul, pow_mul, neg_sq]
  rw [hs, qint_add q qi M m, ← qpow_qi_sum q qi hqq m]
  have hz' := hz
  rw [qint_add q qi M m, ← qpow_qi_sum q qi hqq m] at hz'
  linear_combination (-(qi * ∑ j ∈ range (m + 1), qi ^ (2 * j))) * hz'
    + 0 * hqq

/-- The antisymmetriser is the symmetriser at `−q̄`: it absorbs every cable generator as `−q⁻¹`
(the Hecke relation with `h = q − q̄` gives `(−q̄) h + 1 = (−q̄)²`). -/
theorem alt_hqh (q qi : R) (hqq : q * qi = 1) : -qi * (q - qi) + 1 = -qi * -qi := by
  linear_combination -hqq

/-- **The antisymmetriser at the `sl_N` parameter.** For `k ≤ N − 1` generators
(`k + 1 ≤ N` strands), `[N]^k tr(Alt_k) = Π_{m<k} q̄^{m+1}[N−m−1]`. -/
theorem tr_alt_slN [BraidedTower T] (q qi : R) (hqq : q * qi = 1)
    (hq : ∀ m, T.g m * T.g m = (q - qi) • T.g m + 1) (N : ℕ) (hz : qIntSym q qi N * T.z = q ^ N)
    (b k : ℕ) (hk : k + 1 ≤ N) :
    qIntSym q qi N ^ k * T.tr (Sym T (-qi) b k) = ∏ m ∈ range k, qi ^ (m + 1) * qIntSym q qi (N - m - 1) := by
  rw [tr_sym (-qi) (q - qi) hq (alt_hqh q qi hqq), ← card_range k, ← prod_const, card_range,
    ← prod_mul_distrib]
  refine prod_congr rfl fun m hm => ?_
  have := mem_range.1 hm
  obtain ⟨M, rfl⟩ : ∃ M, N = M + m + 1 := ⟨N - m - 1, by omega⟩
  rw [show M + m + 1 - m - 1 = M by omega]
  exact alt_step q qi T.z hqq M m hz

/-- **The row cap, derived from the Markov rule.** At the `sl_N` parameter the antisymmetriser on
`N + 1` or more strands has trace zero (`[N]^k tr(Alt_k) = 0` for `k ≥ N`). -/
theorem tr_alt_rowCap [BraidedTower T] (q qi : R) (hqq : q * qi = 1)
    (hq : ∀ m, T.g m * T.g m = (q - qi) • T.g m + 1) (N : ℕ) (hN : 1 ≤ N)
    (hz : qIntSym q qi N * T.z = q ^ N) (b k : ℕ) (hk : N ≤ k) :
    qIntSym q qi N ^ k * T.tr (Sym T (-qi) b k) = 0 := by
  rw [tr_sym (-qi) (q - qi) hq (alt_hqh q qi hqq), ← card_range k, ← prod_const, card_range,
    ← prod_mul_distrib]
  apply prod_eq_zero (mem_range.2 (show N - 1 < k by omega))
  obtain ⟨M, hM⟩ : ∃ M, N = M + (N - 1) + 1 := ⟨0, by omega⟩
  have := alt_step q qi T.z hqq 0 (N - 1) (by rw [← show N = 0 + (N - 1) + 1 by omega]; exact hz)
  rw [show 0 + (N - 1) + 1 = N by omega] at this
  rw [this]
  simp [qIntSym]

/-- **The colour singlet** (`N = 3`, three strands, `k = 2`): `[3]² tr(Alt₂) = q̄³ [2]`, and
`Alt₂² = c'·Alt₂` with `c' = symScalar (−q̄) 2`. -/
theorem tr_singlet (q qi : R) (hqq : q * qi = 1) [BraidedTower T]
    (hq : ∀ m, T.g m * T.g m = (q - qi) • T.g m + 1) (hz : qIntSym q qi 3 * T.z = q ^ 3) (b : ℕ) :
    qIntSym q qi 3 ^ 2 * T.tr (Sym T (-qi) b 2) = qi ^ 3 * qIntSym q qi 2 := by
  rw [tr_alt_slN q qi hqq hq 3 hz b 2 (by norm_num)]
  simp [prod_range_succ, qIntSym, sum_range_succ]
  ring

end Generic

/-! ## The Iwahori–Hecke tower -/

section Hecke

open QOU.SchurWeyl.HeckeColimitFamilyTrace QOU.SchurWeyl HeckeColimit

variable {K : Type*} [CommRing K] {q qi z : K}

theorem hecke_quad (U : HeckeCoset.MarkovTraceFamily K q qi z) (hqi : q * qi = 1) (m : ℕ) :
    (ocneanuMarkovTraceAt U hqi).g m * (ocneanuMarkovTraceAt U hqi).g m
      = (q - qi) • (ocneanuMarkovTraceAt U hqi).g m + 1 := by
  have h := gLim_quadratic K q qi m
  rw [hqi, one_smul] at h
  exact h

theorem hecke_hqh (hqi : q * qi = 1) : q * (q - qi) + 1 = q * q := by
  linear_combination -hqi

/-- **The colour cut on the Iwahori–Hecke tower**, for every Markov trace family `U`: the Ocneanu
expectation and the braided-tower structure are the corpus constructions, not hypotheses. -/
theorem hecke_colour_cable_cut (U : HeckeCoset.MarkovTraceFamily K q qi z) (hqi : q * qi = 1)
    (b k j : ℕ) (a : HeckeLim K q qi) (ha : a ∈ shiftedUpTo (ocneanuMarkovTraceAt U hqi) 0 (b + k))
    (c : HeckeLim K q qi)
    (hc : c ∈ shiftedUpTo (ocneanuMarkovTraceAt U hqi) b (b + k + j)) :
    (ocneanuMarkovTraceAt U hqi).tr (a * Sym (ocneanuMarkovTraceAt U hqi) q b (k + 1) * c) *
        (ocneanuMarkovTraceAt U hqi).tr (Sym (ocneanuMarkovTraceAt U hqi) q b (k + 1))
      = (ocneanuMarkovTraceAt U hqi).tr (a * Sym (ocneanuMarkovTraceAt U hqi) q b (k + 1)) *
        (ocneanuMarkovTraceAt U hqi).tr (Sym (ocneanuMarkovTraceAt U hqi) q b (k + 1) * c) :=
  colour_cable_cut (ocneanuExpectationHecke U hqi) q (q - qi) (hecke_quad U hqi) (hecke_hqh hqi)
    b k j a ha c hc

/-- **The derived colour weight on the Iwahori–Hecke tower**, for any family at a convention-D
parameter. -/
theorem hecke_tr_sym (U : HeckeCoset.MarkovTraceFamily K q qi z) (hqi : q * qi = 1)
    (hz : z * (q ^ 2 + 1) = q ^ 3) (b k : ℕ) :
    qIntSym q qi 2 ^ (k + 1) * (ocneanuMarkovTraceAt U hqi).tr (Sym (ocneanuMarkovTraceAt U hqi) q b k)
      = qIntSym q qi (k + 2) * symScalar q k :=
  tr_sym_conventionD q qi (q - qi) hqi (hecke_quad U hqi) (hecke_hqh hqi)
    ((conventionD_iff q qi z hqi).1 hz) b k

end Hecke

/-! ## The constructed convention-D tower: no hypotheses -/

section Laurent

open QOU.Mass.LaurentHecke

theorem zD_conventionD : zD * ((qU : R) ^ 2 + 1) = (qU : R) ^ 3 := by
  apply φ_injective
  rw [map_mul, φ_zD, map_add, map_pow, map_one, map_pow, div_mul_cancel₀ _ qK_sq_add_one_ne_zero]

/-- **The colour cut on the constructed convention-D Hecke tower over `ℤ[q, q⁻¹, (q²+1)⁻¹]`.**
No hypothesis: the trace, the expectation and the relations are all built. -/
theorem laurent_colour_cable_cut (b k j : ℕ) (a : A) (ha : a ∈ shiftedUpTo tower 0 (b + k))
    (c : A) (hc : c ∈ shiftedUpTo tower b (b + k + j)) :
    tower.tr (a * Sym tower (qU : R) b (k + 1) * c) * tower.tr (Sym tower (qU : R) b (k + 1))
      = tower.tr (a * Sym tower (qU : R) b (k + 1)) * tower.tr (Sym tower (qU : R) b (k + 1) * c) :=
  hecke_colour_cable_cut traceR q_mul_qinv b k j a ha c hc

/-- **The colour weight on the constructed tower, with no hypothesis:**
`[2]^{k+1} tr(Sym b k) = [k+2] c_k`. -/
theorem laurent_tr_sym (b k : ℕ) :
    qIntSym (qU : R) ((qU⁻¹ : Rˣ) : R) 2 ^ (k + 1) * tower.tr (Sym tower (qU : R) b k)
      = qIntSym (qU : R) ((qU⁻¹ : Rˣ) : R) (k + 2) * symScalar (qU : R) k :=
  hecke_tr_sym traceR q_mul_qinv zD_conventionD b k

end Laurent

end QOU.MassTheory.MTower.ColourWeightFromTrace
