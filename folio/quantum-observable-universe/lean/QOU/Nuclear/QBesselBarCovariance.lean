/-
Copyright (c) 2026 litlfred. All rights reserved.

# Bar-covariance of the Hahn–Exton q-Bessel coefficient ratio (Q_β `c_k` ladder)

A formalize-first **structural constraint** for the Q_β kernel hunt (bean `qkhc`,
Stage C — `docs/scope/2026-06-16-qbeta-kernel-hunt-stage-c-scope.md`). It computes the
exact way the coefficient ratio breaks under `q ↦ q⁻¹`, and so **corroborates the
sibling bar-parity prune** (main commits `e73d42bf` / `27e45c68`,
`docs/audits/2026-06-20-qbeta-barparity-criterion-2b-prune.md`): criterion 2(b),
"impose bar-evenness on the `c_k` ladder", is **retired**, because the ladder is
bar-*covariant* with a nonzero twist, not bar-invariant.

The Hahn–Exton q-Bessel argument recurrence (★), proved in
`QOU/QBeta/QBesselContiguityRecurrence.lean`, is

    c_{k+1} · (1 − q^{k+1})(1 − a q^k) = −q^k · c_k,     a = q^{ν+1}.

Its coefficient **ratio** `ρ_k := c_{k+1}/c_k = −q^k / [(1 − q^{k+1})(1 − a q^k)]`
governs the whole ladder. This file proves that under the **bar involution**
`q ↦ q⁻¹`, `a ↦ a⁻¹` the ratio transforms by a **`k`-independent twist**:

    ρ_k(q⁻¹, a⁻¹) = (a q) · ρ_k(q, a)        (a q = q^{ν+2}).

**Why it matters for the kernel hunt (corroboration, not certification).** The twist
factor `a q = q^{ν+2}` is **≠ 1** (it would equal 1 only at the unphysical order
`ν = −2`). A bar-*even* ladder would need `ρ_k(q⁻¹,a⁻¹) = ρ_k(q,a)`, i.e. twist `= 1`;
the lemma shows the twist is a fixed nonzero `q^{ν+2}` instead. So bar-evenness is
**structurally obstructed** — exactly the sibling's conclusion that "bar-oddness is
irreducible" and "criterion 2(b) cannot be imposed in the variable `u`". The twist can
be formally absorbed by a rescaling `μ = q^{(ν+2)/2}`, but that breaks the canonical
`c₂ = −1` anchor (consistent with the sibling: the bar-asymmetry is not a removable
normalisation). This is the **algebraic backbone** the *numerical* bar-parity gate
(`qbeta_chain_d_bar_parity_gate.py`, which refuted Type-B) rests on. It is a
necessary-condition / no-go-corroboration lemma — NOT the kernel construction (that
stays owner-gated multi-session research) and NOT a `c_k` value.

Generic base ring `[CommRing R]` with unit deformation parameters `q, a : Rˣ` — formal
fibre parameters, no archimedean structure (CLAUDE.md §7c). Sorry-free.

`-- Ref:` [koelink1994] https://doi.org/10.1215/S0012-7094-94-07617-0
(Hahn–Exton q-Bessel); the bar involution `q ↦ q⁻¹` is the standard quantum-group
duality (Gasper–Rahman, *Basic Hypergeometric Series*, 2nd ed., CUP 2004).
-/
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

namespace QOU.QBeta

variable {R : Type*} [CommRing R]

/-- Numerator `-q^k` of the Hahn–Exton q-Bessel recurrence ratio `ρ_k = c_{k+1}/c_k`. -/
def heckeCoeffNum (k : ℕ) (q : R) : R := -q ^ k

/-- Denominator `(1 - q^{k+1})(1 - a q^k)` of the Hahn–Exton q-Bessel recurrence ratio `ρ_k`. -/
def heckeCoeffDen (k : ℕ) (q a : R) : R := (1 - q ^ (k + 1)) * (1 - a * q ^ k)

/-- The coefficient ratio `ρ_k = c_{k+1}/c_k` of the Hahn–Exton q-Bessel argument
recurrence (★) when its denominator is carried as a unit `d : Rˣ`. -/
def heckeCoeffRatio (k : ℕ) (q : R) (d : Rˣ) : R :=
  heckeCoeffNum k q * (↑d⁻¹ : R)

/-- **Division-free bar-covariance of the q-Bessel coefficient ratio over `[CommRing R]`.**

Under the bar involution `q ↦ q⁻¹`, `a ↦ a⁻¹` (`q, a : Rˣ`), the cross-multiplied
recurrence ratio transforms by the `k`-independent twist `a q` (`= q^{ν+2}`):
`num(q⁻¹) · den(q, a) = (a q) · num(q) · den(q⁻¹, a⁻¹)`. -/
theorem heckeCoeffRatio_bar_covariance_cross (k : ℕ) (q a : Rˣ) :
    heckeCoeffNum k (↑q⁻¹ : R) * heckeCoeffDen k (q : R) (a : R) =
      ((a : R) * (q : R)) * heckeCoeffNum k (q : R) * heckeCoeffDen k (↑q⁻¹ : R) (↑a⁻¹ : R) := by
  unfold heckeCoeffNum heckeCoeffDen
  rw [pow_succ, pow_succ]
  have hy : (q : R) ^ k * (↑q⁻¹ : R) ^ k = 1 := by
    rw [← mul_pow, q.mul_inv, one_pow]
  have hq : (q : R) * (↑q⁻¹ : R) = 1 := q.mul_inv
  have ha : (a : R) * (↑a⁻¹ : R) = 1 := a.mul_inv
  set y := (q : R) ^ k
  set yi := (↑q⁻¹ : R) ^ k
  linear_combination
    (yi * ((q : R) * (↑q⁻¹ : R)) * (y * yi) - (q : R) * (y * yi)) * ha
      + (yi * (y * yi) - (a : R) * (y * yi)) * hq
      + (yi - (a : R) * (q : R) * y) * hy

/-- **Unit-ratio bar-covariance of the q-Bessel coefficient ratio.**

When `d, db : Rˣ` witness the unbarred and barred denominators `(1 - q^{k+1})(1 - a q^k)` and
`(1 - q^{-(k+1)})(1 - a⁻¹ q^{-k})`, `ρ_k(q⁻¹, a⁻¹) = (a q) · ρ_k(q, a)`. -/
theorem heckeCoeffRatio_bar_covariance (k : ℕ) (q a d db : Rˣ)
    (hd : (d : R) = heckeCoeffDen k (q : R) (a : R))
    (hdb : (db : R) = heckeCoeffDen k (↑q⁻¹ : R) (↑a⁻¹ : R)) :
    heckeCoeffRatio k (↑q⁻¹ : R) db = ((a : R) * (q : R)) * heckeCoeffRatio k (q : R) d := by
  unfold heckeCoeffRatio
  have hcross := heckeCoeffRatio_bar_covariance_cross k q a
  rw [← hd, ← hdb] at hcross
  calc heckeCoeffNum k (↑q⁻¹ : R) * (↑db⁻¹ : R)
      = heckeCoeffNum k (↑q⁻¹ : R) * ((d : R) * (↑d⁻¹ : R)) * (↑db⁻¹ : R) := by
        rw [d.mul_inv, mul_one]
    _ = (heckeCoeffNum k (↑q⁻¹ : R) * (d : R)) * (↑d⁻¹ : R) * (↑db⁻¹ : R) := by ring
    _ = ((a : R) * (q : R) * heckeCoeffNum k (q : R)) * ((db : R) * (↑db⁻¹ : R)) * (↑d⁻¹ : R) := by
        rw [hcross]; ring
    _ = ((a : R) * (q : R)) * (heckeCoeffNum k (q : R) * (↑d⁻¹ : R)) := by
        rw [db.mul_inv, mul_one]; ring

end QOU.QBeta
