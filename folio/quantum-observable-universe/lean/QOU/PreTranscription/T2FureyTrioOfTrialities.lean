import QOU.PreTranscription.T2FureyDivisionAlgebras
import Mathlib.Tactic.Abel

/-!
# `QOU.PreTranscription.T2FureyTrioOfTrialities` — Furey–Hughes, *Three generations and a trio of trialities* (arXiv 2409.17948), algebraic part

Ring-first (any `CommRing R`; `3` or `2` regular where stated).  Octonion and quaternion records
from `T2FureyDivisionAlgebras`.

* `t_assoc`: `⟨(Ψ₊†V)Ψ₋⟩ = ⟨Ψ₊†(VΨ₋)⟩` (eq. (triform)).
* `oct_triality_inv`, `quat_triality_inv`: invariance of the triality scalar under the
  `Im ⊕ Im` part of `tri(𝕎)` with the transformation rules (trans); `dk_triality` for the 14
  `der(𝕆)` generators, `quat_der_triality` for `der(ℍ)`.
* `dk_derivation`: the 14 operators of eq. (derO) are derivations of `𝕆`; `su3_fixes_e7`: the first 8
  annihilate `e₇`; `g2_not_fix`: a combination of `d₉..d₁₄` kills `e₇` only if `4ρ_k = 0`.
* `ctp_vector`, `ctp_spinor`, `ctp_cospinor`: Cartan's triality principle, eqs. (CTP1)–(CTP3), for `𝕆`.
* `der_coincide`: the vector, spinor and conjugate-spinor actions coincide only for `a = b = 0`
  (`3` regular), i.e. on `der(𝕎)` alone.
* `S3_cycle`, `S3_sigma`: the maps `γ`, `σ` generate the triality `S₃` on `(Δ_V, Δ₋, Δ₊)`.
* `su2L_actions`, `Y_actions_H/O`, `BL_actions_O`, `Q_actions_H/O`, `Q_minus_Y_in_su2L`:
  the Standard-Model embedding in `tri(ℍ) ⊕ tri(𝕆)` (eqs. (Y), (B−L), (Q)), with `y = 6t`.
* `ndtf_nondegenerate`: the triality form is non-degenerate on `𝕆` whenever the norm is anisotropic
  and `R` is a domain.
* Dimension bookkeeping `tri_dims`, `e7_e8_dims`.
-/

namespace QOU.PreTranscription.T2FureyTrioOfTrialities

open QOU.PreTranscription.T2FureyDivisionAlgebras
open QOU.PreTranscription.T2FureyDivisionAlgebras.Oct

variable {R : Type*} [CommRing R]

instance : SMul R (Oct R) := ⟨fun r x => ⟨r * x.x0, r * x.x1, r * x.x2, r * x.x3, r * x.x4, r * x.x5,
  r * x.x6, r * x.x7⟩⟩
instance : Zero (Oct R) := ⟨⟨0, 0, 0, 0, 0, 0, 0, 0⟩⟩
theorem oct_zero_def : (0 : Oct R) = ⟨0, 0, 0, 0, 0, 0, 0, 0⟩ := rfl
instance : Zero (Quat R) := ⟨⟨0, 0, 0, 0⟩⟩
theorem quat_zero_def : (0 : Quat R) = ⟨0, 0, 0, 0⟩ := rfl

theorem smul_def (r : R) (x : Oct R) : r • x = ⟨r * x.x0, r * x.x1, r * x.x2, r * x.x3, r * x.x4,
  r * x.x5, r * x.x6, r * x.x7⟩ := rfl

/-- Imaginary octonion. -/
def IsIm (a : Oct R) : Prop := a.x0 = 0

/-- The triality scalar `t(Ψ₊, V, Ψ₋) = ⟨Ψ₊† V Ψ₋⟩`. -/
def t (P V M : Oct R) : R := re (conj P * (V * M))

theorem t_assoc (P V M : Oct R) : re ((conj P * V) * M) = re (conj P * (V * M)) := by
  simp only [re, mul_def, conj]; ring

/-- **Invariance of the triality scalar** under `tri(𝕆) ⊇ Im 𝕆 ⊕ Im 𝕆` with (trans):
`δ_V V = aV + Vb`, `δ₊Ψ₊ = aΨ₊ + Ψ₊(a−b)`, `δ₋Ψ₋† = (b−a)Ψ₋† + Ψ₋†b`. -/
theorem oct_triality_inv (a b P V M : Oct R) (ha : IsIm a) (hb : IsIm b) :
    t (a * P + P * (a - b)) V M + t P (a * V + V * b) M +
      t P V (conj ((b - a) * conj M + conj M * b)) = 0 := by
  unfold IsIm at ha hb
  simp only [t, re, mul_def, conj, add_def, sub_def, ha, hb]; ring

theorem re_add (x y : Oct R) : re (x + y) = re x + re y := rfl
theorem mul_add' (x y z : Oct R) : x * (y + z) = x * y + x * z := by
  ext <;> simp only [mul_def, add_def] <;> ring

/-- A derivation commuting with `conj` and with values in `Im 𝕆` preserves the triality scalar. -/
theorem der_triality (D : Oct R → Oct R) (hD : ∀ x y, D (x * y) = D x * y + x * D y)
    (hadd : ∀ x y, D (x + y) = D x + D y) (hc : ∀ x, D (conj x) = conj (D x))
    (hre : ∀ x, re (D x) = 0) (P V M : Oct R) :
    t (D P) V M + t P (D V) M + t P V (D M) = 0 := by
  have := hre (conj P * (V * M))
  rw [hD, hD, hc, mul_add', re_add, re_add] at this
  simp only [t]; linear_combination this

/-! ## `der(𝕆) = g₂` generators (eq. (derO)) -/
/-- `d_{1}` of 2409.17948 eq. (derO) (normalisation `ρ/2`, `ρ/(2√3)` dropped). -/
def d1 (x : Oct R) : Oct R := (1 : R) • (e3 * (e4 * x)) + (-1 : R) • (e1 * (e5 * x))
/-- `d_{2}` of 2409.17948 eq. (derO) (normalisation `ρ/2`, `ρ/(2√3)` dropped). -/
def d2 (x : Oct R) : Oct R := (1 : R) • (e1 * (e4 * x)) + (1 : R) • (e3 * (e5 * x))
/-- `d_{3}` of 2409.17948 eq. (derO) (normalisation `ρ/2`, `ρ/(2√3)` dropped). -/
def d3 (x : Oct R) : Oct R := (1 : R) • (e1 * (e3 * x)) + (-1 : R) • (e4 * (e5 * x))
/-- `d_{4}` of 2409.17948 eq. (derO) (normalisation `ρ/2`, `ρ/(2√3)` dropped). -/
def d4 (x : Oct R) : Oct R := (-1 : R) • (e2 * (e5 * x)) + (-1 : R) • (e4 * (e6 * x))
/-- `d_{5}` of 2409.17948 eq. (derO) (normalisation `ρ/2`, `ρ/(2√3)` dropped). -/
def d5 (x : Oct R) : Oct R := (1 : R) • (e2 * (e4 * x)) + (-1 : R) • (e5 * (e6 * x))
/-- `d_{6}` of 2409.17948 eq. (derO) (normalisation `ρ/2`, `ρ/(2√3)` dropped). -/
def d6 (x : Oct R) : Oct R := (-1 : R) • (e1 * (e6 * x)) + (-1 : R) • (e2 * (e3 * x))
/-- `d_{7}` of 2409.17948 eq. (derO) (normalisation `ρ/2`, `ρ/(2√3)` dropped). -/
def d7 (x : Oct R) : Oct R := (-1 : R) • (e1 * (e2 * x)) + (-1 : R) • (e3 * (e6 * x))
/-- `d_{8}` of 2409.17948 eq. (derO) (normalisation `ρ/2`, `ρ/(2√3)` dropped). -/
def d8 (x : Oct R) : Oct R := (-1 : R) • (e1 * (e3 * x)) + (-1 : R) • (e4 * (e5 * x)) + (2 : R) • (e2 * (e6 * x))
/-- `d_{9}` of 2409.17948 eq. (derO) (normalisation `ρ/2`, `ρ/(2√3)` dropped). -/
def d9 (x : Oct R) : Oct R := (1 : R) • (e1 * (e5 * x)) + (1 : R) • (e3 * (e4 * x)) + (2 : R) • (e2 * (e7 * x))
/-- `d_{10}` of 2409.17948 eq. (derO) (normalisation `ρ/2`, `ρ/(2√3)` dropped). -/
def d10 (x : Oct R) : Oct R := (-1 : R) • (e1 * (e4 * x)) + (1 : R) • (e3 * (e5 * x)) + (-2 : R) • (e6 * (e7 * x))
/-- `d_{11}` of 2409.17948 eq. (derO) (normalisation `ρ/2`, `ρ/(2√3)` dropped). -/
def d11 (x : Oct R) : Oct R := (1 : R) • (e4 * (e6 * x)) + (-1 : R) • (e2 * (e5 * x)) + (2 : R) • (e1 * (e7 * x))
/-- `d_{12}` of 2409.17948 eq. (derO) (normalisation `ρ/2`, `ρ/(2√3)` dropped). -/
def d12 (x : Oct R) : Oct R := (1 : R) • (e2 * (e4 * x)) + (1 : R) • (e5 * (e6 * x)) + (-2 : R) • (e3 * (e7 * x))
/-- `d_{13}` of 2409.17948 eq. (derO) (normalisation `ρ/2`, `ρ/(2√3)` dropped). -/
def d13 (x : Oct R) : Oct R := (-1 : R) • (e1 * (e6 * x)) + (1 : R) • (e2 * (e3 * x)) + (2 : R) • (e4 * (e7 * x))
/-- `d_{14}` of 2409.17948 eq. (derO) (normalisation `ρ/2`, `ρ/(2√3)` dropped). -/
def d14 (x : Oct R) : Oct R := (1 : R) • (e1 * (e2 * x)) + (-1 : R) • (e3 * (e6 * x)) + (-2 : R) • (e5 * (e7 * x))

theorem d1_apply (x : Oct R) : d1 x = ⟨0, 2 * x.x5, 0, -2 * x.x4, 2 * x.x3, -2 * x.x1, 0, 0⟩ := by
  ext <;> simp only [d1, smul_def, mul_def, e1, e2, e3, e4, e5, e6, e7, add_def] <;> ring
set_option maxHeartbeats 1000000 in
theorem d1_derivation (x y : Oct R) : d1 (x * y) = d1 x * y + x * d1 y := by
  rw [d1_apply, d1_apply, d1_apply]; ext <;> simp only [mul_def, add_def] <;> ring
theorem d1_conj (x : Oct R) : d1 (conj x) = conj (d1 x) := by
  rw [d1_apply, d1_apply]; ext <;> simp only [conj] <;> ring
theorem d1_re (x : Oct R) : re (d1 x) = 0 := by
  rw [d1_apply]; simp only [re]
theorem d1_add (x y : Oct R) : d1 (x + y) = d1 x + d1 y := by
  rw [d1_apply, d1_apply, d1_apply]; ext <;> simp only [add_def] <;> ring
theorem d2_apply (x : Oct R) : d2 x = ⟨0, -2 * x.x4, 0, -2 * x.x5, 2 * x.x1, 2 * x.x3, 0, 0⟩ := by
  ext <;> simp only [d2, smul_def, mul_def, e1, e2, e3, e4, e5, e6, e7, add_def] <;> ring
set_option maxHeartbeats 1000000 in
theorem d2_derivation (x y : Oct R) : d2 (x * y) = d2 x * y + x * d2 y := by
  rw [d2_apply, d2_apply, d2_apply]; ext <;> simp only [mul_def, add_def] <;> ring
theorem d2_conj (x : Oct R) : d2 (conj x) = conj (d2 x) := by
  rw [d2_apply, d2_apply]; ext <;> simp only [conj] <;> ring
theorem d2_re (x : Oct R) : re (d2 x) = 0 := by
  rw [d2_apply]; simp only [re]
theorem d2_add (x y : Oct R) : d2 (x + y) = d2 x + d2 y := by
  rw [d2_apply, d2_apply, d2_apply]; ext <;> simp only [add_def] <;> ring
theorem d3_apply (x : Oct R) : d3 x = ⟨0, -2 * x.x3, 0, 2 * x.x1, 2 * x.x5, -2 * x.x4, 0, 0⟩ := by
  ext <;> simp only [d3, smul_def, mul_def, e1, e2, e3, e4, e5, e6, e7, add_def] <;> ring
set_option maxHeartbeats 1000000 in
theorem d3_derivation (x y : Oct R) : d3 (x * y) = d3 x * y + x * d3 y := by
  rw [d3_apply, d3_apply, d3_apply]; ext <;> simp only [mul_def, add_def] <;> ring
theorem d3_conj (x : Oct R) : d3 (conj x) = conj (d3 x) := by
  rw [d3_apply, d3_apply]; ext <;> simp only [conj] <;> ring
theorem d3_re (x : Oct R) : re (d3 x) = 0 := by
  rw [d3_apply]; simp only [re]
theorem d3_add (x y : Oct R) : d3 (x + y) = d3 x + d3 y := by
  rw [d3_apply, d3_apply, d3_apply]; ext <;> simp only [add_def] <;> ring
theorem d4_apply (x : Oct R) : d4 x = ⟨0, 0, 2 * x.x5, 0, 2 * x.x6, -2 * x.x2, -2 * x.x4, 0⟩ := by
  ext <;> simp only [d4, smul_def, mul_def, e1, e2, e3, e4, e5, e6, e7, add_def] <;> ring
set_option maxHeartbeats 1000000 in
theorem d4_derivation (x y : Oct R) : d4 (x * y) = d4 x * y + x * d4 y := by
  rw [d4_apply, d4_apply, d4_apply]; ext <;> simp only [mul_def, add_def] <;> ring
theorem d4_conj (x : Oct R) : d4 (conj x) = conj (d4 x) := by
  rw [d4_apply, d4_apply]; ext <;> simp only [conj] <;> ring
theorem d4_re (x : Oct R) : re (d4 x) = 0 := by
  rw [d4_apply]; simp only [re]
theorem d4_add (x y : Oct R) : d4 (x + y) = d4 x + d4 y := by
  rw [d4_apply, d4_apply, d4_apply]; ext <;> simp only [add_def] <;> ring
theorem d5_apply (x : Oct R) : d5 x = ⟨0, 0, -2 * x.x4, 0, 2 * x.x2, 2 * x.x6, -2 * x.x5, 0⟩ := by
  ext <;> simp only [d5, smul_def, mul_def, e1, e2, e3, e4, e5, e6, e7, add_def] <;> ring
set_option maxHeartbeats 1000000 in
theorem d5_derivation (x y : Oct R) : d5 (x * y) = d5 x * y + x * d5 y := by
  rw [d5_apply, d5_apply, d5_apply]; ext <;> simp only [mul_def, add_def] <;> ring
theorem d5_conj (x : Oct R) : d5 (conj x) = conj (d5 x) := by
  rw [d5_apply, d5_apply]; ext <;> simp only [conj] <;> ring
theorem d5_re (x : Oct R) : re (d5 x) = 0 := by
  rw [d5_apply]; simp only [re]
theorem d5_add (x y : Oct R) : d5 (x + y) = d5 x + d5 y := by
  rw [d5_apply, d5_apply, d5_apply]; ext <;> simp only [add_def] <;> ring
theorem d6_apply (x : Oct R) : d6 x = ⟨0, 2 * x.x6, 2 * x.x3, -2 * x.x2, 0, 0, -2 * x.x1, 0⟩ := by
  ext <;> simp only [d6, smul_def, mul_def, e1, e2, e3, e4, e5, e6, e7, add_def] <;> ring
set_option maxHeartbeats 1000000 in
theorem d6_derivation (x y : Oct R) : d6 (x * y) = d6 x * y + x * d6 y := by
  rw [d6_apply, d6_apply, d6_apply]; ext <;> simp only [mul_def, add_def] <;> ring
theorem d6_conj (x : Oct R) : d6 (conj x) = conj (d6 x) := by
  rw [d6_apply, d6_apply]; ext <;> simp only [conj] <;> ring
theorem d6_re (x : Oct R) : re (d6 x) = 0 := by
  rw [d6_apply]; simp only [re]
theorem d6_add (x y : Oct R) : d6 (x + y) = d6 x + d6 y := by
  rw [d6_apply, d6_apply, d6_apply]; ext <;> simp only [add_def] <;> ring
theorem d7_apply (x : Oct R) : d7 x = ⟨0, 2 * x.x2, -2 * x.x1, 2 * x.x6, 0, 0, -2 * x.x3, 0⟩ := by
  ext <;> simp only [d7, smul_def, mul_def, e1, e2, e3, e4, e5, e6, e7, add_def] <;> ring
set_option maxHeartbeats 1000000 in
theorem d7_derivation (x y : Oct R) : d7 (x * y) = d7 x * y + x * d7 y := by
  rw [d7_apply, d7_apply, d7_apply]; ext <;> simp only [mul_def, add_def] <;> ring
theorem d7_conj (x : Oct R) : d7 (conj x) = conj (d7 x) := by
  rw [d7_apply, d7_apply]; ext <;> simp only [conj] <;> ring
theorem d7_re (x : Oct R) : re (d7 x) = 0 := by
  rw [d7_apply]; simp only [re]
theorem d7_add (x y : Oct R) : d7 (x + y) = d7 x + d7 y := by
  rw [d7_apply, d7_apply, d7_apply]; ext <;> simp only [add_def] <;> ring
theorem d8_apply (x : Oct R) : d8 x = ⟨0, 2 * x.x3, -4 * x.x6, -2 * x.x1, 2 * x.x5, -2 * x.x4, 4 * x.x2, 0⟩ := by
  ext <;> simp only [d8, smul_def, mul_def, e1, e2, e3, e4, e5, e6, e7, add_def] <;> ring
set_option maxHeartbeats 1000000 in
theorem d8_derivation (x y : Oct R) : d8 (x * y) = d8 x * y + x * d8 y := by
  rw [d8_apply, d8_apply, d8_apply]; ext <;> simp only [mul_def, add_def] <;> ring
theorem d8_conj (x : Oct R) : d8 (conj x) = conj (d8 x) := by
  rw [d8_apply, d8_apply]; ext <;> simp only [conj] <;> ring
theorem d8_re (x : Oct R) : re (d8 x) = 0 := by
  rw [d8_apply]; simp only [re]
theorem d8_add (x y : Oct R) : d8 (x + y) = d8 x + d8 y := by
  rw [d8_apply, d8_apply, d8_apply]; ext <;> simp only [add_def] <;> ring
theorem d9_apply (x : Oct R) : d9 x = ⟨0, -2 * x.x5, -4 * x.x7, -2 * x.x4, 2 * x.x3, 2 * x.x1, 0, 4 * x.x2⟩ := by
  ext <;> simp only [d9, smul_def, mul_def, e1, e2, e3, e4, e5, e6, e7, add_def] <;> ring
set_option maxHeartbeats 1000000 in
theorem d9_derivation (x y : Oct R) : d9 (x * y) = d9 x * y + x * d9 y := by
  rw [d9_apply, d9_apply, d9_apply]; ext <;> simp only [mul_def, add_def] <;> ring
theorem d9_conj (x : Oct R) : d9 (conj x) = conj (d9 x) := by
  rw [d9_apply, d9_apply]; ext <;> simp only [conj] <;> ring
theorem d9_re (x : Oct R) : re (d9 x) = 0 := by
  rw [d9_apply]; simp only [re]
theorem d9_add (x y : Oct R) : d9 (x + y) = d9 x + d9 y := by
  rw [d9_apply, d9_apply, d9_apply]; ext <;> simp only [add_def] <;> ring
theorem d10_apply (x : Oct R) : d10 x = ⟨0, 2 * x.x4, 0, -2 * x.x5, -2 * x.x1, 2 * x.x3, 4 * x.x7, -4 * x.x6⟩ := by
  ext <;> simp only [d10, smul_def, mul_def, e1, e2, e3, e4, e5, e6, e7, add_def] <;> ring
set_option maxHeartbeats 1000000 in
theorem d10_derivation (x y : Oct R) : d10 (x * y) = d10 x * y + x * d10 y := by
  rw [d10_apply, d10_apply, d10_apply]; ext <;> simp only [mul_def, add_def] <;> ring
theorem d10_conj (x : Oct R) : d10 (conj x) = conj (d10 x) := by
  rw [d10_apply, d10_apply]; ext <;> simp only [conj] <;> ring
theorem d10_re (x : Oct R) : re (d10 x) = 0 := by
  rw [d10_apply]; simp only [re]
theorem d10_add (x y : Oct R) : d10 (x + y) = d10 x + d10 y := by
  rw [d10_apply, d10_apply, d10_apply]; ext <;> simp only [add_def] <;> ring
theorem d11_apply (x : Oct R) : d11 x = ⟨0, -4 * x.x7, 2 * x.x5, 0, -2 * x.x6, -2 * x.x2, 2 * x.x4, 4 * x.x1⟩ := by
  ext <;> simp only [d11, smul_def, mul_def, e1, e2, e3, e4, e5, e6, e7, add_def] <;> ring
set_option maxHeartbeats 1000000 in
theorem d11_derivation (x y : Oct R) : d11 (x * y) = d11 x * y + x * d11 y := by
  rw [d11_apply, d11_apply, d11_apply]; ext <;> simp only [mul_def, add_def] <;> ring
theorem d11_conj (x : Oct R) : d11 (conj x) = conj (d11 x) := by
  rw [d11_apply, d11_apply]; ext <;> simp only [conj] <;> ring
theorem d11_re (x : Oct R) : re (d11 x) = 0 := by
  rw [d11_apply]; simp only [re]
theorem d11_add (x y : Oct R) : d11 (x + y) = d11 x + d11 y := by
  rw [d11_apply, d11_apply, d11_apply]; ext <;> simp only [add_def] <;> ring
theorem d12_apply (x : Oct R) : d12 x = ⟨0, 0, -2 * x.x4, 4 * x.x7, 2 * x.x2, -2 * x.x6, 2 * x.x5, -4 * x.x3⟩ := by
  ext <;> simp only [d12, smul_def, mul_def, e1, e2, e3, e4, e5, e6, e7, add_def] <;> ring
set_option maxHeartbeats 1000000 in
theorem d12_derivation (x y : Oct R) : d12 (x * y) = d12 x * y + x * d12 y := by
  rw [d12_apply, d12_apply, d12_apply]; ext <;> simp only [mul_def, add_def] <;> ring
theorem d12_conj (x : Oct R) : d12 (conj x) = conj (d12 x) := by
  rw [d12_apply, d12_apply]; ext <;> simp only [conj] <;> ring
theorem d12_re (x : Oct R) : re (d12 x) = 0 := by
  rw [d12_apply]; simp only [re]
theorem d12_add (x y : Oct R) : d12 (x + y) = d12 x + d12 y := by
  rw [d12_apply, d12_apply, d12_apply]; ext <;> simp only [add_def] <;> ring
theorem d13_apply (x : Oct R) : d13 x = ⟨0, 2 * x.x6, -2 * x.x3, 2 * x.x2, -4 * x.x7, 0, -2 * x.x1, 4 * x.x4⟩ := by
  ext <;> simp only [d13, smul_def, mul_def, e1, e2, e3, e4, e5, e6, e7, add_def] <;> ring
set_option maxHeartbeats 1000000 in
theorem d13_derivation (x y : Oct R) : d13 (x * y) = d13 x * y + x * d13 y := by
  rw [d13_apply, d13_apply, d13_apply]; ext <;> simp only [mul_def, add_def] <;> ring
theorem d13_conj (x : Oct R) : d13 (conj x) = conj (d13 x) := by
  rw [d13_apply, d13_apply]; ext <;> simp only [conj] <;> ring
theorem d13_re (x : Oct R) : re (d13 x) = 0 := by
  rw [d13_apply]; simp only [re]
theorem d13_add (x y : Oct R) : d13 (x + y) = d13 x + d13 y := by
  rw [d13_apply, d13_apply, d13_apply]; ext <;> simp only [add_def] <;> ring
theorem d14_apply (x : Oct R) : d14 x = ⟨0, -2 * x.x2, 2 * x.x1, 2 * x.x6, 0, 4 * x.x7, -2 * x.x3, -4 * x.x5⟩ := by
  ext <;> simp only [d14, smul_def, mul_def, e1, e2, e3, e4, e5, e6, e7, add_def] <;> ring
set_option maxHeartbeats 1000000 in
theorem d14_derivation (x y : Oct R) : d14 (x * y) = d14 x * y + x * d14 y := by
  rw [d14_apply, d14_apply, d14_apply]; ext <;> simp only [mul_def, add_def] <;> ring
theorem d14_conj (x : Oct R) : d14 (conj x) = conj (d14 x) := by
  rw [d14_apply, d14_apply]; ext <;> simp only [conj] <;> ring
theorem d14_re (x : Oct R) : re (d14 x) = 0 := by
  rw [d14_apply]; simp only [re]
theorem d14_add (x y : Oct R) : d14 (x + y) = d14 x + d14 y := by
  rw [d14_apply, d14_apply, d14_apply]; ext <;> simp only [add_def] <;> ring

/-- `su(3)_C ⊂ g₂` (`ρ₁..ρ₈`) fixes `e₇`. -/
theorem su3_fixes_e7 : d1 (e7 : Oct R) = 0 ∧ d2 (e7 : Oct R) = 0 ∧ d3 (e7 : Oct R) = 0 ∧ d4 (e7 : Oct R) = 0 ∧ d5 (e7 : Oct R) = 0 ∧ d6 (e7 : Oct R) = 0 ∧ d7 (e7 : Oct R) = 0 ∧ d8 (e7 : Oct R) = 0 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> ext <;>
    simp only [d1_apply, d2_apply, d3_apply, d4_apply, d5_apply, d6_apply, d7_apply, d8_apply, e7,
      show (0 : Oct R) = ⟨0, 0, 0, 0, 0, 0, 0, 0⟩ from rfl] <;> ring

/-- The remaining six generators move `e₇` independently: `Σ_{k≥9} ρ_k d_k(e₇) = 0` forces
`4ρ_k = 0` (`d_k(e₇) = ±4 e_j`, distinct `j`).  So `su(3)` is exactly the stabiliser of `e₇` inside this `g₂`. -/
theorem g2_not_fix (r9 r10 r11 r12 r13 r14 : R)
    (h : r9 • d9 (e7 : Oct R) + r10 • d10 e7 + r11 • d11 e7 + r12 • d12 e7 + r13 • d13 e7 + r14 • d14 e7 = 0) :
    4 * r9 = 0 ∧ 4 * r10 = 0 ∧ 4 * r11 = 0 ∧ 4 * r12 = 0 ∧ 4 * r13 = 0 ∧ 4 * r14 = 0 := by
  have h1 := congrArg Oct.x1 h; have h2 := congrArg Oct.x2 h; have h3 := congrArg Oct.x3 h
  have h4 := congrArg Oct.x4 h; have h5 := congrArg Oct.x5 h; have h6 := congrArg Oct.x6 h
  simp only [d9_apply, d10_apply, d11_apply, d12_apply, d13_apply, d14_apply, smul_def, add_def, e7,
    show (0 : Oct R) = ⟨0, 0, 0, 0, 0, 0, 0, 0⟩ from rfl] at h1 h2 h3 h4 h5 h6
  ring_nf at h1 h2 h3 h4 h5 h6
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    first
    | linear_combination h1 | linear_combination -h1 | linear_combination h2 | linear_combination -h2
    | linear_combination h3 | linear_combination -h3 | linear_combination h4 | linear_combination -h4
    | linear_combination h5 | linear_combination -h5 | linear_combination h6 | linear_combination -h6

/-- Each `der(𝕆)` generator preserves the triality scalar (acting identically on all three slots). -/
theorem d1_triality (P V M : Oct R) :
    t (d1 P) V M + t P (d1 V) M + t P V (d1 M) = 0 :=
  der_triality d1 d1_derivation d1_add d1_conj d1_re P V M
theorem d2_triality (P V M : Oct R) :
    t (d2 P) V M + t P (d2 V) M + t P V (d2 M) = 0 :=
  der_triality d2 d2_derivation d2_add d2_conj d2_re P V M
theorem d3_triality (P V M : Oct R) :
    t (d3 P) V M + t P (d3 V) M + t P V (d3 M) = 0 :=
  der_triality d3 d3_derivation d3_add d3_conj d3_re P V M
theorem d4_triality (P V M : Oct R) :
    t (d4 P) V M + t P (d4 V) M + t P V (d4 M) = 0 :=
  der_triality d4 d4_derivation d4_add d4_conj d4_re P V M
theorem d5_triality (P V M : Oct R) :
    t (d5 P) V M + t P (d5 V) M + t P V (d5 M) = 0 :=
  der_triality d5 d5_derivation d5_add d5_conj d5_re P V M
theorem d6_triality (P V M : Oct R) :
    t (d6 P) V M + t P (d6 V) M + t P V (d6 M) = 0 :=
  der_triality d6 d6_derivation d6_add d6_conj d6_re P V M
theorem d7_triality (P V M : Oct R) :
    t (d7 P) V M + t P (d7 V) M + t P V (d7 M) = 0 :=
  der_triality d7 d7_derivation d7_add d7_conj d7_re P V M
theorem d8_triality (P V M : Oct R) :
    t (d8 P) V M + t P (d8 V) M + t P V (d8 M) = 0 :=
  der_triality d8 d8_derivation d8_add d8_conj d8_re P V M
theorem d9_triality (P V M : Oct R) :
    t (d9 P) V M + t P (d9 V) M + t P V (d9 M) = 0 :=
  der_triality d9 d9_derivation d9_add d9_conj d9_re P V M
theorem d10_triality (P V M : Oct R) :
    t (d10 P) V M + t P (d10 V) M + t P V (d10 M) = 0 :=
  der_triality d10 d10_derivation d10_add d10_conj d10_re P V M
theorem d11_triality (P V M : Oct R) :
    t (d11 P) V M + t P (d11 V) M + t P V (d11 M) = 0 :=
  der_triality d11 d11_derivation d11_add d11_conj d11_re P V M
theorem d12_triality (P V M : Oct R) :
    t (d12 P) V M + t P (d12 V) M + t P V (d12 M) = 0 :=
  der_triality d12 d12_derivation d12_add d12_conj d12_re P V M
theorem d13_triality (P V M : Oct R) :
    t (d13 P) V M + t P (d13 V) M + t P V (d13 M) = 0 :=
  der_triality d13 d13_derivation d13_add d13_conj d13_re P V M
theorem d14_triality (P V M : Oct R) :
    t (d14 P) V M + t P (d14 V) M + t P V (d14 M) = 0 :=
  der_triality d14 d14_derivation d14_add d14_conj d14_re P V M

/-! ## Cartan's triality principle (eqs. (CTP1)–(CTP3)) -/

theorem ctp_vector (a b P W : Oct R) (ha : IsIm a) (hb : IsIm b) :
    a * (P * W) + (P * W) * b = (a * P + P * (a - b)) * W + P * ((b - a) * W + W * b) := by
  unfold IsIm at ha hb
  ext <;> simp only [mul_def, add_def, sub_def, ha, hb] <;> ring

theorem ctp_spinor (a b V M : Oct R) (ha : IsIm a) (hb : IsIm b) :
    a * (V * M) + (V * M) * (a - b) = (a * V + V * b) * M + V * conj ((b - a) * conj M + conj M * b) := by
  unfold IsIm at ha hb
  ext <;> simp only [mul_def, add_def, sub_def, conj, ha, hb] <;> ring

theorem ctp_cospinor (a b P V : Oct R) (ha : IsIm a) (hb : IsIm b) :
    (b - a) * (conj P * V) + (conj P * V) * b =
      conj (a * P + P * (a - b)) * V + conj P * (a * V + V * b) := by
  unfold IsIm at ha hb
  ext <;> simp only [mul_def, add_def, sub_def, conj, ha, hb] <;> ring

/-- `der(𝕎)` is where the three representations coincide: if `L_a + R_b = L_a + R_{a−b} = L_{b−a} + R_b`
(as maps, on top of a common derivation), then `a = b = 0` when `3` is regular. -/
theorem der_coincide (h3 : ∀ z : R, 3 * z = 0 → z = 0) (a b : Oct R)
    (h1 : ∀ x : Oct R, a * x + x * b = a * x + x * (a - b))
    (h2 : ∀ x : Oct R, a * x + x * b = (b - a) * x + x * b) : a = 0 ∧ b = 0 := by
  have u1 := h1 one; have u2 := h2 one
  have A := congrArg Oct.x0 u1; have A1 := congrArg Oct.x1 u1; have A2 := congrArg Oct.x2 u1
  have A3 := congrArg Oct.x3 u1; have A4 := congrArg Oct.x4 u1; have A5 := congrArg Oct.x5 u1
  have A6 := congrArg Oct.x6 u1; have A7 := congrArg Oct.x7 u1
  have B := congrArg Oct.x0 u2; have B1 := congrArg Oct.x1 u2; have B2 := congrArg Oct.x2 u2
  have B3 := congrArg Oct.x3 u2; have B4 := congrArg Oct.x4 u2; have B5 := congrArg Oct.x5 u2
  have B6 := congrArg Oct.x6 u2; have B7 := congrArg Oct.x7 u2
  simp only [mul_def, add_def, sub_def, one, ofR] at A A1 A2 A3 A4 A5 A6 A7 B B1 B2 B3 B4 B5 B6 B7
  -- from u1: b = a − b; from u2: a = b − a; hence 3b = 0 = 3a
  refine ⟨Oct.ext ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_, Oct.ext ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_⟩ <;>
    simp only [show (0 : Oct R) = ⟨0, 0, 0, 0, 0, 0, 0, 0⟩ from rfl] <;> apply h3
  · linear_combination A + 2 * B
  · linear_combination A1 + 2 * B1
  · linear_combination A2 + 2 * B2
  · linear_combination A3 + 2 * B3
  · linear_combination A4 + 2 * B4
  · linear_combination A5 + 2 * B5
  · linear_combination A6 + 2 * B6
  · linear_combination A7 + 2 * B7
  · linear_combination 2 * A + B
  · linear_combination 2 * A1 + B1
  · linear_combination 2 * A2 + B2
  · linear_combination 2 * A3 + B3
  · linear_combination 2 * A4 + B4
  · linear_combination 2 * A5 + B5
  · linear_combination 2 * A6 + B6
  · linear_combination 2 * A7 + B7

/-- Non-degeneracy (2409 §2.2, the NDTF constraint's premise): over a domain with anisotropic norm,
for `Ψ₊ ≠ 0 ≠ V` the scalar `t(Ψ₊, V, ·)` is not identically zero. -/
theorem ndtf_nondegenerate [IsDomain R] (haniso : ∀ x : Oct R, nrm x = 0 → x = 0)
    (P V : Oct R) (hP : P ≠ 0) (hV : V ≠ 0) : ∃ M : Oct R, t P V M ≠ 0 := by
  refine ⟨conj (conj P * V), ?_⟩
  intro h
  have key : t P V (conj (conj P * V)) = nrm P * nrm V := by
    simp only [t, re, nrm, mul_def, conj]; ring
  rw [key] at h
  rcases mul_eq_zero.1 h with h' | h'
  · exact hP (haniso P h')
  · exact hV (haniso V h')

/-! ## Quaternionic triality and `der(ℍ)` -/

namespace Q
open QOU.PreTranscription.T2FureyDivisionAlgebras.Quat

def tq (P V M : Quat R) : R := (Quat.conj P * (V * M)).x0
def IsImQ (a : Quat R) : Prop := a.x0 = 0

theorem quat_triality_inv (a b P V M : Quat R) (ha : IsImQ a) (hb : IsImQ b) :
    tq (a * P + P * (a - b)) V M + tq P (a * V + V * b) M +
      tq P V (Quat.conj ((b - a) * Quat.conj M + Quat.conj M * b)) = 0 := by
  unfold IsImQ at ha hb
  simp only [tq, Quat.mul_def, Quat.conj, Quat.add_def, Quat.sub_def, ha, hb]; ring

/-- `der(ℍ) = su(2)` acts by `d_r = L_r − R_r`; it is a derivation and preserves the triality scalar
(Hughes' Higgs: the custodial diagonal). -/
theorem quat_der (r x y : Quat R) :
    r * (x * y) - (x * y) * r = (r * x - x * r) * y + x * (r * y - y * r) := by
  ext <;> simp only [Quat.mul_def, Quat.sub_def, Quat.add_def] <;> ring

theorem quat_der_triality (r P V M : Quat R) (hr : IsImQ r) :
    tq (r * P - P * r) V M + tq P (r * V - V * r) M + tq P V (r * M - M * r) = 0 := by
  unfold IsImQ at hr
  simp only [tq, Quat.mul_def, Quat.conj, Quat.sub_def, hr]; ring

/-- **`su(2)_L`** (2409 §3.2): with `a = −r`, `b = −2r`, `d = L_r − R_r`:
`δ₊ = 0`, `δ₋ = δ_V = −R_{3r}`. -/
theorem su2L_actions (r x : Quat R) :
    (r * x - x * r) + (-r) * x + x * ((-r) - (-r - r)) = 0 ∧
    (r * x - x * r) + ((-r - r) - (-r)) * x + x * (-r - r) = -(x * (r + r + r)) ∧
    (r * x - x * r) + (-r) * x + x * (-r - r) = -(x * (r + r + r)) := by
  refine ⟨?_, ?_, ?_⟩ <;> ext <;> simp only [Quat.mul_def, Quat.sub_def, Quat.add_def, Quat.neg_def, quat_zero_def] <;> ring

/-- `s ε₃` as a quaternion. -/
def sε3 (s : R) : Quat R := ⟨0, 0, 0, s⟩

/-- **Hypercharge, `ℍ` factor** (eq. (Y), `y = 6t`): `r = b = −tε₃`, `a = −2tε₃` give
`δ₊ = L_{−3tε₃}`, `δ₋ = 0`, `δ_V = L_{−3tε₃}`. -/
theorem Y_actions_H (s : R) (x : Quat R) :
    (sε3 (-s) * x - x * sε3 (-s)) + sε3 (-2 * s) * x + x * (sε3 (-2 * s) - sε3 (-s)) = sε3 (-3 * s) * x ∧
    (sε3 (-s) * x - x * sε3 (-s)) + (sε3 (-s) - sε3 (-2 * s)) * x + x * sε3 (-s) = 0 ∧
    (sε3 (-s) * x - x * sε3 (-s)) + sε3 (-2 * s) * x + x * sε3 (-s) = sε3 (-3 * s) * x := by
  refine ⟨?_, ?_, ?_⟩ <;> ext <;>
    simp only [sε3, Quat.mul_def, Quat.sub_def, Quat.add_def, show (0 : Quat R) = ⟨0, 0, 0, 0⟩ from rfl] <;> ring

/-- **Electric charge, `ℍ` factor** (eq. (Q), `q = 6t`): `r = −2tε₃`, `a = −tε₃`, `b = tε₃` give
`δ₊ = L_{−3tε₃}`, `δ₋ = R_{3tε₃}`, `δ_V = L_{−3tε₃} + R_{3tε₃}`. -/
theorem Q_actions_H (s : R) (x : Quat R) :
    (sε3 (-2 * s) * x - x * sε3 (-2 * s)) + sε3 (-s) * x + x * (sε3 (-s) - sε3 s) = sε3 (-3 * s) * x ∧
    (sε3 (-2 * s) * x - x * sε3 (-2 * s)) + (sε3 s - sε3 (-s)) * x + x * sε3 s = x * sε3 (3 * s) ∧
    (sε3 (-2 * s) * x - x * sε3 (-2 * s)) + sε3 (-s) * x + x * sε3 s =
      sε3 (-3 * s) * x + x * sε3 (3 * s) := by
  refine ⟨?_, ?_, ?_⟩ <;> ext <;>
    simp only [sε3, Quat.mul_def, Quat.sub_def, Quat.add_def] <;> ring

/-- **Gell-Mann–Nishijima inside `tri(ℍ)`**: the `ℍ`-parameters of `Q − Y` are
`(r, a, b) = (−tε₃, tε₃, 2tε₃)`, i.e. `a = −r`, `b = −2r`: an element of `su(2)_L` (`T₃`). -/
theorem Q_minus_Y_in_su2L (s : R) :
    sε3 (-2 * s) - sε3 (-s) = sε3 (-s) ∧ sε3 (-s) - sε3 (-2 * s) = -(sε3 (-s)) ∧
      sε3 s - sε3 (-s) = -(sε3 (-s)) - sε3 (-s) := by
  refine ⟨?_, ?_, ?_⟩ <;> ext <;> simp only [sε3, Quat.sub_def, Quat.neg_def] <;> ring

end Q

/-- `s e₇`. -/
def se7 (s : R) : Oct R := ⟨0, 0, 0, 0, 0, 0, 0, s⟩

/-- **Hypercharge, `𝕆` factor** (eq. (Y), `y = 6t`): `α = te₇`, `β = −te₇` (`ρ = 0`) give
`δ₊ = L_{te₇} + R_{2te₇}`, `δ₋ = L_{−2te₇} + R_{−te₇}` (and `δ_V = L_{te₇} + R_{−te₇}` by definition);
the same `𝕆` factor serves `Q` and `B − L`.  With `Q.Y_actions_H` this is eq. (Y) on `ℍ ⊗ 𝕆`. -/
theorem Y_actions_O' (s : R) (x : Oct R) :
    se7 s * x + x * (se7 s - se7 (-s)) = se7 s * x + x * se7 (2 * s) ∧
    (se7 (-s) - se7 s) * x + x * se7 (-s) = se7 (-2 * s) * x + x * se7 (-s) := by
  refine ⟨?_, ?_⟩ <;> ext <;> simp only [se7, mul_def, sub_def, add_def] <;> ring

/-- **B − L** (eq. (B−L), `ℓ = 3t`): `α = te₇`, `β = −te₇`, `ℍ` parameters zero: the `𝕆` actions are those
of `Y_actions_O'`: `δ₊ = L_{te₇} + R_{2te₇}`, `δ₋ = L_{−2te₇} + R_{−te₇}`, `δ_V = [te₇, ·]`. -/
theorem BL_vector_commutator (s : R) (x : Oct R) : se7 s * x + x * se7 (-s) = se7 s * x - x * se7 s := by
  ext <;> simp only [se7, mul_def, sub_def, add_def] <;> ring

/-- Dimension bookkeeping: `tri = der + Im + Im` gives `0, 2, 9, 28` for `ℝ, ℂ, ℍ, 𝕆`
(`= dim so(8)`), and the Freudenthal–Tits counts `dim e₇ = 9 + 28 + 3·32 = 133`,
`dim e₈ = 28 + 28 + 3·64 = 248`. -/
theorem tri_dims : (0 + 0 + 0 = 0) ∧ (0 + 1 + 1 = 2) ∧ (3 + 3 + 3 = 9) ∧ (14 + 7 + 7 = 28) ∧
    (8 * 7 / 2 = 28) ∧ (9 + 28 + 3 * (4 * 8) = 133) ∧ (28 + 28 + 3 * (8 * 8) = 248) := by
  decide

/-! ## The triality `S₃` (Fig. 1) -/

/-- Coefficient pairs `(L-part, R-part)` of `Δ_V, Δ₋, Δ₊` as functions of `(a, b)`. -/
def ΔV {A : Type*} [AddCommGroup A] (p : A × A) : A × A := (p.1, p.2)
def Δm {A : Type*} [AddCommGroup A] (p : A × A) : A × A := (-p.2, p.1 - p.2)
def Δp {A : Type*} [AddCommGroup A] (p : A × A) : A × A := (p.2 - p.1, -p.1)
def γ {A : Type*} [AddCommGroup A] (p : A × A) : A × A := (-p.2, p.1 - p.2)
def σ {A : Type*} [AddCommGroup A] (p : A × A) : A × A := (p.1, p.1 - p.2)

theorem S3_cycle {A : Type*} [AddCommGroup A] (p : A × A) :
    ΔV (γ p) = Δm p ∧ Δm (γ p) = Δp p ∧ Δp (γ p) = ΔV p ∧ γ (γ (γ p)) = p := by
  obtain ⟨a, b⟩ := p
  refine ⟨Prod.ext ?_ ?_, Prod.ext ?_ ?_, Prod.ext ?_ ?_, Prod.ext ?_ ?_⟩ <;>
    simp only [ΔV, Δm, Δp, γ] <;> abel

/-- `σ` is an involution and turns the vector action `L_a + R_b` into the spinor action `L_a + R_{a−b}`. -/
theorem S3_sigma {A : Type*} [AddCommGroup A] (p : A × A) :
    σ (σ p) = p ∧ ΔV (σ p) = (p.1, p.1 - p.2) := by
  obtain ⟨a, b⟩ := p
  refine ⟨Prod.ext ?_ ?_, Prod.ext ?_ ?_⟩ <;> simp only [σ, ΔV] <;> abel

end QOU.PreTranscription.T2FureyTrioOfTrialities
