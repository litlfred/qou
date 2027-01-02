import Mathlib

/-!
# Two nine-strand neutron-decay choices

Companion to `docs/audits/2027-01-02-nine-strand-choices.md`. Over commutative rings.

1. **Electron anchor.** With any anchor `X` (`m_X = -Λ L(Z_X)`) and release `Q = 2 Λ L(q)`,
   `Q · L(Z_X) = -2 m_X L(q)`; two anchors agree only if `m_X L(Z_e) = m_e L(Z_X)`.
2. **Charge grading.** With one group-like `K` on the whole saddle, total `K`-weight is conserved,
   so the lepton weight after is `q⁻²` times the weight before; both lepton weights `1` forces `q² = 1`.
-/

namespace QOU.Audit.NineStrandChoices

variable {R : Type*} [CommRing R]

/-- `K`-weight of a sector with `u` up strands of `n`: `q^(2u) q^(-n)`. -/
def w (q : Rˣ) (u n : ℤ) : Rˣ := q ^ (2 * u) * q ^ (-n)

/-- With one group-like `K` on the whole saddle, the decay conserves total weight. With the
core going from `u = 1` to `u = 2` of `3` strands, the lepton weight after is `q⁻²` times the
lepton weight before. -/
theorem lepton_weight_shift (q : Rˣ) {uΩ nΩ uL nL : ℤ}
    (hu : 1 + uΩ = 2 + uL) (hn : 3 + nΩ = 3 + nL) :
    w q uL nL = q ^ (-2 : ℤ) * w q uΩ nΩ := by
  have h1 : uL = uΩ - 1 := by omega
  have h2 : nL = nΩ := by omega
  subst h1; subst h2
  simp only [w, ← zpow_add]; congr 1; ring

/-- So the charge grading (both lepton weights `1`) is incompatible with one group-like `K`
unless `q² = 1`. -/
theorem grading_needs_q_sq_one (q : Rˣ) {uΩ nΩ uL nL : ℤ}
    (hu : 1 + uΩ = 2 + uL) (hn : 3 + nΩ = 3 + nL)
    (hΩ : w q uΩ nΩ = 1) (hL : w q uL nL = 1) : q ^ (2 : ℤ) = 1 := by
  have h := lepton_weight_shift q hu hn
  rw [hΩ, hL, mul_one] at h
  have : q ^ (2 : ℤ) * q ^ (-2 : ℤ) = 1 := by rw [← zpow_add]; norm_num
  rw [← h, mul_one] at this; exact this

/-- Electron anchor: with `m_X = -Λ L(Z_X)` and release `Q = 2 Λ L(q)`, `Q · L(Z_X) = -2 m_X L(q)`.
Two anchors `e`, `X` give the same `Q` only if `m_X L(Z_e) = m_e L(Z_X)`. -/
theorem anchor_relation {K : Type*} [CommRing K] {Λ Q m LZ Lq : K}
    (hm : m = -Λ * LZ) (hQ : Q = 2 * Λ * Lq) : Q * LZ = -2 * m * Lq := by
  subst hm; subst hQ; ring

theorem anchors_agree {K : Type*} [CommRing K] {Λ me mX LZe LZX : K}
    (he : me = -Λ * LZe) (hX : mX = -Λ * LZX) : mX * LZe = me * LZX := by
  subst he; subst hX; ring

end QOU.Audit.NineStrandChoices
