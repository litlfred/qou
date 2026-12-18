import Mathlib.Tactic
import QOU.Core.RingInverse
import QOU.Nuclear.QHankelGreenIdentity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring


set_option autoImplicit false

/-!
# Finite `q`-Pochhammer products and triangular-number steps, over a ring

**Algebraic part, moved out of `QOU.Transcendental.Nuclear.QHankelOrthogonalityAndInversionReal`**
(per-theorem strangler, `skills/local/qou-lean-rules.md` §7e; milestone `qou-tnz0`). Names and
namespace kept.

* `qPoch x Q n = ∏_{u < n} (1 - x Q^u)` over any commutative ring, with `qPoch_zero` and
  `qPoch_succ`;
* `qPoch_self_bounds`: over an ordered commutative ring, `0 < Q < 1` gives
  `(1 - Q)^n ≤ (Q; Q)_n`, `0 < (Q; Q)_n ≤ 1`;
* `two_dvd_succ_mul`, `tri_succ_eq`: the triangular-number step `(i+1)i/2 = i(i-1)/2 + i` in `ℕ`;
* `hahnExtonCoeff` with its recursion and the closed form `hahnExtonCoeff_closed`, unconditional
  over a commutative ring.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Transcendental.Nuclear.QHankelReal

open Finset

/-- Finite `q`-Pochhammer product `(x; Q)_n = ∏_{u < n} (1 - x Q^u)`. -/
def qPoch {R : Type*} [CommRing R] (x Q : R) (n : ℕ) : R :=
  ∏ u ∈ range n, (1 - x * Q ^ u)

@[simp] theorem qPoch_zero {R : Type*} [CommRing R] (x Q : R) : qPoch x Q 0 = 1 := by
  simp [qPoch]

theorem qPoch_succ {R : Type*} [CommRing R] (x Q : R) (n : ℕ) :
    qPoch x Q (n + 1) = qPoch x Q n * (1 - x * Q ^ n) := by
  simp [qPoch, prod_range_succ]

theorem qPoch_self_bounds {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {Q : R} (hQ0 : 0 < Q) (hQ1 : Q < 1) (n : ℕ) :
    (1 - Q) ^ n ≤ qPoch Q Q n ∧ 0 < qPoch Q Q n ∧ qPoch Q Q n ≤ 1 := by
  induction n with
  | zero => simp
  | succ k ih =>
      rcases ih with ⟨hle, hpos, hle1⟩
      rw [qPoch_succ]
      have hpow_le : Q * Q ^ k ≤ Q := by
        have hk : Q ^ k ≤ 1 := pow_le_one₀ (le_of_lt hQ0) (le_of_lt hQ1)
        nlinarith
      have hpow_nonneg : 0 ≤ Q * Q ^ k := by positivity
      have hfac_ge : 1 - Q ≤ 1 - Q * Q ^ k := by linarith
      have hfac_pos : 0 < 1 - Q * Q ^ k := by linarith
      have hfac_le1 : 1 - Q * Q ^ k ≤ 1 := by linarith
      refine ⟨?_, mul_pos hpos hfac_pos, ?_⟩
      · rw [pow_succ]
        exact mul_le_mul hle hfac_ge (by linarith) (le_of_lt hpos)
      · nlinarith

theorem two_dvd_succ_mul (m : ℕ) : 2 ∣ (m + 1) * m := by
  rw [mul_comm]
  exact even_iff_two_dvd.mp (Nat.even_mul_succ_self m)

theorem tri_succ_eq (i : ℕ) : (i + 1) * i / 2 = i * (i - 1) / 2 + i := by
  rcases i with _ | m
  · simp
  · simp only [Nat.add_sub_cancel]
    rw [show (m + 1 + 1) * (m + 1) = (m + 1) * m + (m + 1) * 2 by ring,
      Nat.add_mul_div_right _ _ (by positivity : 0 < 2)]

/-! ## Hahn–Exton coefficients -/

/-- Hahn–Exton `q`-Bessel coefficients: `c₀ = 1`,
`c_{j+1} = −Q^{j+1} c_j / ((1 − Q^{j+1})(1 − a Qʲ))`, with `Ring.inverse` for the division. -/
noncomputable def hahnExtonCoeff {R : Type*} [CommRing R] (Q a : R) : ℕ → R
  | 0 => 1
  | j + 1 => -(Q ^ (j + 1) * hahnExtonCoeff Q a j) *
      Ring.inverse ((1 - Q ^ (j + 1)) * (1 - a * Q ^ j))

@[simp] theorem hahnExtonCoeff_zero {R : Type*} [CommRing R] (Q a : R) :
    hahnExtonCoeff Q a 0 = 1 := rfl

theorem hahnExtonCoeff_succ {R : Type*} [CommRing R] (Q a : R) (j : ℕ) :
    hahnExtonCoeff Q a (j + 1) =
      -(Q ^ (j + 1) * hahnExtonCoeff Q a j) *
        Ring.inverse ((1 - Q ^ (j + 1)) * (1 - a * Q ^ j)) := rfl

/-- The recursion with its denominator cleared, when the denominator is a unit. -/
theorem hahnExtonCoeff_rec {R : Type*} [CommRing R] (Q a : R) (j : ℕ)
    (hden : IsUnit ((1 - Q ^ (j + 1)) * (1 - a * Q ^ j))) :
    hahnExtonCoeff Q a (j + 1) * ((1 - Q ^ (j + 1)) * (1 - a * Q ^ j)) =
      -(Q ^ (j + 1) * hahnExtonCoeff Q a j) := by
  rw [hahnExtonCoeff_succ, mul_assoc, Ring.inverse_mul_cancel _ hden, mul_one]

/-- **Closed form** `c_j = (−1)ʲ Q^{j(j−1)/2} Qʲ / ((Q; Q)_j (a; Q)_j)`, over any commutative ring
(`Ring.inverse` of a product is the product of the inverses). -/
theorem hahnExtonCoeff_closed {R : Type*} [CommRing R] (Q a : R) (j : ℕ) :
    hahnExtonCoeff Q a j =
      (-1 : R) ^ j * Q ^ (j * (j - 1) / 2) * Q ^ j * Ring.inverse (qPoch Q Q j * qPoch a Q j) := by
  induction j with
  | zero => simp
  | succ k ih =>
      rw [hahnExtonCoeff_succ, ih, qPoch_succ, qPoch_succ]
      simp only [Nat.add_sub_cancel, tri_succ_eq, Ring.mul_inverse_rev]
      rw [show Q * Q ^ k = Q ^ (k + 1) by ring]
      ring

/-! ### Base reciprocity and lattice shifts, over an ordered commutative ring

`1/x` is read as `Ring.inverse x`; the unit hypothesis is explicit. -/

section Reciprocity

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

open QOU.Core.RingInverse

/-- Explicit base reciprocity between the radial `E_q(2)` Jackson step `p = q₀⁻¹` (`Q = p²`)
and the `O_q(SU(2))` sphere Haar base `q₀²`: `Q = (q₀²)⁻¹`, `Q * q₀² = 1`, and `0 < Q < 1`
whenever `1 < q₀`. -/
theorem radial_base_inv_sphere_base {q0 : R} (hq0 : 1 < q0) (hu : IsUnit q0) :
    let p := Ring.inverse q0
    let Q := p ^ 2
    0 < p ∧ p < 1 ∧ 0 < Q ∧ Q < 1 ∧ Q = Ring.inverse (q0 ^ 2) ∧ Q * q0 ^ 2 = 1 := by
  dsimp only
  have hq0_pos : 0 < q0 := lt_trans zero_lt_one hq0
  have e := Ring.mul_inverse_cancel q0 hu
  have hp_pos : 0 < Ring.inverse q0 := inverse_pos_of_pos hq0_pos hu
  have hp_lt : Ring.inverse q0 < 1 := by nlinarith
  have hQ_pos : 0 < (Ring.inverse q0) ^ 2 := by positivity
  have hQ_lt : (Ring.inverse q0) ^ 2 < 1 := by nlinarith
  refine ⟨hp_pos, hp_lt, hQ_pos, hQ_lt, ?_, ?_⟩
  · rw [sq, sq, inverse_mul_of_isUnit hu hu]
  · linear_combination (Ring.inverse q0 * q0 + 1) * e

/-- Shifting a lattice index by `m` costs at most `p^{-|m|}`: for `0 < p < 1`,
`p^{|k+m|} ≤ p^{|k|} · (p⁻¹)^{|m|}`. -/
theorem pow_shift_natAbs_le {p : R} (hp0 : 0 < p) (hp1 : p < 1) (hu : IsUnit p) (k m : ℤ) :
    p ^ (k + m).natAbs ≤ p ^ k.natAbs * (Ring.inverse p) ^ m.natAbs := by
  have htri : k.natAbs ≤ (k + m).natAbs + m.natAbs := by omega
  have hle := pow_le_pow_of_le_one (le_of_lt hp0) (le_of_lt hp1) htri
  rw [pow_add] at hle
  have hi : 0 < Ring.inverse p := inverse_pos_of_pos hp0 hu
  have hmul := mul_le_mul_of_nonneg_right hle (by positivity : 0 ≤ (Ring.inverse p) ^ m.natAbs)
  rwa [mul_assoc, ← mul_pow, Ring.mul_inverse_cancel p hu, one_pow, mul_one] at hmul

end Reciprocity

/-! ### Euler `q`-exponential terms and their Gaussian majorant, over a commutative ring

The term `(-1)^i Q^{i(i-1)/2} w^i / (Q; Q)_i`, its majorant `Q^{i(i-1)/2} (B/(1-Q))^i` and the
two-variable kernel behind `hahnExtonPhi`, with `1/x` read as `Ring.inverse x`. The bounds hold
over any ordered commutative ring once `1 - Q` is a unit; the series they control live in
`QOU.Transcendental.Nuclear.QHankelOrthogonalityAndInversionReal`. -/

section EulerTerm

variable {R : Type*} [CommRing R]

/-- `i`-th term `(-1)^i Q^{i(i-1)/2} w^i / (Q; Q)_i` of Euler's `q`-exponential series. -/
noncomputable def qExpEulerTerm (Q w : R) (i : ℕ) : R :=
  (-1 : R) ^ i * Q ^ (i * (i - 1) / 2) * w ^ i * Ring.inverse (qPoch Q Q i)

@[simp] theorem qExpEulerTerm_zero (Q w : R) : qExpEulerTerm Q w 0 = 1 := by
  simp [qExpEulerTerm]

/-- Non-negative Gaussian majorant `Q^{i(i-1)/2} (B / (1 - Q))^i` for `qExpEulerTerm`. -/
noncomputable def eulerMajorant (Q B : R) (i : ℕ) : R :=
  Q ^ (i * (i - 1) / 2) * (B * Ring.inverse (1 - Q)) ^ i

/-- Symmetric two-variable double-sum kernel behind `hahnExtonPhi`. -/
noncomputable def phiKernel (Q b z : R) (ij : ℕ × ℕ) : R :=
  (-1 : R) ^ (ij.1 + ij.2) *
    Q ^ (ij.1 * (ij.1 - 1) / 2 + ij.2 * (ij.2 - 1) / 2 + ij.1 * ij.2) *
    b ^ ij.1 * z ^ ij.2 * Ring.inverse (qPoch Q Q ij.1 * qPoch Q Q ij.2)

/-- The kernel factors through two Euler terms: `φ_{ij} = Q^{ij}·e_i(b)·e_j(z)`. -/
theorem phiKernel_eq (Q b z : R) (ij : ℕ × ℕ) :
    phiKernel Q b z ij = Q ^ (ij.1 * ij.2) * (qExpEulerTerm Q b ij.1 * qExpEulerTerm Q z ij.2) := by
  unfold phiKernel qExpEulerTerm
  rw [Ring.mul_inverse_rev, pow_add (-1 : R), pow_add Q, pow_add Q]
  ring

variable [LinearOrder R] [IsStrictOrderedRing R]

open QOU.Core.RingInverse

private theorem inverse_nonneg_of_pos' {x : R} (hx : 0 < x) : 0 ≤ Ring.inverse x := by
  by_cases hu : IsUnit x
  · exact (inverse_pos_of_pos hx hu).le
  · rw [Ring.inverse_non_unit _ hu]

/-- Inverses reverse order between positive elements: `0 < a ≤ b`, `a` a unit, gives
`b⁻¹ ≤ a⁻¹` (a non-unit `b` has `Ring.inverse b = 0`). -/
private theorem inverse_le_inverse_of_le {a b : R} (ha : 0 < a) (hu : IsUnit a) (hab : a ≤ b) :
    Ring.inverse b ≤ Ring.inverse a := by
  have hia := inverse_pos_of_pos ha hu
  have ea := Ring.mul_inverse_cancel a hu
  by_cases hb : IsUnit b
  · have hib := inverse_pos_of_pos (lt_of_lt_of_le ha hab) hb
    have eb := Ring.mul_inverse_cancel b hb
    have h := mul_le_mul_of_nonneg_left hab (mul_nonneg hib.le hia.le)
    nlinarith
  · rw [Ring.inverse_non_unit _ hb]; exact hia.le

theorem eulerMajorant_nonneg {Q B : R} (hQ0 : 0 < Q) (hQ1 : Q < 1) (hB : 0 ≤ B) (i : ℕ) :
    0 ≤ eulerMajorant Q B i := by
  have h1Q := inverse_nonneg_of_pos' (sub_pos.mpr hQ1)
  unfold eulerMajorant
  positivity

/-- The Euler term is dominated by the Gaussian majorant: `|e_i(w)| ≤ Q^{i(i-1)/2} (B/(1-Q))^i`
whenever `|w| ≤ B`. -/
theorem norm_qExpEulerTerm_le {Q B w : R} (hQ0 : 0 < Q) (hQ1 : Q < 1) (hu : IsUnit (1 - Q))
    (hB : 0 ≤ B) (hw : |w| ≤ B) (i : ℕ) :
    |qExpEulerTerm Q w i| ≤ eulerMajorant Q B i := by
  rcases qPoch_self_bounds hQ0 hQ1 i with ⟨hp_ge, hp_pos, _⟩
  have h1Q : 0 < 1 - Q := sub_pos.mpr hQ1
  have hinvP := inverse_nonneg_of_pos' hp_pos
  have hle : Ring.inverse (qPoch Q Q i) ≤ Ring.inverse (1 - Q) ^ i := by
    rw [Ring.inverse_pow]
    exact inverse_le_inverse_of_le (pow_pos h1Q i) (hu.pow i) hp_ge
  unfold qExpEulerTerm eulerMajorant
  rw [abs_mul, abs_mul, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul,
    abs_of_pos (pow_pos hQ0 _), abs_pow, abs_of_nonneg hinvP, mul_pow, mul_assoc]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  have hwi : |w| ^ i ≤ B ^ i := pow_le_pow_left₀ (abs_nonneg w) hw i
  exact mul_le_mul hwi hle hinvP (by positivity)

/-- The two-variable kernel is dominated by the product of the two majorants. -/
theorem norm_phiKernel_le {Q B₁ B₂ b z : R} (hQ0 : 0 < Q) (hQ1 : Q < 1) (hu : IsUnit (1 - Q))
    (hB₁ : 0 ≤ B₁) (hB₂ : 0 ≤ B₂) (hb : |b| ≤ B₁) (hz : |z| ≤ B₂) (ij : ℕ × ℕ) :
    |phiKernel Q b z ij| ≤ eulerMajorant Q B₁ ij.1 * eulerMajorant Q B₂ ij.2 := by
  rw [phiKernel_eq, abs_mul, abs_mul, abs_of_nonneg (by positivity)]
  have hQij : Q ^ (ij.1 * ij.2) ≤ 1 := pow_le_one₀ (le_of_lt hQ0) (le_of_lt hQ1)
  have h1 := norm_qExpEulerTerm_le hQ0 hQ1 hu hB₁ hb ij.1
  have h2 := norm_qExpEulerTerm_le hQ0 hQ1 hu hB₂ hz ij.2
  calc Q ^ (ij.1 * ij.2) * (|qExpEulerTerm Q b ij.1| * |qExpEulerTerm Q z ij.2|)
      ≤ 1 * (eulerMajorant Q B₁ ij.1 * eulerMajorant Q B₂ ij.2) := by
        apply mul_le_mul hQij
          (mul_le_mul h1 h2 (abs_nonneg _) (eulerMajorant_nonneg hQ0 hQ1 hB₁ ij.1))
          (by positivity) zero_le_one
    _ = eulerMajorant Q B₁ ij.1 * eulerMajorant Q B₂ ij.2 := one_mul _

end EulerTerm

/-! ### The zigzag enumeration `ℕ ≃ ℤ` and symmetric windows -/

/-- Zigzag bijection `ℕ → ℤ` mapping `2n ↦ n` and `2n + 1 ↦ -(n + 1)`. -/
def intZigzag (m : ℕ) : ℤ :=
  if m % 2 = 0 then ((m / 2 : ℕ) : ℤ) else -((m / 2 + 1 : ℕ) : ℤ)

/-- Inverse of `intZigzag`. -/
def intZigzagInv (z : ℤ) : ℕ :=
  if 0 ≤ z then 2 * z.toNat else 2 * (-z - 1).toNat + 1

/-- Explicit zigzag equivalence `ℕ ≃ ℤ` aligning `Finset.range (2 * M)` with `[-M, M - 1]`. -/
def intZigzagEquiv : ℕ ≃ ℤ where
  toFun := intZigzag
  invFun := intZigzagInv
  left_inv m := by
    unfold intZigzag intZigzagInv
    by_cases hm : m % 2 = 0
    · have h0 : 0 ≤ ((m / 2 : ℕ) : ℤ) := Nat.cast_nonneg _
      simp only [hm, h0, ↓reduceIte, Int.toNat_natCast]
      omega
    · have hneg : ¬(0 ≤ -((m / 2 + 1 : ℕ) : ℤ)) := by omega
      have hsub : -(-((m / 2 + 1 : ℕ) : ℤ)) - 1 = ((m / 2 : ℕ) : ℤ) := by omega
      simp only [hm, hneg, ↓reduceIte, hsub, Int.toNat_natCast]
      omega
  right_inv z := by
    unfold intZigzag intZigzagInv
    by_cases hz : 0 ≤ z
    · simp only [hz, ↓reduceIte]
      have hmod : (2 * z.toNat) % 2 = 0 := by omega
      have hdiv : (2 * z.toNat) / 2 = z.toNat := by omega
      simp only [hmod, hdiv, ↓reduceIte]
      omega
    · simp only [hz, ↓reduceIte]
      have hmod : ¬((2 * (-z - 1).toNat + 1) % 2 = 0) := by omega
      have hdiv : (2 * (-z - 1).toNat + 1) / 2 = (-z - 1).toNat := by omega
      simp only [hmod, hdiv, ↓reduceIte]
      omega

theorem sum_range_intZigzag_eq_window {M' : Type*} [AddCommMonoid M'] (f : ℤ → M') (M : ℕ) :
    ∑ m ∈ range (2 * M), f (intZigzagEquiv m) =
      ∑ i ∈ range (2 * M), f (-(M : ℤ) + i) := by
  apply Finset.sum_nbij (fun m => if m % 2 = 0 then M + m / 2 else M - 1 - m / 2)
  · intro m hm
    simp only [mem_range] at hm ⊢
    by_cases hpar : m % 2 = 0 <;> simp [hpar] <;> omega
  · intro m₁ hm₁ m₂ hm₂ heq
    simp only [mem_coe, mem_range] at hm₁ hm₂
    dsimp only at heq
    by_cases h1 : m₁ % 2 = 0 <;> by_cases h2 : m₂ % 2 = 0 <;> simp [h1, h2] at heq <;> omega
  · intro i hi
    simp only [mem_coe, mem_range] at hi
    by_cases hge : M ≤ i
    · refine ⟨2 * (i - M), ?_, ?_⟩
      · simp only [mem_coe, mem_range]; omega
      · dsimp only
        have hpar : (2 * (i - M)) % 2 = 0 := by omega
        simp only [hpar, ↓reduceIte]; omega
    · refine ⟨2 * (M - 1 - i) + 1, ?_, ?_⟩
      · simp only [mem_coe, mem_range]; omega
      · dsimp only
        have hpar : ¬((2 * (M - 1 - i) + 1) % 2 = 0) := by omega
        simp only [hpar, ↓reduceIte]; omega
  · intro m hm
    simp only [mem_range] at hm
    change f (intZigzag m) = _
    unfold intZigzag
    by_cases hpar : m % 2 = 0
    · simp only [hpar, ↓reduceIte]
      congr 1; omega
    · simp only [hpar, ↓reduceIte]
      congr 1; omega

/-! ### Consequences of the analytic functional equations, over a commutative ring

Each lemma takes the analytic identity it rests on as a hypothesis (Euler's `q`-difference
equation, the symmetry and left contiguity of `Φ`), so the real file supplies the one
archimedean input and the algebra lives here. -/

section FunctionalEquations

variable {R : Type*} [CommRing R]

/-- Iterating Euler's `q`-difference equation `E(w) = (1 − w)·E(Q w)` `r` times:
`E(w) = (w; Q)_r · E(w Q^r)`. -/
theorem qExpEuler_iter {Q : R} {E : R → R} (hE : ∀ w, E w = (1 - w) * E (Q * w))
    (w : R) (r : ℕ) : E w = qPoch w Q r * E (w * Q ^ r) := by
  induction r with
  | zero => simp
  | succ k ih =>
      rw [ih, hE (w * Q ^ k), qPoch_succ]
      have hmul : Q * (w * Q ^ k) = w * Q ^ (k + 1) := by rw [pow_succ]; ring
      rw [hmul]
      ring

/-- A solution of Euler's `q`-difference equation vanishes at every `Q^{−s}`: the factor
`1 − Q^{−s}·Q^s` of `(Q^{−s}; Q)_{s+1}` is zero. -/
theorem qExpEuler_neg_pow_zero {Q : R} {E : R → R} (hE : ∀ w, E w = (1 - w) * E (Q * w))
    (hu : IsUnit Q) (s : ℕ) : E (Ring.inverse Q ^ s) = 0 := by
  rw [qExpEuler_iter hE _ (s + 1)]
  have hp0 : qPoch (Ring.inverse Q ^ s) Q (s + 1) = 0 := by
    unfold qPoch
    refine Finset.prod_eq_zero (Finset.mem_range.mpr (Nat.lt_succ_self s)) ?_
    rw [← mul_pow, Ring.inverse_mul_cancel Q hu, one_pow, sub_self]
  rw [hp0, zero_mul]

/-- **Second Darboux contiguity from the first and symmetry:** if `Φ(b, z) = Φ(z, b)` and
`Φ(b Q, z) − Φ(b, z) = b Φ(b Q, Q z)`, then `Φ(b, Q z) − Φ(b, z) = z Φ(b Q, Q z)`. -/
theorem hahnExtonPhi_contiguity_right {Q : R} {Φ : R → R → R}
    (hsymm : ∀ b z, Φ b z = Φ z b)
    (hleft : ∀ b z, Φ (b * Q) z - Φ b z = b * Φ (b * Q) (Q * z)) (b z : R) :
    Φ b (Q * z) - Φ b z = z * Φ (b * Q) (Q * z) := by
  rw [hsymm b (Q * z), hsymm b z, hsymm (b * Q) (Q * z), mul_comm Q z, mul_comm b Q]
  exact hleft z b

/-- **The three-term Jacobi recurrence from the two Darboux contiguities.** If a lattice family
`F` (at `t`) and `G` (at `p t`) satisfy the lowering relation `F_k − t F_{k−1} = p^k G_k` and the
raising relation `F_k = p^{−k} G_k − p^{1−k} t G_{k+1}`, then
`t (F_{k+1} + F_{k−1}) − (1 + t²) F_k = −(p²)^k F_k`. Here `p` is a unit and `p^k` its
integer power. -/
theorem qBesselLattice_jacobi_eq {u : Rˣ} {t : R} {F G : ℤ → R}
    (hd1 : ∀ k : ℤ, F k - t * F (k - 1) = ((u ^ k : Rˣ) : R) * G k)
    (hd2 : ∀ k : ℤ, F k = ((u ^ (-k) : Rˣ) : R) * G k - ((u ^ (1 - k) : Rˣ) : R) * t * G (k + 1))
    (k : ℤ) :
    t * (F (k + 1) + F (k - 1)) - (1 + t ^ 2) * F k = -(((u ^ 2) ^ k : Rˣ) : R) * F k := by
  have h1 := hd1 k
  have h1n := hd1 (k + 1)
  rw [show k + 1 - 1 = k by ring] at h1n
  have h2 := hd2 k
  have e1 : (((u ^ 2) ^ k : Rˣ) : R) * ((u ^ (-k) : Rˣ) : R) = ((u ^ k : Rˣ) : R) := by
    rw [← Units.val_mul]; congr 1; group
  have e2 : (((u ^ 2) ^ k : Rˣ) : R) * ((u ^ (1 - k) : Rˣ) : R) = ((u ^ (k + 1) : Rˣ) : R) := by
    rw [← Units.val_mul]; congr 1; group
  linear_combination t * h1n - h1 + (((u ^ 2) ^ k : Rˣ) : R) * h2 + G k * e1 - t * G (k + 1) * e2

/-- **The Hahn–Exton `q`-difference equation gives the lattice hypothesis of
`QOU.Nuclear.QHankel.jacobi_form`.** If `S` satisfies
`a S(Q² y) − (Q + a) S(Q y) + Q S(y) + Q² y S(Q y) = 0` with `a = Q t²` (`Q`, `t` units), then
`s_k = S(Q^k)` satisfies the symmetric three-term form on `ℤ`. -/
theorem hahnExtonSeries_jacobi_form {Q t : Rˣ} {S : R → R}
    (hqd : ∀ y : R, ((Q : R) * (t : R) ^ 2) * S ((Q : R) ^ 2 * y)
      - ((Q : R) + (Q : R) * (t : R) ^ 2) * S ((Q : R) * y)
      + (Q : R) * S y + (Q : R) ^ 2 * y * S ((Q : R) * y) = 0) (k : ℤ) :
    (t : R) * (((t ^ (k + 1) : Rˣ) : R) * S ((Q ^ (k + 1) : Rˣ) : R)
        + ((t ^ (k - 1) : Rˣ) : R) * S ((Q ^ (k - 1) : Rˣ) : R)) -
      (1 + (t : R) ^ 2) * (((t ^ k : Rˣ) : R) * S ((Q ^ k : Rˣ) : R)) =
      -(((Q ^ k : Rˣ) : R) * (((t ^ k : Rˣ) : R) * S ((Q ^ k : Rˣ) : R))) := by
  refine QOU.Nuclear.QHankel.jacobi_form Q t (fun m => S ((Q ^ m : Rˣ) : R)) (fun j => ?_) k
  have h := hqd ((Q ^ j : Rˣ) : R)
  have e1 : (Q : R) * ((Q ^ j : Rˣ) : R) = ((Q ^ (j + 1) : Rˣ) : R) := by
    rw [zpow_add_one, Units.val_mul, mul_comm]
  have e2 : (Q : R) ^ 2 * ((Q ^ j : Rˣ) : R) = ((Q ^ (j + 2) : Rˣ) : R) := by
    rw [show j + 2 = j + 1 + 1 by ring, zpow_add_one, zpow_add_one, Units.val_mul, Units.val_mul]
    ring
  rw [e1, e2] at h
  have ei := Units.inv_mul Q
  have e3 : (Q : R) * ((Q ^ (j + 1) : Rˣ) : R) = ((Q ^ (j + 2) : Rˣ) : R) := by
    rw [show j + 2 = j + 1 + 1 by ring, zpow_add_one (Q) (j + 1), Units.val_mul]
    ring
  try dsimp only
  linear_combination ((Q⁻¹ : Rˣ) : R) * h
    + ((Q⁻¹ : Rˣ) : R) * S ((Q ^ (j + 1) : Rˣ) : R) * e3
    - ((t : R) ^ 2 * S ((Q ^ (j + 2) : Rˣ) : R)
        - (1 + (t : R) ^ 2 - ((Q ^ (j + 1) : Rˣ) : R)) * S ((Q ^ (j + 1) : Rˣ) : R)
        + S ((Q ^ j : Rˣ) : R)) * ei

end FunctionalEquations

end QOU.Transcendental.Nuclear.QHankelReal
