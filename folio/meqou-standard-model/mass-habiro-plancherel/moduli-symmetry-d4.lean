import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Data.Complex.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FinCases
import Mathlib.Logic.Function.Iterate
import MathlibExt.GroupTheory.DihedralTranslationInversion


/-!
# QOU.Archimedean.moduli_symmetry_d4 — Dihedral D₄-action on ℂ×

The two natural involutions σ : q ↦ iq (complex rotation by π/2)
and τ : q ↦ q⁻¹ (Hecke bar involution) generate a faithful action
of the dihedral group D₄ of order 8 on ℂ×.

This file proves the dihedral relations σ⁴ = id, τ² = id (on ℂ×),
and (στ)² = id, which together yield the D₄ presentation.

LaTeX label: `prop:moduli-symmetry-d4`

## References

- [leitner2026] §6/moduli-symmetry-d4
- [leitner2026] §6/golden-quartet-galois
- [leitner2026] §5/baryon-integration-limit
-/

namespace QOU.Archimedean.ModuliSymmetryD4

open Complex

/-- The complex rotation σ : q ↦ iq. -/
noncomputable def sigma (q : ℂ) : ℂ := I * q

/-- The bar involution τ : q ↦ q⁻¹. -/
noncomputable def tau (q : ℂ) : ℂ := q⁻¹

/-- σ has order dividing 4: σ⁴(q) = q for every q. -/
-- Ref: [leitner2026] §6/moduli-symmetry-d4
theorem sigma_pow_four (q : ℂ) : sigma (sigma (sigma (sigma q))) = q := by
  unfold sigma
  have hII : I * I = -1 := Complex.I_mul_I
  calc I * (I * (I * (I * q)))
      = (I * I) * (I * I) * q := by ring
    _ = (-1) * (-1) * q := by rw [hII]
    _ = q := by ring

/-- τ has order dividing 2: τ²(q) = q for nonzero q. -/
-- Ref: [leitner2026] §6/moduli-symmetry-d4
theorem tau_pow_two (q : ℂ) (_ : q ≠ 0) : tau (tau q) = q := by
  unfold tau
  exact inv_inv q

/-- σ maps nonzero to nonzero. -/
-- Ref: [leitner2026] §6/moduli-symmetry-d4
theorem sigma_ne_zero (q : ℂ) (hq : q ≠ 0) : sigma q ≠ 0 := by
  unfold sigma
  exact mul_ne_zero Complex.I_ne_zero hq

/-- τ maps nonzero to nonzero. -/
-- Ref: [leitner2026] §6/moduli-symmetry-d4
theorem tau_ne_zero (q : ℂ) (hq : q ≠ 0) : tau q ≠ 0 := by
  unfold tau
  exact inv_ne_zero hq

/-- σ⁻¹(q) = -i · q (since I⁻¹ = -I). -/
-- Ref: [leitner2026] §6/moduli-symmetry-d4
theorem I_inv : I⁻¹ = -I := by
  have h : I * (-I) = 1 := by
    have h2 : I * I = -1 := Complex.I_mul_I
    rw [mul_neg, h2, neg_neg]
  exact (eq_inv_of_mul_eq_one_right h).symm

/-- The composition (σ ∘ τ) is its own inverse: (στ)²(q) = q for nonzero q.
    This is the dihedral commutation, equivalent to τστ = σ⁻¹. -/
-- Ref: [leitner2026] §6/moduli-symmetry-d4
theorem sigma_tau_involution (q : ℂ) (hq : q ≠ 0) :
    sigma (tau (sigma (tau q))) = q := by
  unfold sigma tau
  -- Compute step by step. τ(q) = q⁻¹. σ(q⁻¹) = I · q⁻¹.
  -- τ(I · q⁻¹) = (I · q⁻¹)⁻¹ = I⁻¹ · q = (-I) · q.
  -- σ((-I) · q) = I · (-I) · q = -I² · q = -(-1) · q = q. ✓
  have hI : (I : ℂ) ≠ 0 := Complex.I_ne_zero
  have hqi : q⁻¹ ≠ 0 := inv_ne_zero hq
  have h1 : (I * q⁻¹)⁻¹ = I⁻¹ * q := by
    rw [mul_inv, inv_inv]
  have h2 : I⁻¹ = -I := I_inv
  have h3 : I * I = -1 := Complex.I_mul_I
  calc I * (I * q⁻¹)⁻¹
      = I * (I⁻¹ * q) := by rw [h1]
    _ = (I * I⁻¹) * q := by ring
    _ = 1 * q := by rw [mul_inv_cancel₀ hI]
    _ = q := one_mul q

/-- **Dihedral D₄-action on ℂ×** (Proposition):

    σ : q ↦ iq has order dividing 4 (σ⁴ = id), τ : q ↦ q⁻¹ has order
    dividing 2 (τ² = id on ℂ×), and they satisfy the dihedral
    commutation (στ)² = id.

    Together with σ ≠ id (σ has actual order 4 since I⁴ = 1 and
    I, I², I³ are distinct from 1), τ ≠ id (since q ≠ q⁻¹ for, e.g.,
    q = 2), and σ ≠ τ, this presents D₄ of order 8 acting on ℂ×. -/
-- Ref: [leitner2026] §6/moduli-symmetry-d4
theorem moduli_symmetry_d4 :
    (∀ q : ℂ, sigma (sigma (sigma (sigma q))) = q) ∧
    (∀ q : ℂ, q ≠ 0 → tau (tau q) = q) ∧
    (∀ q : ℂ, q ≠ 0 → sigma (tau (sigma (tau q))) = q) :=
  ⟨sigma_pow_four,
   tau_pow_two,
   sigma_tau_involution⟩

/-- The element `σᵏ τᵉ` of `D₄` acting on `ℂ^×`. -/
noncomputable def d4Act (k : Fin 4) (e : Bool) (q : ℂ) : ℂ :=
  I ^ (k : ℕ) * (if e then q⁻¹ else q)

/-- `d4Act k e` is the composite `σᵏ ∘ τᵉ` of the two generators. -/
theorem d4Act_eq (k : Fin 4) (e : Bool) (q : ℂ) :
    d4Act k e q = sigma^[k] (if e then tau q else q) := by
  have it : ∀ (n : ℕ) (w : ℂ), sigma^[n] w = I ^ n * w := by
    intro n
    induction n with
    | zero => intro w; simp
    | succ n ih =>
      intro w
      rw [Function.iterate_succ_apply', ih]; unfold sigma; ring
  unfold d4Act
  cases e <;> simp [tau, it]

/-- **Faithfulness and the golden octet.** For a real `x > 0` with `x ≠ 1`
    (in particular `x = φ`), the eight elements `σᵏ τᵉ` of `D₄` send `x` to
    eight distinct points.  An orbit of size `8` under a quotient of `D₄`
    forces the acting group to have order `8`, so the action is faithful and
    free on the orbit. -/
theorem d4_orbit_injective (x : ℝ) (hx : 0 < x) (hx1 : x ≠ 1) :
    Function.Injective (fun p : Fin 4 × Bool => d4Act p.1 p.2 (x : ℂ)) := by
  have hxi : 0 < x⁻¹ := inv_pos.mpr hx
  have hne : x⁻¹ ≠ x := by
    intro h
    have : x * x = 1 := by
      have := congrArg (· * x) h; (try simp only at this)
      rw [inv_mul_cancel₀ hx.ne'] at this; exact this.symm
    have : (x - 1) * (x + 1) = 0 := by nlinarith
    rcases mul_eq_zero.mp this with h' | h'
    · exact hx1 (by linarith)
    · linarith
  rintro ⟨k, e⟩ ⟨l, f⟩ h
  simp only [d4Act] at h
  fin_cases k <;> fin_cases l <;> cases e <;> cases f <;>
    simp [Complex.ext_iff, pow_succ, ← Complex.ofReal_inv] at h ⊢ <;>
    first
    | linarith
    | exact hne h
    | exact hne h.symm

/-- **Dihedral `D₄`-action on `ℂ^×`, faithful, with the golden octet as a
    free orbit** (`prop:moduli-symmetry-d4`): the relations
    `σ⁴ = τ² = (στ)² = 1`, and the eight elements `σᵏ τᵉ` send
    `φ = (1 + √5)/2` to eight distinct points. -/
theorem moduli_symmetry_d4_faithful :
    ((∀ q : ℂ, sigma (sigma (sigma (sigma q))) = q) ∧
      (∀ q : ℂ, q ≠ 0 → tau (tau q) = q) ∧
      (∀ q : ℂ, q ≠ 0 → sigma (tau (sigma (tau q))) = q)) ∧
    Function.Injective
      (fun p : Fin 4 × Bool => d4Act p.1 p.2 (((1 + Real.sqrt 5) / 2 : ℝ) : ℂ)) := by
  have h5 : 1 < Real.sqrt 5 := by
    rw [show (1 : ℝ) = Real.sqrt 1 by simp]
    exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)
  refine ⟨moduli_symmetry_d4, d4_orbit_injective _ (by linarith) ?_⟩
  intro h; linarith

/-! ## The golden octet: rows, real and imaginary points, the octic

Ring-first (§7c): the octic facts hold in any commutative ring with `i² = −1`
and a golden element `x² = x + 1` with inverse `y` (`x·y = 1`); `ℂ` and
`φ = (1 + √5)/2` are the specialisation. -/

section OctetRing

variable {R : Type*} [CommRing R]

/-- A zero of `P(w) = w⁴ − 3w² + 1` gives zeros `iᵏ·w` of `z⁸ − 7z⁴ + 1`. -/
theorem octic_of_quartic (i w : R) (hi : i * i = -1)
    (hw : w ^ 4 - 3 * w ^ 2 + 1 = 0) (k : ℕ) :
    (i ^ k * w) ^ 8 - 7 * (i ^ k * w) ^ 4 + 1 = 0 := by
  have h4 : i ^ 4 = 1 := by linear_combination (i * i - 1) * hi
  have hk : (i ^ k) ^ 4 = 1 := by rw [← pow_mul, mul_comm, pow_mul, h4, one_pow]
  have e4 : (i ^ k * w) ^ 4 = w ^ 4 := by rw [mul_pow, hk, one_mul]
  have e8 : (i ^ k * w) ^ 8 = w ^ 8 := by
    rw [show (8 : ℕ) = 4 * 2 by rfl, pow_mul, e4, ← pow_mul]
  rw [e8, e4]
  linear_combination (w ^ 4 + 3 * w ^ 2 + 1) * hw

/-- A golden element and its inverse are zeros of the golden-quartet quartic. -/
theorem golden_quartic (x y : R) (hx : x ^ 2 = x + 1) (hxy : x * y = 1) :
    x ^ 4 - 3 * x ^ 2 + 1 = 0 ∧ y ^ 4 - 3 * y ^ 2 + 1 = 0 := by
  have hy : y ^ 2 + y - 1 = 0 := by
    linear_combination (-(y ^ 2)) * hx + (x * y + 1 - y) * hxy
  exact ⟨by linear_combination (x ^ 2 + x - 1) * hx,
    by linear_combination (y ^ 2 - y - 1) * hy⟩

end OctetRing

/-- `φ = (1 + √5)/2` satisfies `φ² = φ + 1`. -/
theorem golden_sq : ((1 + Real.sqrt 5) / 2) ^ 2 = (1 + Real.sqrt 5) / 2 + 1 := by
  have h := Real.sq_sqrt (show (0 : ℝ) ≤ 5 by norm_num)
  linear_combination h / 4

/-- `σ` moves along a row of the octet table, `τ` swaps the two rows. -/
theorem d4Act_rows (k : Fin 4) (q : ℂ) :
    (∀ e : Bool, sigma (d4Act k e q) = d4Act (k + 1) e q) ∧
    tau (d4Act k false q) = d4Act (-k) true q := by
  have hI : I ^ 4 = 1 := by rw [show (4 : ℕ) = 2 * 2 by rfl, pow_mul, I_sq]; norm_num
  constructor
  · intro e
    cases e <;> fin_cases k <;> simp [d4Act, sigma, pow_succ] <;> ring_nf <;> simp [I_sq]
  · have hn1 : ((-1 : Fin 4) : ℕ) = 3 := rfl
    have hn2 : ((-2 : Fin 4) : ℕ) = 2 := rfl
    have hn3 : ((-3 : Fin 4) : ℕ) = 1 := rfl
    fin_cases k <;> simp [d4Act, tau, pow_succ, hn1, hn2, hn3, mul_comm]

/-- The real points of the octet are the `k ∈ {0, 2}` columns (`±x, ±x⁻¹`, the
    golden quartet when `x = φ`), the purely imaginary points the `k ∈ {1, 3}`
    columns (its `π/2`-rotation), for any real `x ≠ 0`. -/
theorem d4Act_real_imag (x : ℝ) (hx : x ≠ 0) (k : Fin 4) (e : Bool) :
    ((d4Act k e (x : ℂ)).im = 0 ↔ (k = 0 ∨ k = 2)) ∧
    ((d4Act k e (x : ℂ)).re = 0 ↔ (k = 1 ∨ k = 3)) := by
  have hxi : x⁻¹ ≠ 0 := inv_ne_zero hx
  fin_cases k <;> cases e <;>
    simp [d4Act, pow_succ, Complex.mul_re, Complex.mul_im, ← Complex.ofReal_inv, hx, hxi]

/-- **`prop:moduli-symmetry-d4`, whole statement.** With `σ(q) = iq`,
    `τ(q) = q⁻¹` on `ℂ^×` and `φ = (1 + √5)/2`:
    the relations `σ⁴ = τ² = (στ)² = 1`; the eight elements `σᵏτᵉ`
    (`d4Act k e = σᵏ ∘ τᵉ`) send `φ` to eight distinct points, so the action is
    faithful and `G₈ = D₄·φ` has eight elements; `σ` moves along each row
    `{iᵏφ}`, `{iᵏφ⁻¹}` and `τ` carries the first row to the second; the real
    points of `G₈` are the `k ∈ {0,2}` ones (the golden quartet `±φ, ±φ⁻¹`) and
    the purely imaginary ones the `k ∈ {1,3}` ones (`iQ`); every point of `G₈`
    is a zero of `z⁸ − 7z⁴ + 1 = P(z)·P(z/i)`, so the eight distinct points are
    its eight roots. -/
theorem moduli_symmetry_d4_statement :
    ((∀ q : ℂ, sigma (sigma (sigma (sigma q))) = q) ∧
      (∀ q : ℂ, q ≠ 0 → tau (tau q) = q) ∧
      (∀ q : ℂ, q ≠ 0 → sigma (tau (sigma (tau q))) = q)) ∧
    (∀ (k : Fin 4) (e : Bool) (q : ℂ),
      d4Act k e q = sigma^[k] (if e then tau q else q)) ∧
    Function.Injective
      (fun p : Fin 4 × Bool => d4Act p.1 p.2 (((1 + Real.sqrt 5) / 2 : ℝ) : ℂ)) ∧
    (∀ k : Fin 4,
      (∀ e : Bool, sigma (d4Act k e (((1 + Real.sqrt 5) / 2 : ℝ) : ℂ))
          = d4Act (k + 1) e (((1 + Real.sqrt 5) / 2 : ℝ) : ℂ)) ∧
      tau (d4Act k false (((1 + Real.sqrt 5) / 2 : ℝ) : ℂ))
          = d4Act (-k) true (((1 + Real.sqrt 5) / 2 : ℝ) : ℂ)) ∧
    (∀ (k : Fin 4) (e : Bool),
      ((d4Act k e (((1 + Real.sqrt 5) / 2 : ℝ) : ℂ)).im = 0 ↔ (k = 0 ∨ k = 2)) ∧
      ((d4Act k e (((1 + Real.sqrt 5) / 2 : ℝ) : ℂ)).re = 0 ↔ (k = 1 ∨ k = 3))) ∧
    (∀ z : ℂ, (z ^ 4 - 3 * z ^ 2 + 1) * (z ^ 4 + 3 * z ^ 2 + 1) = z ^ 8 - 7 * z ^ 4 + 1 ∧
      (z * I⁻¹) ^ 4 - 3 * (z * I⁻¹) ^ 2 + 1 = z ^ 4 + 3 * z ^ 2 + 1) ∧
    (∀ (k : Fin 4) (e : Bool),
      (d4Act k e (((1 + Real.sqrt 5) / 2 : ℝ) : ℂ)) ^ 8
        - 7 * (d4Act k e (((1 + Real.sqrt 5) / 2 : ℝ) : ℂ)) ^ 4 + 1 = 0) ∧
    (∀ z : ℂ,
      z ^ 8 - 7 * z ^ 4 + 1 = 0 ↔
        ∃ (k : Fin 4) (e : Bool),
          z = d4Act k e (((1 + Real.sqrt 5) / 2 : ℝ) : ℂ)) := by
  set φ : ℝ := (1 + Real.sqrt 5) / 2 with hφ
  have h5 : 1 < Real.sqrt 5 := by
    rw [show (1 : ℝ) = Real.sqrt 1 by simp]
    exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)
  have hφ0 : φ ≠ 0 := by rw [hφ]; intro h; linarith
  have hφc : (φ : ℂ) ≠ 0 := by exact_mod_cast hφ0
  have hI : I * I = -1 := Complex.I_mul_I
  have hsq : (φ : ℂ) ^ 2 = (φ : ℂ) + 1 := by
    rw [hφ]; exact_mod_cast golden_sq
  have hroots : ∀ (k : Fin 4) (e : Bool),
      (d4Act k e (φ : ℂ)) ^ 8 - 7 * (d4Act k e (φ : ℂ)) ^ 4 + 1 = 0 := by
    intro k e
    obtain ⟨hx, hy⟩ := golden_quartic (φ : ℂ) (φ : ℂ)⁻¹ hsq (mul_inv_cancel₀ hφc)
    cases e
    · simpa [d4Act] using octic_of_quartic I (φ : ℂ) hI hx k
    · simpa [d4Act] using octic_of_quartic I (φ : ℂ)⁻¹ hI hy k
  refine ⟨moduli_symmetry_d4_faithful.1, d4Act_eq, moduli_symmetry_d4_faithful.2,
    fun k => d4Act_rows k _, fun k e => d4Act_real_imag φ hφ0 k e,
    fun z => ⟨by ring, ?_⟩, hroots, fun z => ⟨?_, ?_⟩⟩
  · rw [I_inv]
    linear_combination (z ^ 4 * (I * I - 1) - 3 * z ^ 2) * hI
  · intro hz
    set x : ℂ := (φ : ℂ)
    set y : ℂ := (φ : ℂ)⁻¹
    have hxy : x * y = 1 := mul_inv_cancel₀ hφc
    have hx0 : x ^ 2 - x - 1 = 0 := by linear_combination hsq
    have hy0 : y ^ 2 + y - 1 = 0 := by
      linear_combination (-(y ^ 2)) * hx0 + (x * y + 1 - y) * hxy
    have hsub : x - y - 1 = 0 := by
      linear_combination y * hx0 - (x - 1) * hxy
    have hsum : x ^ 2 + y ^ 2 = 3 := by
      linear_combination hx0 + hy0 + hsub
    have hf1 : z ^ 4 - 3 * z ^ 2 + 1 = (z - x) * (z + x) * (z - y) * (z + y) := by
      linear_combination (z ^ 2) * hsum - (x * y + 1) * hxy
    have hf2 : z ^ 4 + 3 * z ^ 2 + 1 =
        (z - I * x) * (z + I * x) * (z - I * y) * (z + I * y) := by
      have hIsq : I ^ 2 = -1 := Complex.I_sq
      calc z ^ 4 + 3 * z ^ 2 + 1
          = (z ^ 2 + x ^ 2) * (z ^ 2 + y ^ 2) := by
            linear_combination (-(z ^ 2)) * hsum - (x * y + 1) * hxy
        _ = (z ^ 2 - I ^ 2 * x ^ 2) * (z ^ 2 - I ^ 2 * y ^ 2) := by rw [hIsq]; ring
        _ = (z - I * x) * (z + I * x) * (z - I * y) * (z + I * y) := by ring
    have hprod : (z ^ 4 - 3 * z ^ 2 + 1) * (z ^ 4 + 3 * z ^ 2 + 1) = 0 := by
      linear_combination hz
    rcases mul_eq_zero.mp hprod with h1 | h2
    · rw [hf1] at h1
      rcases mul_eq_zero.mp h1 with h1a | h4
      · rcases mul_eq_zero.mp h1a with h1b | h3
        · rcases mul_eq_zero.mp h1b with h1c | h2c
          · exact ⟨0, false, by simp [d4Act]; linear_combination h1c⟩
          · exact ⟨2, false, by simp [d4Act, pow_succ, hI]; linear_combination h2c⟩
        · exact ⟨0, true, by simp [d4Act]; linear_combination h3⟩
      · exact ⟨2, true, by simp [d4Act, pow_succ, hI]; linear_combination h4⟩
    · rw [hf2] at h2
      rcases mul_eq_zero.mp h2 with h2a | h4
      · rcases mul_eq_zero.mp h2a with h2b | h3
        · rcases mul_eq_zero.mp h2b with h1c | h2c
          · exact ⟨1, false, by simp [d4Act]; linear_combination h1c⟩
          · exact ⟨3, false, by simp [d4Act, pow_succ, hI]; linear_combination h2c⟩
        · exact ⟨1, true, by simp [d4Act]; linear_combination h3⟩
      · exact ⟨3, true, by simp [d4Act, pow_succ, hI]; linear_combination h4⟩
  · rintro ⟨k, e, rfl⟩
    exact hroots k e

/-- The unit `i` of `ℂ`. -/
noncomputable def iU : ℂˣ := Units.mk0 I I_ne_zero

theorem iU_sq : iU ^ 2 = -1 := by
  apply Units.ext
  rw [Units.val_pow_eq_pow_val, Units.val_neg, Units.val_one]
  exact I_sq

theorem iU_pow_four : iU ^ 4 = 1 := by
  rw [show 4 = 2 * 2 from rfl, pow_mul, iU_sq, neg_one_sq]

theorem orderOf_iU : orderOf iU = 4 := by
  refine orderOf_eq_prime_pow (p := 2) (n := 1) ?_ iU_pow_four
  rw [pow_one, iU_sq]
  intro h
  have := congrArg (fun u : ℂˣ => (u : ℂ).re) h
  norm_num at this

/-- The square of a unit is a power of `i` exactly when the unit is an eighth root of unity. -/
theorem sq_mem_zpowers_iU (x : ℂˣ) : x ^ 2 ∈ Subgroup.zpowers iU ↔ x ^ 8 = 1 := by
  constructor
  · rintro ⟨k, hk⟩
    have hk : iU ^ k = x ^ 2 := hk
    rw [show 8 = 2 * 4 from rfl, pow_mul, ← hk, ← zpow_natCast, ← zpow_mul, mul_comm, zpow_mul,
      zpow_natCast, iU_pow_four, one_zpow]
  · intro h
    have h' : ((x : ℂ) ^ 2 - 1) * ((x : ℂ) ^ 2 + 1) * (((x : ℂ) ^ 2 - I) * ((x : ℂ) ^ 2 + I)) = 0 := by
      have h8 : (x : ℂ) ^ 8 = 1 := by
        rw [← Units.val_pow_eq_pow_val, h, Units.val_one]
      linear_combination h8 - ((x : ℂ) ^ 4 - 1) * I_sq
    have v : ∀ k : ℕ, (x : ℂ) ^ 2 = I ^ k → x ^ 2 ∈ Subgroup.zpowers iU := fun k hk =>
      ⟨k, by
        apply Units.ext
        show ((iU ^ (k : ℤ) : ℂˣ) : ℂ) = ((x ^ 2 : ℂˣ) : ℂ)
        rw [zpow_natCast, Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val, hk]; rfl⟩
    rcases mul_eq_zero.mp h' with h | h <;> rcases mul_eq_zero.mp h with h | h
    · exact v 0 (by linear_combination h)
    · exact v 2 (by rw [I_sq]; linear_combination h)
    · exact v 1 (by linear_combination h)
    · exact v 3 (by linear_combination h - I * I_sq)

/-- **`thm:moduli-symmetry-d4`, every item.** The first eight clauses are
    `moduli_symmetry_d4_statement`. The last clause is the group: there is a homomorphism `ρ` from
    the dihedral group of order `8` to the permutations of `ℂ^×` in which the rotation acts by
    `σ(q) = i q` and the reflection by `τ(q) = q⁻¹`. It is injective, so the action is faithful.
    The orbit of `φ` is the golden octet, and the orbit of `x` is free exactly when `x⁸ ≠ 1`; this
    holds for `φ`. -/
theorem moduli_symmetry_d4_every_item :
    (((∀ q : ℂ, sigma (sigma (sigma (sigma q))) = q) ∧
      (∀ q : ℂ, q ≠ 0 → tau (tau q) = q) ∧
      (∀ q : ℂ, q ≠ 0 → sigma (tau (sigma (tau q))) = q)) ∧
    (∀ (k : Fin 4) (e : Bool) (q : ℂ),
      d4Act k e q = sigma^[k] (if e then tau q else q)) ∧
    Function.Injective
      (fun p : Fin 4 × Bool => d4Act p.1 p.2 (((1 + Real.sqrt 5) / 2 : ℝ) : ℂ)) ∧
    (∀ k : Fin 4,
      (∀ e : Bool, sigma (d4Act k e (((1 + Real.sqrt 5) / 2 : ℝ) : ℂ))
          = d4Act (k + 1) e (((1 + Real.sqrt 5) / 2 : ℝ) : ℂ)) ∧
      tau (d4Act k false (((1 + Real.sqrt 5) / 2 : ℝ) : ℂ))
          = d4Act (-k) true (((1 + Real.sqrt 5) / 2 : ℝ) : ℂ)) ∧
    (∀ (k : Fin 4) (e : Bool),
      ((d4Act k e (((1 + Real.sqrt 5) / 2 : ℝ) : ℂ)).im = 0 ↔ (k = 0 ∨ k = 2)) ∧
      ((d4Act k e (((1 + Real.sqrt 5) / 2 : ℝ) : ℂ)).re = 0 ↔ (k = 1 ∨ k = 3))) ∧
    (∀ z : ℂ, (z ^ 4 - 3 * z ^ 2 + 1) * (z ^ 4 + 3 * z ^ 2 + 1) = z ^ 8 - 7 * z ^ 4 + 1 ∧
      (z * I⁻¹) ^ 4 - 3 * (z * I⁻¹) ^ 2 + 1 = z ^ 4 + 3 * z ^ 2 + 1) ∧
    (∀ (k : Fin 4) (e : Bool),
      (d4Act k e (((1 + Real.sqrt 5) / 2 : ℝ) : ℂ)) ^ 8
        - 7 * (d4Act k e (((1 + Real.sqrt 5) / 2 : ℝ) : ℂ)) ^ 4 + 1 = 0) ∧
    (∀ z : ℂ,
      z ^ 8 - 7 * z ^ 4 + 1 = 0 ↔
        ∃ (k : Fin 4) (e : Bool),
          z = d4Act k e (((1 + Real.sqrt 5) / 2 : ℝ) : ℂ))) ∧
    ∃ ρ : DihedralGroup 4 →* Equiv.Perm ℂˣ,
      (∀ u, ((ρ (.r 1) u : ℂˣ) : ℂ) = sigma u) ∧ (∀ u, ((ρ (.sr 0) u : ℂˣ) : ℂ) = tau u) ∧
      Function.Injective ρ ∧
      (∀ x : ℂˣ, (Function.Injective fun g => ρ g x) ↔ x ^ 8 ≠ 1) ∧
      ∀ x : ℂˣ, (x : ℂ) = (((1 + Real.sqrt 5) / 2 : ℝ) : ℂ) → x ^ 8 ≠ 1 ∧
        ∀ z : ℂ, (∃ g, ((ρ g x : ℂˣ) : ℂ) = z) ↔
          ∃ (k : Fin 4) (e : Bool), z = d4Act k e (((1 + Real.sqrt 5) / 2 : ℝ) : ℂ) := by
  refine ⟨moduli_symmetry_d4_statement, ?_⟩
  obtain ⟨ρ, h1, h2, h3, h4, h5⟩ :=
    MathlibExt.DihedralUnits.dihedral_translation_inversion iU_pow_four
  refine ⟨ρ, fun u => ?_, fun u => ?_, h4.mpr ⟨orderOf_iU, iU, ?_⟩, fun x => ?_, fun x hx => ⟨?_, ?_⟩⟩
  · rw [h1]; rfl
  · rw [h2, Units.val_inv_eq_inv_val]; rfl
  · rw [iU_sq]
    intro h
    have := congrArg (fun u : ℂˣ => (u : ℂ).re) h
    norm_num at this
  · rw [h5 orderOf_iU, sq_mem_zpowers_iU]
  · intro h8
    have h9 : (((1 + Real.sqrt 5) / 2 : ℝ) : ℂ) ^ 8 = 1 := by
      rw [← hx, ← Units.val_pow_eq_pow_val, h8, Units.val_one]
    have h10 : ((1 + Real.sqrt 5) / 2 : ℝ) ^ 8 = 1 := by exact_mod_cast h9
    have h11 : (1 : ℝ) < (1 + Real.sqrt 5) / 2 := by
      have : (1 : ℝ) < Real.sqrt 5 := by
        rw [Real.lt_sqrt zero_le_one]; norm_num
      linarith
    exact absurd h10 (one_lt_pow₀ h11 (by norm_num)).ne'
  · intro z
    have hp : ∀ k : ℕ, ((iU ^ (k : ℤ) : ℂˣ) : ℂ) = I ^ k := fun k => by
      rw [zpow_natCast, Units.val_pow_eq_pow_val]; rfl
    constructor
    · rintro ⟨g, rfl⟩
      obtain ⟨k, hk⟩ := (h3 x (ρ g x)).mp ⟨g, rfl⟩
      obtain ⟨m, hm, hm4⟩ : ∃ m : ℕ, iU ^ k = iU ^ (m : ℤ) ∧ m < 4 := by
        refine ⟨(k % 4).toNat, ?_, by omega⟩
        rw [Int.toNat_of_nonneg (by omega)]
        have := zpow_mod_orderOf iU k
        rw [orderOf_iU] at this
        exact this.symm
      rw [hm] at hk
      rcases hk with hk | hk
      · refine ⟨⟨m, hm4⟩, false, ?_⟩
        rw [hk, Units.val_mul, hp, hx]; simp [d4Act]
      · refine ⟨⟨m, hm4⟩, true, ?_⟩
        rw [hk, Units.val_mul, hp, Units.val_inv_eq_inv_val, hx]; simp [d4Act]
    · rintro ⟨k, e, rfl⟩
      cases e
      · obtain ⟨g, hg⟩ := (h3 x (iU ^ ((k : ℕ) : ℤ) * x)).mpr ⟨_, Or.inl rfl⟩
        refine ⟨g, ?_⟩
        rw [hg, Units.val_mul, hp, hx]; simp [d4Act]
      · obtain ⟨g, hg⟩ := (h3 x (iU ^ ((k : ℕ) : ℤ) * x⁻¹)).mpr ⟨_, Or.inr rfl⟩
        refine ⟨g, ?_⟩
        rw [hg, Units.val_mul, hp, Units.val_inv_eq_inv_val, hx]; simp [d4Act]

end QOU.Archimedean.ModuliSymmetryD4
