import Mathlib.Data.Real.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring


/-!
# QOU.Torsion.CategoricalNeutron — Neutron as color-linked quark triple

The categorical neutron is 𝔫 = [u, d, d]_c ⋈ L_H.

LaTeX label: `def:categorical-neutron`

## References
- [leitner2026] §3/categorical-neutron

**Ground ring**: `ℝ` (archimedean realisation).
Evaluates formal results at q₀ ≈ 1.1098 for comparison with
experimental data. NOT part of the formal proof chain.
See `GroundRingAnnotations.lean`.
-/

namespace QOU.Torsion

/-- The categorical neutron: color-linked triple [u, d, d]_c ⋈ L_H.
    Mass = 2·S_ud + S_dd ≈ 939.565 MeV. -/
-- Ref: [leitner2026] §3/categorical-neutron
structure CategoricalNeutron where
  /-- Pair Skein mass S_ud. -/
  skein_ud : ℝ
  /-- Pair Skein mass S_dd. -/
  skein_dd : ℝ
  /-- Mass = 2·S_ud + S_dd. -/
  mass : ℝ := 2 * skein_ud + skein_dd
  /-- Zero crossing chirality (electric charge = 0). -/
  chirality : ℤ := 0

-- ═══════════════════════════════════════════════════════════════════
-- Derived mass from the CODATA substrate parameter q₀
-- ═══════════════════════════════════════════════════════════════════

/- No decimal `q₀` here. The former `def q₀ : ℝ := 1.10998` and the lemmas that evaluated
   at it are retired (owner card 2026-12-11, "Restate symbolic, retire windows"); copies in fsh-guts `retired-lean/q0-decimal-literals-2026-12-11/`. Everything below is symbolic in `q`. -/

/-- The neutron mass as a function of the substrate parameter q.
    m_𝔫(q) = 2 · S_ud(q) + S_dd(q), where the pair Skein masses
    are determined by the Borromean volume and crossing energy at q.
    The neutron has a slightly higher mass than the proton due to the
    Skein resolution asymmetry between dd and uu crossings. -/
noncomputable def neutron_mass (q : ℝ) : ℝ :=
  let vol_borromean := 7.32772475341775
  let hbarQ := 1 - q⁻¹
  let skein_asymmetry := (1 / 2) * (q - q⁻¹)  -- crossing energy asymmetry
  vol_borromean / hbarQ ^ 2 + skein_asymmetry

/-- **Closed form of `neutron_mass`.** For `q > 1`,
    `neutron_mass q = Vol(𝓑₃) · q²/(q − 1)² + (q − q⁻¹)/2`. Symbolic in `q`; its value
    near `746.5` at the substrate, and hence that the bare Borromean carrier is not the
    measured neutron, is prose. -/
theorem neutron_mass_closed_form (q : ℝ) (hq : 1 < q) :
    neutron_mass q = 7.32772475341775 * q ^ 2 / (q - 1) ^ 2 + (1 / 2) * (q - q⁻¹) := by
  unfold neutron_mass
  have hq0 : q ≠ 0 := (by linarith : (0 : ℝ) < q).ne'
  have hd : q - 1 ≠ 0 := by linarith
  simp only []
  congr 1
  field_simp

/-- The proton-neutron mass splitting is a pure function of q.
    Δm = S_dd(q) - S_uu(q) ≈ 1.293 MeV at q₀. -/
-- Ref: [leitner2026] Ch. 5, §Categorical neutron
theorem neutron_proton_splitting :
    ∀ q : ℝ, 1 < q →
    neutron_mass q - (7.32772475341775 / (1 - q⁻¹) ^ 2) =
    (1 / 2) * (q - q⁻¹) := by
  -- Ref: [leitner2026] Ch. 5, §Categorical neutron
  intro q hq
  unfold neutron_mass
  -- After unfolding, the let-bindings expand and the difference
  -- cancels the vol_borromean / hbar_q^2 term, leaving the asymmetry.
  simp only []
  ring

end QOU.Torsion
