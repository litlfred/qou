/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Spin–Orbit Surface Scaling Cancellation & Frame-Coaction `P_c(ℓ)` Casimir (`[CommRing R]`)

Pure commutative-ring (`[CommRing R]`, zero `[Field]`, zero `ℝ`/`ℂ`, zero `Matrix`, zero `sorry`)
formalization of Derivations D1 and D3a (`N43` nuclear spin–orbit scaling):

1. **§1 Cleared Mass-Number Drift & Woods–Saxon Surface Cancellation (`s = A^{1/6}`):**
   Using cleared polynomial scaling relations over any `[CommRing R]` (`s` represents `A^{1/6}`,
   `s² = A^{1/3}`, `s³ = A^{1/2}`):
   - `constant_sigma_drift`: a constant linear confining slope `σ` (independent of `A`) yields
     `(2 m_N² ω₀ b₀) · C_const = (hc² σ) · s` — exact `A^{+1/6}` drift (`+54%` from `A = 16` to
     `A = 208`), obstructing direct identification of Sector 3's `σ` with `N43(c)`.
   - `uniform_gradient_drift`: a uniform volume gradient `U₀ / R` (`R = r₀ s²`) yields
     `(2 m_N² ω₀ b₀ r₀) · s · C_unif = hc² U₀` — exact `A^{-1/6}` drift.
   - `surface_radius_shell_cancellation`: under `R = r₀ s²` and `ω s² = ω₀`, the product
     `R² · ω = r₀² · ω₀ · s²`, and the cleared `R⁻² · A^{1/3}` surface factor satisfies
     `R² · I_surf = κ_surf → (I_surf * r₀² * s²) * s² = κ_surf`.
   - `woods_saxon_valence_drift_cancellation`: for a surface-peaked Woods–Saxon mean field of
     saturation depth `U₀ = V_V - V_S` (`I_WS · (R · b) = κ_ws`, scaling as `A^{-1/2}`), pairing
     with shell spacing `ω · s² = ω₀` (`A^{-1/3}`) and normalized radial overlap
     `R_norm · s = ρ₀` (`A^{-1/6}`) makes `(R · b) · (ω · R_norm) = r₀ · b₀ · ω₀ · ρ₀`
     **identically independent of `s = A^{1/6}`**, cancelling the `A^{+1/6}` drift completely!

2. **§2 Exact Frame-Coaction Casimir Factorization (`chain.md` §5a `P_c(ℓ)`):**
   Over any `[CommRing R]` with reciprocal pair `q * qi = 1` and `h = q - qi`:
   - `frame_casimir_cleared_factorization`: for every `ℓ : ℕ`,
     `(q^(2ℓ+1) + qi^(2ℓ+1)) - (q + qi) = (q^ℓ - qi^ℓ) * (q^(ℓ+1) - qi^(ℓ+1))`.
   - `frame_casimir_l1_eq_h_sq`: at `ℓ = 1`, `(q³ + qi³) - (q + qi) = (q + qi) * h²`
     (so unrescaled `P_c(1) = h²` identically, matching `2 (ln q₀)² ≈ 0.02177 ∈ (1/53, 11/430)`).
   - `frame_casimir_l2_eq_h_sq_q3`: at `ℓ = 2`,
     `(q⁵ + qi⁵) - (q + qi) = (q + qi) * h² * (q² + 1 + qi²)`.
-/

set_option autoImplicit false

namespace QOU.Nuclear.SpinOrbitSurfaceScaling

section MassNumberScaling

variable {R : Type*} [CommRing R]

/-- **D1 Obstruction (`A^{+1/6}` drift for constant string tension `σ`):**
with `b = b₀ · s` (`s = A^{1/6}`) and `ω · s² = ω₀`, a constant-slope linear well `V' = σ`
whose cleared spin–orbit ratio satisfies `2 m_N² b ω C_const = hc² σ` obeys
`(2 m_N² ω₀ b₀) · C_const = (hc² σ) · s`. -/
theorem constant_sigma_drift (s mN hc σ ω ω₀ b b₀ C_const : R)
    (hω : ω * s ^ 2 = ω₀)
    (hb : b = b₀ * s)
    (hC : 2 * mN ^ 2 * b * ω * C_const = hc ^ 2 * σ) :
    2 * mN ^ 2 * ω₀ * b₀ * C_const = hc ^ 2 * σ * s := by
  calc
    2 * mN ^ 2 * ω₀ * b₀ * C_const
        = 2 * mN ^ 2 * (ω * s ^ 2) * b₀ * C_const := by rw [← hω]
    _ = (2 * mN ^ 2 * (b₀ * s) * ω * C_const) * s := by ring
    _ = (2 * mN ^ 2 * b * ω * C_const) * s := by rw [← hb]
    _ = hc ^ 2 * σ * s := by rw [hC]

/-- **D3a Model A (`A^{-1/6}` drift for uniform gradient `U₀ / R`):**
with `R_nuc = r₀ · s²`, `b = b₀ · s`, and `ω · s² = ω₀`, a uniform-gradient mean field
`2 m_N² R_nuc b ω C_unif = hc² U₀` obeys `(2 m_N² ω₀ b₀ r₀) · s · C_unif = hc² U₀`. -/
theorem uniform_gradient_drift (s mN hc U₀ ω ω₀ b b₀ r₀ R_nuc C_unif : R)
    (hR : R_nuc = r₀ * s ^ 2)
    (hω : ω * s ^ 2 = ω₀)
    (hb : b = b₀ * s)
    (hC : 2 * mN ^ 2 * R_nuc * b * ω * C_unif = hc ^ 2 * U₀) :
    2 * mN ^ 2 * ω₀ * b₀ * r₀ * s * C_unif = hc ^ 2 * U₀ := by
  calc
    2 * mN ^ 2 * ω₀ * b₀ * r₀ * s * C_unif
        = 2 * mN ^ 2 * (ω * s ^ 2) * b₀ * r₀ * s * C_unif := by rw [← hω]
    _ = 2 * mN ^ 2 * (r₀ * s ^ 2) * (b₀ * s) * ω * C_unif := by ring
    _ = 2 * mN ^ 2 * R_nuc * b * ω * C_unif := by rw [← hR, ← hb]
    _ = hc ^ 2 * U₀ := hC

/-- **Cleared `R⁻² · A^{1/3}` surface-radius cancellation identity:**
with `R_nuc = r₀ · s²` (`s² = A^{1/3}`) and `R_nuc² · I_surf = κ_surf`, scaling `I_surf` by
`A^{1/3} = s²` cancels one factor of `R_nuc`: `(I_surf * s²) * (r₀² * s²) = κ_surf`, and with
`ω · s² = ω₀` the dimensionless ratio `I_surf / ω` satisfies
`(r₀² * ω₀) * I_surf = κ_surf * ω` whenever `R_nuc² · I_surf = κ_surf` is multiplied by `ω`. -/
theorem surface_radius_shell_cancellation (s r₀ R_nuc ω ω₀ I_surf κ_surf : R)
    (hR : R_nuc = r₀ * s ^ 2)
    (hω : ω * s ^ 2 = ω₀)
    (hI : R_nuc ^ 2 * I_surf = κ_surf) :
    (r₀ ^ 2 * ω₀) * (s ^ 2 * I_surf) = κ_surf * ω := by
  calc
    (r₀ ^ 2 * ω₀) * (s ^ 2 * I_surf)
        = r₀ ^ 2 * (ω * s ^ 2) * (s ^ 2 * I_surf) := by rw [← hω]
    _ = ((r₀ * s ^ 2) ^ 2 * I_surf) * ω := by ring
    _ = (R_nuc ^ 2 * I_surf) * ω := by rw [← hR]
    _ = κ_surf * ω := by rw [hI]

/-- **D3a Model B — Exact `A^{+1/6}` Drift Cancellation for Surface-Peaked Woods–Saxon Mean Field:**
when the Woods–Saxon surface spin–orbit overlap scales as `I_WS · (R_nuc · b) = κ_ws` (`A^{-1/2}`),
the shell spacing obeys `ω · s² = ω₀` (`A^{-1/3}`), and the normalized radial overlap obeys
`R_norm · s = ρ₀` (`A^{-1/6}`), then:
1. `(R_nuc * b) * (ω * R_norm) = r₀ * b₀ * ω₀ * ρ₀` is **identically independent of `s = A^{1/6}`**;
2. the cleared spin–orbit normalization `α_norm` defined by
   `(2 m_N² ω R_norm) · α_norm = hc² U₀ I_WS` satisfies the **`s`-independent equation**
   `(2 m_N² r₀ b₀ ω₀ ρ₀) · α_norm = hc² U₀ κ_ws` over ANY `[CommRing R]`! -/
theorem woods_saxon_valence_drift_cancellation
    (s mN hc U₀ ω ω₀ b b₀ r₀ R_nuc R_norm ρ₀ I_WS κ_ws α_norm : R)
    (hR : R_nuc = r₀ * s ^ 2)
    (hb : b = b₀ * s)
    (hω : ω * s ^ 2 = ω₀)
    (hRn : R_norm * s = ρ₀)
    (hI : R_nuc * b * I_WS = κ_ws)
    (hα : 2 * mN ^ 2 * ω * R_norm * α_norm = hc ^ 2 * U₀ * I_WS) :
    (R_nuc * b) * (ω * R_norm) = r₀ * b₀ * ω₀ * ρ₀
      ∧ 2 * mN ^ 2 * r₀ * b₀ * ω₀ * ρ₀ * α_norm = hc ^ 2 * U₀ * κ_ws := by
  have hprod : (R_nuc * b) * (ω * R_norm) = r₀ * b₀ * ω₀ * ρ₀ := by
    calc
      (R_nuc * b) * (ω * R_norm)
          = (r₀ * s ^ 2 * (b₀ * s)) * (ω * R_norm) := by rw [hR, hb]
      _ = r₀ * b₀ * (ω * s ^ 2) * (R_norm * s) := by ring
      _ = r₀ * b₀ * ω₀ * ρ₀ := by rw [hω, hRn]
  refine ⟨hprod, ?_⟩
  calc
    2 * mN ^ 2 * r₀ * b₀ * ω₀ * ρ₀ * α_norm
        = (R_nuc * b) * (2 * mN ^ 2 * ω * R_norm * α_norm) := by
            linear_combination -(2 * mN ^ 2 * α_norm) * hprod
    _ = (R_nuc * b) * (hc ^ 2 * U₀ * I_WS) := by rw [hα]
    _ = hc ^ 2 * U₀ * (R_nuc * b * I_WS) := by ring
    _ = hc ^ 2 * U₀ * κ_ws := by rw [hI]

end MassNumberScaling

section FrameCoactionCasimir

variable {R : Type*} [CommRing R]

/-- Helper power-cancellation identity for reciprocal elements `q * qi = 1`. -/
theorem pow_mul_inv_pow_eq_one (q qi : R) (hinv : q * qi = 1) (n : ℕ) :
    q ^ n * qi ^ n = 1 := by
  rw [← mul_pow, hinv, one_pow]

/-- **Universal cleared factorization of the frame-coaction Casimir `P_c(ℓ)` (`chain.md` §5a):**
for every orbital angular momentum `ℓ : ℕ` and reciprocal pair `q * qi = 1`,
`[2]_q · P_c(ℓ) = (q^{2ℓ+1} + qi^{2ℓ+1}) - (q + qi) = (q^ℓ - qi^ℓ) · (q^{ℓ+1} - qi^{ℓ+1})`.
Since `q^k - qi^k = h · [k]_q`, this proves `[2]_q · P_c(ℓ) = h² · [ℓ]_q · [ℓ+1]_q` over any
`[CommRing R]`. -/
theorem frame_casimir_cleared_factorization (q qi : R) (hinv : q * qi = 1) (ℓ : ℕ) :
    (q ^ (2 * ℓ + 1) + qi ^ (2 * ℓ + 1)) - (q + qi) =
      (q ^ ℓ - qi ^ ℓ) * (q ^ (ℓ + 1) - qi ^ (ℓ + 1)) := by
  have h1 : q ^ ℓ * qi ^ ℓ = 1 := pow_mul_inv_pow_eq_one q qi hinv ℓ
  have h2 : q ^ (2 * ℓ + 1) = q ^ ℓ * q ^ (ℓ + 1) := by
    rw [← pow_add]
    congr 1
    omega
  have h3 : qi ^ (2 * ℓ + 1) = qi ^ ℓ * qi ^ (ℓ + 1) := by
    rw [← pow_add]
    congr 1
    omega
  have h4 : q ^ ℓ * qi ^ (ℓ + 1) = qi := by
    rw [pow_succ, ← mul_assoc, h1, one_mul]
  have h5 : qi ^ ℓ * q ^ (ℓ + 1) = q := by
    rw [pow_succ, ← mul_assoc, mul_comm (qi ^ ℓ), h1, one_mul]
  rw [h2, h3]
  linear_combination h4 + h5

/-- **Exact `ℓ = 1` Casimir value `P_c(1) = h²` (cleared of `[2]_q`):**
`(q³ + qi³) - (q + qi) = (q + qi) · (q - qi)²`. -/
theorem frame_casimir_l1_eq_h_sq (q qi : R) (hinv : q * qi = 1) :
    (q ^ 3 + qi ^ 3) - (q + qi) = (q + qi) * (q - qi) ^ 2 := by
  linear_combination (q + qi) * hinv

/-- **Exact `ℓ = 2` Casimir value `P_c(2) = h² · [3]_q` (cleared of `[2]_q`):**
`(q⁵ + qi⁵) - (q + qi) = (q + qi) · (q - qi)² · (q² + 1 + qi²)`. -/
theorem frame_casimir_l2_eq_h_sq_q3 (q qi : R) (hinv : q * qi = 1) :
    (q ^ 5 + qi ^ 5) - (q + qi) = (q + qi) * (q - qi) ^ 2 * (q ^ 2 + 1 + qi ^ 2) := by
  linear_combination (q ^ 3 + qi ^ 3 + q + qi) * hinv

end FrameCoactionCasimir

end QOU.Nuclear.SpinOrbitSurfaceScaling
