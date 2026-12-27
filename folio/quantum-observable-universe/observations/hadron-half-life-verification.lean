import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# QOU.Archimedean.HalfLifeVerification — sensitivity of the beta-decay rate to `q`

The block compares predicted half-lives of six beta emitters with measured
ones. The comparison is a comparison with data and has no Lean: the tables of
the block carry it, and the Lean that held the measured half-lives is in
fsh-guts (`retired-lean/q0-windows-main-2026-12-26/`; owner card 2026-12-26,
"Clean all, keep comparisons as prose").

What is stated here is the part that holds in the model: the logarithmic
sensitivity of the decay rate to `q` in closed form, and the exact threshold
`q² < 9/7` below which it exceeds 40.

LaTeX label: `ex:hadron-half-life-verification`

## References

- [leitner2026] §6/hadron-half-life-verification

**Ground ring**: `ℝ` (archimedean realisation).
See `GroundRingAnnotations.lean`.
-/

namespace QOU.Archimedean.HalfLifeVerification

/- The decimal `q_substrate := 1.10997` is retired (owner card 2026-12-11, "Restate symbolic, retire windows"; copy in
   fsh-guts `retired-lean/q0-decimal-literals-2026-12-11/`). `hbarQSq` takes the substrate parameter as an argument. -/

/-- ℏ_q² = (1 − q⁻¹)² at substrate parameter `q` (≈ 0.009816 at the substrate, prose). -/
-- Ref: [leitner2026] §6/hadron-half-life-verification
noncomputable def hbarQSq (q : ℝ) : ℝ := (1 - q⁻¹) ^ 2

/-- Crossing energy `E_×(q) = ½(q − q⁻¹)`, a closed form in the substrate
    parameter `q` (owner card 2026-12-11, "Closed forms in q, decimals in
    prose"). At the substrate value `QSubstrate.q_0` it is ≈ 0.10452 (prose
    only; the decimal is not a Lean constant). -/
-- Ref: [leitner2026] §6/hadron-half-life-verification
noncomputable def E_cross (q : ℝ) : ℝ := (q - q⁻¹) / 2

/-- Crossing-count unit `μ_× = m_e / (3 E_×(q))` for an electron mass `m_e`
    (≈ 1.63 MeV at the substrate, prose). This is not the half-life
    unit μ₀ = E_0 = m_e/(q(q−1)) (owner ruling 2026-12-22). -/
-- Ref: [leitner2026] §6/hadron-half-life-verification
noncomputable def mu_cross (m_e q : ℝ) : ℝ := m_e / (3 * E_cross q)

/-- Sensitivity of the decay rate to `q`, as a closed form:
    `S(q) = (q² − 1)/(q² + 1) + 5(q² + 1)/(q² − 1)`
    (owner card 2026-12-11, "Closed forms in q, decimals in prose").
    At the substrate value `QSubstrate.q_0` it is ≈ 48.2: a 1 % shift in `q`
    changes the decay rate by about 48 % (prose only). -/
-- Ref: [leitner2026] beta-decay-from-q.witness.json
noncomputable def sensitivity (q : ℝ) : ℝ :=
  (q ^ 2 - 1) / (q ^ 2 + 1) + 5 * (q ^ 2 + 1) / (q ^ 2 - 1)

/-- The decay rate is highly sensitive to `q`: `40 < S(q)` for every
    `1 < q` with `q² < 9/7`. The threshold is exact, not measured: the second
    term exceeds 40 exactly when `q² + 1 > 8(q² − 1)`, i.e. `q² < 9/7`, and the
    first term is positive for `q > 1`. The substrate value satisfies it
    (`q_0² ≈ 1.232 < 9/7 ≈ 1.286`, prose). -/
-- Ref: [leitner2026] beta-decay-from-q.witness.json
theorem sensitivity_large (q : ℝ) (h1 : 1 < q) (h2 : q ^ 2 < 9 / 7) :
    40 < sensitivity q := by
  unfold sensitivity
  have hq2 : 1 < q ^ 2 := by nlinarith
  have hm : 0 < q ^ 2 - 1 := by linarith
  have hp : 0 < q ^ 2 + 1 := by linarith
  have ht1 : 0 < (q ^ 2 - 1) / (q ^ 2 + 1) := div_pos hm hp
  have ht2 : 40 < 5 * (q ^ 2 + 1) / (q ^ 2 - 1) := by
    rw [lt_div_iff₀ hm]; nlinarith
  linarith

end QOU.Archimedean.HalfLifeVerification
