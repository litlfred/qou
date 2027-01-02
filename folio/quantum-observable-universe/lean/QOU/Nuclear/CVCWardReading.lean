import QOU.Nuclear.NucleonSplitScale

/-!
# The CVC Ward reading of the nucleon mass split (preregistered conjecture)

Owner card 2026-12-27 (bean `qou-cds1`), *"Preregister the CVC reading"*; audit
`docs/audits/2026-12-27-cds1-literature-pass-2.md`.

The conserved-vector-current Ward identity relates the strong part of the nucleon mass split to
the quark-mass splitting through the isovector scalar charge,
`(m_n − m_p)^QCD = g_S · (m_d − m_u)` (González-Alonso–Martin Camalich 2014). Neither factor on
the right is derived in either paper or in this corpus.

`CVCWardReading` states the reading for the model: the scored split `|ε|·Λ` is a positive scalar
charge `gS` times a positive quark-mass splitting `δmq`. It carries no number: it names `δmq` as
the open input, and it says nothing about the value of `gS`. It is a primary conjecture with no
instance.

`split_eq_of_cvcWardReading` records what it costs together with the scored reading R2
(`NucleonSplitScale`, `Δnp = |ε|·Λ`): the whole split, electromagnetic part included, would be
`gS · δmq`. Since the literature puts the electromagnetic part at a non-zero value, the two
together say the model's `δmq` must absorb it, or R2's `Δnp` is the strong part only. That choice
is open (scheme dependence: Gasser–Rusetsky–Scimemi 2003).

Over a commutative ring with a linear order (for `|·|`); no measured value enters.

-- Ref: [gonzalez-alonso-martin-camalich2014] Phys. Rev. Lett. 112, 042501, eq. (CVC Ward identity)
-/

namespace QOU.Nuclear.CVCWard

open QOU.Nuclear.SplitScale

variable {R : Type*} [CommRing R] [LinearOrder R]

/-- **Conjecture (CVC Ward reading).** The scored nucleon split `|ε|·Λ` is the isovector scalar
charge `gS` times the quark-mass splitting `δmq`, both positive. -/
class CVCWardReading (Λ ε gS δmq : R) : Prop where
  charge_pos : 0 < gS
  splitting_pos : 0 < δmq
  ward : |ε| * Λ = gS * δmq

/-- Under R2 and the CVC reading, the nucleon split is `gS · δmq`. -/
theorem split_eq_of_cvcWardReading (Λ Δnp ε gS δmq : R) [NucleonSplitScale Λ Δnp ε]
    [h : CVCWardReading Λ ε gS δmq] : Δnp = gS * δmq := by
  rw [NucleonSplitScale.split_eq (Λ := Λ) (Δnp := Δnp) (ε := ε), h.ward]

/-- Under R2 and the CVC reading, with `Q_β = (m_n − m_p) − m_e`, `Q_β = gS · δmq − m_e`. -/
theorem qbeta_eq_of_cvcWardReading (Λ Δnp ε gS δmq me Qβ : R) [NucleonSplitScale Λ Δnp ε]
    [CVCWardReading Λ ε gS δmq] (hQ : Qβ = Δnp - me) : Qβ = gS * δmq - me := by
  rw [hQ, split_eq_of_cvcWardReading Λ Δnp ε gS δmq]

/-- Under the CVC reading the scored split is positive. -/
theorem split_pos_of_cvcWardReading [IsStrictOrderedRing R] (Λ ε gS δmq : R)
    [h : CVCWardReading Λ ε gS δmq] : 0 < |ε| * Λ := by
  rw [h.ward]; exact mul_pos h.charge_pos h.splitting_pos

/-- **The reading has content only as a factorisation.** With the two factors left free, some
positive `gS` and `δmq` satisfy the reading exactly when the scored split `|ε|·Λ` is positive:
take `gS = 1` and `δmq = |ε|·Λ`. So the existence statement adds nothing to `0 < |ε|·Λ`; the
reading says something only once `gS` or `δmq` is fixed independently of the split. -/
theorem exists_cvcWardReading_iff [IsStrictOrderedRing R] (Λ ε : R) :
    (∃ gS δmq : R, CVCWardReading Λ ε gS δmq) ↔ 0 < |ε| * Λ := by
  constructor
  · rintro ⟨gS, δmq, h⟩
    exact split_pos_of_cvcWardReading Λ ε gS δmq
  · intro hpos
    exact ⟨1, |ε| * Λ, ⟨one_pos, hpos, (one_mul _).symm⟩⟩

/-- With a positive unit `Λ` and a non-zero decay functional `ε`, the reading holds for some
positive `gS` and `δmq`. -/
theorem exists_cvcWardReading [IsStrictOrderedRing R] {Λ ε : R} (hΛ : 0 < Λ) (hε : ε ≠ 0) :
    ∃ gS δmq : R, CVCWardReading Λ ε gS δmq :=
  (exists_cvcWardReading_iff Λ ε).2 (mul_pos (abs_pos.2 hε) hΛ)

end QOU.Nuclear.CVCWard
