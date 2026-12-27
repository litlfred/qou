-- Refuted (owner card 2026-12-25): `r* ≈ 1.585 ≈ log₂ 3` is the convention-C value at the retired literal c₃ = 0.297 MeV; at the producer's c₃ = 0.1915 MeV (convention D, canonical borromean word) r* ≈ 2.458 (owner ruling 2026-12-22). The coincidence r* ≈ log₂ 3 is recorded as refuted; statements about the literal 0.297 below are unchanged.
/-
# The μ₃ (A=3 magnitude) target is a small residual, hypersensitive to the subtracted baseline

The Δ_λ A=3 magnitude gate is a "1.6× gap": the derived 3-body cluster `c₃ = 0.297 MeV = 0.63·μ₃`
(`BorromeanMagnitudeLift`, #4364), where the TARGET is the 3-body simplex coefficient of the
graded-subtracted residual (`AdditiveResidualSimplex`, #4320):

```
M(A) = ρ_strong(A) − ρ_grad(A),   ρ_grad(A) = ∏_{k=3}^{A} [k]_q   (graded coinvariant dim, #4300)
μ₂ = M(2) = 0                     (deuteron self-reference, DERIVED)
μ₃ = M(3) − 3·μ₂ = M(3) = ρ_strong(3) − ρ_grad(3) ≈ +0.4708.
```

`μ₃ ≈ 0.47` is a **small residual = the difference of two O(3.5) numbers** (`ρ_strong(3)≈3.81`,
`ρ_grad(3)≈3.34`). This is the same structure that made `g₂ = 1 + r` frame-flattered
(`BindingResidualAmplification`, #4319 thread): a small difference of large numbers inherits an
*amplified* sensitivity to any convention that shifts the subtracted baseline. This file machine-checks
that fragility and the sign-robustness that survives it — sign facts and an amplification inequality,
no magnitude derivation, nothing wired.

Companion probe `computations/deltalambda/mu3_target_frame_robustness_probe.py` measures the
baseline-class spread of μ₃ (1.73×, across graded / quantum / classical A-scalings) — which *exceeds*
-- Scope: `r* = μ₃/c₃ ≈ 1.585` in this file is the convention-C value on the `grouped` intra-nucleon word. At the convention-D Markov weights it is `1.549` on that word and `2.458` on the canonical `borromean` word (bean qou-cds5, witness classical-floor-and-rstar-d-band-80dps).
-- Scope (c₃): `c₃ = 0.297 MeV` in this file is the retired value on the `grouped` intra-nucleon word (convention C). The computed A=3 cluster energy on the canonical `borromean` word at convention D is `0.1915 MeV` (witness computations/deltalambda/borromean-h9-magnitude-lift.witness.json, read by computations/a3_cluster_c3.py; bean qou-cds5).
the 1.585× gap — while the signs (μ₃>0, μ₄<0) stay robust. Those numbers use measured binding energies,
so they stay in this note and in the probe. The statements below hold for every value; the Lean that
evaluated them on measured values is in fsh-guts (`retired-lean/q0-windows-main-2026-12-26/`).
-/
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Real.Basic

namespace QOU.MassTheory.Mu3BaselineFragility

variable {R : Type*} [CommRing R]

/-- The graded-subtracted residual as a function of the subtracted baseline `G`
(the strong ratio `S = ρ_strong(A)` is fixed data): `resid S G = S − G`. -/
def resid (S G : R) : R := S - G

/-- **The simplex re-expression adds no robustness.** With the deuteron self-reference forcing
`μ₂ = M(2) = 0`, the 3-body simplex coefficient `μ₃ = M3 − 3·μ₂` equals the raw A=3 residual `M3`
*exactly* — so μ₃ inherits ALL of the residual's baseline sensitivity; expanding in the simplex basis
does not stabilize the target. -/
theorem mu3_eq_M3 (M3 mu2 : R) (h : mu2 = 0) : M3 - 3 * mu2 = M3 := by
  subst h; ring

/-- **The residual moves by exactly the baseline shift** (unit absolute gain, opposite sign):
shifting `ρ_grad ↦ ρ_grad + d` moves the residual by `−d`. There is no attenuation — every bit of
baseline error passes straight into the target. -/
theorem resid_shift (S G d : R) : resid S (G + d) - resid S G = -d := by
  unfold resid; ring

/-- **Relative amplification exceeds unity when the residual is smaller than its baseline.**
If the residual `r = S − G` satisfies `0 < r < G`, then `1 < G / r`: a *relative* baseline error is
magnified by the factor `G/r > 1` in the residual. (`resid_shift` gives the absolute unit gain; this
converts it to the relative gain `G/r`.) For μ₃ this is `ρ_grad(3)/μ₃ ≈ 7`. -/
theorem residual_amplifies {r G : ℝ} (hr : 0 < r) (hrG : r < G) : 1 < G / r :=
  (one_lt_div hr).mpr hrG

/-- **When the gain exceeds a factor `k`.** With `r = S − G`, the gain `G / r` exceeds `k` exactly when
`k S < (k + 1) G`. Stated without division, over any ordered commutative ring. (For the A=3 residual the
probe values give a gain of about 7.1; that evaluation is prose.) -/
theorem gain_exceeds_iff [LinearOrder R] [IsStrictOrderedRing R] (S G k : R) :
    k * resid S G < G ↔ k * S < (k + 1) * G := by
  unfold resid
  constructor <;> intro h <;> linarith

/-- **The sign survives a change of baseline.** If the largest baseline of a class stays below `S`, the
residual is positive for every baseline of the class, although its size changes from one to the next. -/
theorem resid_pos_of_le_max [LinearOrder R] [IsStrictOrderedRing R] {S G Gmax : R}
    (hG : G ≤ Gmax) (hmax : Gmax < S) : 0 < resid S G := by
  unfold resid
  linarith

/-- Mirror statement: if the smallest baseline of a class lies above `S`, the residual is negative for
every baseline of the class. -/
theorem resid_neg_of_min_le [LinearOrder R] [IsStrictOrderedRing R] {S G Gmin : R}
    (hG : Gmin ≤ G) (hmin : S < Gmin) : resid S G < 0 := by
  unfold resid
  linarith

/-- **Framing amplification identity.** Over any commutative ring `R`, for invertible units
`Δ, μ, ρ : Rˣ`, `(Δ / μ) / (Δ / ρ) = ρ / μ`. The alarming multiplicative gap is the modest
physical miss magnified by `ρ/μ ≈ 8`. -/
theorem framing_amplification (Δ μ ρ : Rˣ) :
    (Δ / μ) / (Δ / ρ) = ρ / μ := by
  calc (Δ / μ) / (Δ / ρ)
      = (Δ * Δ⁻¹) * (ρ / μ) := by
        simp only [div_eq_mul_inv, mul_inv_rev, inv_inv, mul_comm, mul_left_comm, mul_assoc]
    _ = ρ / μ := by rw [mul_inv_cancel, one_mul]

/-- **Capstone: a small residual is fragile in size and robust in sign.** If every baseline of a class
lies between `Gmin` and `Gmax < S`, and `S < 2 Gmin`, then for each of them the residual is positive and
smaller than its baseline, so a relative baseline error is magnified. scope-(a): a structure of the
target, not a derivation of its magnitude; nothing wired. -/
theorem residual_fragile_but_sign_robust [LinearOrder R] [IsStrictOrderedRing R] {S G Gmin Gmax : R}
    (hlo : Gmin ≤ G) (hhi : G ≤ Gmax) (hmax : Gmax < S) (hsmall : S < 2 * Gmin) :
    0 < resid S G ∧ resid S G < G := by
  refine ⟨resid_pos_of_le_max hhi hmax, ?_⟩
  unfold resid
  linarith

end QOU.MassTheory.Mu3BaselineFragility
