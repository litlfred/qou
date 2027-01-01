import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:chain-cumulants-no-surface-term",
  title: "The cumulants of a chain of crossings have no surface term",
  lean: { ref: "qou:QOU.Nuclear.TransferMatrixNoSurfaceTerm.cumulantSum_affine" },
  proofs: ["prf:chain-cumulants-no-surface-term"],
  uses: ["prop:binding-per-nucleon-single-maximum"],
  cites: ["jones1983"],
  tags: ["temperley-lieb", "markov-trace", "cumulants", "surface-energy"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-v1a8, braids and chains cluster). Lean, sorry-free: `TransferMatrixNoSurfaceTerm.cumulantSum_affine` (the statement; for n + 1 at least the integer part of R/2), `cumulantSum_second_diff_eq_zero` and `affine_seq_no_nonaffine_term` (the reading). The steps are in `QOU.Observations`: `QCltMarkovCumulantSlopeSharp.kap_affine_sharp`, `M_eq_zero_of_count_one`, `cum_eq_zero_of_wide`, `kap_four_not_affine`, and `QCltMarkovCumulantsAllOrders.cum_M_eq_zero`, `Kap_eq_kap`. Lean compares neighbouring n and does not state the form with W_r(s). `TransferMatrixNoSurfaceTermReal` and its submodules have the version with real limits and the power 2/3 (`cumulantSum_no_surface_term`)." },
  ],
});
