import QOU.Transcendental.Core.CategoricalHamiltonianLegendreReal.BraidWorldlineMassShellOfBoostEquiv
import QOU.Core.CategoricalHamiltonianLegendre
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Relativistic Worldline Legendre Derivation of `E = m_in c_q²` on the Causal Cone

Archimedean worldline calculus companion to `QOU.Core.CategoricalHamiltonianLegendre`
(`prop:mass-energy`, [leitner2026] Ch. 2 & Ch. 20), establishing over `ℝ` (`1 < q`, `|v| < c_q`):
- `worldlineLagrangian_hasDerivAt_momentum`: exact conjugate momentum `p = ∂L/∂v`;
- `worldlineLagrangian_newtonian_kinetic_identity`: Newtonian kinetic limit recovery;
- `worldlineEnergy_eq`, `worldlineEnergy_lorentz_gamma`, & `worldlineEnergy_rest`:
  Legendre energy `E(v) = m_in c_q² / √(1 - v² / c_q²)` and rest energy `E(0) = m_in c_q² = m_in / (q - 1)²`;
- `worldline_mass_shell_identity`: relativistic dispersion `E(v)² - p(v)² c_q² = (m_in c_q²)²`;
- `braidRestEnergy_eq_holonomyMass_div_sq` & `braidWorldline_mass_shell`: the braid-class
  corollaries, with inertial mass defined as holonomy mass (`braidInertialMass`).

This file is split into a chain under `CategoricalHamiltonianLegendreReal/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; it is the chain end.
Names and namespaces are unchanged.

-/
