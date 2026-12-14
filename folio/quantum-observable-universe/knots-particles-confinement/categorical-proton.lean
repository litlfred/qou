import Mathlib.Data.Real.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring


/-!
# QOU.Torsion.CategoricalProton — Proton as color-linked quark triple

The categorical proton is 𝔭 = [u, u, d]_c ⋈ L_H where u and d are unknot
strands of the Borromean braid B₃ with positive and negative crossing
orientation (`def:up-quark`); their lepton partners are T_{2,3} and its
mirror σ(T_{2,3}).

LaTeX label: `def:categorical-proton`

## References
- [leitner2026] §3/categorical-proton

**Ground ring**: `ℝ` (archimedean realisation).
Evaluates formal results at q₀ ≈ 1.1098 for comparison with
experimental data. NOT part of the formal proof chain.
See `GroundRingAnnotations.lean`.
-/

namespace QOU.Torsion

/-- The categorical proton: color-linked triple [u, u, d]_c ⋈ L_H.
    Mass = S_uu + 2·S_ud ≈ 938.272 MeV. -/
-- Ref: [leitner2026] §3/categorical-proton
structure CategoricalProton where
  /-- Pair Skein mass S_uu. -/
  skein_uu : ℝ
  /-- Pair Skein mass S_ud. -/
  skein_ud : ℝ
  /-- Mass = S_uu + 2·S_ud. -/
  mass : ℝ := skein_uu + 2 * skein_ud
  /-- Positive crossing chirality (electric charge = +1). -/
  chirality : ℤ := 1

-- ═══════════════════════════════════════════════════════════════════
-- Derived mass from the CODATA substrate parameter q₀
-- ═══════════════════════════════════════════════════════════════════

/- No decimal `q₀` here. The former `def q₀ : ℝ := 1.10998` and the lemmas that evaluated
   at it are retired (owner card 2026-12-11, "Restate symbolic, retire windows"); copies in fsh-guts `retired-lean/q0-decimal-literals-2026-12-11/`. Everything below is symbolic in `q`. -/

/-- The proton mass as a function of the substrate parameter q.
    m_𝔭(q) = S_uu(q) + 2 · S_ud(q), where the pair Skein masses
    S_uu and S_ud are determined by the Borromean volume and
    crossing energy at q. -/
noncomputable def proton_mass (q : ℝ) : ℝ :=
  let vol_borromean := 7.32772475341775
  let hbarQ := 1 - q⁻¹
  vol_borromean / hbarQ ^ 2

/-- **Closed form of `proton_mass`.** `Vol(𝓑₃)/ℏ_q² = Vol(𝓑₃) · q²/(q − 1)²` for
    `q > 1`. Symbolic in `q`; its value near `746.4` at the substrate is prose (no
    experimental value enters, and none is compared). -/
theorem proton_mass_closed_form (q : ℝ) (hq : 1 < q) :
    proton_mass q = 7.32772475341775 * q ^ 2 / (q - 1) ^ 2 := by
  unfold proton_mass
  have hq0 : q ≠ 0 := (by linarith : (0 : ℝ) < q).ne'
  have hd : q - 1 ≠ 0 := by linarith
  simp only []
  field_simp

end QOU.Torsion
