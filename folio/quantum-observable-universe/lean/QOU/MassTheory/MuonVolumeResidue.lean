import QOU.MassTheory.MuonBlochRelation
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Tactic.LinearCombination

/-!
# The volume in the muon law as a residue at `q = 1`

The muon law is `ħ² · μ = m_e · ι (2[ζ])`, where `ι` reads the volume off a Bloch class. This file asks what fixes the coefficient of the
volume, which the law takes to be one.

**Additivity does not.** If `μ` solves the law for the readout `ι`, then `c · μ` solves it for `c · ι`, for every `c`
(`relation_scales`). A multiple of an additive readout is additive, so no argument from gluing alone can fix `c`.

**A residue does.** The logarithm of the quantum dilogarithm at base `p ^ k` has `xⁿ`-coefficient `ℓ` with `n (1 − p^(k n)) ℓ = 1`. It has a
simple pole at `p = 1`, and multiplying by `1 − p` removes it. The value at `p = 1` is then `d` with `k · n² · d = 1` (`residue_coeff`): the
`n`-th coefficient of the classical dilogarithm, divided by `k`. So the coefficient is `1` exactly when one vacuum letter and one step of
the dilogarithm carry the same weight `p`. Any other `ħ' = ħ · v` whose factor `v` is `1` at `p = 1` gives the same residue
(`residue_chart_free`).

What stays a hypothesis: that the undressed mass is this residue. No measured value enters.
-/

namespace QOU.MassTheory.MuonVolumeResidue

open QOU.MassTheory.MuonRelation QOU.Archimedean.PreArchimedeanBloch Finset

/-- **The coefficient is free under additivity.** The law for `ι` gives the law for `c · ι`, with mass `c · μ`. -/
theorem relation_scales {F K E : Type*} [CommRing F] [Nontrivial F] [DecidableEq F] [CommRing K] [CommRing E] [Algebra K E]
    {q mE : K} {ζ : F} {ι : PreBloch F →+ E} {μ : E} (h : MuonBlochRelation q mE ζ ι μ) (c : E) :
    MuonBlochRelation q mE ζ ((AddMonoidHom.mulLeft c).comp ι) (c * μ) where
  hbar_unit := h.hbar_unit
  phi6 := h.phi6
  relation := by
    simp only [AddMonoidHom.comp_apply, AddMonoidHom.coe_mulLeft]
    linear_combination c * h.relation

section Residue

variable {S T : Type*} [CommRing S] [CommRing T]

/-- **The residue of the quantum dilogarithm at base `p ^ k`.** Let `d` be the coefficient `ℓ` with its pole removed: `n [k n]_p d = 1`, where
`[m]_p = 1 + p + ⋯ + p^(m−1)`. At `p = 1` it is the coefficient of the classical dilogarithm over `k`. -/
theorem residue_coeff (ε : S →+* T) {p d : S} (hp : ε p = 1) {k n : ℕ}
    (hd : (n : S) * (∑ i ∈ range (k * n), p ^ i) * d = 1) : (k : T) * (n : T) ^ 2 * ε d = 1 := by
  have h := congrArg ε hd
  simp only [map_mul, map_natCast, map_sum, map_pow, hp, one_pow, map_one, sum_const, card_range, nsmul_eq_mul, mul_one] at h
  rw [← h]
  push_cast
  ring

/-- The pole is simple, and `1 − p` removes it: a coefficient `ℓ` of the logarithm, `n (1 − p^(k n)) ℓ = 1`, gives `d = (1 − p) ℓ`. -/
theorem pole_removed {p ℓ : S} {k n : ℕ} (h : (n : S) * (1 - p ^ (k * n)) * ℓ = 1) :
    (n : S) * (∑ i ∈ range (k * n), p ^ i) * ((1 - p) * ℓ) = 1 := by
  linear_combination h + (n : S) * ℓ * geom_sum_mul_neg p (k * n)

/-- **Independence of the chart.** Replacing `ħ` by `ħ · v` with `v = 1` at `p = 1` does not change the residue. -/
theorem residue_chart_free (ε : S →+* T) {v : S} (hv : ε v = 1) (d : S) : ε (v * d) = ε d := by
  rw [map_mul, hv, one_mul]

end Residue

/-- **The difference reading is a different law.** If the connector carried `μ − m_e`, with the same pole and volume, the ratio reading would
force `ħ² · m_e = 0`. -/
theorem difference_ne_ratio {E : Type*} [CommRing E] {h μ m v : E} (hr : h ^ 2 * μ = m * v) (hd : h ^ 2 * (μ - m) = m * v) :
    h ^ 2 * m = 0 := by
  linear_combination hr - hd

end QOU.MassTheory.MuonVolumeResidue
