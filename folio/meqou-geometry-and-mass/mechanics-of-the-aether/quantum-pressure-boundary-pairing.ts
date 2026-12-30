import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-pressure-boundary-pairing",
  title: "The boundary pairing of the quantum pressure on a network",
  lean: {
    ref: "qou:QOU.Information.BoundaryPairing.boundary_pairing_every_item",
    validation: "not_checked",
  },
  uses: [
    "def:quantum-pressure",
    "meqou-foundations:def:categorical-q-ext-deriv",
    "meqou-foundations:def:frobenius-pairing",
    "meqou-foundations:prop:kron-reduction",
    "prop:discrete-quantum-pressure",
  ],
  cites: ["curtis-ingerman-morrow1998", "dorfler-bullo2013", "yekutieli2015"],
  tags: ["quantum-pressure", "boundary", "frobenius", "kron-reduction", "electrical-network", "dirichlet-to-neumann"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Information.BoundaryPairing.boundary_pairing_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21237." },
    { kind: "note", date: "2026-12-14", body: "Relocated from the block prose by the jargon/voice drain (2026-12-14): (Yekutieli; `MathlibExt/NonAbelianStokes.lean`); gauge- and basepoint-invariance: `classFun_gaugeHol_closed`; not determined by face holonomies: `perm3_fixCount_product_not_determined`." },
    {
      kind: "note",
      date: "2026-12-07",
      body:
        "Owner card 2026-12-07 (thread \"Construct the quantum pressure boundary pairing\"): " +
        "construct the pairing that `QOU.Information.boundaryPressure` took as a parameter. " +
        "All parts are proved sorry-free in `QOU/Information/BoundaryPairing.lean`: " +
        "(a) `dq_eq_smul`, `boundaryPairing_eq_reweighted`, `boundaryPairing_classical`; " +
        "(b) `crossing_eq_flux_add_flux`; (c) `green_doubled`; " +
        "(d) `terminal_response`, `terminal_pairing` (identities among corner blocks in any ring), " +
        "`energy_eq_terminal_flux`; (e) `energy_eq_madelung`; (f) `covCobound_one`, " +
        "`wilson_eq_curvature_product`, `trace_wilson`; order: `boundaryPairing_nonneg`, `boundaryPairing_le_classical`; " +
        "Gaussian boundary action: `action_eq_interior_add_dtn` (ring with involution). " +
        "Ring-first (2026-12-11): charges in an R-algebra with a bilinear `Pairing`, no Module or Matrix. " +
        "Axioms: propext, Classical.choice, Quot.sound.",
    },
  ],
});
