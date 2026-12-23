import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic

/-!
# Cited cluster-mutation and quantum-dilogarithm results (Goncharov–Kenyon, Fock–Goncharov, Keller)

Results ingested for the M_tower front F10 (F12, PR #10514), stated and, where algebraic, proved.

## Cited results and their status here

| claim node | statement | status |
|---|---|---|
| `arxiv-1107.5588v2#theorem:4.7` (Goncharov–Kenyon) | the spider move acts on face weights by the cluster mutation (39), preserving the product of face weights | product preservation proved (`spider_prod`); invariance of the partition function and uniqueness proved in `MathlibExt.DimerSpiderMove` (`spider_unique`) |
| `arxiv-math-0311245v7#lemma:3.9` (Fock–Goncharov), classical `A₂` | `x_{m−1}x_{m+1} = 1 + x_m` has period `h + 2 = 5` | proved (`a2_period_five`) |
| `arxiv-math-0311245v7#equation:51` | `Ψ_q(q²x) = (1+qx)Ψ_q(x)` (52) | finite form proved here (`psiTrunc_shift`); the infinite product, (52), (53) and the logarithm in `QCalculus.QExponential`, (54) in `QOU.Transcendental.QCalculus.QExponentialAsymptotics` |
| `arxiv-1102.4148v4#theorem:1.2` (Keller; Faddeev–Kashaev) | quantum pentagon `E(y₁)E(y₂) = E(y₂)E(q^{−1/2}y₁y₂)E(y₁)` | coefficient form **proved** for all `m, n` (`pentagon_coeff`); the passage from the operator identity to coefficients is described below, not formalised |

## Keller's pentagon in coefficients

Write `s = q^{1/2}`, `E(y) = Σₙ eₙ yⁿ`, `eₙ = sⁿ / Π_{j=1}^{n}(q^j − 1)` (Keller (1.1), after
`Π_{i<n}(qⁿ − q^i) = q^{n(n−1)/2} Π_{j≤n}(q^j − 1)`). For `y₁y₂ = q y₂y₁`,
`y₁^a y₂^b = q^{ab} y₂^b y₁^a` and `(y₁y₂)^c = q^{c(c+1)/2} y₂^c y₁^c`. Comparing the coefficient of
`y₂^m y₁^n` on the two sides of (1.3) and clearing `s^{m+n}` and `P_m P_n` gives

  `q^{mn} = Σ_c q^{C(c,2)} [m c]_q [n c]_q Π_{j=1}^{c}(q^j − 1)`,

the count of `m × n` matrices over `𝔽_q` by rank. `pentagon_coeff` proves it in any commutative ring
by induction on `m` (q-Pascal and the absorption identity `gauss_absorb`).

## Linkages

* **F10 S12.** The pentagon's premise `y₁y₂ = q y₂y₁` (`q ≠ 1`) fails for two adjacent Hecke
  letters under any character: `no_qWeyl_of_character` in
  `computations/probes/mtower/f10_suq2_haar.lean` (branch `claude/mtower-f10-suq2-haar`).
  So `pentagon_coeff` does not apply to adjacent Hecke letters.
* **Goncharov–Kenyon Prop. 4.9 / eq. (34)** and **Fock–Goncharov (51)** use the same `Ψ_q`; the
  quantum mutation is `Ad Ψ_q(X_k)`. GK Lemma 5.11 (Y–Δ = four mutations) is in
  `MathlibExt.Electrical.CitedStarTriangle`.
* **Erratum.** Fock–Goncharov p. 34 print `log Ψ_q(x) = L₂(x;q)` with
  `L₂(x;q) = Σ xⁿ/(n(qⁿ − q⁻ⁿ))`; the correct relation for that series is
  `log Ψ_q(x) = −L₂(−x;q)` (`fock-goncharov2009.errata[]`).

## References

* A. B. Goncharov, R. Kenyon, Ann. Sci. ÉNS 46 (2013), Thm. 4.7, eq. (39). [goncharov-kenyon2013]
* V. V. Fock, A. B. Goncharov, Ann. Sci. ÉNS 42 (2009), eqs. (51)–(52), Lemma 3.9.
  [fock-goncharov2009]
* B. Keller, *On cluster theory and quantum dilogarithm identities* (2011), Thm. 1.2, eq. (1.3).
  [keller2011]; proof in L. D. Faddeev, R. M. Kashaev, Mod. Phys. Lett. A 9 (1994).
  [faddeev_kashaev1994]
-/

namespace MathlibExt.CitedClusterDilog

open Finset

/-! ## Goncharov–Kenyon Thm. 4.7: the spider-move mutation -/

/-- GK eq. (39): `W′ = W⁻¹`, `W′ᵢ = Wᵢ(1+W)` (`i = 1, 3`), `W′ⱼ = Wⱼ(1+W⁻¹)⁻¹` (`j = 2, 4`),
over a commutative ring with `W` a unit (`(1+W⁻¹)⁻¹` is `Ring.inverse`).
Ref: [goncharov-kenyon2013] Theorem 4.7, eq. (39). Cited result: arxiv-1107.5588v2#theorem:4.7 -/
noncomputable def spider {K : Type*} [CommRing K] (W : Kˣ) (W₁ W₂ W₃ W₄ : K) :
    K × K × K × K × K :=
  (((W⁻¹ : Kˣ) : K), W₁ * (1 + W), W₂ * Ring.inverse (1 + ((W⁻¹ : Kˣ) : K)), W₃ * (1 + W),
    W₄ * Ring.inverse (1 + ((W⁻¹ : Kˣ) : K)))

/-- **GK Thm. 4.7: the spider mutation preserves the product of the face weights**, for a unit
`W` with `1 + W` a unit (over a field: `W ≠ 0`, `1 + W ≠ 0`).
The invariance of the partition function and uniqueness are `MathlibExt.DimerSpider.spider_unique`.
Cited result: arxiv-1107.5588v2#theorem:4.7 -/
theorem spider_prod {K : Type*} [CommRing K] (W : Kˣ) (W₁ W₂ W₃ W₄ : K)
    (h1 : IsUnit (1 + (W : K))) :
    let w := spider W W₁ W₂ W₃ W₄
    w.1 * w.2.1 * w.2.2.1 * w.2.2.2.1 * w.2.2.2.2 = W * W₁ * W₂ * W₃ * W₄ := by
  simp only [spider]
  have hw : (W : K) * ((W⁻¹ : Kˣ) : K) = 1 := W.mul_inv
  have hsplit : 1 + ((W⁻¹ : Kˣ) : K) = ((W⁻¹ : Kˣ) : K) * (1 + (W : K)) := by
    linear_combination -hw
  have hinv : Ring.inverse (1 + ((W⁻¹ : Kˣ) : K)) = Ring.inverse (1 + (W : K)) * (W : K) := by
    rw [hsplit, Ring.mul_inverse_rev, Ring.inverse_unit, inv_inv]
  have e1 := Ring.mul_inverse_cancel _ h1
  rw [hinv]
  linear_combination (((W⁻¹ : Kˣ) : K) * (W : K) ^ 2 * (W₁ * W₂ * W₃ * W₄) *
      ((1 + (W : K)) * Ring.inverse (1 + (W : K)) + 1)) * e1 + ((W : K) * (W₁ * W₂ * W₃ * W₄)) * hw

/-! ## Fock–Goncharov Lemma 3.9, classical `A₂`: period five -/

/-- **FG Lemma 3.9 (classical `A₂`, `b = c = 1`, `h = 3`): the recursion
`x_{m−1}x_{m+1} = 1 + x_m` has period `h + 2 = 5`.** Starting from units `x₁, x₂`:
`x₃ = (1+x₂)/x₁`, `x₄ = (1+x₁+x₂)/(x₁x₂)`, `x₅ = (1+x₁)/x₂`, then `x₆ = x₁`, `x₇ = x₂`, when
`1 + x₁`, `1 + x₂`, `1 + x₁ + x₂` are units (over a field: non-zero). Division is
`Ring.inverse`. Cited result: arxiv-math-0311245v7#lemma:3.9 (part; missing:
the quantum recursion, and the types other than A2) -/
theorem a2_period_five {K : Type*} [CommRing K] (x₁ x₂ : Kˣ)
    (h₁₂ : IsUnit (1 + (x₁ : K) + x₂)) (h₁' : IsUnit (1 + (x₁ : K)))
    (h₂' : IsUnit (1 + (x₂ : K))) :
    let x₃ := (1 + (x₂ : K)) * Ring.inverse (x₁ : K)
    let x₄ := (1 + x₃) * Ring.inverse (x₂ : K)
    let x₅ := (1 + x₄) * Ring.inverse x₃
    let x₆ := (1 + x₅) * Ring.inverse x₄
    let x₇ := (1 + x₆) * Ring.inverse x₅
    x₆ = x₁ ∧ x₇ = x₂ := by
  intro x₃ x₄ x₅ x₆ x₇
  have i₁ : Ring.inverse (x₁ : K) = ((x₁⁻¹ : Kˣ) : K) := Ring.inverse_unit x₁
  have i₂ : Ring.inverse (x₂ : K) = ((x₂⁻¹ : Kˣ) : K) := Ring.inverse_unit x₂
  have a₁ : (x₁ : K) * ((x₁⁻¹ : Kˣ) : K) = 1 := x₁.mul_inv
  have a₂ : (x₂ : K) * ((x₂⁻¹ : Kˣ) : K) = 1 := x₂.mul_inv
  have b₁ := Ring.mul_inverse_cancel _ h₁'
  have b₂ := Ring.mul_inverse_cancel _ h₂'
  have b₁₂ := Ring.mul_inverse_cancel _ h₁₂
  have e₃ : x₃ = (1 + (x₂ : K)) * ((x₁⁻¹ : Kˣ) : K) := by simp only [x₃, i₁]
  have e₄ : x₄ = (1 + (x₁ : K) + x₂) * (((x₁⁻¹ : Kˣ) : K) * ((x₂⁻¹ : Kˣ) : K)) := by
    simp only [x₄, e₃, i₂]; linear_combination (-((x₂⁻¹ : Kˣ) : K)) * a₁
  have j₃ : Ring.inverse x₃ = (x₁ : K) * Ring.inverse (1 + (x₂ : K)) := by
    rw [e₃, Ring.mul_inverse_rev, Ring.inverse_unit, inv_inv]
  have j₄ : Ring.inverse x₄ = (x₁ : K) * (x₂ : K) * Ring.inverse (1 + (x₁ : K) + x₂) := by
    rw [e₄, Ring.mul_inverse_rev, ← Units.val_mul, Ring.inverse_unit, mul_inv_rev, inv_inv,
      inv_inv, Units.val_mul]; ring
  have e₅ : x₅ = (1 + (x₁ : K)) * ((x₂⁻¹ : Kˣ) : K) := by
    simp only [x₅, e₄, j₃]
    set ia := ((x₁⁻¹ : Kˣ) : K)
    set ib := ((x₂⁻¹ : Kˣ) : K)
    set ic := Ring.inverse (1 + (x₂ : K))
    linear_combination (ib * (x₁ : K) + ib - ic * x₁) * a₁
      + (-ia * x₁ * (ib * ic * x₁ * x₂ + ib * ic * x₁ + ib * ic * x₂ + ib * ic - ib * x₁ - ib
        + ic * x₁)) * a₂ + (ia * ib ^ 2 * x₁ * x₂ * (x₁ + 1)) * b₂
  have j₅ : Ring.inverse x₅ = (x₂ : K) * Ring.inverse (1 + (x₁ : K)) := by
    rw [e₅, Ring.mul_inverse_rev, Ring.inverse_unit, inv_inv]
  have e₆ : x₆ = x₁ := by
    simp only [x₆, e₅, j₄]
    linear_combination (-(x₁ : K) * (Ring.inverse (1 + (x₁ : K) + x₂) * x₂ - 1)) * a₂
      + (((x₂⁻¹ : Kˣ) : K) * x₁ * x₂) * b₁₂
  refine ⟨e₆, ?_⟩
  simp only [x₇, e₆, j₅]
  linear_combination (x₂ : K) * b₁

/-! ## Fock–Goncharov (52), finite form -/

/-- `Ψ_q` truncated: `D_N(x) = Π_{a=1}^{N}(1 + q^{2a−1}x)`, so that `Ψ_q = lim D_N⁻¹` (FG (51)). -/
def psiTrunc {R : Type*} [CommRing R] (q x : R) (N : ℕ) : R :=
  ∏ a ∈ range N, (1 + q ^ (2 * a + 1) * x)

/-- **FG (52), finite form:** `(1+qx)·D_N(q²x) = D_N(x)·(1 + q^{2N+1}x)`. As `N → ∞` (`|q| < 1`) the
last factor tends to `1` and this is `Ψ_q(q²x) = (1+qx)Ψ_q(x)`.
Cited result: arxiv-math-0311245v7#equation:51 (part; missing:
eq. 53, the logarithm, and the asymptotics in eq. 54) -/
theorem psiTrunc_shift {R : Type*} [CommRing R] (q x : R) (N : ℕ) :
    (1 + q * x) * psiTrunc q (q ^ 2 * x) N = psiTrunc q x N * (1 + q ^ (2 * N + 1) * x) := by
  induction N with
  | zero => simp [psiTrunc]
  | succ N ih =>
    simp only [psiTrunc, prod_range_succ] at ih ⊢
    rw [← mul_assoc, ih]
    ring

/-! ## Keller Thm. 1.2 in coefficients -/

variable {R : Type*} [CommRing R]

/-- Gaussian binomial `[n k]_q` by q-Pascal: `[n+1, k+1] = [n, k] + q^{k+1}[n, k+1]`. -/
def gauss (q : R) : ℕ → ℕ → R
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => gauss q n k + q ^ (k + 1) * gauss q n (k + 1)

/-- `P_c = Π_{j=1}^{c} (q^j − 1)`. -/
def pc (q : R) : ℕ → R
  | 0 => 1
  | c + 1 => pc q c * (q ^ (c + 1) - 1)

@[simp] theorem gauss_zero_right (q : R) (n : ℕ) : gauss q n 0 = 1 := by cases n <;> rfl
@[simp] theorem gauss_zero_succ (q : R) (k : ℕ) : gauss q 0 (k + 1) = 0 := rfl
theorem gauss_succ_succ (q : R) (n k : ℕ) :
    gauss q (n + 1) (k + 1) = gauss q n k + q ^ (k + 1) * gauss q n (k + 1) := rfl

theorem gauss_eq_zero_of_lt (q : R) : ∀ n k, n < k → gauss q n k = 0
  | 0, k + 1, _ => rfl
  | n + 1, k + 1, h => by
    rw [gauss_succ_succ, gauss_eq_zero_of_lt q n k (by omega),
      gauss_eq_zero_of_lt q n (k + 1) (by omega)]
    ring

/-- **Absorption:** `[n, c+1](q^{c+1} − 1) = [n, c](q^{n−c} − 1)` (truncated subtraction). -/
theorem gauss_absorb (q : R) : ∀ n c : ℕ,
    gauss q n (c + 1) * (q ^ (c + 1) - 1) = gauss q n c * (q ^ (n - c) - 1)
  | 0, c => by simp
  | n + 1, 0 => by
    have ih := gauss_absorb q n 0
    simp only [gauss_succ_succ, gauss_zero_right, zero_add, Nat.sub_zero, pow_one] at ih ⊢
    linear_combination q * ih
  | n + 1, c + 1 => by
    have ih₁ := gauss_absorb q n (c + 1)
    have ih₀ := gauss_absorb q n c
    rw [gauss_succ_succ q n (c + 1), gauss_succ_succ q n c,
      show n + 1 - (c + 1) = n - c by omega]
    rcases Nat.lt_or_ge c n with h | h
    · obtain ⟨e, he⟩ : ∃ e, n - c = e + 1 := ⟨n - c - 1, by omega⟩
      rw [show n - (c + 1) = e by omega] at ih₁
      rw [he] at ih₀ ⊢
      linear_combination q ^ (c + 2) * ih₁ + ih₀
    · rw [gauss_eq_zero_of_lt q n (c + 1) (by omega), gauss_eq_zero_of_lt q n (c + 2) (by omega),
        show n - c = 0 by omega]
      ring

/-- The rank-sum `Σ_c q^{C(c,2)} [m c] [n c] P_c`. -/
def rankSum (q : R) (m n : ℕ) : R :=
  ∑ c ∈ range (n + 1), q ^ c.choose 2 * gauss q m c * gauss q n c * pc q c

/-- **Keller Thm. 1.2 (the quantum pentagon) in coefficients:
`q^{mn} = Σ_c q^{C(c,2)} [m c]_q [n c]_q Π_{j≤c}(q^j − 1)` for all `m, n`.**
Ref: [keller2011] Theorem 1.2, eq. (1.3); proof of (1.3) in [faddeev_kashaev1994].
Cited result: arxiv-1102.4148v4#theorem:1.2 -/
theorem pentagon_coeff (q : R) (m n : ℕ) : rankSum q m n = q ^ (m * n) := by
  induction m with
  | zero =>
    simp only [rankSum, Nat.zero_mul, pow_zero]
    rw [sum_range_succ']
    simp [gauss_eq_zero_of_lt q 0 _ (Nat.succ_pos _), pc]
  | succ m ih =>
    set G : ℕ → R := fun c => q ^ c.choose 2 * gauss q m c * gauss q n c * pc q c with hG
    have hsum : rankSum q m n = ∑ c ∈ range (n + 1), G c := rfl
    -- each shifted term splits by q-Pascal and absorption
    have hterm : ∀ c ∈ range n,
        q ^ (c + 1).choose 2 * gauss q (m + 1) (c + 1) * gauss q n (c + 1) * pc q (c + 1)
          = G c * (q ^ n - q ^ c) + G (c + 1) * q ^ (c + 1) := by
      intro c hc
      have hcn : c < n := mem_range.mp hc
      have hab := gauss_absorb q n c
      have hch : (c + 1).choose 2 = c.choose 2 + c := by
        rw [Nat.choose_succ_succ, Nat.choose_one_right]; ring
      have hpow : q ^ c * q ^ (n - c) = q ^ n := by rw [← pow_add]; congr 1; omega
      simp only [hG, gauss_succ_succ, pc, hch, pow_add, pow_succ]
      linear_combination
        (q ^ c.choose 2 * q ^ c * gauss q m c * pc q c) * hab
          + (q ^ c.choose 2 * gauss q m c * gauss q n c * pc q c) * hpow
    have hshift : ∑ c ∈ range n, G (c + 1) * q ^ (c + 1)
        = ∑ c ∈ range n, G c * q ^ c + G n * q ^ n - 1 := by
      have := sum_range_succ' (fun c => G c * q ^ c) n
      have h0 : G 0 * q ^ 0 = 1 := by simp [hG, pc]
      rw [← sum_range_succ (fun c => G c * q ^ c) n, this, h0]; ring
    calc rankSum q (m + 1) n
        = ∑ c ∈ range n, (G c * (q ^ n - q ^ c) + G (c + 1) * q ^ (c + 1)) + 1 := by
          rw [rankSum, sum_range_succ', sum_congr rfl hterm]; simp [pc]
      _ = q ^ n * ∑ c ∈ range (n + 1), G c := by
          rw [sum_add_distrib, hshift, sum_range_succ, mul_add, mul_sum]
          simp only [mul_sub, sum_sub_distrib]
          rw [show ∑ c ∈ range n, G c * q ^ n = ∑ c ∈ range n, q ^ n * G c from
            sum_congr rfl fun _ _ => mul_comm _ _]
          ring
      _ = q ^ ((m + 1) * n) := by rw [← hsum, ih, ← pow_add]; congr 1; ring

end MathlibExt.CitedClusterDilog
