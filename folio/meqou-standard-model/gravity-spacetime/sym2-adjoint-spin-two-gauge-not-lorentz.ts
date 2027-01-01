import { remark } from "../../schema/builders";

/**
 * Scope remark for prop:sym2-adjoint-traceless-spin-two: the spin-2 summand
 * of Sym²(V₁) is spin for the gauge group Aut⊗(τ) ≅ SU(2), not for a
 * rotation or Lorentz group of spacetime. This is why the result is not
 * stated as a proposition about gravity. The remark carries no mathematics
 * of its own; the result and its Lean reference live in the proposition.
 */
export default remark({
  label: "rem:sym2-adjoint-spin-two-gauge-not-lorentz",
  title:
    "The spin-$2$ summand of $\\mathrm{Sym}^2(V_1)$ is gauge spin, not spacetime spin",
  interprets: "meqou-geometry-and-mass:prop:sl2-adjoint-symmetric-square-decomposition",
  uses: [
    "meqou-geometry-and-mass:prop:sl2-adjoint-symmetric-square-decomposition",
    "meqou-foundations:thm:su2-emergence",
    "meqou-foundations:prop:spin-labels",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-20",
      body:
        "The absence claim (no proved statement identifies $\\mathrm{Aut}^{\\otimes}(\\tau)$ with a spacetime rotation or Lorentz group) was checked by grepping the paper's `.md` blocks for rotation, Lorentz and $\\mathrm{SO}(3,1)$; the only hit relating spatial $\\mathfrak{so}(3)$ to the adjoint is the prose `sec:archimedean-preamble`.",
    },
    {
      kind: "status",
      date: "2026-12-30",
      body: "Wave-20 General Tower Pillar T12 integration (PR #22141, GeneralTowerSeeleyDeWittSpectralActionAndConformalAnomalyBridge; top-down exhaustion across D = 2..8, 135/130-dps dual-engine witness, 2.82e-131 parity across 41 invariants, fake_retirements = 0): proves marginal conformal-anomaly coefficient iff Even D, dimensionless a_4 iff D = 4 (d = 3), unique D = 4 vanishing of both Dirac R^2 scalaron and conformal-scalar R^2, and honest quarantine of a_0/a_2.",
    },
  ],
  tags: ["spin", "gauge-group", "graviton", "symmetric-square", "scope"],
});
