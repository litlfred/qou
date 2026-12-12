import QOU.Transcendental.MassTheory.HadronicMassData
import QOU.MassTheory.HadronicMass
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# `HadronicMassData`, step 2 of 5: `row4_binding_from_skein`

Split from `QOU.Transcendental.MassTheory.HadronicMassData` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `HadronicMassData.lean`, which holds step 1.

Archimedean step: T3 row4_binding_from_skein
-/

open QOU.MassDerivation QOU.KnotRegistry
open QOU.KnotTheory hiding vol_figure_eight
namespace QOU.HadronicMass

/-! ### Row 4: Binding Energy — Δ Skein Polynomial -/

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

end QOU.HadronicMass
