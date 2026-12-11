import QOU.MassTheory.HadronicMass
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import QOU.Transcendental.MassTheory.HadronicMassData.Row3DeuteronFormula

/-!
# `row4_binding_from_skein`

One link of `QOU.Transcendental.MassTheory.HadronicMassData`:
QOU.HadronicMass — measured-value record and real-power checks (behind the cut).
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 row4_binding_from_skein
-/

open QOU.MassDerivation QOU.KnotRegistry
open QOU.KnotTheory hiding vol_figure_eight

namespace QOU.HadronicMass

/-! ## Section 1: NIST CODATA 2022 Experimental Constants

All values from the 2022 CODATA adjustment of the fundamental physical constants.
Ref: https://physics.nist.gov/cuu/Constants/
Ref: https://physics.nist.gov/cuu/pdf/wall_2022.pdf -/

/-- **Row 4 — Binding Energy**: recovers the binding anchor
    `binding_energy_QOU = 2.224 MeV` as the mass deficit
    `(m_p + m_n) − m_D`.

    NIST CODATA 2022 (derived): 2.22456637(76) MeV.
    Discrepancy vs the 4-sig-fig anchor: 0.00056637 MeV ≈ 0.567 keV.

    Honesty note (2026-06-17): `row4_binding_from_skein` is an
    **algebraic identity** — since `deuteron_topological` is *defined*
    as `m_p + m_n − binding_energy_QOU`, the statement
    `(m_p + m_n) − deuteron_topological = binding_energy_QOU` holds by
    `ring` for any value of the anchor. It does **not** compute the
    binding from the Skein polynomial; the anchor is the experimental
    deficit (see `binding_energy_QOU`). A genuine topological prediction
    of the deuteron binding remains open (Option E undershoots by
    ≈ −82.9 %).

    Ref: Manuscript Table "Terminal Resolution of Hadronic Mass", Row 4. -/
theorem row4_binding_from_skein :
    proton_topological + neutron_topological - deuteron_topological
      = binding_energy_QOU := by
  unfold deuteron_topological
  ring

/-! ### The former pair-Skein agreement bounds

`proton_pair_skein_approx` and `neutron_pair_skein_approx` bounded the pair-Skein
proton and neutron values against the CODATA masses.  They were removed (owner
decision, PR #8917): this file states no comparison with measured values.  The
lemma below, about the side hypothesis those bounds once carried, makes no
such comparison and is kept. -/

end QOU.HadronicMass
