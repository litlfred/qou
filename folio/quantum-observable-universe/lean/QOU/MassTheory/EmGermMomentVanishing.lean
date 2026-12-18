import Mathlib.Tactic
import QOU.Core.QStep

/-!
# QOU.MassTheory.EmGermMomentVanishing — where the EM germ moment vanishes, and where it blows up

Bean `qou-rrgk` (the *germ-viability* bean — see the ID note below).

The 2026-08-29 germ-viability probe
(`computations/alpha_em_germ_viability_probe.py`, audit
`docs/audits/2026-08-29-alpha-em-germ-viability-live.md`) computed the EM-singlet
moment of the germ curvature `F_q = [δq₁, δq₂]` in the fundamental
representation and found the closed form

  `m_F = qTr(E · F_q · E) / qTr(E) = −(q² − 1)/(q² + 1) = −h/[2]_q`,

with `h = q − q⁻¹` bar-odd and `[2]_q = q + q⁻¹` bar-even. That result is a
**probe computation and is taken here as given** — this file does not re-derive
it from the Hecke representation, and nothing below should be cited as doing so
("conditional-proved ≠ premise-established"). What this file adds is the
structure of the closed form, which is where its meaning lives.

## The point: one formula, both distinguished loci

A bar-odd numerator over a bar-even denominator has two special loci, and the
corpus already cares about **both** of them for separate reasons:

* **`q² = 1`** — the moment **vanishes** (`emMoment_eq_zero_iff`). This is the
  classical / self-dual point, and it is exactly the locus where the braiding
  becomes symmetric: `QOU.MassTheory.TraceSignFlipRegime.trace_sign_flip_iff_symmetric`
  gives `tr σ⁻¹ = tr σ ↔ q² = 1` from the same factor `h`. So germ sterility in
  the EM singlet channel and symmetric braiding are **the same condition**
  (`sterile_iff_bar_fixed`), not two coincidences. The germ is non-sterile
  *because* the braiding is non-symmetric.
* **`q² = −1`** — the normalisation `[2]_q` **degenerates**
  (`qInt2_eq_zero_iff`), so the moment is not defined there. The measure wall's
  stated obstruction (`docs/audits/2026-08-02-moc-gauss-manin-not-derivable.md`,
  epic `08a2`) is that *"the discrete `q = i` F-construction shadow supplies no
  germ"* — and `q = i` is a root of `q² = −1`.

  **Stated as a coincidence of loci, not as a derivation.** That `[2]_q`
  vanishes at `q = i` is the theorem; that this *is why* the discrete shadow
  supplies no germ is an interpretation this file does not prove and does not
  claim. It is recorded because the two loci agreeing is checkable and was not
  previously written down.

## Scope

Everything is algebraic over a `Field R` — no ordering, no `Real.sqrt`, no
archimedean construct (§7c), so the statements hold at the categorical/fibre
level and specialise to `ℝ` or `ℂ` on demand. Nothing here derives the measure
`1/(8π)`, which stays phase-4; nothing is wired.

## A note on the bean ID

Two distinct beans carry the ID `qou-rrgk` on `main`:
`qou-rrgk--germ-viability-probe-...` (this one) and
`qou-rrgk--drain-329-stale-q-0-anchors-...`. `beans show qou-rrgk` resolves to
the *drain* bean, so the germ bean is unreachable from the CLI by ID. Cite it by
filename.

-- Ref: [leitner2026] rem:two-observer-parallelogram
-/

namespace QOU.MassTheory.EmGermMomentVanishing

variable {R : Type*} [CommRing R]

/-- The bar-odd generator `h = q − q⁻¹` (`q : Rˣ`). Vanishes exactly on the bar-fixed
locus `q² = 1`. -/
def barOddGen (q : Rˣ) : R := QStep.stepTwo (q : R) (↑q⁻¹ : R)

/-- The bar-even quantum integer `[2]_q = q + q⁻¹`. -/
def qInt2 (q : Rˣ) : R := (q : R) + (↑q⁻¹ : R)

/-- The EM-singlet moment of the germ curvature, `m_F = −h · [2]_q⁻¹`, for unit `q2 : Rˣ`
witnessing `[2]_q`. -/
def emMoment (q q2 : Rˣ) : R := -(barOddGen q * (↑q2⁻¹ : R))

/-! ### The two spellings agree -/

/-- `h = (q² − 1) · q⁻¹`. -/
theorem barOddGen_eq (q : Rˣ) : barOddGen q = ((q : R) ^ 2 - 1) * (↑q⁻¹ : R) := by
  simp only [barOddGen, QStep.stepTwo]
  linear_combination -(q : R) * q.mul_inv

/-- `[2]_q = (q² + 1) · q⁻¹`. -/
theorem qInt2_eq (q : Rˣ) : qInt2 q = ((q : R) ^ 2 + 1) * (↑q⁻¹ : R) := by
  simp only [qInt2]
  linear_combination -(q : R) * q.mul_inv

/-- The audit's two spellings of the moment are the same object:
`−h · [2]_q⁻¹ = −(q² − 1) · (q² + 1)⁻¹`. -/
theorem emMoment_eq (q q2 d : Rˣ) (hq2 : (q2 : R) = qInt2 q)
    (hd : (d : R) = (q : R) ^ 2 + 1) :
    emMoment q q2 = -(((q : R) ^ 2 - 1) * (↑d⁻¹ : R)) := by
  unfold emMoment
  rw [barOddGen_eq q]
  have hrel : (q2 : R) = (d : R) * (↑q⁻¹ : R) := by rw [hq2, hd, qInt2_eq q]
  congr 1
  calc (((q : R) ^ 2 - 1) * (↑q⁻¹ : R)) * (↑q2⁻¹ : R)
      = ((q : R) ^ 2 - 1) * (↑q⁻¹ : R) * (↑q2⁻¹ : R) * ((d : R) * (↑d⁻¹ : R)) := by
        rw [d.mul_inv, mul_one]
    _ = ((q : R) ^ 2 - 1) * (((d : R) * (↑q⁻¹ : R)) * (↑q2⁻¹ : R)) * (↑d⁻¹ : R) := by ring
    _ = ((q : R) ^ 2 - 1) * (↑d⁻¹ : R) := by rw [← hrel, q2.mul_inv, mul_one]

/-! ### Bar-oddness -/

/-- `h` is bar-odd: `h(q⁻¹) = −h(q)`. -/
theorem barOddGen_inv (q : Rˣ) : barOddGen q⁻¹ = -barOddGen q := by
  simp [barOddGen, QStep.stepTwo]

/-- `[2]_q` is bar-even: `[2]_{q⁻¹} = [2]_q`. -/
theorem qInt2_inv (q : Rˣ) : qInt2 q⁻¹ = qInt2 q := by
  simp [qInt2, add_comm]

/-- **The moment is bar-odd**: `m_F(q⁻¹) = −m_F(q)`. -/
theorem emMoment_bar_odd (q q2 : Rˣ) : emMoment q⁻¹ q2 = -emMoment q q2 := by
  simp [emMoment, barOddGen_inv]

/-! ### Locus 1 — sterility at the self-dual point -/

/-- `h = 0` exactly on the bar-fixed locus `q² = 1` over any commutative ring. -/
theorem barOddGen_eq_zero_iff (q : Rˣ) : barOddGen q = 0 ↔ (q : R) ^ 2 = 1 := by
  rw [barOddGen_eq q]
  constructor
  · intro h
    have := congrArg (· * (q : R)) h
    simpa [mul_assoc, q.inv_mul, sub_eq_zero] using this
  · intro h
    rw [h, sub_self, zero_mul]

/-- **The moment vanishes exactly at `q² = 1`** (over any commutative ring, because `q2` is a unit). -/
theorem emMoment_eq_zero_iff (q q2 : Rˣ) :
    emMoment q q2 = 0 ↔ (q : R) ^ 2 = 1 := by
  unfold emMoment
  rw [neg_eq_zero]
  constructor
  · intro h
    have hb : barOddGen q = 0 := by
      have := congrArg (· * (q2 : R)) h
      simpa [mul_assoc, q2.inv_mul] using this
    exact (barOddGen_eq_zero_iff q).mp hb
  · intro h
    rw [(barOddGen_eq_zero_iff q).mpr h, zero_mul]

/-- **Sterility and symmetric braiding are the same condition.** -/
theorem sterile_iff_bar_fixed (q q2 : Rˣ) :
    emMoment q q2 = 0 ↔ barOddGen q = 0 := by
  rw [emMoment_eq_zero_iff q q2, barOddGen_eq_zero_iff q]

/-! ### Locus 2 — the normalisation degenerates at `q² = −1` -/

/-- **`[2]_q` vanishes exactly at `q² = −1`** (over any commutative ring, for any unit `q : Rˣ`). -/
theorem qInt2_eq_zero_iff (q : Rˣ) : qInt2 q = 0 ↔ (q : R) ^ 2 = -1 := by
  rw [qInt2_eq q]
  constructor
  · intro h
    have h1 : (q : R) ^ 2 + 1 = 0 := by
      have := congrArg (· * (q : R)) h
      simpa [mul_assoc, q.inv_mul] using this
    linear_combination h1
  · intro h
    have h1 : (q : R) ^ 2 + 1 = 0 := by linear_combination h
    rw [h1, zero_mul]

/-- The two distinguished loci are **distinct** whenever `2 ≠ 0`. -/
theorem loci_disjoint (q : R) (h2 : (2 : R) ≠ 0) :
    ¬(q ^ 2 = 1 ∧ q ^ 2 = -1) := by
  rintro ⟨h1, hm1⟩
  exact h2 (by linear_combination hm1 - h1)

end QOU.MassTheory.EmGermMomentVanishing
