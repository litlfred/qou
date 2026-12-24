import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Deformed Nilsson Anisotropic Subshell Splitting, Gallagher–Moszkowski Odd-Odd `pn` Residual Pairing, & Trans-Magic Closed-Shell Cliff Asymmetry

Stage-`T2` (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
zero `Matrix` imports, zero `Module` / `LinearMap` / `ModuleCat` imports, zero
`[Field]` binders, zero `field_simp`, zero Archimedean `ℝ`/`ℂ` imports, zero `sorry`,
zero `classical`) formalization for Wave-7 Accuracy & Derivation-Gap Task `qou-w7a2`:

1. **Exact Nilsson Quadrupole Subshell Trace Zero & Open-Shell Prolate Gain (`[CommRing R]`):**
   - For half-integer angular momentum `j = n + 1/2` (`2j = 2n + 1`) split by axial
     quadrupole deformation `β₂` into `n + 1` Kramers doublets `2Ω = 2k + 1` (`k = 0..n`),
     the cleared quadrupole splitting weight `q₂(n, k) = 3 (2k + 1)² - (2n + 1)(2n + 3)`
     satisfies the exact denominator-free partial-sum formula
     `∑_{k < m} q₂(n, k) = 4 m (m² - (n + 1)²)` over any `CommRing R`.
   - At closed `j`-subshell (`m = n + 1`), the trace vanishes identically (`∑_{k=0}^n q₂(n, k) = 0`);
     between consecutive Kramers doublets `q₂(n, k + 1) - q₂(n, k) = 24 (k + 1) > 0`;
     and for every open partial filling `0 < m < n + 1`, the partial sum is strictly negative
     (`∑_{k < m} q₂(n, k) < 0`), yielding strictly positive prolate deformation binding gain
     maximized inside open shells.

2. **Gallagher–Moszkowski Four-Parity `pn` Residual Pairing Dichotomy (`pairFourParity`):**
   - Four-parity pairing functional `pairFourParity δ_ee δ_oo evenZ evenN` (`+δ_ee` on
     even-even, `0` on odd-`A`, `δ_oo = -Δ_pair + δ_np` on odd-odd with attractive
     spin-aligned `T = 0, S = 1` Gallagher–Moszkowski residual `pn` pairing `δ_np > 0`).
   - Exact `α`-step parity cancellation `(Z + 2, N + 2) → (Z, N)` across all parity classes,
     exact odd-`A` isobaric `β⁻` vanishing, and exact reduction of even-`A` isobaric `β⁻`
     staggering from `± 2 Δ_pair` to `± (2 Δ_pair - δ_np)` (`0 < 2 Δ_pair - δ_np < 2 Δ_pair`).

3. **Trans-Magic Closed-Shell Cliff Asymmetry & Smeared-Envelope Under-Prediction Law:**
   - Piecewise linear Wigner/Strutinsky magic-closure cusp `magicPiecewiseCusp c₀ s_in s_out d`
     (`c₀ + s_in d` for hole branch `d ≤ 0`, `c₀ - s_out d` for particle branch `d > 0`):
     proves closure `α`-suppression `-2 s_in` at `d = 0` (`²⁰⁸Pb`), post-closure `α`-boost
     `+2 s_out` at `d = +2` (`²¹²Po`), discrete cliff jump `2 (s_in + s_out)`, positive
     semi-magic trans-lead net shift `2 (s_out,Z - s_in,N) > 0` on `²¹⁰Po` (`Z = 84, N = 126`)
     whenever outward particle slope exceeds inward hole slope, strict under-prediction
     `jump_quad < 4 s_cusp` by any smooth quadratic envelope smeared over width `w > 2`,
     and cleared zero-mean cubic Strutinsky particle–hole skewness identities.
-/

set_option autoImplicit false

namespace QOU.Nuclear.NilssonDeformedShellAndOddOddPairing

/-! ## Section 1: Exact Nilsson Quadrupole Subshell Trace Zero & Partial-Filling Law -/

section NilssonQuadrupoleCommRing

variable (R : Type*) [CommRing R]

/-- Cleared Nilsson axial quadrupole matrix weight `3(2Ω)² - 4j(j + 1) = 3(2k + 1)² - (2n + 1)(2n + 3)`
for half-integer subshell `j = n + 1/2` (`2j = 2n + 1`) and Kramers doublet `Ω = k + 1/2`
(`2Ω = 2k + 1`, `0 ≤ k ≤ n`). -/
def nilssonQuadWeight (n k : ℕ) : R :=
  3 * ((2 * k + 1 : ℕ) : R) ^ 2 - ((2 * n + 1 : ℕ) : R) * ((2 * n + 3 : ℕ) : R)

/-- Exact denominator-free partial sum of `nilssonQuadWeight` over the lowest `m` Kramers doublets
(`k = 0, ..., m - 1`) in any commutative ring `R`:
`∑_{k < m} (3(2k + 1)² - (2n + 1)(2n + 3)) = 4 m (m² - (n + 1)²)`. -/
theorem nilssonQuadPartialSum_eq (n m : ℕ) :
    (Finset.range m).sum (fun k => nilssonQuadWeight R n k) =
      4 * (m : R) * ((m : R) ^ 2 - ((n + 1 : ℕ) : R) ^ 2) := by
  induction m with
  | zero =>
      simp
  | succ m ih =>
      rw [Finset.sum_range_succ, ih]
      unfold nilssonQuadWeight
      push_cast
      ring

/-- **Exact Nilsson Quadrupole Closed-Subshell Trace Zero Law (`[CommRing R]`):**
Summing over all `n + 1` Kramers doublets (`k = 0..n`) of a closed `j = n + 1/2` subshell
yields identically `0`. -/
theorem nilssonQuadTrace_closed_subshell_zero (n : ℕ) :
    (Finset.range (n + 1)).sum (fun k => nilssonQuadWeight R n k) = 0 := by
  rw [nilssonQuadPartialSum_eq]
  ring

/-- Exact spacing between adjacent Kramers doublets `k` and `k + 1` inside a Nilsson-split
`j = n + 1/2` subshell: `q₂(n, k + 1) - q₂(n, k) = 24 (k + 1)`. -/
theorem nilssonQuadWeight_step_eq (n k : ℕ) :
    nilssonQuadWeight R n (k + 1) - nilssonQuadWeight R n k = 24 * ((k + 1 : ℕ) : R) := by
  unfold nilssonQuadWeight
  push_cast
  ring

end NilssonQuadrupoleCommRing

section NilssonQuadrupoleOrdered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma natCast_nonneg_strict (k : ℕ) : (0 : R) ≤ (k : R) := by
  induction k with
  | zero => simp
  | succ m ih =>
      have h1 : (0 : R) < 1 := zero_lt_one
      push_cast
      linarith

/-- Prolate Nilsson deformation strictly orders the Kramers doublets `Ω = 1/2 < 3/2 < ... < j`
and yields strictly negative quadrupole energy sum (strictly positive prolate binding gain)
for every open partial subshell filling `0 < m < n + 1`. -/
theorem nilssonQuad_strict_step_and_open_subshell_gain (n k m : ℕ)
    (hm_pos : 0 < m) (hm_lt : m < n + 1) :
    nilssonQuadWeight R n k < nilssonQuadWeight R n (k + 1) ∧
    (Finset.range m).sum (fun i => nilssonQuadWeight R n i) < 0 := by
  have h1 : (0 : R) < 1 := zero_lt_one
  have hk_nonneg : (0 : R) ≤ (k : R) := natCast_nonneg_strict k
  have hstep := nilssonQuadWeight_step_eq R n k
  have hstep_pos : (0 : R) < 24 * ((k + 1 : ℕ) : R) := by
    push_cast
    linarith
  have hlt_k : nilssonQuadWeight R n k < nilssonQuadWeight R n (k + 1) := by
    linarith
  obtain ⟨a, rfl⟩ := Nat.exists_eq_add_of_le (Nat.succ_le_of_lt hm_pos)
  obtain ⟨b, hb⟩ := Nat.exists_eq_add_of_le (Nat.succ_le_of_lt hm_lt)
  have ha : (0 : R) ≤ (a : R) := natCast_nonneg_strict a
  have hb_nonneg : (0 : R) ≤ (b : R) := natCast_nonneg_strict b
  have hm_r_pos : (0 : R) < ((1 + a : ℕ) : R) := by
    push_cast
    linarith
  have hdiff_pos : (0 : R) < ((n + 1 : ℕ) : R) - ((1 + a : ℕ) : R) := by
    rw [hb]
    push_cast
    linarith
  have hsum_pos : (0 : R) < ((n + 1 : ℕ) : R) + ((1 + a : ℕ) : R) := by
    rw [hb]
    push_cast
    linarith
  have hsq_pos : (0 : R) < ((n + 1 : ℕ) : R) ^ 2 - ((1 + a : ℕ) : R) ^ 2 := by
    have hfac : ((n + 1 : ℕ) : R) ^ 2 - ((1 + a : ℕ) : R) ^ 2 =
        (((n + 1 : ℕ) : R) - ((1 + a : ℕ) : R)) * (((n + 1 : ℕ) : R) + ((1 + a : ℕ) : R)) := by
      ring
    rw [hfac]
    exact mul_pos hdiff_pos hsum_pos
  have h4m_pos : (0 : R) < 4 * ((1 + a : ℕ) : R) := by linarith
  have hprod_pos : (0 : R) < (4 * ((1 + a : ℕ) : R)) * (((n + 1 : ℕ) : R) ^ 2 - ((1 + a : ℕ) : R) ^ 2) :=
    mul_pos h4m_pos hsq_pos
  rw [nilssonQuadPartialSum_eq]
  refine ⟨hlt_k, ?_⟩
  linarith

end NilssonQuadrupoleOrdered

/-! ## Section 2: Gallagher–Moszkowski Odd-Odd Residual `pn` Pairing Dichotomy -/

section GallagherMoszkowskiPairing

variable {R : Type*} [CommRing R]

/-- Four-parity nuclear pairing energy:
`+δ_ee` on even-even `(true, true)`, `0` on odd-`A` `(true, false)` / `(false, true)`,
and `δ_oo` (`= -Δ_pair + δ_np` under Gallagher–Moszkowski spin-aligned `T = 0, S = 1`
residual `pn` pairing) on odd-odd `(false, false)`. -/
def pairFourParity (δ_ee δ_oo : R) (evenZ evenN : Bool) : R :=
  match evenZ, evenN with
  | true, true => δ_ee
  | false, false => δ_oo
  | _, _ => 0

/-- Modulo-2 parity invariance under a 2-nucleon `α`-decay step `x + 2 → x`. -/
theorem nat_add_two_mod_two_beq (x : ℕ) :
    ((x + 2) % 2 == 0) = (x % 2 == 0) := by
  have h : (x + 2) % 2 = x % 2 := Nat.add_mod_right x 2
  rw [h]

/-- **Exact `α`-Step Parity Invariance (`[CommRing R]`):**
Along every `α`-decay transition `(Z + 2, N + 2) → (Z, N) + α`, `pairFourParity` cancels
identically across all four `(Z, N)` parity classes (`even-even`, `even-odd`, `odd-even`,
and `odd-odd`), leaving `Q_α` invariant under residual odd-odd `pn` pairing `δ_np`. -/
theorem pairFourParity_alpha_step_zero (δ_ee δ_oo : R) (Z N : ℕ) :
    pairFourParity δ_ee δ_oo ((Z + 2) % 2 == 0) ((N + 2) % 2 == 0) -
      pairFourParity δ_ee δ_oo (Z % 2 == 0) (N % 2 == 0) = 0 := by
  rw [nat_add_two_mod_two_beq Z, nat_add_two_mod_two_beq N, sub_self]

/-- **Isobaric `β⁻` Pairing Dichotomy (`[CommRing R]`):**
With `δ_ee = Δ_pair` and `δ_oo = -Δ_pair + δ_np`:
1. Every odd-`A` isobaric transition `(even, odd) ↔ (odd, even)` has zero pairing shift.
2. Every `(even, even) → (odd, odd)` transition shifts `Q_{β⁻}` by `-(2 Δ_pair - δ_np) = -2 Δ_pair + δ_np`.
3. Every `(odd, odd) → (even, even)` transition shifts `Q_{β⁻}` by `+(2 Δ_pair - δ_np)`. -/
theorem pairFourParity_isobaric_beta_dichotomy (Δ_pair δ_np : R) :
    pairFourParity Δ_pair (-Δ_pair + δ_np) false true -
      pairFourParity Δ_pair (-Δ_pair + δ_np) true false = 0 ∧
    pairFourParity Δ_pair (-Δ_pair + δ_np) true false -
      pairFourParity Δ_pair (-Δ_pair + δ_np) false true = 0 ∧
    pairFourParity Δ_pair (-Δ_pair + δ_np) false false -
      pairFourParity Δ_pair (-Δ_pair + δ_np) true true = -(2 * Δ_pair - δ_np) ∧
    pairFourParity Δ_pair (-Δ_pair + δ_np) true true -
      pairFourParity Δ_pair (-Δ_pair + δ_np) false false = 2 * Δ_pair - δ_np := by
  unfold pairFourParity
  refine ⟨by ring, by ring, by ring, by ring⟩

/-- Strict reduction of even-`A` isobaric `β⁻` odd-even staggering amplitude by attractive
Gallagher–Moszkowski `pn` pairing `0 < δ_np < 2 Δ_pair`. -/
theorem gallagher_moszkowski_staggering_bounds
    [LinearOrder R] [IsStrictOrderedRing R]
    {Δ_pair δ_np : R} (hpos : 0 < δ_np) (hlt : δ_np < 2 * Δ_pair) :
    0 < 2 * Δ_pair - δ_np ∧ 2 * Δ_pair - δ_np < 2 * Δ_pair := by
  constructor <;> linarith

end GallagherMoszkowskiPairing

/-! ## Section 3: Trans-Magic Closed-Shell Cliff Asymmetry & Strutinsky Skewness Laws -/

section TransMagicCliffAsymmetry

variable {R : Type*} [CommRing R]

/-- Piecewise linear asymmetric Wigner/Strutinsky magic-closure shell cusp around magic number
`M` (`d = m - M ∈ ℤ`): `c₀ + s_in * d` on the hole branch `d ≤ 0` and `c₀ - s_out * d` on the
particle branch `d > 0`. -/
def magicPiecewiseCusp (c0 s_in s_out : R) (d : ℤ) : R :=
  if d ≤ 0 then c0 + s_in * (d : R) else c0 - s_out * (d : R)

/-- Smooth quadratic Gaussian-top envelope `c₀ - a * d²` around magic closure `d = 0`. -/
def magicSmoothQuad (c0 a : R) (d : ℤ) : R :=
  c0 - a * ((d : R) ^ 2)

/-- Cleared cubic zero-mean Strutinsky particle–hole skewness shell polynomial on `[0, W]`:
`P(W, u, k) = W³ - 6 W u (W - u) - k u (W - u) (W - 2 u)`. -/
def strutinskySkewCleared (W u k_skew : R) : R :=
  W ^ 3 - 6 * W * u * (W - u) - k_skew * u * (W - u) * (W - 2 * u)

/-- **Trans-Magic `α`-Step Cliff Jump & Semi-Magic `${}^{210}\mathrm{Po}` Asymmetry (`[CommRing R]`):**
1. At magic closure `d = 0 → -2` (`²⁰⁸Pb`), the shell step is `-2 s_in`.
2. Immediately above closure `d = 2 → 0` (`²¹²Po`), the shell step is `+2 s_out`.
3. The discrete `α`-cliff jump across the magic closure equals `2 (s_in + s_out)`.
4. On semi-magic trans-lead `${}^{210}\mathrm{Po}` (`Z = Z_mag + 2 → Z_mag`, `N = N_mag → N_mag - 2`),
   the net two-species shell shift equals `2 (s_out,Z - s_in,N)`. -/
theorem trans_magic_alpha_cliff_and_po210_asymmetry
    (c0_Z c0_N s_in_Z s_out_Z s_in_N s_out_N : R) :
    magicPiecewiseCusp c0_N s_in_N s_out_N (-2) - magicPiecewiseCusp c0_N s_in_N s_out_N 0 =
      -2 * s_in_N ∧
    magicPiecewiseCusp c0_N s_in_N s_out_N 0 - magicPiecewiseCusp c0_N s_in_N s_out_N 2 =
      2 * s_out_N ∧
    (magicPiecewiseCusp c0_N s_in_N s_out_N 0 - magicPiecewiseCusp c0_N s_in_N s_out_N 2) -
        (magicPiecewiseCusp c0_N s_in_N s_out_N (-2) - magicPiecewiseCusp c0_N s_in_N s_out_N 0) =
      2 * (s_in_N + s_out_N) ∧
    ((magicPiecewiseCusp c0_Z s_in_Z s_out_Z 0 + magicPiecewiseCusp c0_N s_in_N s_out_N (-2)) -
        (magicPiecewiseCusp c0_Z s_in_Z s_out_Z 2 + magicPiecewiseCusp c0_N s_in_N s_out_N 0)) =
      2 * (s_out_Z - s_in_N) := by
  unfold magicPiecewiseCusp
  norm_num
  refine ⟨by ring, by ring, by ring, by ring⟩

/-- Endpoint, midpoint, and boundary particle-vs-hole slope identities for `strutinskySkewCleared`:
preserves both magic-closure endpoints `W³` and half-shell value `-4 h³` (`W = 2h`), while
inducing exact `(6 + k) : (6 - k)` outward-particle vs inward-hole cliff asymmetry. -/
theorem strutinskySkewCleared_endpoints_midpoint_and_slopes (W h u k_skew : R) :
    strutinskySkewCleared W 0 k_skew = W ^ 3 ∧
    strutinskySkewCleared W W k_skew = W ^ 3 ∧
    strutinskySkewCleared (2 * h) h k_skew = -4 * h ^ 3 ∧
    (W ^ 3 - strutinskySkewCleared W u k_skew) - (W ^ 3 - strutinskySkewCleared W (W - u) k_skew) =
      2 * k_skew * u * (W - u) * (W - 2 * u) := by
  unfold strutinskySkewCleared
  refine ⟨by ring, by ring, by ring, by ring⟩

/-- **Smeared-Envelope Cliff Under-Prediction Theorem (`[IsStrictOrderedRing R]`):**
If a smooth quadratic Gaussian-top shell envelope `magicSmoothQuad c₀ a` smears a symmetric
cusp chord slope `s_cusp > 0` over width `w > 2` (`w * a = s_cusp`), then its discrete
`α`-cliff jump `jump_quad = 8 a` satisfies `w * jump_quad = 2 * (4 * s_cusp)` and strictly
under-predicts the sharp piecewise cusp jump `4 * s_cusp`, while asymmetric particle slope
`s_in_N < s_out_Z` yields strictly positive `${}^{210}\mathrm{Po}` shell boost. -/
theorem smeared_envelope_underpredicts_magic_cliff
    [LinearOrder R] [IsStrictOrderedRing R]
    {c0 a w s_cusp s_in_N s_out_Z : R}
    (hs : 0 < s_cusp) (hw : 2 < w) (hsmear : w * a = s_cusp)
    (hasym : s_in_N < s_out_Z) :
    let jump_quad :=
      (magicSmoothQuad c0 a 0 - magicSmoothQuad c0 a 2) -
        (magicSmoothQuad c0 a (-2) - magicSmoothQuad c0 a 0)
    jump_quad = 8 * a ∧
    w * jump_quad = 2 * (4 * s_cusp) ∧
    jump_quad < 4 * s_cusp ∧
    0 < 2 * (s_out_Z - s_in_N) := by
  intro jump_quad
  have hjq : jump_quad = 8 * a := by
    dsimp [jump_quad]
    unfold magicSmoothQuad
    norm_num
    ring
  have hrel : w * jump_quad = 2 * (4 * s_cusp) := by
    rw [hjq]
    linear_combination 8 * hsmear
  have hw_pos : 0 < w := by linarith
  have hdiff : w * (4 * s_cusp - jump_quad) = (w - 2) * (4 * s_cusp) := by
    linear_combination -hrel
  have hrhs_pos : 0 < (w - 2) * (4 * s_cusp) := by
    have hw2 : 0 < w - 2 := sub_pos.mpr hw
    have h4s : 0 < 4 * s_cusp := by linarith
    exact mul_pos hw2 h4s
  have hlhs_pos : 0 < w * (4 * s_cusp - jump_quad) := by
    rw [hdiff]
    exact hrhs_pos
  have hlt_jump : jump_quad < 4 * s_cusp := by
    have hd : 0 < 4 * s_cusp - jump_quad := pos_of_mul_pos_right hlhs_pos (le_of_lt hw_pos)
    linarith
  exact ⟨hjq, hrel, hlt_jump, by linarith⟩

/-- Master Stage-`T2` package bundling Nilsson quadrupole subshell trace-zero & open-shell gain,
Gallagher–Moszkowski odd-odd `pn` residual pairing `α`-invariance & `β⁻` staggering reduction,
and trans-magic closed-shell cliff asymmetry. -/
theorem nilsson_oddodd_and_translead_cliff_package
    [LinearOrder R] [IsStrictOrderedRing R]
    (n m Z N : ℕ) (hm_pos : 0 < m) (hm_lt : m < n + 1)
    (Δ_pair δ_np c0 a w s_cusp s_in_N s_out_Z : R)
    (hnp_pos : 0 < δ_np) (hnp_lt : δ_np < 2 * Δ_pair)
    (hs : 0 < s_cusp) (hw : 2 < w) (hsmear : w * a = s_cusp)
    (hasym : s_in_N < s_out_Z) :
    ((Finset.range (n + 1)).sum (fun k => nilssonQuadWeight R n k) = 0 ∧
      (Finset.range m).sum (fun k => nilssonQuadWeight R n k) < 0) ∧
    (pairFourParity Δ_pair (-Δ_pair + δ_np) ((Z + 2) % 2 == 0) ((N + 2) % 2 == 0) -
        pairFourParity Δ_pair (-Δ_pair + δ_np) (Z % 2 == 0) (N % 2 == 0) = 0 ∧
      pairFourParity Δ_pair (-Δ_pair + δ_np) false false -
        pairFourParity Δ_pair (-Δ_pair + δ_np) true true = -(2 * Δ_pair - δ_np) ∧
      0 < 2 * Δ_pair - δ_np ∧ 2 * Δ_pair - δ_np < 2 * Δ_pair) ∧
    (((magicSmoothQuad c0 a 0 - magicSmoothQuad c0 a 2) -
        (magicSmoothQuad c0 a (-2) - magicSmoothQuad c0 a 0)) < 4 * s_cusp ∧
      0 < 2 * (s_out_Z - s_in_N)) := by
  have hnil := nilssonQuad_strict_step_and_open_subshell_gain n 0 m hm_pos hm_lt (R := R)
  have hbcs := pairFourParity_isobaric_beta_dichotomy Δ_pair δ_np
  have hgm := gallagher_moszkowski_staggering_bounds hnp_pos hnp_lt
  have hsm := smeared_envelope_underpredicts_magic_cliff (c0 := c0) hs hw hsmear hasym
  exact ⟨⟨nilssonQuadTrace_closed_subshell_zero R n, hnil.2⟩,
    ⟨pairFourParity_alpha_step_zero Δ_pair (-Δ_pair + δ_np) Z N, hbcs.2.2.1, hgm.1, hgm.2⟩,
    ⟨hsm.2.2.1, hsm.2.2.2⟩⟩

end TransMagicCliffAsymmetry

end QOU.Nuclear.NilssonDeformedShellAndOddOddPairing
