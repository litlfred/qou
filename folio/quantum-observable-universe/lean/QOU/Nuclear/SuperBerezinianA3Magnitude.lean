-- Refuted (owner card 2026-12-25): `r* ≈ 1.585 ≈ log₂ 3` is the convention-C value at the retired literal c₃ = 0.297 MeV; at the producer's c₃ = 0.1915 MeV (convention D, canonical borromean word) r* ≈ 2.458 (owner ruling 2026-12-22). The coincidence r* ≈ log₂ 3 is recorded as refuted; statements about the literal 0.297 below are unchanged.
import Mathlib.Tactic

/-!
# QOU.QBeta.SuperBerezinianA3Magnitude — the A=3 magnitude factor `r*` is a FREE parameter of the Berezinian cross-term (underdetermination, not closure)

**Scope (read this first).**  ROUTE 2 of the A=3 magnitude cross-channel program.
This file attacks — and returns an **honest scope-(a) negative on closure** — the
question of whether the super-Berezinian even/odd cross-sector mixing term
`t = B·D⁻¹·C` supplies the **A=3 magnitude factor**
-- Scope: `r* = μ₃/c₃ ≈ 1.585` in this file is the convention-C value on the `grouped` intra-nucleon word. At the convention-D Markov weights it is `1.549` on that word and `2.458` on the canonical `borromean` word (bean qou-cds5, witness classical-floor-and-rstar-d-band-80dps).
`r* = μ₃/c₃ ≈ 1.585` (the factor by which every *single*-Markov-trace ingredient
— level / geometric `W_λ` / edge / exact-order `μ̄_A` / Vassiliev-weight — is
bracketed short; see `docs/coordination/option-e.md`).

**What is already established (do NOT re-prove).**  The *parity* of the cross-term
is fully worked ON MAIN:

* `QOU.QBeta.OddDecayWeightParity` (`docs/audits/2026-07-25-odd-face-parity-constraint.md`)
  — models `c₃` as the cross-term `t = g·γ` (bar-even dressing × bar-odd weight),
  proves it bar-ODD, and `classical_shadow_on_even_face`: the classical `q=1` mass
  content sits ENTIRELY on the even face; the odd/mixing cross-term has vanishing
  `q=1` shadow.
* `QOU.QBeta.BerezinianSelfAdjointCrossTerm`
  (`docs/audits/2026-07-31-berezinian-selfadjoint-crossterm-bar-even.md`) — a
  self-adjoint off-block pair `C = −σB` forces the cross-term bar-EVEN (`|B|²/D`);
  a genuinely bar-ODD `c₃` therefore requires **non-self-adjoint, INDEPENDENT**
  off-blocks `B, C` (two free amplitudes).

**This file's distinct angle — the MAGNITUDE, not the parity.**  The parity bricks
above settle *how the sign works*; they say nothing about whether the cross-term's
*size* is the missing `r* ≈ 1.585`.  We formalize the magnitude question and prove
the decisive structural fact:

> **The even-face multiplicative correction `(A − t)/A` supplied by the cross-term
> `t = B·D⁻¹·C` is a FREE parameter: for fixed nonzero even/odd blocks `A, C, D`,
> the map `B ↦ (A − B·D⁻¹·C)/A` is SURJECTIVE onto the base field
> (`crossTerm_magnitude_surjective`).  Hence `r*` — like *every* other value — is
> achievable, but only by pinning the off-block `B` to the target, i.e. by a FIT.**

Two proved consequences frame the verdict:

1. **`evenFaceCorrection_no_mixing`** — with **no** mixing (`B = 0`) the correction
   is identically `1`: a block-diagonal / single-trace ingredient supplies **no**
   magnitude lift.  This is *why* every single-trace ingredient is bracketed at the
   same `0.63×` — none of them can move the coefficient at all.
2. **`crossTerm_magnitude_surjective`** — the cross-term is the *unique* source of a
   lift, and its size is unconstrained.  So the Berezinian route is the **first**
   A=3-magnitude ingredient that is *not excluded* from reaching `r*` (unlike the
   bracketed single-trace family) — but it reaches `r*` **only** as a two-amplitude
   fit (bar-oddness already demands the two off-blocks be independent).

**Net verdict (scope-(a), honest negative on closure).**  The super-Berezinian
cross-term does **not** *derive* `r*`.  It **relocates** the wall from "which
single trace" to "**derive the off-diagonal mixing blocks `B, C`**" — which is
exactly the open keystone `conj:qdifference-kernel-prolongation-symbol` /
`qCubicGradedSplit` (bean `qou-jqof`, PR #4140): the DM q-cubic period datum would
*pin* `B, C` geometrically, and only then would the resulting correction be a
prediction rather than a fit.  Absent that derivation the magnitude is a **hidden
degree of freedom** (AGENTS.md Rule 14), directly analogous to the q-dim-convention
hidden DOF (`option-e.md`, 2026-06-28).  `r* ≈ log₂3` is a flagged irrational
coincidence (`VassilievMagnitudeA3.no_integer_weight_eq_rStar`), not a target.

**Honesty (STRICT — AGENTS.md §Axiomatization-is-NOT-a-Proof / §3b).**  Nothing
here is a fit or is wired.  The two theorems are genuine algebra (surjectivity of a
Möbius-type map; the no-mixing identity), sorry-free.  The single conjecture class
`A3CrossTermMagnitudeClosed` is a §3b-tax **dependent** carrier with **NO instance**
— the honest open state of "a *geometrically-derived* (not fitted) off-block yields
the physical magnitude".  It is content-bearing (a parameter-quantified equation on
the derived datum), never `True`, never self-assuming.

**Base ring (§7c).**  Generic `{R : Type*} [Field R]` — the scalar inverses
`D⁻¹`, `A⁻¹`, `C⁻¹` are genuinely required (the §7c `[Field R]` inverse carve-out).
No `ℝ`, no ordering, no `Real.*`; the numeric `r* ≈ 1.585` lives only in the
Python witness / audit, downstream of the substrate→archimedean wall.

## References

- [leitner2026] `conj:qdifference-kernel-prolongation-symbol`; the super-DM /
  Berezinian scaffold `QOU.Brings.SuperDMBerezinian` (`qCubicGradedSplit`, PR #4140,
  off-main); `QOU.QBeta.OddDecayWeightParity`;
  `QOU.QBeta.BerezinianSelfAdjointCrossTerm`;
  `docs/coordination/option-e.md` (the A=3 magnitude bracket rows);
  `docs/audits/2026-08-01-a3-magnitude-super-berezinian-cross-sector.md`.
- [donagi-markman1996cubics] https://arxiv.org/abs/alg-geom/9408004 §1 (the cubic
  condition that would pin the off-blocks).
-/

noncomputable section

namespace QOU.QBeta.SuperBerezinianA3Magnitude

/-! ### Scalar model of the Berezinian even-face correction

For the leading `(1-even, 1-odd)` super-block with even diagonal block `A`, odd
diagonal block `D`, and off-diagonal (grade-reversing, even↔odd) blocks `B, C`,
the Berezinian numerator is the Schur complement `A − B·D⁻¹·C`
(`Matrix.det_fromBlocks₂₂`, packaged in `QOU.Brings.SuperDMBerezinian.berezinian`).
The **cross-sector correction** the corpus's naive block-diagonal measure drops is
the multiplicative factor `(A − t)/A` on the even (bar-even / mass / C1) face, where
`t` is the cross-term.  Its magnitude is the A=3 factor `r*` under test. -/

/-- The Berezinian **cross-term** `t = B·D⁻¹·C` over any `[CommRing R]` with unit odd block `D : Rˣ`. -/
def crossTerm {R : Type*} [CommRing R] (B C : R) (D : Rˣ) : R := B * (↑D⁻¹ : R) * C

/-- The multiplicative **even-face correction** `(A − t) · A⁻¹` over `[CommRing R]` (`A : Rˣ`). -/
def evenFaceCorrection {R : Type*} [CommRing R] (A : Rˣ) (t : R) : R := ((A : R) - t) * (↑A⁻¹ : R)

/-- **No mixing ⇒ no lift (sorry-free).** -/
theorem evenFaceCorrection_no_mixing {R : Type*} [CommRing R] (A : Rˣ) (C : R) (D : Rˣ) :
    evenFaceCorrection A (crossTerm 0 C D) = 1 := by
  simp [evenFaceCorrection, crossTerm]

/-- **A lift requires a nonzero cross-term (sorry-free).** -/
theorem evenFaceCorrection_eq_one_iff {R : Type*} [CommRing R] (A : Rˣ) (t : R) :
    evenFaceCorrection A t = 1 ↔ t = 0 := by
  unfold evenFaceCorrection
  constructor
  · intro h
    have hmul : ((A : R) - t) * (↑A⁻¹ : R) * (A : R) = 1 * (A : R) := congrArg (· * (A : R)) h
    rw [mul_assoc, A.inv_mul, mul_one, one_mul] at hmul
    linear_combination -hmul
  · intro h
    rw [h, sub_zero, A.mul_inv]

/-- **THE DECISIVE INVARIANT — the cross-term magnitude is a FREE parameter (sorry-free).** -/
theorem crossTerm_magnitude_surjective {R : Type*} [CommRing R] (A C D : Rˣ) (r : R) :
    ∃ B : R, evenFaceCorrection A (crossTerm B (C : R) D) = r := by
  refine ⟨(A : R) * (1 - r) * (D : R) * (↑C⁻¹ : R), ?_⟩
  unfold evenFaceCorrection crossTerm
  linear_combination
    (r - 1) * (A : R) * (↑A⁻¹ : R) * ((D : R) * (↑D⁻¹ : R)) * C.inv_mul +
    (r - 1) * (A : R) * (↑A⁻¹ : R) * D.mul_inv +
    r * A.mul_inv

/-- **§3b dependent target conjecture — the A=3 magnitude closes via a DERIVED off-block.**
    `@conjecture: dependent` -/
-- Ref: [donagi-markman1994] https://arxiv.org/abs/alg-geom/9408004 §1
-- Ref: [leitner2026] conj:qdifference-kernel-prolongation-symbol;
--      QOU.Brings.SuperDMBerezinian (qCubicGradedSplit); qou-jqof;
--      docs/audits/2026-08-01-a3-magnitude-super-berezinian-cross-sector.md
class A3CrossTermMagnitudeClosed {R : Type*} [CommRing R]
    (A : Rˣ) (C : R) (D : Rˣ) (B_geom κ_phys : R) : Prop where
  /-- The geometrically-derived off-block `B_geom` drives the even-face correction to `κ_phys ≠ 1`. -/
  geom_offblock_gives_magnitude :
    evenFaceCorrection A (crossTerm B_geom C D) = κ_phys ∧ κ_phys ≠ 1

/-- **What the A=3 magnitude class asserts (bean `qou-ew5q`).** For an off-block `B_geom`, the
    class holds exactly when `κ_phys` is the even-face correction of `B_geom` and the cross-term
    `B_geom · D⁻¹ · C` is non-zero. With `C` a unit this is `B_geom ≠ 0`
    (`a3CrossTermMagnitudeClosed_iff_ne_zero`). So the class carries no content beyond the
    choice of `B_geom`: the open problem is to derive that off-block, which is not stated here. -/
theorem a3CrossTermMagnitudeClosed_iff {R : Type*} [CommRing R]
    (A : Rˣ) (C : R) (D : Rˣ) (B_geom κ_phys : R) :
    A3CrossTermMagnitudeClosed A C D B_geom κ_phys ↔
      κ_phys = evenFaceCorrection A (crossTerm B_geom C D) ∧ crossTerm B_geom C D ≠ 0 := by
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨h1.symm, fun h0 => h2 ?_⟩
    rw [← h1, (evenFaceCorrection_eq_one_iff A _).mpr h0]
  · rintro ⟨h1, h2⟩
    exact ⟨h1.symm, fun h => h2 ((evenFaceCorrection_eq_one_iff A _).mp (h1 ▸ h))⟩

/-- **With a unit `C`, the class is `B_geom ≠ 0` (bean `qou-ew5q`).** -/
theorem a3CrossTermMagnitudeClosed_iff_ne_zero {R : Type*} [CommRing R]
    (A C D : Rˣ) (B_geom : R) :
    A3CrossTermMagnitudeClosed A (C : R) D B_geom
        (evenFaceCorrection A (crossTerm B_geom (C : R) D)) ↔ B_geom ≠ 0 := by
  rw [a3CrossTermMagnitudeClosed_iff]
  simp only [true_and]
  constructor
  · intro h hB; exact h (by simp [crossTerm, hB])
  · intro hB h
    apply hB
    have : B_geom * (↑D⁻¹ : R) * (C : R) * (↑C⁻¹ : R) * (D : R) = 0 := by
      unfold crossTerm at h; rw [h]; ring
    calc B_geom = B_geom * ((↑D⁻¹ : R) * (D : R)) * ((C : R) * (↑C⁻¹ : R)) := by
          rw [D.inv_mul, C.mul_inv]; ring
      _ = B_geom * (↑D⁻¹ : R) * (C : R) * (↑C⁻¹ : R) * (D : R) := by ring
      _ = 0 := this

/-! ### Inverse recovery and gauge-scale invariance of the even-face correction (`qou-6r6d`) -/

/-- **Exact left-inverse recovery of the off-block (`qou-6r6d`).** -/
theorem crossTerm_inverse_recovery {R : Type*} [CommRing R] (A : Rˣ) (B : R) (C D : Rˣ) :
    (A : R) * (1 - evenFaceCorrection A (crossTerm B (C : R) D)) * (D : R) * (↑C⁻¹ : R) = B := by
  unfold evenFaceCorrection crossTerm
  calc (A : R) * (1 - ((A : R) - B * (↑D⁻¹ : R) * (C : R)) * (↑A⁻¹ : R)) * (D : R) * (↑C⁻¹ : R)
      = ((A : R) * (D : R) * (↑C⁻¹ : R)) * (1 - (A : R) * (↑A⁻¹ : R)) +
          B * ((A : R) * (↑A⁻¹ : R)) * ((D : R) * (↑D⁻¹ : R)) * ((C : R) * (↑C⁻¹ : R)) := by ring
    _ = B := by rw [A.mul_inv, D.mul_inv, C.mul_inv]; ring

/-- **Block-rescaling invariance (`qou-6r6d`).** -/
theorem evenFaceCorrection_scale_invariant {R : Type*} [CommRing R]
    (A : Rˣ) (B C : R) (D α β : Rˣ) :
    evenFaceCorrection (α * A) (crossTerm ((α : R) * B) ((β : R) * C) (β * D)) =
      evenFaceCorrection A (crossTerm B C D) := by
  unfold evenFaceCorrection crossTerm
  simp only [Units.val_mul, mul_inv_rev]
  linear_combination
    (-B * C * (↑D⁻¹ : R) * (↑A⁻¹ : R) * ((α : R) * (↑α⁻¹ : R))) * β.mul_inv +
    (((A : R) - B * (↑D⁻¹ : R) * C) * (↑A⁻¹ : R)) * α.mul_inv

end QOU.QBeta.SuperBerezinianA3Magnitude
