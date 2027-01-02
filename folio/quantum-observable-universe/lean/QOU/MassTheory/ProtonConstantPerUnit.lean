/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# QOU.MassTheory.ProtonConstantPerUnit — a fixed mass per crossing does not give the 12

`QOU.MassTheory.ProtonConstantNoGo` shows that the constant `12` in the proton identity
`m_p/m_e = 2 (Vol(4₁)/ħ_q²) F_Bor − 12` is the value of the mass rule at zero volume, so a
derivation needs a term that does not scale with the volume. The simplest such term is a fixed
mass `ε` per crossing of the braid word. This file tests that premise.

The electron is the word `σ₀σ₁σ₀` (three crossings) and the nucleon core is the Borromean word
`(σ₀σ₁⁻¹)³` (six crossings, writhe zero). A per-crossing rule normalised by the electron
(`3 ε = m_e`) gives the proton constant `2 · 6 · ε = 4 m_e`:

* `perUnit_constant`: for any unit count, `n_e · (2 n_β ε) = 2 n_β m_e` when `n_e ε = m_e`;
* `crossing_rule_constant`: the crossing rule gives `4 m_e`;
* `crossing_rule_eq_twelve_iff`: it gives `12 m_e` exactly when `8 m_e = 0`;
* `writhe_rule_constant`: a rule per unit of writhe gives `0`.

So no per-crossing or per-writhe rule fixed by the framework's own electron produces the 12. The
integer 12 is reached only by a rate `ε = m_e` per crossing, which gives the electron word the mass
`3 m_e`. The statements hold over any commutative ring and use no measured value.
Preregistration: `docs/audits/2026-12-27-proton-twelve-volume-free-premise.md` (bean `qou-b3sp`).
-/

namespace QOU.MassTheory.ProtonPerUnit

/-- A letter of a word in `B₃`: the generator `σ₀` or `σ₁`, and whether it is positive. -/
abbrev Letter := Fin 2 × Bool

/-- The electron word `σ₀σ₁σ₀`. -/
def electronWord : List Letter := [(0, true), (1, true), (0, true)]

/-- The Borromean word `(σ₀σ₁⁻¹)³`, whose Markov trace is `F_Bor`. -/
def borromeanWord : List Letter := [(0, true), (1, false), (0, true), (1, false), (0, true), (1, false)]

/-- The writhe of a word: positive letters minus negative letters. -/
def writhe (w : List Letter) : ℤ := (w.map fun l => if l.2 then (1 : ℤ) else -1).sum

theorem electron_crossings : electronWord.length = 3 := rfl

theorem borromean_crossings : borromeanWord.length = 6 := rfl

theorem electron_writhe : writhe electronWord = 3 := by decide

theorem borromean_writhe : writhe borromeanWord = 0 := by decide

variable {K : Type*} [CommRing K]

/-- **The normalised constant of a per-unit rule.** If the electron's `n_e` units carry the
electron mass, `n_e ε = m_e`, then `n_e` times the proton constant `2 n_β ε` is `2 n_β m_e`. -/
theorem perUnit_constant (nB nE : ℕ) {ε mE : K} (h : (nE : K) * ε = mE) :
    (nE : K) * (2 * nB * ε) = 2 * nB * mE := by
  rw [← h]; ring

/-- **The crossing rule gives `4 m_e`.** -/
theorem crossing_rule_constant {ε mE : K} (h : (electronWord.length : K) * ε = mE) :
    2 * (borromeanWord.length : K) * ε = 4 * mE := by
  rw [electron_crossings] at h
  rw [borromean_crossings]
  push_cast at h ⊢
  linear_combination 4 * h

/-- **The crossing rule gives `12 m_e` only if `8 m_e = 0`.** -/
theorem crossing_rule_eq_twelve_iff {ε mE : K} (h : (electronWord.length : K) * ε = mE) :
    2 * (borromeanWord.length : K) * ε = 12 * mE ↔ 8 * mE = 0 := by
  rw [crossing_rule_constant h]
  constructor <;> intro h' <;> linear_combination -h'

/-- **The writhe rule gives `0`.** The Borromean word has writhe zero, so a fixed mass per unit of
writhe contributes nothing to the proton constant, whatever its rate. -/
theorem writhe_rule_constant (ε : K) : 2 * ((writhe borromeanWord : ℤ) : K) * ε = 0 := by
  rw [borromean_writhe]; simp

end QOU.MassTheory.ProtonPerUnit
