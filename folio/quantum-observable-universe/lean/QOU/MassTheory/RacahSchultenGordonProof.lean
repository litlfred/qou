/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.MassTheory.RacahSchultenGordon

/-!
# Proof of the q-Schulten–Gordon recursion for the Racah sum (q-Zeilberger certificate)

Human statement (see `docs/audits/2026-12-04-racah-schulten-gordon.md`, §Proof):

Let `K` be a field and `q ∈ Kˣ` with `q - q⁻¹ ≠ 0` and every balanced `[n]`, `n ≥ 1`, non-zero
(`q` not a root of unity). For natural-number spins with the edge `j ≥ 1` and the four faces
`(j,j₂,j₃)`, `(j,j₅,j₆)`, `(j₂,j₄,j₆)`, `(j₃,j₄,j₅)` satisfying the triangle inequality,

  `coefUp(j) · S(j+1) + midP(j) · S(j) + coefDn(j) · S(j-1) = 0`,

where `S(i)` is the balanced Racah sum `racahSumB` at edge `i` (the plain sum, with no
`Δ = 0` convention: `S(j±1)` is the Racah sum of those labels). This is Taylor–Woodward
Prop. 4.1.1 in Racah form (`QSchultenGordon`), now proved
(Cited result: arxiv-math-0305113v3#proposition:4.1.1).

Proof (Wilf–Zeilberger / q-Zeilberger). Extend each Racah term to all integers `z` with
`1/[n]! = 0` for `n < 0`. With `u = q^z`, put `G(z) = W(z) · R(q^z)` where `W` is the Racah
term with the four face factorials lowered by one and `R(u) = c₋₂ u⁻² + c₀ + c₂ u²` has
explicit Laurent-polynomial coefficients in `q, q^j, q^{j₂}, …, q^{j₆}` (found by solving a
linear system; 16, 32 and 16 monomials). Then `L(z) = G(z+1) - G(z)` for every `z ≥ -1`,
where `L(z)` is the left side applied term-wise; this reduces to one Laurent-polynomial
identity (`wz_identity`, checked by `field_simp; ring`). Summing telescopes to
`G(N) - G(-1) = 0`.

Corollary: the Leonard-column theorem holds unconditionally (`racahCol_eq_overlap_proved`).

No `sorry`, no axiom, no `ℝ`/`ℂ`, no empirical value.
-/

set_option autoImplicit false

namespace QOU.MassTheory.RacahSchultenGordon

open Finset QOU.MassEndomorphism

section Certificate

variable {K : Type*} [Field K]

/-- `nn m = m - m⁻¹`, so the balanced `[n] = nn (q^n) / nn q`. -/
def nn (m : K) : K := m - m⁻¹

/-- Part of the q-Zeilberger certificate (generated, exact). -/
def cm2_0 (q x y₂ y₃ y₄ y₅ y₆ : K) : K := (q^8*x^4*y₂^2*y₃^2*y₄^2*y₅^2*y₆^2) + (-(q^6*x^6*y₂^2*y₃^2*y₄^2)) + (-(q^6*x^6*y₄^2*y₅^2*y₆^2)) + (q^4*x^6*y₂^2*y₅^2)

/-- Part of the q-Zeilberger certificate (generated, exact). -/
def cm2_1 (q x y₂ y₃ y₄ y₅ y₆ : K) : K := (q^4*x^6*y₃^2*y₆^2) + (q^4*x^4*y₄^2) + (-(q^4*x^2*y₂^2*y₅^2)) + (-(q^4*x^2*y₃^2*y₆^2))

/-- Part of the q-Zeilberger certificate (generated, exact). -/
def cm2_2 (q x y₂ y₃ y₄ y₅ y₆ : K) : K := (-(q^4*y₂^2*y₃^2*y₄^2*y₅^2*y₆^2)) + (-(q^2*x^4*y₂^2*y₆^2)) + (-(q^2*x^4*y₃^2*y₅^2)) + (q^2*x^2*y₂^2*y₃^2*y₄^2)

/-- Part of the q-Zeilberger certificate (generated, exact). -/
def cm2_3 (q x y₂ y₃ y₄ y₅ y₆ : K) : K := (q^2*x^2*y₄^2*y₅^2*y₆^2) + (q^2*y₂^2*y₆^2) + (q^2*y₃^2*y₅^2) + (-(y₄^2))

/-- Part of the q-Zeilberger certificate (generated, exact). -/
def cm2 (q x y₂ y₃ y₄ y₅ y₆ : K) : K := (cm2_0 q x y₂ y₃ y₄ y₅ y₆ + cm2_1 q x y₂ y₃ y₄ y₅ y₆ + cm2_2 q x y₂ y₃ y₄ y₅ y₆ + cm2_3 q x y₂ y₃ y₄ y₅ y₆) * (-q^2)⁻¹

/-- Part of the q-Zeilberger certificate (generated, exact). -/
def c0_0 (q x y₂ y₃ y₄ y₅ y₆ : K) : K := (-(q^8*x^8*y₂^2*y₃^2*y₄^4*y₅^2*y₆^2)) + (q^8*x^6*y₂^4*y₃^2*y₄^2*y₅^4*y₆^2) + (q^8*x^6*y₂^2*y₃^4*y₄^2*y₅^2*y₆^4) + (q^8*x^4*y₂^2*y₃^2*y₄^4*y₅^2*y₆^2)

/-- Part of the q-Zeilberger certificate (generated, exact). -/
def c0_1 (q x y₂ y₃ y₄ y₅ y₆ : K) : K := (-(q^6*x^4*y₂^4*y₃^2*y₄^2*y₅^2)) + (-(q^6*x^4*y₂^2*y₃^4*y₄^2*y₆^2)) + (-(q^6*x^4*y₂^2*y₄^2*y₅^4*y₆^2)) + (-(q^6*x^4*y₃^2*y₄^2*y₅^2*y₆^4))

/-- Part of the q-Zeilberger certificate (generated, exact). -/
def c0_2 (q x y₂ y₃ y₄ y₅ y₆ : K) : K := (q^4*x^8*y₂^2*y₃^2*y₅^2*y₆^2) + (-(q^4*x^6*y₂^4*y₃^2*y₄^2*y₆^2)) + (-(q^4*x^6*y₂^2*y₃^4*y₄^2*y₅^2)) + (-(q^4*x^6*y₂^2*y₄^2*y₅^2*y₆^4))

/-- Part of the q-Zeilberger certificate (generated, exact). -/
def c0_3 (q x y₂ y₃ y₄ y₅ y₆ : K) : K := (q^4*x^6*y₂^2*y₄^2*y₅^2) + (-(q^4*x^6*y₃^2*y₄^2*y₅^4*y₆^2)) + (q^4*x^6*y₃^2*y₄^2*y₆^2) + (q^4*x^4*y₂^2*y₃^2*y₄^4*y₅^2*y₆^2)

/-- Part of the q-Zeilberger certificate (generated, exact). -/
def c0_4 (q x y₂ y₃ y₄ y₅ y₆ : K) : K := (-(q^4*x^4*y₂^2*y₃^2*y₅^2*y₆^2)) + (-(q^4*x^2*y₂^4*y₃^2*y₄^2*y₅^4*y₆^2)) + (q^4*x^2*y₂^4*y₃^2*y₄^2*y₆^2) + (-(q^4*x^2*y₂^2*y₃^4*y₄^2*y₅^2*y₆^4))

/-- Part of the q-Zeilberger certificate (generated, exact). -/
def c0_5 (q x y₂ y₃ y₄ y₅ y₆ : K) : K := (q^4*x^2*y₂^2*y₃^4*y₄^2*y₅^2) + (q^4*x^2*y₂^2*y₄^2*y₅^2*y₆^4) + (q^4*x^2*y₃^2*y₄^2*y₅^4*y₆^2) + (-(q^4*y₂^2*y₃^2*y₄^4*y₅^2*y₆^2))

/-- Part of the q-Zeilberger certificate (generated, exact). -/
def c0_6 (q x y₂ y₃ y₄ y₅ y₆ : K) : K := (q^2*x^4*y₂^4*y₃^2*y₄^2*y₅^2) + (q^2*x^4*y₂^2*y₃^4*y₄^2*y₆^2) + (q^2*x^4*y₂^2*y₄^2*y₅^4*y₆^2) + (q^2*x^4*y₃^2*y₄^2*y₅^2*y₆^4)

/-- Part of the q-Zeilberger certificate (generated, exact). -/
def c0_7 (q x y₂ y₃ y₄ y₅ y₆ : K) : K := (-(x^4*y₂^2*y₃^2*y₅^2*y₆^2)) + (-(x^2*y₂^2*y₄^2*y₅^2)) + (-(x^2*y₃^2*y₄^2*y₆^2)) + (y₂^2*y₃^2*y₅^2*y₆^2)

/-- Part of the q-Zeilberger certificate (generated, exact). -/
def c0 (q x y₂ y₃ y₄ y₅ y₆ : K) : K := (c0_0 q x y₂ y₃ y₄ y₅ y₆ + c0_1 q x y₂ y₃ y₄ y₅ y₆ + c0_2 q x y₂ y₃ y₄ y₅ y₆ + c0_3 q x y₂ y₃ y₄ y₅ y₆ + c0_4 q x y₂ y₃ y₄ y₅ y₆ + c0_5 q x y₂ y₃ y₄ y₅ y₆ + c0_6 q x y₂ y₃ y₄ y₅ y₆ + c0_7 q x y₂ y₃ y₄ y₅ y₆) * (q^4*x^4*y₂^2*y₃^2*y₄^2*y₅^2*y₆^2)⁻¹

/-- Part of the q-Zeilberger certificate (generated, exact). -/
def c2_0 (q x y₂ y₃ y₄ y₅ y₆ : K) : K := (-(q^8*x^6*y₂^2*y₃^2*y₅^2*y₆^2)) + (q^6*x^6*y₂^2*y₄^2*y₆^2) + (q^6*x^6*y₃^2*y₄^2*y₅^2) + (q^6*x^4*y₂^2*y₃^2)

/-- Part of the q-Zeilberger certificate (generated, exact). -/
def c2_1 (q x y₂ y₃ y₄ y₅ y₆ : K) : K := (q^6*x^4*y₅^2*y₆^2) + (-(q^6*x^2*y₂^2*y₄^2*y₆^2)) + (-(q^6*x^2*y₃^2*y₄^2*y₅^2)) + (-(q^4*x^6))

/-- Part of the q-Zeilberger certificate (generated, exact). -/
def c2_2 (q x y₂ y₃ y₄ y₅ y₆ : K) : K := (-(q^4*x^4*y₂^2*y₄^2*y₅^2)) + (-(q^4*x^4*y₃^2*y₄^2*y₆^2)) + (q^4*x^2*y₂^2*y₃^2*y₅^2*y₆^2) + (q^4*y₂^2*y₄^2*y₅^2)

/-- Part of the q-Zeilberger certificate (generated, exact). -/
def c2_3 (q x y₂ y₃ y₄ y₅ y₆ : K) : K := (q^4*y₃^2*y₄^2*y₆^2) + (-(q^2*y₂^2*y₃^2)) + (-(q^2*y₅^2*y₆^2)) + (x^2)

/-- Part of the q-Zeilberger certificate (generated, exact). -/
def c2 (q x y₂ y₃ y₄ y₅ y₆ : K) : K := (c2_0 q x y₂ y₃ y₄ y₅ y₆ + c2_1 q x y₂ y₃ y₄ y₅ y₆ + c2_2 q x y₂ y₃ y₄ y₅ y₆ + c2_3 q x y₂ y₃ y₄ y₅ y₆) * (q^6*x^6*y₂^2*y₃^2*y₄^2*y₅^2*y₆^2)⁻¹

/-- The q-Zeilberger certificate `R(v) = c₋₂ v⁻² + c₀ + c₂ v²` (times `(q - q⁻¹)⁵`). -/
def certQ (q x y₂ y₃ y₄ y₅ y₆ v : K) : K :=
  cm2 q x y₂ y₃ y₄ y₅ y₆ * v⁻¹ ^ 2 + c0 q x y₂ y₃ y₄ y₅ y₆ + c2 q x y₂ y₃ y₄ y₅ y₆ * v ^ 2

set_option maxHeartbeats 4000000 in
/-- **The q-Zeilberger identity** (one Laurent-polynomial identity in `q, u = q^z, x = q^j,\ny₂ = q^{j₂}, …, y₆ = q^{j₆}`). -/
theorem wz_identity (q u x y₂ y₃ y₄ y₅ y₆ : K) (hq : q ≠ 0) (hu : u ≠ 0) (hx : x ≠ 0)
    (h2 : y₂ ≠ 0) (h3 : y₃ ≠ 0) (h4 : y₄ ≠ 0) (h5 : y₅ ≠ 0) (h6 : y₆ ≠ 0) :
    -(nn (q^2*u) * nn (q*x*y₂*y₄*y₅*u⁻¹) * nn (q*x*y₃*y₄*y₆*u⁻¹) * nn (y₂*y₃*y₅*y₆*u⁻¹))
        * certQ q x y₂ y₃ y₄ y₅ y₆ (q*u)
      - nn (q*u*(x*y₂*y₃)⁻¹) * nn (q*u*(x*y₅*y₆)⁻¹) * nn (u*(y₂*y₄*y₆)⁻¹) * nn (u*(y₃*y₄*y₅)⁻¹)
        * certQ q x y₂ y₃ y₄ y₅ y₆ u
    = nn (x^2) * nn (q*x*y₂*y₃⁻¹) * nn (q*x*y₃*y₂⁻¹) * nn (q*x*y₅*y₆⁻¹) * nn (q*x*y₆*y₅⁻¹)
        * (nn (u*(x*y₂*y₃)⁻¹) * nn (q*u*(x*y₂*y₃)⁻¹) * nn (u*(x*y₅*y₆)⁻¹) * nn (q*u*(x*y₅*y₆)⁻¹))
      + (nn (x^2) * nn (q*x^2) * nn (q^2*x^2) * nn (q*y₄*y₃*y₅) * nn (y₃*y₅*y₄⁻¹)
          - nn (x^2) * nn (y₂*y₃*x⁻¹) * nn (q*y₂*x*y₃⁻¹) * nn (y₆*y₅*x⁻¹) * nn (q*y₆*x*y₅⁻¹)
          - nn (q^2*x^2) * nn (q*y₂*x*y₃) * nn (y₃*x*y₂⁻¹) * nn (q*y₆*y₅*x) * nn (y₅*x*y₆⁻¹))
        * (nn (q*u*(x*y₂*y₃)⁻¹) * nn (q*u*(x*y₅*y₆)⁻¹) * nn (q*x*y₂*y₄*y₅*u⁻¹) * nn (q*x*y₃*y₄*y₆*u⁻¹))
      + nn (q^2*x^2) * nn (q*y₂*y₃*x⁻¹) * nn (q*y₂*y₃*x) * nn (q*y₅*y₆*x⁻¹) * nn (q*y₅*y₆*x)
        * (nn (x*y₂*y₄*y₅*u⁻¹) * nn (q*x*y₂*y₄*y₅*u⁻¹) * nn (x*y₃*y₄*y₆*u⁻¹) * nn (q*x*y₃*y₄*y₆*u⁻¹)) := by
  unfold nn certQ cm2 cm2_0 cm2_1 cm2_2 cm2_3 c0 c0_0 c0_1 c0_2 c0_3 c0_4 c0_5 c0_6 c0_7 c2 c2_0 c2_1 c2_2 c2_3
  field_simp
  ring

end Certificate

section Telescoping

variable {K : Type*} [Field K] (q : Kˣ)

/-- Balanced quantum integer at an integer argument: `[n] = (q^n - q^(-n)) / (q - q⁻¹)`. -/
def qZ (n : ℤ) : K := ((q : K) ^ n - (q : K) ^ (-n)) / ((q : K) - (q : K)⁻¹)

theorem qintB_eq_qZ (hd : (q : K) - (q : K)⁻¹ ≠ 0) : ∀ n : ℕ, qintB q n = qZ q n
  | 0 => by simp [qintB, qZ]
  | n + 1 => by
    have hq0 : (q : K) ≠ 0 := q.ne_zero
    rw [show qintB q (n + 1) = (q : K) ^ n + ((q⁻¹ : Kˣ) : K) * qintB q n from rfl,
      qintB_eq_qZ hd n]
    unfold qZ
    rw [Units.val_inv_eq_inv_val, zpow_neg, zpow_neg, zpow_natCast, zpow_natCast, pow_succ,
      eq_div_iff hd, add_mul, mul_assoc, div_mul_cancel₀ _ hd]
    have hn : (q : K) ^ n ≠ 0 := pow_ne_zero _ hq0
    field_simp
    ring

/-- Reciprocal quantum factorial `1/[n]!`, with value `0` at negative `n`. -/
def rf (n : ℤ) : K := if n < 0 then 0 else (qfactB q n.toNat)⁻¹

theorem rf_neg {n : ℤ} (h : n < 0) : rf q n = 0 := if_pos h

theorem rf_natCast (n : ℕ) : rf q (n : ℤ) = (qfactB q n)⁻¹ := by
  unfold rf; rw [if_neg (by omega), Int.toNat_natCast]

/-- `1/[n-1]! = [n] · 1/[n]!` for every integer `n`. -/
theorem rf_pred (hd : (q : K) - (q : K)⁻¹ ≠ 0) (hq : ∀ n : ℕ, 0 < n → qintB q n ≠ 0)
    (n m : ℤ) (hm : m = n - 1) : rf q m = qZ q n * rf q n := by
  subst hm
  rcases lt_or_ge n 1 with h | h
  · rw [rf_neg q (by omega)]
    rcases lt_or_eq_of_le (show n ≤ 0 by omega) with h' | h'
    · rw [rf_neg q h', mul_zero]
    · subst h'; simp [qZ]
  · obtain ⟨m, rfl⟩ : ∃ m : ℕ, n = ((m + 1 : ℕ) : ℤ) := ⟨(n - 1).toNat, by omega⟩
    rw [show ((m + 1 : ℕ) : ℤ) - 1 = (m : ℤ) by push_cast; ring, rf_natCast, rf_natCast,
      qfactB_succ, ← qintB_eq_qZ q hd, mul_inv, ← mul_assoc,
      mul_inv_cancel₀ (hq (m + 1) (by omega)), one_mul]

theorem rf_congr {m n : ℤ} (h : m = n) : rf q m = rf q n := by rw [h]

/-- Numerator `[z+1]!` (zero for `z < -1`). -/
def nf (z : ℤ) : K := if z + 1 < 0 then 0 else qfactB q (z + 1).toNat

theorem nf_natCast (m : ℕ) : nf q (m : ℤ) = qfactB q (m + 1) := by
  unfold nf; rw [if_neg (by omega), show ((m : ℤ) + 1).toNat = m + 1 by omega]

theorem nf_succ (hd : (q : K) - (q : K)⁻¹ ≠ 0) {z : ℤ} (hz : -1 ≤ z) :
    nf q (z + 1) = qZ q (z + 2) * nf q z := by
  obtain ⟨m, rfl⟩ : ∃ m : ℕ, z = (m : ℤ) - 1 := ⟨(z + 1).toNat, by omega⟩
  unfold nf
  rw [if_neg (by omega), if_neg (by omega), show ((m : ℤ) - 1 + 1 + 1).toNat = m + 1 by omega,
    show ((m : ℤ) - 1 + 1).toNat = m by omega,
    show (m : ℤ) - 1 + 2 = ((m + 1 : ℕ) : ℤ) by push_cast; ring,
    ← qintB_eq_qZ q hd, qfactB_succ]

/-- The Racah term at an integer index `z`, integer labels. -/
def tZ (j j₂ j₃ j₄ j₅ j₆ z : ℤ) : K :=
  (-1 : K) ^ z * nf q z * rf q (z - (j + j₂ + j₃)) * rf q (z - (j + j₅ + j₆)) *
    rf q (z - (j₂ + j₄ + j₆)) * rf q (z - (j₃ + j₄ + j₅)) * rf q (j + j₂ + j₄ + j₅ - z) *
    rf q (j + j₃ + j₄ + j₆ - z) * rf q (j₂ + j₃ + j₅ + j₆ - z)

/-- The term with the four face factorials lowered by one (the certificate's base). -/
def wZ (j j₂ j₃ j₄ j₅ j₆ z : ℤ) : K :=
  (-1 : K) ^ z * nf q z * rf q (z - (j + j₂ + j₃)) * rf q (z - (j + j₅ + j₆)) *
    rf q (z - (j₂ + j₄ + j₆) - 1) * rf q (z - (j₃ + j₄ + j₅) - 1) *
    rf q (j + j₂ + j₄ + j₅ + 1 - z) * rf q (j + j₃ + j₄ + j₆ + 1 - z) *
    rf q (j₂ + j₃ + j₅ + j₆ - z)

/-- The certificate at index `z`, divided by `(q - q⁻¹)⁵`. -/
def certZ (j j₂ j₃ j₄ j₅ j₆ z : ℤ) : K :=
  certQ (q : K) ((q : K) ^ j) ((q : K) ^ j₂) ((q : K) ^ j₃) ((q : K) ^ j₄) ((q : K) ^ j₅)
    ((q : K) ^ j₆) ((q : K) ^ z) / ((q : K) - (q : K)⁻¹) ^ 5

/-- `G(z) = W(z) · R(z)`. -/
def gZ (j j₂ j₃ j₄ j₅ j₆ z : ℤ) : K := wZ q j j₂ j₃ j₄ j₅ j₆ z * certZ q j j₂ j₃ j₄ j₅ j₆ z

/-- Leading coefficient with integer arguments. -/
def cupZ (j j₂ j₃ j₅ j₆ : ℤ) : K :=
  qZ q (j + j) * qZ q (j + 1 + j₂ - j₃) * qZ q (j + 1 - j₂ + j₃) * qZ q (j + 1 + j₅ - j₆)
    * qZ q (j + 1 - j₅ + j₆)

/-- Trailing coefficient with integer arguments. -/
def cdnZ (j j₂ j₃ j₅ j₆ : ℤ) : K :=
  qZ q (j + j + 2) * qZ q (j₂ + j₃ + 1 - j) * qZ q (j₂ + j₃ + 1 + j)
    * qZ q (j₅ + j₆ + 1 - j) * qZ q (j₅ + j₆ + 1 + j)

/-- Middle coefficient with integer arguments. -/
def pZ (j j₂ j₃ j₄ j₅ j₆ : ℤ) : K :=
  qZ q (j + j) * qZ q (j + j + 1) * qZ q (j + j + 2) * qZ q (j₄ + j₃ + j₅ + 1)
      * qZ q (j₃ + j₅ - j₄)
    - qZ q (j + j) * qZ q (j₂ + j₃ - j) * qZ q (j₂ + j - j₃ + 1) * qZ q (j₆ + j₅ - j)
      * qZ q (j₆ + j - j₅ + 1)
    - qZ q (j + j + 2) * qZ q (j₂ + j + j₃ + 1) * qZ q (j₃ + j - j₂) * qZ q (j₆ + j₅ + j + 1)
      * qZ q (j₅ + j - j₆)

theorem qZ_nn (n : ℤ) (m : K) (h : (q : K) ^ n = m) :
    qZ q n = nn m * ((q : K) - (q : K)⁻¹)⁻¹ := by
  unfold qZ nn; rw [zpow_neg, h, div_eq_mul_inv]

set_option linter.unusedSimpArgs false in
set_option maxHeartbeats 4000000 in
/-- The q-Zeilberger identity in quantum-integer form. -/
theorem wz_qZ (z j j₂ j₃ j₄ j₅ j₆ : ℤ) :
    -(qZ q (z + 2) * qZ q (j + j₂ + j₄ + j₅ + 1 - z) * qZ q (j + j₃ + j₄ + j₆ + 1 - z)
        * qZ q (j₂ + j₃ + j₅ + j₆ - z)) * certZ q j j₂ j₃ j₄ j₅ j₆ (z + 1)
      - qZ q (z - (j + j₂ + j₃) + 1) * qZ q (z - (j + j₅ + j₆) + 1) * qZ q (z - (j₂ + j₄ + j₆))
        * qZ q (z - (j₃ + j₄ + j₅)) * certZ q j j₂ j₃ j₄ j₅ j₆ z
    = cupZ q j j₂ j₃ j₅ j₆ * (qZ q (z - (j + j₂ + j₃)) * qZ q (z - (j + j₂ + j₃) + 1)
          * qZ q (z - (j + j₅ + j₆)) * qZ q (z - (j + j₅ + j₆) + 1))
      + pZ q j j₂ j₃ j₄ j₅ j₆ * (qZ q (z - (j + j₂ + j₃) + 1) * qZ q (z - (j + j₅ + j₆) + 1)
          * qZ q (j + j₂ + j₄ + j₅ + 1 - z) * qZ q (j + j₃ + j₄ + j₆ + 1 - z))
      + cdnZ q j j₂ j₃ j₅ j₆ * (qZ q (j + j₂ + j₄ + j₅ - z) * qZ q (j + j₂ + j₄ + j₅ + 1 - z)
          * qZ q (j + j₃ + j₄ + j₆ - z) * qZ q (j + j₃ + j₄ + j₆ + 1 - z)) := by
  have hq0 : (q : K) ≠ 0 := q.ne_zero
  have key := wz_identity (q : K) ((q : K) ^ z) ((q : K) ^ j) ((q : K) ^ j₂) ((q : K) ^ j₃) ((q : K) ^ j₄) ((q : K) ^ j₅) ((q : K) ^ j₆) hq0 (zpow_ne_zero _ hq0) (zpow_ne_zero _ hq0)
    (zpow_ne_zero _ hq0) (zpow_ne_zero _ hq0) (zpow_ne_zero _ hq0) (zpow_ne_zero _ hq0)
    (zpow_ne_zero _ hq0)
  have E : ∀ (n : ℤ) (m : K), (q : K) ^ n = m → qZ q n = nn m * ((q : K) - (q : K)⁻¹)⁻¹ := qZ_nn q
  have zs : ∀ a b : ℤ, (q : K) ^ (a + b) = (q : K) ^ a * (q : K) ^ b := fun a b => zpow_add₀ hq0 a b
  have zd : ∀ a b : ℤ, (q : K) ^ (a - b) = (q : K) ^ a * ((q : K) ^ b)⁻¹ := fun a b => by
    rw [zpow_sub₀ hq0, div_eq_mul_inv]
  have z1 : (q : K) ^ (1 : ℤ) = (q : K) := zpow_one (q : K)
  have z2 : (q : K) ^ (2 : ℤ) = (q : K) ^ 2 := zpow_ofNat (q : K) 2
  rw [E (z + 2) ((q : K) ^ 2 * ((q : K) ^ z)) (by rw [zs, z2]; ring),
    E (j + j₂ + j₄ + j₅ + 1 - z) ((q : K) * ((q : K) ^ j) * ((q : K) ^ j₂) * ((q : K) ^ j₄) * ((q : K) ^ j₅) * ((q : K) ^ z)⁻¹) (by simp only [zs, zd, z1, z2] <;> ring),
    E (j + j₃ + j₄ + j₆ + 1 - z) ((q : K) * ((q : K) ^ j) * ((q : K) ^ j₃) * ((q : K) ^ j₄) * ((q : K) ^ j₆) * ((q : K) ^ z)⁻¹) (by simp only [zs, zd, z1, z2] <;> ring),
    E (j₂ + j₃ + j₅ + j₆ - z) (((q : K) ^ j₂) * ((q : K) ^ j₃) * ((q : K) ^ j₅) * ((q : K) ^ j₆) * ((q : K) ^ z)⁻¹) (by simp only [zs, zd, z1, z2] <;> ring),
    E (z - (j + j₂ + j₃) + 1) ((q : K) * ((q : K) ^ z) * (((q : K) ^ j) * ((q : K) ^ j₂) * ((q : K) ^ j₃))⁻¹) (by simp only [zs, zd, z1, z2] <;> ring),
    E (z - (j + j₅ + j₆) + 1) ((q : K) * ((q : K) ^ z) * (((q : K) ^ j) * ((q : K) ^ j₅) * ((q : K) ^ j₆))⁻¹) (by simp only [zs, zd, z1, z2] <;> ring),
    E (z - (j₂ + j₄ + j₆)) (((q : K) ^ z) * (((q : K) ^ j₂) * ((q : K) ^ j₄) * ((q : K) ^ j₆))⁻¹) (by simp only [zs, zd, z1, z2] <;> ring),
    E (z - (j₃ + j₄ + j₅)) (((q : K) ^ z) * (((q : K) ^ j₃) * ((q : K) ^ j₄) * ((q : K) ^ j₅))⁻¹) (by simp only [zs, zd, z1, z2] <;> ring),
    E (z - (j + j₂ + j₃)) (((q : K) ^ z) * (((q : K) ^ j) * ((q : K) ^ j₂) * ((q : K) ^ j₃))⁻¹) (by simp only [zs, zd, z1, z2] <;> ring),
    E (z - (j + j₅ + j₆)) (((q : K) ^ z) * (((q : K) ^ j) * ((q : K) ^ j₅) * ((q : K) ^ j₆))⁻¹) (by simp only [zs, zd, z1, z2] <;> ring),
    E (j + j₂ + j₄ + j₅ - z) (((q : K) ^ j) * ((q : K) ^ j₂) * ((q : K) ^ j₄) * ((q : K) ^ j₅) * ((q : K) ^ z)⁻¹) (by simp only [zs, zd, z1, z2] <;> ring),
    E (j + j₃ + j₄ + j₆ - z) (((q : K) ^ j) * ((q : K) ^ j₃) * ((q : K) ^ j₄) * ((q : K) ^ j₆) * ((q : K) ^ z)⁻¹) (by simp only [zs, zd, z1, z2] <;> ring)]
  unfold cupZ pZ cdnZ
  rw [E (j + j) (((q : K) ^ j) ^ 2) (by rw [zs]; ring),
    E (j + 1 + j₂ - j₃) ((q : K) * ((q : K) ^ j) * ((q : K) ^ j₂) * ((q : K) ^ j₃)⁻¹) (by simp only [zs, zd, z1, z2] <;> ring),
    E (j + 1 - j₂ + j₃) ((q : K) * ((q : K) ^ j) * ((q : K) ^ j₃) * ((q : K) ^ j₂)⁻¹) (by simp only [zs, zd, z1, z2] <;> ring),
    E (j + 1 + j₅ - j₆) ((q : K) * ((q : K) ^ j) * ((q : K) ^ j₅) * ((q : K) ^ j₆)⁻¹) (by simp only [zs, zd, z1, z2] <;> ring),
    E (j + 1 - j₅ + j₆) ((q : K) * ((q : K) ^ j) * ((q : K) ^ j₆) * ((q : K) ^ j₅)⁻¹) (by simp only [zs, zd, z1, z2] <;> ring),
    E (j + j + 2) ((q : K) ^ 2 * ((q : K) ^ j) ^ 2) (by simp only [zs, zd, z1, z2] <;> ring),
    E (j₂ + j₃ + 1 - j) ((q : K) * ((q : K) ^ j₂) * ((q : K) ^ j₃) * ((q : K) ^ j)⁻¹) (by simp only [zs, zd, z1, z2] <;> ring),
    E (j₂ + j₃ + 1 + j) ((q : K) * ((q : K) ^ j₂) * ((q : K) ^ j₃) * ((q : K) ^ j)) (by simp only [zs, zd, z1, z2] <;> ring),
    E (j₅ + j₆ + 1 - j) ((q : K) * ((q : K) ^ j₅) * ((q : K) ^ j₆) * ((q : K) ^ j)⁻¹) (by simp only [zs, zd, z1, z2] <;> ring),
    E (j₅ + j₆ + 1 + j) ((q : K) * ((q : K) ^ j₅) * ((q : K) ^ j₆) * ((q : K) ^ j)) (by simp only [zs, zd, z1, z2] <;> ring),
    E (j + j + 1) ((q : K) * ((q : K) ^ j) ^ 2) (by simp only [zs, zd, z1, z2] <;> ring),
    E (j₄ + j₃ + j₅ + 1) ((q : K) * ((q : K) ^ j₄) * ((q : K) ^ j₃) * ((q : K) ^ j₅)) (by simp only [zs, zd, z1, z2] <;> ring),
    E (j₃ + j₅ - j₄) (((q : K) ^ j₃) * ((q : K) ^ j₅) * ((q : K) ^ j₄)⁻¹) (by simp only [zs, zd, z1, z2] <;> ring),
    E (j₂ + j₃ - j) (((q : K) ^ j₂) * ((q : K) ^ j₃) * ((q : K) ^ j)⁻¹) (by simp only [zs, zd, z1, z2] <;> ring),
    E (j₂ + j - j₃ + 1) ((q : K) * ((q : K) ^ j₂) * ((q : K) ^ j) * ((q : K) ^ j₃)⁻¹) (by simp only [zs, zd, z1, z2] <;> ring),
    E (j₆ + j₅ - j) (((q : K) ^ j₆) * ((q : K) ^ j₅) * ((q : K) ^ j)⁻¹) (by simp only [zs, zd, z1, z2] <;> ring),
    E (j₆ + j - j₅ + 1) ((q : K) * ((q : K) ^ j₆) * ((q : K) ^ j) * ((q : K) ^ j₅)⁻¹) (by simp only [zs, zd, z1, z2] <;> ring),
    E (j₂ + j + j₃ + 1) ((q : K) * ((q : K) ^ j₂) * ((q : K) ^ j) * ((q : K) ^ j₃)) (by simp only [zs, zd, z1, z2] <;> ring),
    E (j₃ + j - j₂) (((q : K) ^ j₃) * ((q : K) ^ j) * ((q : K) ^ j₂)⁻¹) (by simp only [zs, zd, z1, z2] <;> ring),
    E (j₆ + j₅ + j + 1) ((q : K) * ((q : K) ^ j₆) * ((q : K) ^ j₅) * ((q : K) ^ j)) (by simp only [zs, zd, z1, z2] <;> ring),
    E (j₅ + j - j₆) (((q : K) ^ j₅) * ((q : K) ^ j) * ((q : K) ^ j₆)⁻¹) (by simp only [zs, zd, z1, z2] <;> ring)]
  have c1 : certZ q j j₂ j₃ j₄ j₅ j₆ (z + 1)
      = certQ (q : K) ((q : K) ^ j) ((q : K) ^ j₂) ((q : K) ^ j₃) ((q : K) ^ j₄) ((q : K) ^ j₅) ((q : K) ^ j₆) ((q : K) * ((q : K) ^ z)) * (((q : K) - (q : K)⁻¹)⁻¹) ^ 5 := by
    unfold certZ; rw [zs, z1, mul_comm ((q : K) ^ z) (q : K), div_eq_mul_inv, inv_pow]
  have c0 : certZ q j j₂ j₃ j₄ j₅ j₆ z
      = certQ (q : K) ((q : K) ^ j) ((q : K) ^ j₂) ((q : K) ^ j₃) ((q : K) ^ j₄) ((q : K) ^ j₅) ((q : K) ^ j₆) ((q : K) ^ z) * (((q : K) - (q : K)⁻¹)⁻¹) ^ 5 := by
    unfold certZ; rw [div_eq_mul_inv, inv_pow]
  rw [c1, c0]
  generalize ((q : K) - (q : K)⁻¹)⁻¹ = D
  generalize certQ (q : K) ((q : K) ^ j) ((q : K) ^ j₂) ((q : K) ^ j₃) ((q : K) ^ j₄) ((q : K) ^ j₅) ((q : K) ^ j₆) ((q : K) * ((q : K) ^ z)) = C₁ at key ⊢
  generalize certQ (q : K) ((q : K) ^ j) ((q : K) ^ j₂) ((q : K) ^ j₃) ((q : K) ^ j₄) ((q : K) ^ j₅) ((q : K) ^ j₆) ((q : K) ^ z) = C₀ at key ⊢
  linear_combination D ^ 9 * key

/-- The step `L(z) = G(z+1) - G(z)` for `z ≥ -1`. -/
theorem wz_step (hd : (q : K) - (q : K)⁻¹ ≠ 0) (hq : ∀ n : ℕ, 0 < n → qintB q n ≠ 0)
    (j j₂ j₃ j₄ j₅ j₆ z : ℤ) (hz : -1 ≤ z) :
    cupZ q j j₂ j₃ j₅ j₆ * tZ q (j + 1) j₂ j₃ j₄ j₅ j₆ z
      + pZ q j j₂ j₃ j₄ j₅ j₆ * tZ q j j₂ j₃ j₄ j₅ j₆ z
      + cdnZ q j j₂ j₃ j₅ j₆ * tZ q (j - 1) j₂ j₃ j₄ j₅ j₆ z
    = gZ q j j₂ j₃ j₄ j₅ j₆ (z + 1) - gZ q j j₂ j₃ j₄ j₅ j₆ z := by
  have rp := rf_pred q hd hq
  -- the seven base reciprocal factorials
  set R₁ := rf q (z - (j + j₂ + j₃) + 1)
  set R₂ := rf q (z - (j + j₅ + j₆) + 1)
  set R₃ := rf q (z - (j₂ + j₄ + j₆))
  set R₄ := rf q (z - (j₃ + j₄ + j₅))
  set R₅ := rf q (j + j₂ + j₄ + j₅ + 1 - z)
  set R₆ := rf q (j + j₃ + j₄ + j₆ + 1 - z)
  set R₇ := rf q (j₂ + j₃ + j₅ + j₆ - z)
  set F := nf q z
  set s := (-1 : K) ^ z
  -- lowering identities
  have a1 : rf q (z - (j + j₂ + j₃)) = qZ q (z - (j + j₂ + j₃) + 1) * R₁ := rp _ _ (by ring)
  have a2 : rf q (z - (j + j₅ + j₆)) = qZ q (z - (j + j₅ + j₆) + 1) * R₂ := rp _ _ (by ring)
  have a1u : rf q (z - (j + 1 + j₂ + j₃)) = qZ q (z - (j + j₂ + j₃)) *
      (qZ q (z - (j + j₂ + j₃) + 1) * R₁) := by
    rw [← a1]; exact rp _ _ (by ring)
  have a2u : rf q (z - (j + 1 + j₅ + j₆)) = qZ q (z - (j + j₅ + j₆)) *
      (qZ q (z - (j + j₅ + j₆) + 1) * R₂) := by
    rw [← a2]; exact rp _ _ (by ring)
  have a1d : rf q (z - (j - 1 + j₂ + j₃)) = R₁ := rf_congr q (by ring)
  have a2d : rf q (z - (j - 1 + j₅ + j₆)) = R₂ := rf_congr q (by ring)
  have b1 : rf q (j + j₂ + j₄ + j₅ - z) = qZ q (j + j₂ + j₄ + j₅ + 1 - z) * R₅ := rp _ _ (by ring)
  have b2 : rf q (j + j₃ + j₄ + j₆ - z) = qZ q (j + j₃ + j₄ + j₆ + 1 - z) * R₆ := rp _ _ (by ring)
  have b1u : rf q (j + 1 + j₂ + j₄ + j₅ - z) = R₅ := rf_congr q (by ring)
  have b2u : rf q (j + 1 + j₃ + j₄ + j₆ - z) = R₆ := rf_congr q (by ring)
  have b1d : rf q (j - 1 + j₂ + j₄ + j₅ - z) = qZ q (j + j₂ + j₄ + j₅ - z) *
      (qZ q (j + j₂ + j₄ + j₅ + 1 - z) * R₅) := by
    rw [← b1]; exact rp _ _ (by ring)
  have b2d : rf q (j - 1 + j₃ + j₄ + j₆ - z) = qZ q (j + j₃ + j₄ + j₆ - z) *
      (qZ q (j + j₃ + j₄ + j₆ + 1 - z) * R₆) := by
    rw [← b2]; exact rp _ _ (by ring)
  have c3 : rf q (z - (j₂ + j₄ + j₆) - 1) = qZ q (z - (j₂ + j₄ + j₆)) * R₃ := rp _ _ (by ring)
  have c4 : rf q (z - (j₃ + j₄ + j₅) - 1) = qZ q (z - (j₃ + j₄ + j₅)) * R₄ := rp _ _ (by ring)
  -- the shifted base term `W(z+1)`
  have w1 : rf q (z + 1 - (j + j₂ + j₃)) = R₁ := rf_congr q (by ring)
  have w2 : rf q (z + 1 - (j + j₅ + j₆)) = R₂ := rf_congr q (by ring)
  have w3 : rf q (z + 1 - (j₂ + j₄ + j₆) - 1) = R₃ := rf_congr q (by ring)
  have w4 : rf q (z + 1 - (j₃ + j₄ + j₅) - 1) = R₄ := rf_congr q (by ring)
  have w5 : rf q (j + j₂ + j₄ + j₅ + 1 - (z + 1)) = qZ q (j + j₂ + j₄ + j₅ + 1 - z) * R₅ :=
    rp _ _ (by ring)
  have w6 : rf q (j + j₃ + j₄ + j₆ + 1 - (z + 1)) = qZ q (j + j₃ + j₄ + j₆ + 1 - z) * R₆ :=
    rp _ _ (by ring)
  have w7 : rf q (j₂ + j₃ + j₅ + j₆ - (z + 1)) = qZ q (j₂ + j₃ + j₅ + j₆ - z) * R₇ :=
    rp _ _ (by ring)
  have wn : nf q (z + 1) = qZ q (z + 2) * F := nf_succ q hd hz
  have ws : (-1 : K) ^ (z + 1) = -s := by
    rw [zpow_add_one₀ (by norm_num : (-1 : K) ≠ 0)]; ring
  have key := wz_qZ q z j j₂ j₃ j₄ j₅ j₆
  unfold gZ wZ tZ
  rw [a1u, a2u, b1u, b2u, a1, a2, b1, b2, a1d, a2d, b1d, b2d, c3, c4, w1, w2, w3, w4, w5, w6,
    w7, wn, ws]
  linear_combination (-(s * F * R₁ * R₂ * R₃ * R₄ * R₅ * R₆ * R₇)) * key

/-- **Telescoping.** For integer labels with `j₂ … j₆ ≥ 0` and `j - 1 ≥ 0`, the three
integer-indexed Racah sums satisfy the recursion. -/
theorem wz_telescope (hd : (q : K) - (q : K)⁻¹ ≠ 0) (hq : ∀ n : ℕ, 0 < n → qintB q n ≠ 0)
    (j j₂ j₃ j₄ j₅ j₆ : ℤ) (hj : 1 ≤ j) (h₂ : 0 ≤ j₂) (h₃ : 0 ≤ j₃) (h₅ : 0 ≤ j₅)
    (h₆ : 0 ≤ j₆) (n : ℕ) (hn : j₂ + j₃ + j₅ + j₆ + 2 ≤ n) :
    cupZ q j j₂ j₃ j₅ j₆ * ∑ k ∈ range n, tZ q (j + 1) j₂ j₃ j₄ j₅ j₆ ((k : ℤ) - 1)
      + pZ q j j₂ j₃ j₄ j₅ j₆ * ∑ k ∈ range n, tZ q j j₂ j₃ j₄ j₅ j₆ ((k : ℤ) - 1)
      + cdnZ q j j₂ j₃ j₅ j₆ * ∑ k ∈ range n, tZ q (j - 1) j₂ j₃ j₄ j₅ j₆ ((k : ℤ) - 1) = 0 := by
  rw [mul_sum, mul_sum, mul_sum, ← sum_add_distrib, ← sum_add_distrib]
  have hstep : ∀ k ∈ range n,
      cupZ q j j₂ j₃ j₅ j₆ * tZ q (j + 1) j₂ j₃ j₄ j₅ j₆ ((k : ℤ) - 1)
        + pZ q j j₂ j₃ j₄ j₅ j₆ * tZ q j j₂ j₃ j₄ j₅ j₆ ((k : ℤ) - 1)
        + cdnZ q j j₂ j₃ j₅ j₆ * tZ q (j - 1) j₂ j₃ j₄ j₅ j₆ ((k : ℤ) - 1)
      = gZ q j j₂ j₃ j₄ j₅ j₆ (((k + 1 : ℕ) : ℤ) - 1) - gZ q j j₂ j₃ j₄ j₅ j₆ ((k : ℤ) - 1) := by
    intro k _
    rw [wz_step q hd hq j j₂ j₃ j₄ j₅ j₆ _ (by omega)]
    congr 2; push_cast; ring
  rw [sum_congr rfl hstep,
    sum_range_sub (fun k : ℕ => gZ q j j₂ j₃ j₄ j₅ j₆ ((k : ℤ) - 1)) n]
  have g0 : gZ q j j₂ j₃ j₄ j₅ j₆ (((0 : ℕ) : ℤ) - 1) = 0 := by
    unfold gZ wZ; rw [rf_neg q (by push_cast; omega : ((0 : ℕ) : ℤ) - 1 - (j + j₂ + j₃) < 0)]
    ring
  have gn : gZ q j j₂ j₃ j₄ j₅ j₆ ((n : ℤ) - 1) = 0 := by
    unfold gZ wZ; rw [rf_neg q (by omega : j₂ + j₃ + j₅ + j₆ - ((n : ℤ) - 1) < 0)]
    ring
  simp only [g0, gn, sub_zero]

/-- The integer-indexed sum over `z = -1, 0, …, n-2` is the balanced Racah sum. -/
theorem sum_tZ_eq (hd : (q : K) - (q : K)⁻¹ ≠ 0) (hq : ∀ n : ℕ, 0 < n → qintB q n ≠ 0)
    (j₁ j₂ j₃ j₄ j₅ j₆ n : ℕ) (hn : j₂ + j₃ + j₅ + j₆ + 2 ≤ n) :
    ∑ k ∈ range n, tZ q (j₁ : ℤ) j₂ j₃ j₄ j₅ j₆ ((k : ℤ) - 1)
      = racahSumB q j₁ j₂ j₃ j₄ j₅ j₆ := by
  have hfact : ∀ m, qfactB q m ≠ 0 := by
    intro m; induction m with
    | zero => simp [qfactB]
    | succ m ih => rw [qfactB_succ]; exact mul_ne_zero (hq _ (by omega)) ih
  rw [racahSumB_eq_quotients q (fun m => isUnit_iff_ne_zero.2 (hfact m))]
  simp only [Ring.inverse_eq_inv', ← div_eq_mul_inv]
  obtain ⟨N, rfl⟩ : ∃ N, n = N + 1 := ⟨n - 1, by omega⟩
  rw [sum_range_succ']
  have t0 : tZ q (j₁ : ℤ) j₂ j₃ j₄ j₅ j₆ (((0 : ℕ) : ℤ) - 1) = 0 := by
    unfold tZ
    rw [rf_neg q (by push_cast; omega : ((0 : ℕ) : ℤ) - 1 - ((j₁ : ℤ) + j₂ + j₃) < 0)]
    ring
  rw [t0, add_zero]
  simp only [Nat.cast_add, Nat.cast_one, add_sub_cancel_right]
  have teq : ∀ m ∈ Icc (lo j₁ j₂ j₃ j₄ j₅ j₆) (hi j₁ j₂ j₃ j₄ j₅ j₆),
      (-1 : K) ^ m * (qfactB q (m + 1) / ((parts j₁ j₂ j₃ j₄ j₅ j₆ m).map (qfactB q)).prod)
        = tZ q (j₁ : ℤ) j₂ j₃ j₄ j₅ j₆ (m : ℤ) := by
    intro m hm
    simp only [lo, hi, mem_Icc, max_le_iff, le_min_iff] at hm
    unfold tZ
    rw [show (m : ℤ) - ((j₁ : ℤ) + j₂ + j₃) = ((m - (j₁ + j₂ + j₃) : ℕ) : ℤ) by omega,
      show (m : ℤ) - ((j₁ : ℤ) + j₅ + j₆) = ((m - (j₁ + j₅ + j₆) : ℕ) : ℤ) by omega,
      show (m : ℤ) - ((j₂ : ℤ) + j₄ + j₆) = ((m - (j₂ + j₄ + j₆) : ℕ) : ℤ) by omega,
      show (m : ℤ) - ((j₃ : ℤ) + j₄ + j₅) = ((m - (j₃ + j₄ + j₅) : ℕ) : ℤ) by omega,
      show (j₁ : ℤ) + j₂ + j₄ + j₅ - m = ((j₁ + j₂ + j₄ + j₅ - m : ℕ) : ℤ) by omega,
      show (j₁ : ℤ) + j₃ + j₄ + j₆ - m = ((j₁ + j₃ + j₄ + j₆ - m : ℕ) : ℤ) by omega,
      show (j₂ : ℤ) + j₃ + j₅ + j₆ - m = ((j₂ + j₃ + j₅ + j₆ - m : ℕ) : ℤ) by omega]
    simp only [rf_natCast, nf_natCast, zpow_natCast, parts, List.map_cons, List.map_nil,
      List.prod_cons, List.prod_nil, div_eq_mul_inv, mul_inv, mul_one]
    ring
  rw [sum_congr rfl teq]
  symm
  apply sum_subset
  · intro m hm
    simp only [lo, hi, mem_Icc, max_le_iff, le_min_iff] at hm
    simp only [mem_range]; omega
  · intro m _ hm
    simp only [lo, hi, mem_Icc, max_le_iff, le_min_iff, not_and_or, not_le] at hm
    unfold tZ
    rcases hm with ((h | h) | h | h) | ((h | h) | h)
    · rw [rf_neg q (by omega : (m : ℤ) - ((j₁ : ℤ) + j₂ + j₃) < 0)]; ring
    · rw [rf_neg q (by omega : (m : ℤ) - ((j₁ : ℤ) + j₅ + j₆) < 0)]; ring
    · rw [rf_neg q (by omega : (m : ℤ) - ((j₂ : ℤ) + j₄ + j₆) < 0)]; ring
    · rw [rf_neg q (by omega : (m : ℤ) - ((j₃ : ℤ) + j₄ + j₅) < 0)]; ring
    · rw [rf_neg q (by omega : (j₁ : ℤ) + j₂ + j₄ + j₅ - m < 0)]; ring
    · rw [rf_neg q (by omega : (j₁ : ℤ) + j₃ + j₄ + j₆ - m < 0)]; ring
    · rw [rf_neg q (by omega : (j₂ : ℤ) + j₃ + j₅ + j₆ - m < 0)]; ring

end Telescoping

section Proved

/-- **The q-Schulten–Gordon recursion, proved** (Taylor–Woodward Prop. 4.1.1 in Racah form,
plain Racah sums at `j ± 1`).

Cited result: arxiv-math-0305113v3#proposition:4.1.1 -/
theorem qSchultenGordon_proved {K : Type*} [Field K] (q : Kˣ)
    (hd : (q : K) - (q : K)⁻¹ ≠ 0) (hq : ∀ n : ℕ, 0 < n → qintB q n ≠ 0)
    (j j₂ j₃ j₄ j₅ j₆ : ℕ) (hj : 1 ≤ j) (h246 : Tri j₂ j₄ j₆) (h345 : Tri j₃ j₄ j₅)
    (h23 : Tri j j₂ j₃) (h56 : Tri j j₅ j₆) :
    coefUp q j j₂ j₃ j₅ j₆ * racahSumB q (j + 1) j₂ j₃ j₄ j₅ j₆
      + midP q j j₂ j₃ j₄ j₅ j₆ * racahSumB q j j₂ j₃ j₄ j₅ j₆
      + coefDn q j j₂ j₃ j₅ j₆ * racahSumB q (j - 1) j₂ j₃ j₄ j₅ j₆ = 0 := by
  unfold Tri at h246 h345 h23 h56
  have T := wz_telescope q hd hq (j : ℤ) j₂ j₃ j₄ j₅ j₆ (by omega) (by omega) (by omega)
    (by omega) (by omega) (j₂ + j₃ + j₅ + j₆ + 2) (by push_cast; omega)
  rw [show (j : ℤ) + 1 = ((j + 1 : ℕ) : ℤ) by push_cast; ring,
    show (j : ℤ) - 1 = ((j - 1 : ℕ) : ℤ) by omega,
    sum_tZ_eq q hd hq (j + 1) j₂ j₃ j₄ j₅ j₆ _ le_rfl, sum_tZ_eq q hd hq j j₂ j₃ j₄ j₅ j₆ _ le_rfl,
    sum_tZ_eq q hd hq (j - 1) j₂ j₃ j₄ j₅ j₆ _ le_rfl] at T
  have E := qintB_eq_qZ q hd
  have hU : coefUp q j j₂ j₃ j₅ j₆ = cupZ q (j : ℤ) j₂ j₃ j₅ j₆ := by
    unfold coefUp upF cupZ
    simp only [E]
    rw [show ((2 * j : ℕ) : ℤ) = (j : ℤ) + j by push_cast; ring,
      show ((j + 1 + j₂ - j₃ : ℕ) : ℤ) = (j : ℤ) + 1 + j₂ - j₃ by omega,
      show ((j + 1 + j₃ - j₂ : ℕ) : ℤ) = (j : ℤ) + 1 - j₂ + j₃ by omega,
      show ((j + 1 + j₅ - j₆ : ℕ) : ℤ) = (j : ℤ) + 1 + j₅ - j₆ by omega,
      show ((j + 1 + j₆ - j₅ : ℕ) : ℤ) = (j : ℤ) + 1 - j₅ + j₆ by omega]
    ring
  have hD : coefDn q j j₂ j₃ j₅ j₆ = cdnZ q (j : ℤ) j₂ j₃ j₅ j₆ := by
    unfold coefDn dnF cdnZ
    simp only [E]
    rw [show ((2 * j + 2 : ℕ) : ℤ) = (j : ℤ) + j + 2 by push_cast; ring,
      show ((j₂ + j₃ + 1 - j : ℕ) : ℤ) = (j₂ : ℤ) + j₃ + 1 - j by omega,
      show ((j₂ + j₃ + 1 + j : ℕ) : ℤ) = (j₂ : ℤ) + j₃ + 1 + j by push_cast; ring,
      show ((j₅ + j₆ + 1 - j : ℕ) : ℤ) = (j₅ : ℤ) + j₆ + 1 - j by omega,
      show ((j₅ + j₆ + 1 + j : ℕ) : ℤ) = (j₅ : ℤ) + j₆ + 1 + j by push_cast; ring]
    ring
  have hP : midP q j j₂ j₃ j₄ j₅ j₆ = pZ q (j : ℤ) j₂ j₃ j₄ j₅ j₆ := by
    unfold midP pZ
    simp only [E]
    rw [show ((2 * j : ℕ) : ℤ) = (j : ℤ) + j by push_cast; ring,
      show ((2 * j + 1 : ℕ) : ℤ) = (j : ℤ) + j + 1 by push_cast; ring,
      show ((2 * j + 2 : ℕ) : ℤ) = (j : ℤ) + j + 2 by push_cast; ring,
      show ((j₄ + j₃ + j₅ + 1 : ℕ) : ℤ) = (j₄ : ℤ) + j₃ + j₅ + 1 by push_cast; ring,
      show ((j₃ + j₅ - j₄ : ℕ) : ℤ) = (j₃ : ℤ) + j₅ - j₄ by omega,
      show ((j₂ + j₃ - j : ℕ) : ℤ) = (j₂ : ℤ) + j₃ - j by omega,
      show ((j₂ + j - j₃ + 1 : ℕ) : ℤ) = (j₂ : ℤ) + j - j₃ + 1 by omega,
      show ((j₆ + j₅ - j : ℕ) : ℤ) = (j₆ : ℤ) + j₅ - j by omega,
      show ((j₆ + j - j₅ + 1 : ℕ) : ℤ) = (j₆ : ℤ) + j - j₅ + 1 by omega,
      show ((j₂ + j + j₃ + 1 : ℕ) : ℤ) = (j₂ : ℤ) + j + j₃ + 1 by push_cast; ring,
      show ((j₃ + j - j₂ : ℕ) : ℤ) = (j₃ : ℤ) + j - j₂ by omega,
      show ((j₆ + j₅ + j + 1 : ℕ) : ℤ) = (j₆ : ℤ) + j₅ + j + 1 by push_cast; ring,
      show ((j₅ + j - j₆ : ℕ) : ℤ) = (j₅ : ℤ) + j - j₆ by omega]
  rw [hU, hP, hD]
  exact T

/-- Below the bottom of the admissible range the Racah window is empty. -/
theorem racahSumB_below {K : Type*} [CommRing K] (q : Kˣ) (j₀ j₂ j₃ j₄ j₅ j₆ : ℕ)
    (h246 : Tri j₂ j₄ j₆) (h345 : Tri j₃ j₄ j₅) (hj₀ : 1 ≤ j₀)
    (hbot : Tri j₀ j₂ j₃ ∧ Tri j₀ j₅ j₆)
    (hbelow : ¬ (Tri (j₀ - 1) j₂ j₃ ∧ Tri (j₀ - 1) j₅ j₆)) :
    racahSumB q (j₀ - 1) j₂ j₃ j₄ j₅ j₆ = 0 := by
  unfold racahSumB
  rw [Finset.Icc_eq_empty, sum_empty]
  unfold Tri at h246 h345 hbot hbelow
  simp only [lo, hi, max_le_iff, le_min_iff]
  omega

/-- One row of the recursion, in the `Δ = 0` convention, wherever `j` and `j+1` are admissible
and `j` is at or above the bottom `j₀ ≥ 1`. -/
theorem racahCol_row {K : Type*} [Field K] (q : Kˣ)
    (hd : (q : K) - (q : K)⁻¹ ≠ 0) (hq : ∀ n, 0 < n → qintB q n ≠ 0)
    (j₀ j₂ j₃ j₄ j₅ j₆ : ℕ) (h246 : Tri j₂ j₄ j₆) (h345 : Tri j₃ j₄ j₅)
    (hj₀ : 1 ≤ j₀) (hbot : Tri j₀ j₂ j₃ ∧ Tri j₀ j₅ j₆)
    (hbelow : ¬ (Tri (j₀ - 1) j₂ j₃ ∧ Tri (j₀ - 1) j₅ j₆)) (m : ℕ)
    (hm : Tri (j₀ + m) j₂ j₃ ∧ Tri (j₀ + m) j₅ j₆)
    (hm1 : Tri (j₀ + m + 1) j₂ j₃ ∧ Tri (j₀ + m + 1) j₅ j₆) :
    coefUp q (j₀ + m) j₂ j₃ j₅ j₆ * racahCol q j₂ j₃ j₄ j₅ j₆ (j₀ + m + 1)
      + midP q (j₀ + m) j₂ j₃ j₄ j₅ j₆ * racahCol q j₂ j₃ j₄ j₅ j₆ (j₀ + m)
      + coefDn q (j₀ + m) j₂ j₃ j₅ j₆ *
          (if j₀ + m = 0 then 0 else racahCol q j₂ j₃ j₄ j₅ j₆ (j₀ + m - 1)) = 0 := by
  have R := qSchultenGordon_proved q hd hq (j₀ + m) j₂ j₃ j₄ j₅ j₆ (by omega) h246 h345 hm.1 hm.2
  rw [if_neg (by omega)]
  unfold racahCol
  rw [if_pos hm1, if_pos hm]
  rcases Nat.eq_zero_or_pos m with h0 | hpos
  · subst h0
    rw [if_neg (by simpa using hbelow)]
    simpa [racahSumB_below q j₀ j₂ j₃ j₄ j₅ j₆ h246 h345 hj₀ hbot hbelow] using R
  · have hprev : Tri (j₀ + m - 1) j₂ j₃ ∧ Tri (j₀ + m - 1) j₅ j₆ := by
      unfold Tri at hbot hm ⊢
      omega
    rw [if_pos hprev]
    exact R

/-- **Leonard column theorem, unconditional.** The Racah column in one edge is its bottom
value times the overlap column of the recursion data (no hypothesis on the recursion). -/
theorem racahCol_eq_overlap_proved {K : Type*} [Field K] (q : Kˣ)
    (hd : (q : K) - (q : K)⁻¹ ≠ 0) (hq : ∀ n, 0 < n → qintB q n ≠ 0)
    (j₀ j₂ j₃ j₄ j₅ j₆ : ℕ) (h246 : Tri j₂ j₄ j₆) (h345 : Tri j₃ j₄ j₅)
    (hj₀ : 1 ≤ j₀) (hbot : Tri j₀ j₂ j₃ ∧ Tri j₀ j₅ j₆)
    (hbelow : ¬ (Tri (j₀ - 1) j₂ j₃ ∧ Tri (j₀ - 1) j₅ j₆)) :
    ∀ n, (Tri (j₀ + n) j₂ j₃ ∧ Tri (j₀ + n) j₅ j₆) →
      racahCol q j₂ j₃ j₄ j₅ j₆ (j₀ + n) = racahCol q j₂ j₃ j₄ j₅ j₆ j₀ *
        overlapColumn
          (colA q (fun n hn => isUnit_iff_ne_zero.2 (hq n hn)) j₀ j₂ j₃ j₅ j₆ hj₀ ⟨hbot.1.2.2.trans (by omega), hbot.1.2.1⟩
            ⟨hbot.2.2.2.trans (by omega), hbot.2.2.1⟩)
          (fun n => midP q (j₀ + n) j₂ j₃ j₄ j₅ j₆)
          (fun n => coefDn q (j₀ + n) j₂ j₃ j₅ j₆) 0 n := by
  set S := racahCol q j₂ j₃ j₄ j₅ j₆ with hS
  set A := colA q (fun n hn => isUnit_iff_ne_zero.2 (hq n hn)) j₀ j₂ j₃ j₅ j₆ hj₀ ⟨hbot.1.2.2.trans (by omega), hbot.1.2.1⟩
    ⟨hbot.2.2.2.trans (by omega), hbot.2.2.1⟩ with hA
  set p := overlapColumn A (fun n => midP q (j₀ + n) j₂ j₃ j₄ j₅ j₆)
    (fun n => coefDn q (j₀ + n) j₂ j₃ j₅ j₆) 0 with hp
  have hAval : ∀ n, (A n : K) = coefUp q (j₀ + n) j₂ j₃ j₅ j₆ := fun n => rfl
  -- admissibility of the edge is an interval containing `j₀`
  have hint : ∀ m, (Tri (j₀ + m + 1) j₂ j₃ ∧ Tri (j₀ + m + 1) j₅ j₆) →
      (Tri (j₀ + m) j₂ j₃ ∧ Tri (j₀ + m) j₅ j₆) := by
    intro m hm
    obtain ⟨⟨a1, a2, a3⟩, ⟨b1, b2, b3⟩⟩ := hbot
    obtain ⟨⟨c1, c2, c3⟩, ⟨d1, d2, d3⟩⟩ := hm
    exact ⟨⟨by omega, by omega, by omega⟩, ⟨by omega, by omega, by omega⟩⟩
  have hS0 : S (j₀ - 1) = 0 := by
    simp only [hS, racahCol, if_neg hbelow]
  -- row of the recursion at `j₀ + m`
  have row : ∀ m, (Tri (j₀ + m) j₂ j₃ ∧ Tri (j₀ + m) j₅ j₆) →
      (Tri (j₀ + m + 1) j₂ j₃ ∧ Tri (j₀ + m + 1) j₅ j₆) →
      coefUp q (j₀ + m) j₂ j₃ j₅ j₆ * S (j₀ + m + 1)
        + midP q (j₀ + m) j₂ j₃ j₄ j₅ j₆ * S (j₀ + m)
        + coefDn q (j₀ + m) j₂ j₃ j₅ j₆ * (if j₀ + m = 0 then 0 else S (j₀ + m - 1)) = 0 :=
    fun m hm hm1 => racahCol_row q hd hq j₀ j₂ j₃ j₄ j₅ j₆ h246 h345 hj₀ hbot hbelow m hm hm1
  have key : ∀ m, (Tri (j₀ + m + 1) j₂ j₃ ∧ Tri (j₀ + m + 1) j₅ j₆) →
      S (j₀ + m) = S j₀ * p m ∧ S (j₀ + m + 1) = S j₀ * p (m + 1) := by
    intro m
    induction m with
    | zero =>
      intro h0
      refine ⟨by simp [hp, overlapColumn], ?_⟩
      have r := row 0 (by simpa using hbot) (by simpa using h0)
      simp only [if_neg (by omega : j₀ ≠ 0), hS0, mul_zero, add_zero] at r
      have hu : (A 0 : K) * S (j₀ + 1) = (A 0 : K) * (S j₀ * p 1) := by
        have : (A 0 : K) * (S j₀ * p 1) = S j₀ * (0 - midP q (j₀ + 0) j₂ j₃ j₄ j₅ j₆) := by
          simp only [hp, overlapColumn]
          rw [show ∀ u v : K, (A 0 : K) * (u * (((A 0)⁻¹ : Kˣ) * v))
              = ((A 0 : K) * ((A 0)⁻¹ : Kˣ)) * (u * v) from fun u v => by ring,
            Units.mul_inv, one_mul]
        rw [this, hAval]
        simp only [Nat.add_zero]
        linear_combination r
      simpa using (Units.mul_right_inj (A 0)).mp hu
    | succ k ih =>
      intro hk
      have hk' := hint (k + 1) (by simpa [Nat.add_assoc] using hk)
      have ih' := ih (by simpa [Nat.add_assoc] using hk')
      refine ⟨by simpa [Nat.add_assoc] using ih'.2, ?_⟩
      have r := row (k + 1) (by simpa [Nat.add_assoc] using hk') (by simpa [Nat.add_assoc] using hk)
      rw [if_neg (by omega : j₀ + (k + 1) ≠ 0),
        show j₀ + (k + 1) - 1 = j₀ + k by omega,
        show j₀ + (k + 1) + 1 = j₀ + (k + 1 + 1) by omega] at r
      have hu : (A (k + 1) : K) * S (j₀ + (k + 1) + 1)
          = (A (k + 1) : K) * (S j₀ * p (k + 1 + 1)) := by
        have : (A (k + 1) : K) * (S j₀ * p (k + 2)) =
            S j₀ * ((0 - midP q (j₀ + (k + 1)) j₂ j₃ j₄ j₅ j₆) * p (k + 1)
              - coefDn q (j₀ + (k + 1)) j₂ j₃ j₅ j₆ * p k) := by
          simp only [hp, overlapColumn]
          rw [show ∀ u v : K, (A (k + 1) : K) * (u * (((A (k + 1))⁻¹ : Kˣ) * v))
              = ((A (k + 1) : K) * ((A (k + 1))⁻¹ : Kˣ)) * (u * v) from fun u v => by ring,
            Units.mul_inv, one_mul]
        rw [show k + 1 + 1 = k + 2 by omega, this, hAval,
          show j₀ + (k + 1) + 1 = j₀ + (k + 1 + 1) by omega]
        have e1 : S (j₀ + (k + 1)) = S j₀ * p (k + 1) := by simpa [Nat.add_assoc] using ih'.2
        have e0 : S (j₀ + k) = S j₀ * p k := ih'.1
        linear_combination r - midP q (j₀ + (k + 1)) j₂ j₃ j₄ j₅ j₆ * e1
          - coefDn q (j₀ + (k + 1)) j₂ j₃ j₅ j₆ * e0
      exact (Units.mul_right_inj (A (k + 1))).mp hu
  intro n hn
  cases n with
  | zero => simp [hp, overlapColumn]
  | succ m => exact (key m (by simpa [Nat.add_assoc] using hn)).2.trans (by rfl)

end Proved

end QOU.MassTheory.RacahSchultenGordon
