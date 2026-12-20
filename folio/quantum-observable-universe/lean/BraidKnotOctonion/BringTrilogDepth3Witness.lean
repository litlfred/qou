import MathlibExt.Polylogarithm
import BraidKnotOctonion.Cl3Zeta5OrbitSum
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.BigOperators.Intervals

/-!
# QOU.BraidKnot.BringTrilogDepth3Witness — conjectural class (§3b), content-bearing

**§3b class axiomatisation** for content block
[`conj:bring-trilog-depth-3-witness`](../../../quantum-observable-universe/mass-theory/bring-trilog-depth-3-witness.md):
*Bring trilog at $\zeta_5$ as depth-3 grouplike value (50-digit
functional-equation cross-validated witness).*

The class carries the conjecture's actual content:

* the four archimedean components of
  $\tau_{\mathrm{arch}}(\mathrm{Li}_3^q(\zeta_5^k))
  = \mathrm{Cl}_3(2\pi k/5) + i\,S_3(2\pi k/5)$ for the two
  $\mathbb{Q}$-independent orbit representatives $k = 1, 2$
  (Clausen `Cl₃` is even and $2\pi$-periodic, so $k = 4, 3$ repeat them);
* the **K = 5 distribution relation, real part** — the 50-dps
  cross-validated falsifiable content
  (`bring-trilog-zeta5-depth-3.witness.json`, residual $5.5\times10^{-51}$):
  $2\,(\mathrm{Cl}_3(2\pi/5) + \mathrm{Cl}_3(4\pi/5))
  = (5^{-2} - 1)\,\zeta(3) = -(24/25)\,\zeta(3)$, tied to the PROVED
  arithmetic core `Cl3Zeta5OrbitSum.orbit_sum_identity` via
  `cl3OrbitSumPredicted`;
* the witness-pinned **sign non-degeneracies**
  ($\mathrm{Cl}_3(2\pi/5) \approx +0.18937 > 0$,
  $S_3(2\pi/5) \approx +0.99220 > 0$) that make the depth-3 value
  genuinely nontrivial (rule out the zero realisation).

Conditional consequences are derived below (`pair_sum_eq`,
`cl3_4pi5_neg`, `cl3_4pi5_lt_neg_cl3_2pi5`, `twenty_five_mul_pair_sum`,
`norm_sq_2pi5_pos`): the pair sum is $-(12/25)\,\zeta(3)$ — half the full
4-term orbit sum, since each Clausen value appears twice in the orbit —
and $\mathrm{Cl}_3(4\pi/5) < -\mathrm{Cl}_3(2\pi/5) < 0$.

No global instance is provided — the absent instance is the **open
conjecture** per §3b-tax (that the q-side depth-3 grouplike exists and
archimedean-realises to these components), NOT a missing proof.

History (bean 5e79 / T1): full de-abstraction record in
`docs/coordination/s5-so3-keystone.md`.
-/

namespace QOU.BraidKnot

open Polylogarithm

/-- **Bring trilog at $\zeta_5$ as depth-3 grouplike value** — §3b conjecture
    class carrying the archimedean components and the K = 5 distribution
    relation (50-dps cross-validated witness).

    Conjectural class — see
    [`conj:bring-trilog-depth-3-witness`](../../../quantum-observable-universe/mass-theory/bring-trilog-depth-3-witness.md). -/
class BringTrilogDepth3Witness where
  -- Witness: computations/bring-trilog-zeta5-depth-3.witness.json
  /-- $\zeta(3)$ (carried; no Mathlib closed form). -/
  zeta3 : ℝ
  /-- $\zeta(3) > 0$ (archimedean input; $\zeta(3) \approx 1.20206$). -/
  zeta3_pos : 0 < zeta3
  /-- $\mathrm{Cl}_3(2\pi/5) = \mathrm{Re}\,\mathrm{Li}_3(\zeta_5)$. -/
  cl3_2pi5 : ℝ
  /-- $S_3(2\pi/5) = \mathrm{Im}\,\mathrm{Li}_3(\zeta_5)$. -/
  s3_2pi5 : ℝ
  /-- $\mathrm{Cl}_3(4\pi/5) = \mathrm{Re}\,\mathrm{Li}_3(\zeta_5^2)$. -/
  cl3_4pi5 : ℝ
  /-- $S_3(4\pi/5) = \mathrm{Im}\,\mathrm{Li}_3(\zeta_5^2)$. -/
  s3_4pi5 : ℝ
  /-- **K = 5 distribution relation, real part** (the falsifiable,
      50-dps cross-validated content): the full 4-term orbit sum
      $\sum_{k=1}^{4} \mathrm{Cl}_3(2\pi k/5)
      = 2(\mathrm{Cl}_3(2\pi/5) + \mathrm{Cl}_3(4\pi/5))$ equals the
      proved closed form $-(24/25)\,\zeta(3)$
      (`Cl3Zeta5OrbitSum.orbit_sum_identity`). -/
  orbit_sum_real : 2 * (cl3_2pi5 + cl3_4pi5) = cl3OrbitSumPredicted 5 zeta3
  /-- Witness-pinned non-degeneracy: $\mathrm{Cl}_3(2\pi/5) > 0$
      ($\approx 0.18937$). -/
  cl3_2pi5_pos : 0 < cl3_2pi5
  /-- Witness-pinned non-degeneracy: $S_3(2\pi/5) > 0$
      ($\approx 0.99220$) — the imaginary (depth-partner) component is
      genuinely present. -/
  s3_2pi5_pos : 0 < s3_2pi5

namespace BringTrilogDepth3Witness

variable [W : BringTrilogDepth3Witness]

/-- **The orbit-PAIR sum:**
    $\mathrm{Cl}_3(2\pi/5) + \mathrm{Cl}_3(4\pi/5) = -(12/25)\,\zeta(3)$
    — half the full 4-term sum (each Clausen value appears twice in the
    orbit, since `Cl₃` is even and $2\pi$-periodic). -/
theorem pair_sum_eq :
    W.cl3_2pi5 + W.cl3_4pi5 = -(12 / 25) * W.zeta3 := by
  have h := W.orbit_sum_real
  rw [Cl3Zeta5OrbitSum.orbit_sum_identity] at h
  linarith

/-- **Sign of the second orbit representative: $\mathrm{Cl}_3(4\pi/5) < 0$**
    ($\approx -0.76636$): the pair sum is strictly negative
    (`zeta3_pos`) while $\mathrm{Cl}_3(2\pi/5) > 0$. -/
theorem cl3_4pi5_neg : W.cl3_4pi5 < 0 := by
  have hp := pair_sum_eq (W := W)
  have h3 := W.zeta3_pos
  have h1 := W.cl3_2pi5_pos
  nlinarith

/-- **Magnitude dominance of the second orbit representative:**
    $\mathrm{Cl}_3(4\pi/5) < -\mathrm{Cl}_3(2\pi/5)$, because the orbit-pair
    sum $-(12/25)\,\zeta(3)$ is strictly negative. -/
theorem cl3_4pi5_lt_neg_cl3_2pi5 : W.cl3_4pi5 < -W.cl3_2pi5 := by
  have hp := pair_sum_eq (W := W)
  have h3 := W.zeta3_pos
  linarith

/-- **Cleared-denominator integer relation for the orbit-pair sum:**
    $25\,(\mathrm{Cl}_3(2\pi/5) + \mathrm{Cl}_3(4\pi/5)) = -12\,\zeta(3)$. -/
theorem twenty_five_mul_pair_sum :
    25 * (W.cl3_2pi5 + W.cl3_4pi5) = -12 * W.zeta3 := by
  have hp := pair_sum_eq (W := W)
  linarith

/-- **Non-vanishing Euclidean norm squared of $\mathrm{Li}_3(\zeta_5)$:**
    $\mathrm{Cl}_3(2\pi/5)^2 + S_3(2\pi/5)^2 > 0$, exercising both real
    and imaginary positivity witnesses (`cl3_2pi5_pos`, `s3_2pi5_pos`). -/
theorem norm_sq_2pi5_pos :
    0 < W.cl3_2pi5 ^ 2 + W.s3_2pi5 ^ 2 := by
  have h1 := W.cl3_2pi5_pos
  have h2 := W.s3_2pi5_pos
  nlinarith

end BringTrilogDepth3Witness

-- The conjecture itself: the q-side depth-3 grouplike $\mathrm{Li}_3^q(\zeta_5)$
-- exists in $G^{(3)}(\mathcal{H}_q) \setminus G^{(2)}$ and archimedean-realises
-- to these components.  Per AGENTS.md §3b-cond we provide NO global instance.
-- Ref: [leitner2026] quantum-observable-universe/mass-theory/bring-trilog-depth-3-witness.ts

/-! ### The orbit-sum relation as a typed predicate

The class carries `ζ(3)` and the Clausen values as free fields, so an
instance picks its own numbers. `Cl3OrbitSumIs cl3 zeta3 N c` is the
relation itself, over a commutative ring with the period symbols as arguments (the
transcendental boundary convention of `MathlibExt.Polylogarithm`, ring-first). The
statement on the analytic objects, `clausenCos3` and `ζ(3)`, is
`BringTrilogDepth3Statement` in
`QOU.Transcendental.BraidsAndKnots.Cl3Zeta5PslqIndependence`. The predicate
holds at `N = 1, c = 0` for every input and fails at `N = 1, c = 1`
whenever `zeta3 ≠ 0`. -/

/-- `Σ_{k=1}^{N-1} cl3 N k = c · zeta3`, where `cl3 N k` stands for `Cl₃(2πk/N)`. -/
def Cl3OrbitSumIs {K : Type*} [CommRing K] (cl3 : ℕ → ℕ → K) (zeta3 : K) (N : ℕ) (c : K) :
    Prop :=
  ∑ k ∈ Finset.Ico 1 N, cl3 N k = c * zeta3

/-- Non-vacuity, holding side: the empty orbit. -/
theorem cl3OrbitSumIs_one_zero {K : Type*} [CommRing K] (cl3 : ℕ → ℕ → K) (zeta3 : K) :
    Cl3OrbitSumIs cl3 zeta3 1 0 := by
  simp [Cl3OrbitSumIs]

/-- Non-vacuity, failing side: with `zeta3 ≠ 0` the empty orbit is not `1 · zeta3`. -/
theorem not_cl3OrbitSumIs_one_one {K : Type*} [CommRing K] (cl3 : ℕ → ℕ → K) {zeta3 : K}
    (hz : zeta3 ≠ 0) : ¬ Cl3OrbitSumIs cl3 zeta3 1 1 := by
  intro h
  simp only [Cl3OrbitSumIs, Finset.Ico_self, Finset.sum_empty, one_mul] at h
  exact hz h.symm

end QOU.BraidKnot
