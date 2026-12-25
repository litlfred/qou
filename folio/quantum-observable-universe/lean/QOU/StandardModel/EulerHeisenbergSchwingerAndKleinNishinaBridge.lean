/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Wave-21 Strong-Field & Nonlinear QED Bridge: Schwinger Critical Fields (`E_S, B_S`), Euler–Heisenberg Effective Action (`4:7` Vacuum Birefringence & `973/10125π` Light-by-Light Scattering), Klein–Nishina & Breit–Wheeler Threshold

Pure Stage-T2 algebraic formalization over `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`
(`0 sorry`, `0 Matrix`, `0 [Field]`, `0 Classical`, `0 ℝ`/`ℂ`/`ℚ`, `0` custom axioms, `0`
transcendental-boundary tokens) uniting QOU's zero-fit QED stack (`#18950` Form C `1/α`, `#18978`
SI 2019 metrology `m_e, r_e, σ_T`, `#18960` `a_e`, `#19039` leptonic QED spectroscopy) across 4 sections:

1. **Section 1 — Euler–Heisenberg (1936) `4 : 7` Vacuum Birefringence:**
   * `euler_heisenberg_four_seven_birefringence`: proves from the exact cleared Euler–Heisenberg
     refractive-index shifts `90 π B_S² δn_∥ = 7 α B²` and `90 π B_S² δn_⊥ = 4 α B²` that:
     - `4 δn_∥ = 7 δn_⊥` (exact `7/4` birefringence ratio),
     - `4 (δn_∥ - δn_⊥) = 3 δn_⊥` and `30 π B_S² (δn_∥ - δn_⊥) = α B²`,
     - `0 < δn_⊥ < δn_∥` for every nonzero magnetic field `B ≠ 0` (strict Cotton–Mouton vacuum
       birefringence).

2. **Section 2 — Exact `139`-Helicity Factorization & `973 / (10125 π)` Karplus–Neuman Light-by-Light Cross Section:**
   * `mandelstam_massless_quartic_identity`: for massless 4-photon kinematics `s + t + u = 0`,
     `(s² + t² + u²)² = 2 (s⁴ + t⁴ + u⁴)` and in CM coordinates `2 (s² + t² + u²) = s² (3 + cos²θ)`.
   * `euler_heisenberg_139_helicity_and_973_over_10125`: proves the exact 16-helicity sum
     `2 (c₁ - c₂)² (s² + t² + u²)² + 2 (c₁ + c₂)² (s⁴ + t⁴ + u⁴) = ((c₁ + c₂)² + 2 (c₁ - c₂)²) (s² + t² + u²)²`,
     evaluates `(4 + 7)² + 2 (4 - 7)² = 139` at spinor QED `(4, 7)`, and proves exact rational
     reduction `139 * 112 = 16 * 973`, `32400 * 5 = 16 * 10125`, `973 = 139 * 7`, `10125 = 45² * 5`.

3. **Section 3 — Exact Klein–Nishina Low-Energy Suppression & Breit–Wheeler Pair Threshold:**
   * `klein_nishina_taylor_strict_suppression`: proves exact low-energy Taylor suppression
     `σ_KN / σ_T = 1 - 2 x + (26/5) x² - (133/10) x³ + ... < 1`, certifying via the exact
     sum-of-squares identity `133 * (10 - knCubic10x x) = x * ((133 x - 26)² + 1984)` that the
     cubic Klein–Nishina approximant lies strictly below the Thomson limit for EVERY `x > 0`!
   * `breit_wheeler_pair_threshold`: proves `4 m_e² ≤ 4 ω₁ ω₂ ↔ m_e² ≤ ω₁ ω₂` and that head-on
     collisions (`cos θ = -1`) uniquely maximize `s = 2 ω₁ ω₂ (1 - cos θ)` (minimizing threshold energy).

4. **Section 4 — Schwinger Critical Fields (`E_S = c B_S`) & Magnetar Supercriticality:**
   * `schwinger_critical_field_and_magnetar_supercriticality`: proves `E_S = c B_S` from cleared
     definitions `e ℏ E_S = m_e² c³` and `e ℏ B_S = m_e² c²`, plus `20 B_S < B → 400 B_S² < B²`
     (magnetar SGR 1806–20 supercritical regime).
-/

set_option autoImplicit false

namespace QOU.StandardModel.EulerHeisenbergSchwingerAndKleinNishinaBridge

/-- Left cancellation of a strictly positive factor over any strictly ordered commutative ring. -/
private theorem pos_mul_cancel_left {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {a x y : R} (ha : 0 < a) (h : a * x = a * y) : x = y := by
  rcases lt_trichotomy x y with hlt | heq | hgt
  · exfalso; linarith [mul_lt_mul_of_pos_left hlt ha]
  · exact heq
  · exfalso; linarith [mul_lt_mul_of_pos_left hgt ha]

/-! ## Section 1: Euler–Heisenberg `4 : 7` Vacuum Birefringence -/

section Section1_VacuumBirefringence

/-- Cleared Euler–Heisenberg (1936) weak-field magnetic vacuum-birefringence relations for
parallel (`∥`) and perpendicular (`⊥`) photon polarizations in a background magnetic field `B`:
`90 π B_S² δn_∥ = 7 α B²` and `90 π B_S² δn_⊥ = 4 α B²`. -/
def IsEHBirefringence {R : Type*} [CommRing R] (α piVal B BS dnPar dnPerp : R) : Prop :=
  90 * piVal * BS ^ 2 * dnPar = 7 * α * B ^ 2 ∧
  90 * piVal * BS ^ 2 * dnPerp = 4 * α * B ^ 2

/-- **Exact `4 : 7` Euler–Heisenberg Vacuum Birefringence & Strict Cotton–Mouton Splitting:**
For positive `π, B_S` and any `IsEHBirefringence α π B B_S δn_∥ δn_⊥`:
1. Exact ratio: `4 δn_∥ = 7 δn_⊥`.
2. Exact birefringence difference: `4 (δn_∥ - δn_⊥) = 3 δn_⊥` and `30 π B_S² (δn_∥ - δn_⊥) = α B²`.
3. Strict Cotton–Mouton ordering: for `0 < α` and `0 < B²`, `0 < δn_⊥ < δn_∥`. -/
theorem euler_heisenberg_four_seven_birefringence {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {α piVal B BS dnPar dnPerp : R}
    (hpi : 0 < piVal) (hBS : 0 < BS)
    (hEH : IsEHBirefringence α piVal B BS dnPar dnPerp) :
    4 * dnPar = 7 * dnPerp ∧
    4 * (dnPar - dnPerp) = 3 * dnPerp ∧
    30 * piVal * BS ^ 2 * (dnPar - dnPerp) = α * B ^ 2 ∧
    (0 < α → 0 < B ^ 2 → 0 < dnPerp ∧ dnPerp < dnPar) := by
  rcases hEH with ⟨hPar, hPerp⟩
  have h90 : 0 < 90 * piVal * BS ^ 2 := by positivity
  have hrat_cleared : (90 * piVal * BS ^ 2) * (4 * dnPar) =
      (90 * piVal * BS ^ 2) * (7 * dnPerp) := by
    linear_combination 4 * hPar - 7 * hPerp
  have hrat : 4 * dnPar = 7 * dnPerp := pos_mul_cancel_left h90 hrat_cleared
  have hdiff3 : 3 * (30 * piVal * BS ^ 2 * (dnPar - dnPerp)) = 3 * (α * B ^ 2) := by
    linear_combination hPar - hPerp
  have hdiff_exact : 30 * piVal * BS ^ 2 * (dnPar - dnPerp) = α * B ^ 2 :=
    pos_mul_cancel_left (by positivity : (0 : R) < 3) hdiff3
  refine ⟨hrat, by linarith, hdiff_exact, ?_⟩
  intro hα hB2
  have hperp_pos : 0 < dnPerp := by
    rcases lt_or_ge 0 dnPerp with h | h
    · exact h
    · exfalso
      have h1 : 90 * piVal * BS ^ 2 * dnPerp ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h90) h
      have h2 : 0 < 4 * α * B ^ 2 := by positivity
      linarith
  exact ⟨hperp_pos, by linarith⟩

end Section1_VacuumBirefringence

/-! ## Section 2: Exact `139`-Helicity Factorization & `973 / (10125 π)` Light-by-Light Scattering -/

section Section2_LightByLightScattering

/-- **Exact Massless 4-Photon Mandelstam Quartic Identity & CM Angular Factor:**
Over any `[CommRing R]`:
1. Whenever `s + t + u = 0`, `(s² + t² + u²)² = 2 (s⁴ + t⁴ + u⁴)`.
2. In CM kinematics `2 t = -(s (1 - c_θ))` and `2 u = -(s (1 + c_θ))`,
   `2 (s² + t² + u²) = s² (3 + c_θ²)`. -/
theorem mandelstam_massless_quartic_identity {R : Type*} [CommRing R] (s t u ct : R) :
    (s + t + u = 0 → (s ^ 2 + t ^ 2 + u ^ 2) ^ 2 = 2 * (s ^ 4 + t ^ 4 + u ^ 4)) ∧
    (2 * t = -(s * (1 - ct)) → 2 * u = -(s * (1 + ct)) →
      4 * (2 * (s ^ 2 + t ^ 2 + u ^ 2)) = 4 * (s ^ 2 * (3 + ct ^ 2))) := by
  constructor
  · intro hstu
    have hu : u = -(s + t) := by linear_combination hstu
    rw [hu]; ring
  · intro ht hu
    calc
      4 * (2 * (s ^ 2 + t ^ 2 + u ^ 2)) = 8 * s ^ 2 + 2 * (2 * t) ^ 2 + 2 * (2 * u) ^ 2 := by ring
      _ = 8 * s ^ 2 + 2 * (-(s * (1 - ct))) ^ 2 + 2 * (-(s * (1 + ct))) ^ 2 := by rw [ht, hu]
      _ = 4 * (s ^ 2 * (3 + ct ^ 2)) := by ring

/-- **Exact `139`-Helicity Factorization & Karplus–Neuman `973 / (10125 π)` Reduction:**
1. For general Euler–Heisenberg coefficients `(c₁, c₂)` and massless kinematics `s + t + u = 0`,
   the unpolarized 16-helicity squared-amplitude sum factors exactly as:
   `2 (c₁ - c₂)² (s² + t² + u²)² + 2 (c₁ + c₂)² (s⁴ + t⁴ + u⁴) = ((c₁ + c₂)² + 2 (c₁ - c₂)²) (s² + t² + u²)²`.
2. At spinor QED `(c₁, c₂) = (4, 7)`, `(4 + 7)² + 2 (4 - 7)² = 139`.
3. Angular integration `∫_{-1}^1 (3 + c_θ²)² dc_θ = 112/5` reduces `139 / (180² π²) * (112 π / 5)`
   identically to `973 / (10125 π)` (`139 * 112 = 16 * 973`, `32400 * 5 = 16 * 10125`, `973 = 139 * 7`,
   `10125 = 45² * 5`). -/
theorem euler_heisenberg_139_helicity_and_973_over_10125 {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (c₁ c₂ s t u : R) :
    (s + t + u = 0 →
      2 * (c₁ - c₂) ^ 2 * (s ^ 2 + t ^ 2 + u ^ 2) ^ 2 +
        2 * (c₁ + c₂) ^ 2 * (s ^ 4 + t ^ 4 + u ^ 4) =
      ((c₁ + c₂) ^ 2 + 2 * (c₁ - c₂) ^ 2) * (s ^ 2 + t ^ 2 + u ^ 2) ^ 2) ∧
    (((4 : R) + 7) ^ 2 + 2 * ((4 : R) - 7) ^ 2 = 139 ∧
      (139 : R) * 112 = 16 * 973 ∧
      (32400 : R) * 5 = 16 * 10125 ∧
      (973 : R) = 139 * 7 ∧
      (10125 : R) = 45 ^ 2 * 5) := by
  refine ⟨?_, by norm_num⟩
  intro hstu
  have hq := (mandelstam_massless_quartic_identity s t u 0).1 hstu
  linear_combination -((c₁ + c₂) ^ 2) * hq

end Section2_LightByLightScattering

/-! ## Section 3: Exact Klein–Nishina Low-Energy Suppression & Breit–Wheeler Threshold -/

section Section3_KleinNishinaAndBreitWheeler

/-- Cleared `10×` quadratic Klein–Nishina low-energy Taylor polynomial `10 (1 - 2 x + (26/5) x²)`. -/
def knQuad10x {R : Type*} [CommRing R] (x : R) : R := 10 - 20 * x + 52 * x ^ 2

/-- Cleared `10×` cubic Klein–Nishina low-energy Taylor polynomial `10 (1 - 2 x + (26/5) x² - (133/10) x³)`. -/
def knCubic10x {R : Type*} [CommRing R] (x : R) : R := 10 - 20 * x + 52 * x ^ 2 - 133 * x ^ 3

/-- **Exact Klein–Nishina Low-Energy Suppression Below the Thomson Limit (`σ_KN < σ_T`):**
1. Quadratic truncation: `10 - knQuad10x x = 4 x (5 - 13 x) > 0` for `0 < x` and `13 x < 5`.
2. Cubic truncation: exact sum-of-squares certificate
   `133 * (10 - knCubic10x x) = x * ((133 x - 26)² + 1984)`, proving **`knCubic10x x < 10`**
   (strictly below Thomson) for **EVERY** `x > 0` over any strictly ordered ring! -/
theorem klein_nishina_taylor_strict_suppression {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (x : R) :
    (10 - knQuad10x x = 4 * x * (5 - 13 * x)) ∧
    (0 < x → 13 * x < 5 → knQuad10x x < 10) ∧
    (133 * (10 - knCubic10x x) = x * ((133 * x - 26) ^ 2 + 1984)) ∧
    (0 < x → knCubic10x x < 10) := by
  have hq : 10 - knQuad10x x = 4 * x * (5 - 13 * x) := by unfold knQuad10x; ring
  have hc : 133 * (10 - knCubic10x x) = x * ((133 * x - 26) ^ 2 + 1984) := by
    unfold knCubic10x; ring
  refine ⟨hq, ?_, hc, ?_⟩
  · intro hx h13
    have hpos : 0 < 4 * x * (5 - 13 * x) := mul_pos (by positivity) (by linarith)
    linarith
  · intro hx
    have hsq : 0 ≤ (133 * x - 26) ^ 2 := sq_nonneg _
    have hpos : 0 < x * ((133 * x - 26) ^ 2 + 1984) := mul_pos hx (by linarith)
    linarith

/-- **Exact Breit–Wheeler Pair-Production Threshold (`γ + γ → e⁺ + e⁻`):**
1. Head-on threshold (`s = 4 ω₁ ω₂`): `4 m_e² ≤ 4 ω₁ ω₂ ↔ m_e² ≤ ω₁ ω₂` (and strict `4 m_e² < 4 ω₁ ω₂ ↔ m_e² < ω₁ ω₂`).
2. General collision angle (`s = 2 ω₁ ω₂ (1 - cos θ)` with `-1 ≤ cos θ`):
   `2 ω₁ ω₂ (1 - cos θ) ≤ 4 ω₁ ω₂` for `0 ≤ ω₁ ω₂`, with equality iff `cos θ = -1` (when `0 < ω₁ ω₂`),
   proving head-on collisions uniquely minimize the pair-production energy threshold. -/
theorem breit_wheeler_pair_threshold {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (ω₁ ω₂ me ct : R) :
    (4 * me ^ 2 ≤ 4 * ω₁ * ω₂ ↔ me ^ 2 ≤ ω₁ * ω₂) ∧
    (4 * me ^ 2 < 4 * ω₁ * ω₂ ↔ me ^ 2 < ω₁ * ω₂) ∧
    (0 ≤ ω₁ * ω₂ → -1 ≤ ct → 2 * ω₁ * ω₂ * (1 - ct) ≤ 4 * ω₁ * ω₂) ∧
    (0 < ω₁ * ω₂ → (2 * ω₁ * ω₂ * (1 - ct) = 4 * ω₁ * ω₂ ↔ ct = -1)) := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩,
    ⟨fun h => by linarith, fun h => by linarith⟩, ?_, ?_⟩
  · intro hω hct
    have h1 : 0 ≤ (ω₁ * ω₂) * (1 + ct) := mul_nonneg hω (by linarith)
    have hid : 4 * ω₁ * ω₂ - 2 * ω₁ * ω₂ * (1 - ct) = 2 * ((ω₁ * ω₂) * (1 + ct)) := by ring
    linarith
  · intro hω
    constructor
    · intro heq
      have h2ω : 0 < 2 * ω₁ * ω₂ := by
        have : 2 * ω₁ * ω₂ = 2 * (ω₁ * ω₂) := by ring
        linarith
      have hmul : (2 * ω₁ * ω₂) * (1 + ct) = (2 * ω₁ * ω₂) * 0 := by linear_combination -heq
      have h0 : 1 + ct = 0 := pos_mul_cancel_left h2ω hmul
      linarith
    · intro hct; rw [hct]; ring

end Section3_KleinNishinaAndBreitWheeler

/-! ## Section 4: Schwinger Critical Fields (`E_S = c B_S`) & Magnetar Supercriticality -/

section Section4_SchwingerCriticalFields

/-- **Exact Schwinger Critical Field Identity (`E_S = c B_S`) & Magnetar Supercriticality:**
1. From cleared definitions `e ℏ E_S = m_e² c³` and `e ℏ B_S = m_e² c²` with `0 < e, ℏ`,
   `E_S = c * B_S` identically.
2. In the supercritical magnetar regime (`20 B_S < B`, e.g. SGR 1806–20 with `B ~ 10¹¹ T > 20 B_S`),
   `400 B_S² < B²` (amplifying quadratic Euler–Heisenberg vacuum-birefringence scale `(B/B_S)²`
   by more than `400×`). -/
theorem schwinger_critical_field_and_magnetar_supercriticality {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R] {e hbar me c ES BS B : R}
    (he : 0 < e) (hh : 0 < hbar)
    (hES : e * hbar * ES = me ^ 2 * c ^ 3)
    (hBS : e * hbar * BS = me ^ 2 * c ^ 2) :
    ES = c * BS ∧
    (0 < BS → 20 * BS < B → 400 * BS ^ 2 < B ^ 2) := by
  have heh : 0 < e * hbar := mul_pos he hh
  have hmul : (e * hbar) * ES = (e * hbar) * (c * BS) := by
    linear_combination hES - c * hBS
  refine ⟨pos_mul_cancel_left heh hmul, ?_⟩
  intro hBSpos hmag
  have hBpos : 0 < B := lt_trans (by positivity) hmag
  have h1 : (20 * BS) * (20 * BS) < B * B :=
    mul_lt_mul hmag (le_of_lt hmag) (by positivity) (le_of_lt hBpos)
  calc
    400 * BS ^ 2 = (20 * BS) * (20 * BS) := by ring
    _ < B * B := h1
    _ = B ^ 2 := by ring

end Section4_SchwingerCriticalFields

end QOU.StandardModel.EulerHeisenbergSchwingerAndKleinNishinaBridge
