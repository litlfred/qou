import Mathlib.Algebra.Order.AbsoluteValue.Basic
import Mathlib.Algebra.Order.Ring.Abs

/-!
# C3 under reading R2: the decay functional is the nucleon mass split

Owner card 2026-12-07 (17:10Z), *"R2: it is m_n − m_p"*; audit
`docs/audits/2026-12-07-weak-amplitude-e0-narrowing.md`.

Under N33 the decay functional `ε` is a difference of sector masses, so `|ε|` times the mass
unit `Λ` is the nucleon mass split `m_n − m_p`, and the β-decay Q-value follows from the masses:
`Q_β = m_n − m_p − m_e`. `NucleonSplitScale` states this reading; it replaces, as the scored
reading, `QOU.QBeta.DecayConjectures.DecayEnergyScale` (`Q_β = |ε|·E₀`, reading R1), which is
kept as the labelled backup.

`r1_r2_conflict` records why the two readings cannot both hold with one scale: they force
`m_e = 0`. Everything here is over a commutative ring with a linear order (for `|·|`); no measured value enters.
-/

namespace QOU.Nuclear.SplitScale

variable {R : Type*} [CommRing R] [LinearOrder R]

/-- **C3, reading R2 (the definition `def:decay-energy-scale`, a choice of the model).** The nucleon mass split is the absolute value of the decay
functional times one positive unit `Λ`. -/
class NucleonSplitScale (Λ Δnp ε : R) : Prop where
  scale_pos : 0 < Λ
  split_eq : Δnp = |ε| * Λ

/-- **The Q-value follows from the masses.** Under C3 (R2), with `Q_β = (m_n − m_p) − m_e`,
`Q_β = |ε|·Λ − m_e`. -/
theorem qbeta_eq_of_split (Λ Δnp ε me Qβ : R) [h : NucleonSplitScale Λ Δnp ε]
    (hQ : Qβ = Δnp - me) : Qβ = |ε| * Λ - me := by
  rw [hQ, h.split_eq]

/-- **R1 and R2 are incompatible with one scale.** If `Q_β = |ε|Λ` (R1), `m_n − m_p = |ε|Λ` (R2)
and `Q_β = (m_n − m_p) − m_e`, then `m_e = 0`. -/
theorem r1_r2_conflict (Λ Δnp ε me Qβ : R) (h1 : Qβ = |ε| * Λ) (h2 : Δnp = |ε| * Λ)
    (hQ : Qβ = Δnp - me) : me = 0 := by
  rw [h1, h2] at hQ
  have h3 : |ε| * Λ - me = |ε| * Λ - 0 := by rw [sub_zero]; exact hQ.symm
  exact sub_right_injective h3

end QOU.Nuclear.SplitScale
