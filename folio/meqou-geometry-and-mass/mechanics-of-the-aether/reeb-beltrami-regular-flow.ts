import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:reeb-beltrami-regular-flow",
  lean: {
    ref: "qou:QOU.FluidDynamics.ReebBeltramiRegularFlow.reeb_beltrami_regular_flow",
    validation: "not_checked",
  },
  title: "The fibre-rotation field of $\\mathrm{UT}(\\Sigma_4)$ is a regular Navier--Stokes flow",
  uses: [
    "meqou-foundations:def:brings-surface",
    "thm:ns-singularity-descartes",
  ],
  cites: ["ebin-marsden1970", "etnyre-ghrist2000"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body: "Bean qou-lkfr: the two former cited inputs are proved. Items 1 and 2 on the Lie algebra and the three flows there: reeb_beltrami_regular_flow; on the manifold: Sl2Frame.fibre_rotation. Item 3 on the quotient: QOU.FluidDynamics.RightFields.quotient_flow (QuotientFlow.lean), for the functions on an open set of a normed algebra that are invariant under a set of left multiplications (smoothInv), with the derivations rightField of m ↦ m x (rightDeriv_mem: descent; rightField_comm: brackets) and the domain det > 0 from isActionDomain_pos. Item 4: QOU/Core/Sl2FrameCalculus.lean over a commutative ring, conn_isLeviCivita, conn_unique, operators_of_const, codiff_dFlat, weitzenbock, divDef_eq, divDef_eq_of_divF_eq_zero, curvF_eq. The Koszul formula and the transfer along a map of Lie algebras: MathlibExt/KoszulTransfer.lean. The identification of the smooth functions on Γ\\PSL₂(ℝ) with the invariant smooth functions on det > 0 is the definition of the quotient manifold structure and is not a Lean statement.",
    },
    {
      kind: "note",
      date: "2026-11-28",
      body:
        "**Contact-Beltrami provenance (`etnyre-ghrist2000`).** Etnyre and Ghrist (2000, Theorem 2.1 and Corollary 2.2) prove that on any oriented Riemannian $3$-manifold, non-singular rotational Beltrami fields ($\\mathrm{curl}\\,u = \\lambda u$, $\\lambda \\neq 0$) are up to smooth rescaling identical to Reeb vector fields of contact forms, and generate steady incompressible Euler solutions. Here $V/s$ satisfies $\\mathrm{curl}(V/s) = -s(V/s)$ on $(M, g_s)$ with $M = \\mathrm{UT}(\\Sigma_4)$, realising the Boothby--Wang contact Reeb field of the Bring-cone link. **Claim boundary:** Etnyre--Ghrist identifies steady Euler ($\\nu = 0$) with Reeb dynamics for a compatible metric; the viscous Navier--Stokes persistence at $\\nu > 0$ under $L_{\\mathrm{Def}}, L_H, L_B$ uses the Killing/Weitzenb\u00f6ck identities proved in `QOU.FluidDynamics.BeltramiSteadyEuler` and covers only the one-dimensional ray $\\mathbb{R}\\cdot V$, not generic initial data.",
    },
  ],
  tags: [
    "navier-stokes",
    "euler",
    "beltrami",
    "killing-field",
    "reeb",
    "descartes",
    "regularity",
  ],
});
