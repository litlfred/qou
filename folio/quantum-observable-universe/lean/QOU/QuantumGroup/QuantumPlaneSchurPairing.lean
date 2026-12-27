import QOU.QuantumGroup.QuantumPlaneSchurOrthogonality

/-!
# Schur orthogonality within one degree

`QuantumPlaneSchurOrthogonality` shows that an invariant functional `h` on `O_q(SU(2))` (killed
by `X₊`, `X₋`, torus-invariant; the Haar state is one) kills `t_{(a,b),j} · t_{(a',b'),j'}` when
the degrees differ. This file treats two entries of the same degree `k = a + b`.

* `pair_eq_zero_of_ne`: over a domain with `q` not a root of unity, `h(t_{(a,b),j} t_{(a',b'),j'})`
  vanishes unless `(a',b') = (b,a)` and `j + j' = a + b`. The torus alone forces this.
* `pair_step`, `pair_formula`: along a row, `X₋`-invariance gives
  `[j+1] q^{k-2j-2} P(j+1) + [k-j] P(j) = 0` for `P(j) = h(t_{(a,b),j} t_{(b,a),k-j})`, so
  `[j]! P(j) = (−1)^j ∏_{i<j} [k-i] q^{2i+2-k} · P(0)`. Any ring; no unit is needed.
* `base_eq`, `moment_poch`: `P(0) = h(αᵃγᵇ βᵇδᵃ) = q^{2ab} h(∏_{r<a}(1+q^{2r+1}ζ) ζᵇ)`, and the
  moment hypothesis `[m+1]_{q²} h(ζ^m) = (−q)^m` turns this into the `q`-beta integral
  `[a+b+1]_{q²}! · h(…) = (−q)^b [a]_{q²}! [b]_{q²}!`.
* `pair_closed`: the two combined, division-free:
  `[k+1]_{q²}! [j]! · P(j) = (−1)^j ∏_{i<j} [k-i] q^{2i+2-k} · q^{2ab} (−q)^b [a]_{q²}! [b]_{q²}!`.

**Which quantum integers must be units.** None for the identities themselves. To read off `P(j)`
one divides by `[1], …, [j]` and by `[1]_{q²}, …, [k+1]_{q²}`; since `[n]_{q²} = q^{n-1}[n]`, this
is exactly: the symmetric quantum integers `[1], …, [k+1]` are units. The Haar state instance
(`haarState_pair_closed` in `q_ns_component_haar_biorth`) works over a field with `q` not a root of
unity, which makes all of them nonzero.

The antipode is not needed: the transpose partner `t_{(b,a),k-j}` is what the torus selects, and
the `X₋` ladder plus the `ζ`-moments do the rest. The textbook form `h(t_{ij} S(t_{kl}))` of these
relations is not used here and is not restated.
-/

namespace QOU.QuantumGroup.QuantumPlaneSchurPairing

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2 Polynomial Finset
open QOU.QuantumGroup.QuantumPlaneCoactionSpectrum QOU.QuantumGroup.QuantumPlaneSchurOrthogonality

variable {R : Type*} [CommRing R] (q : Rˣ)

local notation "qi" => (((q⁻¹ : Rˣ) : R))

/-! ## The corner entries -/

theorem mcX_zero (a : ℕ) : mcX (q := q) a 0 = α q ^ a := by
  induction a with
  | zero => simp [mcX, baseRow]
  | succ a ih => rw [mcX, newRow, ih, pow_succ]

theorem mc_zero (a b : ℕ) : mc (q := q) a b 0 = α q ^ a * γ q ^ b := by
  induction b with
  | zero => simp [mc, mcX_zero]
  | succ b ih => rw [mc, newRow, ih, pow_succ, mul_assoc]

theorem mcX_top (a : ℕ) : mcX (q := q) a a = β q ^ a := by
  induction a with
  | zero => simp [mcX, baseRow]
  | succ a ih =>
    rw [mcX, newRow, (mcX_isRow (q := q) a).vanish (a + 1) (by omega), zero_mul, smul_zero,
      zero_add, ih, pow_succ]

theorem mc_top (a b : ℕ) : mc (q := q) a b (a + b) = β q ^ a * δ q ^ b := by
  induction b with
  | zero => simp [mc, mcX_top]
  | succ b ih =>
    rw [show a + (b + 1) = (a + b) + 1 by omega, mc, newRow,
      (mc_isRow (q := q) a b).vanish (a + b + 1) (by omega), zero_mul, smul_zero, zero_add, ih,
      pow_succ, mul_assoc]

/-! ## The base pairing reduces to a polynomial in `ζ` -/

theorem gamma_pow_beta_pow (b : ℕ) : γ q ^ b * β q ^ b = zetaB q ^ b := by
  rw [zetaB, (show Commute (β q) (γ q) from rel_bg q).mul_pow, ((show Commute (β q) (γ q) from
    rel_bg q).pow_pow b b).eq]

theorem zeta_pow_delta_pow (a b : ℕ) :
    zetaB q ^ b * δ q ^ a = (((q : R) * q) ^ (a * b)) • (δ q ^ a * zetaB (R := R) q ^ b) := by
  induction b with
  | zero => simp
  | succ b ih =>
    rw [pow_succ, mul_assoc, zeta_delta_pow', mul_smul_comm, ← mul_assoc, ih, smul_mul_assoc,
      smul_smul, mul_assoc, ← pow_succ, ← pow_add]
    congr 2; ring

theorem base_eq (a b : ℕ) :
    mc (q := q) a b 0 * mc (q := q) b a (b + a) =
      (((q : R) * q) ^ (a * b)) • (aeval (zetaB q) (poch q 0 a) * zetaB q ^ b) := by
  rw [mc_zero, mc_top]
  have hAD := alpha_delta_pow q 0 a
  rw [zero_add, pow_zero, one_mul] at hAD
  calc α q ^ a * γ q ^ b * (β q ^ b * δ q ^ a)
      = α q ^ a * ((γ q ^ b * β q ^ b) * δ q ^ a) := by simp only [mul_assoc]
    _ = α q ^ a * (zetaB q ^ b * δ q ^ a) := by rw [gamma_pow_beta_pow]
    _ = _ := by rw [zeta_pow_delta_pow, mul_smul_comm, ← mul_assoc, hAD]

/-! ## The `q`-beta moment -/

/-- `[1]_{q²} [2]_{q²} ⋯ [n]_{q²}`, with `qSqNum q i = [i+1]_{q²}`. -/
def qsqFact (n : ℕ) : R := ∏ i ∈ range n, qSqNum q i

theorem qSqNum_add (a b : ℕ) :
    qSqNum q (a + b + 1) = qSqNum q a + (q : R) ^ (2 * (a + 1)) * qSqNum q b := by
  induction b with
  | zero => rw [add_zero, qSqNum_succ]; simp [qSqNum]
  | succ b ih =>
    rw [show a + (b + 1) + 1 = (a + b + 1) + 1 by omega, qSqNum_succ, ih, qSqNum_succ]
    ring

/-- **The `q`-beta moment, division-free.** If `[m+1]_{q²} · h(ζ^m) = (−q)^m` for every `m`,
then `[a+b+1]_{q²}! · h(ζ^b ∏_{r<a} (1 + q^{2r+1} ζ)) = (−q)^b [a]_{q²}! [b]_{q²}!`. -/
theorem moment_poch {h : OqSU2 R q → R} (hh : IsInvariant q h)
    (hmom : ∀ m, qSqNum q m * h (zetaB q ^ m) = (-(q : R)) ^ m) (a b : ℕ) :
    qsqFact q (a + b + 1) * h (aeval (zetaB q) (poch q 0 a) * zetaB q ^ b) =
      (-(q : R)) ^ b * qsqFact q a * qsqFact q b := by
  induction a generalizing b with
  | zero =>
    simp only [poch, range_zero, prod_empty, map_one, one_mul, zero_add, qsqFact, prod_range_succ]
    rw [mul_assoc, hmom]; ring
  | succ a ih =>
    have e : aeval (zetaB q) (poch q 0 (a + 1)) * zetaB q ^ b =
        aeval (zetaB q) (poch q 0 a) * zetaB q ^ b +
          ((q : R) ^ (2 * a + 1)) • (aeval (zetaB q) (poch q 0 a) * zetaB q ^ (b + 1)) := by
      rw [poch, prod_range_succ, map_mul, ← poch, map_add, map_one, map_mul, aeval_C, aeval_X,
        Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul, mul_add, mul_one, add_mul,
        mul_smul_comm, smul_mul_assoc, mul_assoc, ← pow_succ']
      simp
    have i1 := ih b
    have i2 := ih (b + 1)
    rw [e, hh.add, hh.smul]
    rw [show a + 1 + b + 1 = a + b + 1 + 1 by omega]
    rw [show a + (b + 1) + 1 = a + b + 1 + 1 by omega] at i2
    simp only [qsqFact, prod_range_succ] at i1 i2 ⊢
    have hs := qSqNum_add q a b
    linear_combination qSqNum q (a + b + 1) * i1 + (q : R) ^ (2 * a + 1) * i2
      + (-(q : R)) ^ b * (∏ i ∈ range a, qSqNum q i) * (∏ i ∈ range b, qSqNum q i) * hs


/-! ## The ladder along a row -/

/-- `[1][2]⋯[n]`, symmetric quantum integers. -/
def symFact (n : ℕ) : R := ∏ i ∈ range n, sym (q : R) qi (i + 1)

/-- The ratio of consecutive pairings: `q^{i+1} q^{-(k-i-1)}` times `[k-i]`. -/
def ladderRatio (k i : ℕ) : R := sym (q : R) qi (k - i) * ((q : R) ^ (i + 1) * qi ^ (k - i - 1))

/-- **One step of the ladder.** For two rows `c, d` of degree `k`, invariance under `X₋` links the
pairing of `c_{j+1}` with `d_{k-j-1}` to that of `c_j` with `d_{k-j}`. -/
theorem pair_step {h : OqSU2 R q → R} (hh : IsInvariant q h) {k : ℕ} {c d : ℕ → OqSU2 R q}
    (hc : IsRow q k c) (hd : IsRow q k d) {j : ℕ} (hj : j + 1 ≤ k) :
    sym (q : R) qi (j + 1) * ((q : R) ^ (k - j - 1) * qi ^ (j + 1)) * h (c (j + 1) * d (k - j - 1))
      + sym (q : R) qi (k - j) * h (c j * d (k - j)) = 0 := by
  have e := hh.minus (c j * d (k - j - 1))
  rw [fieldMinus_mul, hd.wt (k - j - 1) (j + 1) (by omega), hc.minus, hd.minus,
    show k - j - 1 + 1 = k - j by omega, smul_mul_assoc, mul_smul_comm, mul_smul_comm, hh.add,
    hh.smul, hh.smul, hh.smul] at e
  linear_combination e

/-- **The pairing along a row, division-free.** `[j]! · h(c_j d_{k-j})` is `(−1)^j` times the
product of the ladder ratios times `h(c_0 d_k)`. -/
theorem pair_formula {h : OqSU2 R q → R} (hh : IsInvariant q h) {k : ℕ} {c d : ℕ → OqSU2 R q}
    (hc : IsRow q k c) (hd : IsRow q k d) {j : ℕ} (hj : j ≤ k) :
    symFact q j * h (c j * d (k - j)) =
      (-1) ^ j * (∏ i ∈ range j, ladderRatio q k i) * h (c 0 * d k) := by
  induction j with
  | zero => simp [symFact]
  | succ j ih =>
    have st := pair_step q hh hc hd (j := j) hj
    have ih := ih (by omega)
    have hu : ((q : R) ^ (k - j - 1) * qi ^ (j + 1)) * ((q : R) ^ (j + 1) * qi ^ (k - j - 1)) = 1 := by
      linear_combination (qi ^ (k - j - 1) * (q : R) ^ (k - j - 1)) * qi_pow_mul_pow q (j + 1)
        + qi_pow_mul_pow q (k - j - 1)
    rw [show k - (j + 1) = k - j - 1 by omega]
    simp only [symFact, ladderRatio, prod_range_succ] at ih ⊢
    linear_combination (-(∏ i ∈ range j, sym (q : R) qi (i + 1)) * sym (q : R) qi (j + 1) *
        h (c (j + 1) * d (k - j - 1))) * hu
      + (∏ i ∈ range j, sym (q : R) qi (i + 1)) * ((q : R) ^ (j + 1) * qi ^ (k - j - 1)) * st
      - ((q : R) ^ (j + 1) * qi ^ (k - j - 1)) * sym (q : R) qi (k - j) * ih

/-! ## Schur orthogonality within one degree -/

/-- **The within-degree pairing in closed form, division-free.** For an invariant functional whose
moments obey `[m+1]_{q²} h(ζ^m) = (−q)^m`, the entry `t_{(a,b),j}` pairs with `t_{(b,a),a+b-j}` by
`[a+b+1]_{q²}! [j]! · h = (−1)^j ∏ ratios · q^{2ab} (−q)^b [a]_{q²}! [b]_{q²}!`. -/
theorem pair_closed {h : OqSU2 R q → R} (hh : IsInvariant q h)
    (hmom : ∀ m, qSqNum q m * h (zetaB q ^ m) = (-(q : R)) ^ m) (a b : ℕ) {j : ℕ}
    (hj : j ≤ a + b) :
    qsqFact q (a + b + 1) * symFact q j * h (mc (q := q) a b j * mc (q := q) b a (a + b - j)) =
      (-1) ^ j * (∏ i ∈ range j, ladderRatio q (a + b) i) *
        ((((q : R) * q) ^ (a * b)) * (-(q : R)) ^ b * qsqFact q a * qsqFact q b) := by
  have F := pair_formula q hh (mc_isRow (q := q) a b)
    (by simpa [add_comm] using mc_isRow (q := q) b a) hj
  have B := moment_poch q hh hmom a b
  have H0 := base_eq q a b
  rw [show b + a = a + b from add_comm b a] at H0
  rw [H0, hh.smul] at F
  linear_combination qsqFact q (a + b + 1) * F
    + (-1) ^ j * (∏ i ∈ range j, ladderRatio q (a + b) i) * (((q : R) * q) ^ (a * b)) * B

/-- **Orthogonality off the transpose partner.** Within one degree, `t_{(a,b),j}` pairs to zero with
every entry other than its partner `t_{(b,a),a+b-j}`. -/
theorem pair_eq_zero_of_ne [IsDomain R] (hq : ∀ n : ℕ, 0 < n → (q : R) ^ n ≠ 1)
    {h : OqSU2 R q → R} (hh : IsInvariant q h) {a b a' b' j j' : ℕ}
    (hne : ¬ (a' = b ∧ b' = a ∧ j + j' = a + b)) :
    h (mc (q := q) a b j * mc (q := q) a' b' j') = 0 := by
  by_cases hk : a + b = a' + b'
  · by_cases hw : ((a : ℤ) - j) + ((a' : ℤ) - j') ≠ 0 ∨ ((j : ℤ) - b) + ((j' : ℤ) - b') ≠ 0
    · exact hh.eq_zero_of_weight hq (mc_mem_W q a b j) (mc_mem_W q a' b' j') hw
    · push_neg at hw
      exact absurd ⟨by omega, by omega, by omega⟩ hne
  · exact mc_mul_eq_zero hq hh hk j j'


end QOU.QuantumGroup.QuantumPlaneSchurPairing
