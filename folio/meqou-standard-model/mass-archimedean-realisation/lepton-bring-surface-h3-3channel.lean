import Mathlib.Algebra.Ring.Units
import Mathlib.Tactic.Ring
import HeckeTemperleyLieb.SeminormalSigmaOnePower


/-!
# QOU.BraidKnot.LeptonBringSurfaceH3

Lepton Bring-surface representation: H_3 3-channel Wedderburn
convention for V̂_ℓ (additive Wedderburn volume).

Ref: [leitner2026] prop:h3-character-sum-of-sigma-power
Ref: [leitner2026] ident:lepton-bring-surface-h3-3channel
Ref: [leitner2026] docs/audits/2026-05-25-lepton-bring-surface-h3-3channel-convention.md

Proves the closed-form algebraic identity:
  V̂_ℓ = W_SYM · q^(2m+1) + W_STD · (a_{2m+1} · h + 2 b_{2m+1})
       + W_ALT · (-q⁻¹)^(2m+1)

Where (a_n, b_n) come from the Hecke recursion σ^n = a_n σ + b_n
(reuses lepton-mass-tower-canonical's torus_knot_odd_reduction_exists).

Base ring (AGENTS.md §7c). Generic `{R : Type*} [CommRing R]`; the two
quantities that have to be inverted — the substrate modulus `q` and the
q-factorial `[3]_q!` normalising the Plancherel weights — are carried as
**units** (`q qfac_3 : Rˣ`), so every occurrence is a `Units` coercion
`↑q⁻¹` / `↑qfac_3⁻¹` and no ring inverse, division or field appears. The
invertibility of `[3]_q!` is exactly the condition under which the H_3
Plancherel weights exist at all, so carrying it as a unit is the honest
hypothesis rather than a technical one.
-/

namespace QOU.BraidKnot.LeptonBringSurfaceH3

/-- H_3 Plancherel weight for a partition shape (1D irreps).
    For 1D irreps (sym = (3) or alt = (1,1,1)), d_q(λ) = 1, so the weight
    is `1/[3]_q!` — the `Units` inverse of the q-factorial. -/
def W_1D_irrep
    {R : Type*} [CommRing R] (qfac_3 : Rˣ) : R := (↑qfac_3⁻¹ : R)

/-- H_3 Plancherel weight for the standard (2D) irrep λ = (2,1).
    d_q((2,1)) = [2]_q = q + q⁻¹, so W_STD = [2]_q² / [3]_q!. -/
def W_STD
    {R : Type*} [CommRing R] (two_q : R) (qfac_3 : Rˣ) : R :=
  two_q * two_q * (↑qfac_3⁻¹ : R)

/-- The Hecke recursion (a_n, b_n) for σ_1^n in H_2(q):
    a_0 = 0, b_0 = 1; (a_{n+1}, b_{n+1}) = (a_n · h + b_n, a_n).
    By construction: σ_1^n = a_n · σ_1 + b_n in H_2(q). -/
noncomputable def hecke_ab
    {R : Type*} [CommRing R] (h : R) : ℕ → R × R
  | 0     => (0, 1)
  | n + 1 =>
    let (a_n, b_n) := hecke_ab h n
    (a_n * h + b_n, a_n)

/-- **THEOREM.** The Hecke recursion produces σ_1^n = a_n σ_1 + b_n
    in H_2(q), given the Hecke quadratic σ_1² = h σ_1 + 1. -/
theorem hecke_ab_correct
    {R : Type*} [CommRing R] (σ h : R)
    (hh : σ^2 = h * σ + 1) :
    ∀ n : ℕ, σ^n = (hecke_ab h n).1 * σ + (hecke_ab h n).2 := by
  intro n
  induction n with
  | zero =>
    simp [hecke_ab]
  | succ k ih =>
    have h_step : σ^(k+1) = σ^k * σ := by ring
    rw [h_step, ih]
    -- σ^(k+1) = (a_k σ + b_k) · σ = a_k σ² + b_k σ
    --        = a_k (h σ + 1) + b_k σ = (a_k h + b_k) σ + a_k
    have : (hecke_ab h k).1 * σ * σ + (hecke_ab h k).2 * σ
         = (hecke_ab h k).1 * σ^2 + (hecke_ab h k).2 * σ := by ring
    rw [show ((hecke_ab h k).1 * σ + (hecke_ab h k).2) * σ
          = (hecke_ab h k).1 * σ^2 + (hecke_ab h k).2 * σ from by ring,
        hh]
    simp [hecke_ab]
    ring

/-- The closed-form V̂_ℓ for a lepton with torus braid σ_1^(2m+1),
    using H_3 3-channel Plancherel formula. -/
noncomputable def lepton_V_hat_h3_3channel
    {R : Type*} [CommRing R] (q : Rˣ) (h : R) (qfac_3 : Rˣ) (two_q : R)
    (m : ℕ) : R :=
  let n := 2 * m + 1
  let q_inv : R := (↑q⁻¹ : R)
  let (a_n, b_n) := hecke_ab h n
  let χ_sym := (q : R)^n
  let χ_alt := (-q_inv)^n
  let χ_std := a_n * h + 2 * b_n
  (W_1D_irrep qfac_3) * χ_sym +
  (W_STD two_q qfac_3) * χ_std +
  (W_1D_irrep qfac_3) * χ_alt

/-- **THEOREM.** For m = 1 (electron σ_1³), the formula expands as
    V̂_e = W_SYM · q³ + W_STD · ((h² + 1) h + 2h) + W_ALT · (-q⁻¹)³. -/
theorem lepton_V_hat_electron_formula
    {R : Type*} [CommRing R] (q : Rˣ) (h : R) (qfac_3 : Rˣ) (two_q : R) :
    lepton_V_hat_h3_3channel q h qfac_3 two_q 1
      = (W_1D_irrep qfac_3) * (q : R)^3
      + (W_STD two_q qfac_3) * ((h^2 + 1) * h + 2 * h)
      + (W_1D_irrep qfac_3) * (-(↑q⁻¹ : R))^3 := by
  -- Unfold the definition; the (a_3, b_3) from hecke_ab evaluates to (h² + 1, h)
  unfold lepton_V_hat_h3_3channel
  simp only [hecke_ab]
  ring

/-! ## The three H₃ characters on σ₁ⁿ

Scope: the Lean below proves scalar identities about the two eigenvalues `q` and
`-q⁻¹`. That these are the eigenvalues of σ₁ on the seminormal blocks is the
standard seminormal form (Hoefsmit), cited, not built here.

In Young's seminormal basis σ₁ acts diagonally on every irreducible H₃-block: on
a standard tableau with `1, 2` in one row it is `q`, with `1, 2` in one column it
is `-q⁻¹`. So σ₁ⁿ has character `qⁿ` on the trivial block (3), `(-q⁻¹)ⁿ` on the sign
block (1,1,1), and `qⁿ + (-q⁻¹)ⁿ` on the two-dimensional block (2,1), whose two
tableaux give one eigenvalue each. Both eigenvalues are roots of the Hecke quadratic
`x² = h x + 1`, so the recursion `σ₁ⁿ = a_n σ₁ + b_n` evaluates on each of them, and
the three characters are `a_n q + b_n`, `a_n (-q⁻¹) + b_n` and their sum
`a_n h + 2 b_n`. The former standard term `z a_n + b_n` is not this character: it is the functional `1 ↦ 1, σ₁ ↦ z` on `H₂ = span{1, σ₁}` applied to
σ₁ⁿ (the Ocneanu–Markov trace with parameter `z`). -/

/-- `q` is a root of the Hecke quadratic `x² = h x + 1` when `h = q - q⁻¹`. -/
theorem q_root {R : Type*} [CommRing R] (q : Rˣ) (h : R)
    (hh_def : h = (q : R) - (↑q⁻¹ : R)) :
    (q : R)^2 = h * (q : R) + 1 := by
  rw [hh_def, sub_mul, Units.inv_mul]; ring

/-- `-q⁻¹` is a root of the Hecke quadratic `x² = h x + 1` when `h = q - q⁻¹`. -/
theorem neg_qinv_root {R : Type*} [CommRing R] (q : Rˣ) (h : R)
    (hh_def : h = (q : R) - (↑q⁻¹ : R)) :
    (-(↑q⁻¹ : R))^2 = h * (-(↑q⁻¹ : R)) + 1 := by
  have hq : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
  calc (-(↑q⁻¹ : R))^2 = (↑q⁻¹ : R)^2 - (q : R) * (↑q⁻¹ : R) + 1 := by rw [hq]; ring
    _ = h * (-(↑q⁻¹ : R)) + 1 := by rw [hh_def]; ring

/-- **Trivial block (3).** Its character value on σ₁ⁿ, `qⁿ`, equals `a_n q + b_n`. -/
theorem chi_sym_pow {R : Type*} [CommRing R] (q : Rˣ) (h : R)
    (hh_def : h = (q : R) - (↑q⁻¹ : R)) (n : ℕ) :
    (q : R)^n = (hecke_ab h n).1 * (q : R) + (hecke_ab h n).2 :=
  hecke_ab_correct (q : R) h (q_root q h hh_def) n

/-- **Sign block (1,1,1).** Its character value on σ₁ⁿ, `(-q⁻¹)ⁿ`, equals `a_n (-q⁻¹) + b_n`. -/
theorem chi_alt_pow {R : Type*} [CommRing R] (q : Rˣ) (h : R)
    (hh_def : h = (q : R) - (↑q⁻¹ : R)) (n : ℕ) :
    (-(↑q⁻¹ : R))^n = (hecke_ab h n).1 * (-(↑q⁻¹ : R)) + (hecke_ab h n).2 :=
  hecke_ab_correct (-(↑q⁻¹ : R)) h (neg_qinv_root q h hh_def) n

/-- **Standard block (2,1).** The character of σ₁ⁿ on the two-dimensional block,
`qⁿ + (-q⁻¹)ⁿ`, equals `a_n · h + 2 · b_n`. -/
theorem chi_std_pow {R : Type*} [CommRing R] (q : Rˣ) (h : R)
    (hh_def : h = (q : R) - (↑q⁻¹ : R)) (n : ℕ) :
    (q : R)^n + (-(↑q⁻¹ : R))^n = (hecke_ab h n).1 * h + 2 * (hecke_ab h n).2 := by
  rw [chi_sym_pow q h hh_def n, chi_alt_pow q h hh_def n, hh_def]; ring

/-- The standard character at `n = 3` (electron σ₁³): `(h² + 1) h + 2 h`, that is
`h³ + 3h`, against the former term `(h² + 1) z + h`. -/
theorem chi_std_electron {R : Type*} [CommRing R] (q : Rˣ) (h : R)
    (hh_def : h = (q : R) - (↑q⁻¹ : R)) :
    (q : R)^3 + (-(↑q⁻¹ : R))^3 = h^3 + 3 * h := by
  rw [chi_std_pow q h hh_def 3]; simp only [hecke_ab]; ring

/-- At `n = 1` the standard term of the formula reads `z`, while the standard
character reads `h`: the two functionals are different. -/
theorem std_term_vs_character_n1 {R : Type*} [CommRing R] (h z : R) :
    (z * (hecke_ab h 1).1 + (hecke_ab h 1).2 = z) ∧
      ((hecke_ab h 1).1 * h + 2 * (hecke_ab h 1).2 = h) := by
  constructor <;> simp [hecke_ab]

/-- **The formula is the Plancherel-weighted sum of the three characters.** For every
`m`, `V̂ = W_(3) qⁿ + W_(2,1) (qⁿ + (-q⁻¹)ⁿ) + W_(1,1,1) (-q⁻¹)ⁿ`, `n = 2m + 1`. -/
theorem lepton_V_hat_eq_character_sum
    {R : Type*} [CommRing R] (q : Rˣ) (h : R) (qfac_3 : Rˣ) (two_q : R)
    (hh_def : h = (q : R) - (↑q⁻¹ : R)) (m : ℕ) :
    lepton_V_hat_h3_3channel q h qfac_3 two_q m
      = (W_1D_irrep qfac_3) * (q : R)^(2 * m + 1)
      + (W_STD two_q qfac_3) * ((q : R)^(2 * m + 1) + (-(↑q⁻¹ : R))^(2 * m + 1))
      + (W_1D_irrep qfac_3) * (-(↑q⁻¹ : R))^(2 * m + 1) := by
  rw [chi_std_pow q h hh_def (2 * m + 1)]
  rfl

/-- **The `H₃` characters of `σ₁ⁿ` and their weighted sum, for any weights**
(`prop:h3-character-sum-of-sigma-power`). The three characters are
`qⁿ = a_n q + b_n`, `qⁿ + (-q⁻¹)ⁿ = a_n h + 2 b_n` and `(-q⁻¹)ⁿ = a_n (-q⁻¹) + b_n`,
and for every `W₃ W₂₁ W₁₁₁ : R` the weighted formula is the weighted character sum. -/
theorem h3_character_sum_of_sigma_power
    {R : Type*} [CommRing R] (q : Rˣ) (h : R)
    (hh_def : h = (q : R) - (↑q⁻¹ : R)) (n : ℕ) (W₃ W₂₁ W₁₁₁ : R) :
    ((q : R)^n = (hecke_ab h n).1 * (q : R) + (hecke_ab h n).2) ∧
    ((q : R)^n + (-(↑q⁻¹ : R))^n = (hecke_ab h n).1 * h + 2 * (hecke_ab h n).2) ∧
    ((-(↑q⁻¹ : R))^n = (hecke_ab h n).1 * (-(↑q⁻¹ : R)) + (hecke_ab h n).2) ∧
    (W₃ * (q : R)^n + W₂₁ * ((hecke_ab h n).1 * h + 2 * (hecke_ab h n).2)
        + W₁₁₁ * (-(↑q⁻¹ : R))^n
      = W₃ * (q : R)^n + W₂₁ * ((q : R)^n + (-(↑q⁻¹ : R))^n)
        + W₁₁₁ * (-(↑q⁻¹ : R))^n) :=
  ⟨chi_sym_pow q h hh_def n, chi_std_pow q h hh_def n, chi_alt_pow q h hh_def n,
    by rw [chi_std_pow q h hh_def n]⟩

section Seminormal

open QOU.SchurWeyl QOU.SchurWeyl.SeminormalSigmaOne QOU.SchurWeyl.Fig8ClassCount SeminormalRep

/-- **`prop:h3-character-sum-of-sigma-power`, with the characters read off the seminormal
blocks.** For `q` generic, `χ_λ(σ₁ⁿ) = tr ρ_λ(σ₁ⁿ)` in Hoefsmit's representations of shapes
`(3)`, `(2,1)`, `(1,1,1)` is `a_n q + b_n`, `a_n h + 2 b_n` and `a_n (-q⁻¹) + b_n`, and for
every weights the weighted formula is the weighted sum of these traces. -/
theorem h3_character_sum_of_sigma_power_seminormal
    {R : Type*} [CommRing R] (q : Rˣ) (hq2 : GenericParameter.GenericUnits (q : R)) (h : R)
    (hh_def : h = (q : R) - (↑q⁻¹ : R)) (n : ℕ) (W₃ W₂₁ W₁₁₁ : R) :
    let χ := fun (ν : YoungDiagram) (hν : ν.cells.card = 2 + 1) =>
      LinearMap.trace R _ (seminormalRepEndOf (q : R) (↑q⁻¹ : R) q.mul_inv hq2 2 hν
        (Hecke.σ R (q : R) (↑q⁻¹ : R) 2 0 ^ n))
    χ nuRow card_nuRow = (hecke_ab h n).1 * (q : R) + (hecke_ab h n).2 ∧
    χ nuHook card_nuHook = (hecke_ab h n).1 * h + 2 * (hecke_ab h n).2 ∧
    χ nuCol card_nuCol = (hecke_ab h n).1 * (-(↑q⁻¹ : R)) + (hecke_ab h n).2 ∧
    W₃ * (q : R)^n + W₂₁ * ((hecke_ab h n).1 * h + 2 * (hecke_ab h n).2)
        + W₁₁₁ * (-(↑q⁻¹ : R))^n
      = W₃ * χ nuRow card_nuRow + W₂₁ * χ nuHook card_nuHook + W₁₁₁ * χ nuCol card_nuCol := by
  obtain ⟨h3, h21, h111⟩ := h3_sigma_one_pow_characters (q : R) (↑q⁻¹ : R) q.mul_inv hq2 n
  intro χ
  have e3 : χ nuRow card_nuRow = (q : R) ^ n := h3
  have e21 : χ nuHook card_nuHook = (q : R) ^ n + (-(↑q⁻¹ : R)) ^ n := h21
  have e111 : χ nuCol card_nuCol = (-(↑q⁻¹ : R)) ^ n := h111
  rw [e3, e21, e111, ← chi_std_pow q h hh_def n]
  exact ⟨chi_sym_pow q h hh_def n, rfl, chi_alt_pow q h hh_def n, rfl⟩

end Seminormal

end QOU.BraidKnot.LeptonBringSurfaceH3
