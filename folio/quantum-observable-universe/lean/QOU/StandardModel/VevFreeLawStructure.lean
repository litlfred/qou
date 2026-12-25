/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Tactic

/-!
# `QOU.StandardModel.VevFreeLawStructure` — structure of the law behind the vev resolvent
# (premise `P_res`)

Companion of `QOU.StandardModel.VevResolventContraction`. The resolvent reading
`T = 1/a + R(a)`, `R(w) = H·w − c·H·w²`, gives a law with free cumulants
`(κ₂, κ₃) = (H, −cH)`; the statements below constrain which algebraic objects can carry it.
In the corpus `c = h² = ewLoopContraction q` (owner ruling 2026-12-18: the law is
bar-invariant, which excludes `ℏ_q²`). Audit: `docs/audits/2026-12-18-ew-vev-attack.md`.

Human-readable statements (no numbers from data):

* (E1) `scaling_obstruction` : let `X = λ•Y` with `κ₂(X) = λ²s`, `κ₃(X) = λ³r` (`s = κ₂(Y)`, `r = κ₃(Y)`,
  `λ ≠ 0`) and `κ₃(X) = −c·κ₂(X)`. Then `κ₂(X)·r² = c²·s³`. So if `s, r, c` lie in a subfield `F` (e.g. `ℚ(q)`),
  `κ₂(X) ∈ F`. `H = [2]_q/(8π)` is not in `ℚ(q)` (π transcendental; or `p` a free symbol as in the corpus `…P`
  forms), so for `c ≠ 0` no rescaled algebraic (Hecke / Haar / Markov) element carries the law `(0, H, −cH)`.
* (E2) `rate_sign_EM` : the corpus EM form `1/a = T + aH(1 − ca)` is the resolvent equation `T = 1/a + R(a)`
  with `R(w) = −Hw + cHw²`, i.e. all free cumulants of the EW law negated: same ratio `κ₃/κ₂ = −c`,
  opposite signed rate.
* (E3) `wick_rotation_EM` : the EW resolvent equation at imaginary spectral parameter `z = iT`, `G = −iβ`, is
  `1/β = T + Hβ + i·cH·β²`. The Wick reading reproduces the real corpus EM form only at `c = 0`.
* (E4) `hecke_canonical_moments` : in a commutative model of `σ² = hσ + 1`, a linear `τ` with `τ 1 = 1`,
  `τ σ = 0` has `τ σ² = 1`, `τ σ³ = h`: law `(κ₁, κ₂, κ₃) = (0, 1, h)`, `κ₃/κ₂ = h` (first order, bar-odd).
* (E5) `fermi_kinematics` : `M_W = g v/2`, `G_F = √2 g²/(8 M_W²)` (`s² = 2`) ⇒ `s·G_F·m² = (m/v)²`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.VevFreeLawStructure

/-- (E1) Rescaling obstruction, over an integral domain: if `κ₂ = λ²s`, `κ₃ = λ³r` and
`κ₃ = −c·κ₂` with `λ ≠ 0`, then `κ₂·r² = c²·s³`. -/
theorem scaling_obstruction {K : Type*} [CommRing K] [IsDomain K] (lam s r c k2 k3 : K)
    (h2 : k2 = lam ^ 2 * s) (h3 : k3 = lam ^ 3 * r) (hc : k3 = -c * k2)
    (hl : lam ≠ 0) : k2 * r ^ 2 = c ^ 2 * s ^ 3 := by
  have hlr : lam * r = -c * s := by
    have e : lam ^ 2 * (lam * r) = lam ^ 2 * (-c * s) := by
      rw [h2, h3] at hc; linear_combination hc
    exact mul_left_cancel₀ (pow_ne_zero 2 hl) e
  rw [h2]
  linear_combination (s * (lam * r) - c * s ^ 2) * hlr

/-- (E2) The EM form `a⁻¹ = T + aH(1 − ca)` is the resolvent equation `T = a⁻¹ + R(a)` with
`R(w) = −Hw + cHw²`: the EW free cumulants negated. Here `ainv` stands for `a⁻¹`. -/
theorem rate_sign_EM {K : Type*} [CommRing K] (T H c a ainv : K) :
    ainv = T + a * H * (1 - c * a) ↔ T = ainv + ((-H) * a - (-c * H) * a ^ 2) := by
  constructor <;> intro h <;> linear_combination (-1 : K) * h

/-- (E3) Wick rotation, over a commutative ring with `i² = −1`: at spectral parameter `iT` and
propagator `G = −i·b` (inverse `i·binv`), the EW resolvent equation reads
`binv = T + H·b + i·c·H·b²`. It is the real EM form only when `c = 0`. -/
theorem wick_rotation_EM {K : Type*} [CommRing K] (i T H c b binv : K) (hi : i ^ 2 = -1) :
    i * binv = i * T - H * (-i * b) + c * H * (-i * b) ^ 2 ↔
    binv = T + H * b + i * c * H * b ^ 2 := by
  constructor
  · intro h
    linear_combination (-i) * h + (binv - T - H * b - i * c * H * b ^ 2) * hi
  · intro h
    linear_combination i * h

theorem hecke_canonical_moments {R : Type*} [CommRing R] (σ h : R)
    (hq : σ ^ 2 = h * σ + 1) : σ ^ 3 = h * σ ^ 2 + σ := by
  linear_combination σ * hq

/-- (E4) Moments from the quadratic relation: `m₂ = h m₁ + m₀`, `m₃ = h m₂ + m₁`, so
`(m₀, m₁) = (1, 0)` gives `(m₂, m₃) = (1, h)` and free cumulants `κ₂ = 1`,
`κ₃ = m₃ − 3m₁m₂ + 2m₁³ = h`. -/
theorem hecke_canonical_cumulants {K : Type*} [CommRing K] (h m0 m1 m2 m3 : K)
    (e2 : m2 = h * m1 + m0) (e3 : m3 = h * m2 + m1) (h0 : m0 = 1) (h1 : m1 = 0) :
    m2 - m1 ^ 2 = 1 ∧ m3 - 3 * m1 * m2 + 2 * m1 ^ 3 = h := by
  subst h0 h1
  constructor
  · linear_combination e2
  · linear_combination e3 + h * e2

/-- (E5) Fermi kinematics, ring-first: with `s² = 2`, `2·M_W = g·v` and `8·M_W²·G_F = s·g²`
(that is `G_F = √2 g²/(8 M_W²)`), and inverses `ginv`, `vinv`, `half` of `g`, `v`, `2`,
`s·G_F·m² = (m·vinv)² = (m/v)²`. -/
theorem fermi_kinematics {K : Type*} [CommRing K] (s g v MW GF m ginv vinv half : K)
    (hs : s ^ 2 = 2) (hg : g * ginv = 1) (hv : v * vinv = 1) (h2 : 2 * half = 1)
    (hW : 2 * MW = g * v) (hF : 8 * MW ^ 2 * GF = s * g ^ 2) :
    s * GF * m ^ 2 = (m * vinv) ^ 2 := by
  linear_combination
    (-(s * GF * m ^ 2) * ((g * ginv) * (v * vinv) + 1) * vinv * v) * hg
    + (-(s * GF * m ^ 2) * ((g * ginv) * (v * vinv) + 1)) * hv
    - s * GF * m ^ 2 * ginv ^ 2 * vinv ^ 2 * (2 * MW + g * v) * hW
    + s * m ^ 2 * ginv ^ 2 * vinv ^ 2 * half * hF
    - s * m ^ 2 * ginv ^ 2 * vinv ^ 2 * 4 * MW ^ 2 * GF * h2
    + half * g ^ 2 * m ^ 2 * ginv ^ 2 * vinv ^ 2 * hs
    + (g * ginv) ^ 2 * m ^ 2 * vinv ^ 2 * h2
    + ((g * ginv) + 1) * m ^ 2 * vinv ^ 2 * hg

end QOU.StandardModel.VevFreeLawStructure
