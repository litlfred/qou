import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-ladder-massive-kenyon-chain",
  lean: { ref: "qou:QOU.MassTheory.MTower.MassiveKenyonChain.coupling_sq_eq_tan_sq" },
  title: "The colour ladder is a massive one-dimensional Kenyon chain",
  uses: ["rem:colour-tower-ladder", "def:electrical-network", "prop:kron-reduction"],
  cites: ["kenyon2002", "boutillier-detiliere-raschel2017"],
  proofs: ["prf:colour-ladder-massive-kenyon-chain"],
  tags: ["jones-wenzl", "electrical-network", "kenyon", "isoradial", "massive-laplacian", "hyperbolic-geometry"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-11-30",
      body:
        "Owner 2026-11-30 (relayed by the M_tower lead): \"put the massive chain result in the paper with lean\". Front F3c, H3 (epic qou-mfx2). Lean, sorry-free, standard axioms only: `QOU/MassTheory/MTower/MassiveKenyonChain.lean` and its §7c evaluation layer `MassiveKenyonChainReal.lean` (G1 `mass_sq`, `green_row_off`, `casoratian`, `green_row_diag`, `green_infinite_centre`, `green_infinite_tail`, `mass_sq_sinh`, `qIntBal_sinh`; G2 `qIntBal_Qform`, `one_sub_cos`, `one_add_cos`, `tan_sq_half`, `coupling_sq_eq_tan_sq`, `diag_eq_sin_sq`; rates `coupling_sq_rate`, `diag_rate`, `cos_rate`, `coupling_rate_bound`, `diag_rate_bound`; G3 `fan_kron_not_ladder`). Probes: `computations/probes/mtower/f3c_h3_massive_chain_probe.py` (Green function to 1.7e-69, angles to 5e-71 at q0), `f3c_hyperbolic_angles_probe.py` (PR #10533), `f3c_strip_kron_probe.py` (PR #10530, strip residual 0.646 at N = 12, numerical only). Open: a critical planar graph whose Kron reduction is this chain.",
    },
    {
      kind: "status",
      date: "2026-11-30",
      body:
        "Open flag as a work item: the critical (massless) isoradial planar graph whose Kron reduction gives the massive chain, bean qou-mx0b (parent qou-mfx2).",
    },
  ],
});
