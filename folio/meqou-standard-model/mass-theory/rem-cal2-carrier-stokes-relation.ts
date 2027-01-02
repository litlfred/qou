import { remark } from "../../schema/builders";

export default remark({
  label: "rem:cal2-carrier-stokes-relation",
  title:
    "The $\\mathrm{Cal}_q$ carrier $\\mathrm{Vol}(4_1)/\\hbar_q^{2}$ and the Stokes form $\\mathrm{Vol}(4_1)\\,q/(\\ln q)^{2}$",
  interprets: "rem:calibration-inputs",
  uses: ["rem:calibration-inputs", "meqou-foundations:def:aether-parameter", "meqou-geometry-and-mass:prop:log-mass-slope-not-volume"],
  tags: ["cal-q", "muon", "stokes", "figure-eight", "bernoulli", "open-derivation"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-29",
      body: "Owner sequence 2026-11-29: the Stokes form was ruled the carrier (12:26Z), then paused (12:35Z), then reverted with option A, *\"explain relation to Stokes so we ahve na-Stokes foundation properly\"* (12:41Z). Measurements behind the revert: `/mnt/project-files/accuracy-error-sources-2026-11-29/stokes-calibration-scores.md` and `stokes-q0-shift-review.md`; `/mnt/project-files/lepton-ratio-2026-11-29/cal2-whatif/report.md`. The inequality $\\tfrac1{12} \\le F - \\hbar_q^{-2}$ and the limit $F - \\hbar_q^{-2} \\to \\tfrac1{12}$ are proved in `QOU/Observations/ConnectorStokesJacobian.lean`, together with the exact identity `inv_hbarQ_sq_eq_stokesJacobian_mul_Ahat_sq` (all sorry-free). Literature: Garoufalidis–Zagier, arxiv-2111.06645, §3.1 and §4.1. The exact identity $\\mathrm{Vol}/\\hbar_q^2 = \\mathrm{Vol}\\,q/(\\ln q)^2\\,\\widehat A(\\ln q)^2$ and the Jackson-chart reading come from the accuracy dashboard thread: `/mnt/project-files/accuracy-error-sources-2026-11-29/carrier-vs-stokes-identity.md` (checked at $q_0$ to 3e-49 at 50 dps). The one-loop test (owner card 2026-11-29: \"One PR, add one-loop result\") is `/mnt/project-files/lepton-ratio-2026-11-29/ahat-one-loop/report.md`: Kashaev coefficient checked by direct summation to N = 1600 (1.8e-9); Andersen–Kashaev data from arxiv-2208.14188 §3.1; Garoufalidis–Zagier arxiv-2111.06645 eq. as41. Scope (a): these two Z with M = -d log Z/d hbar_q. Lattice reading (owner 2026-11-29, *\"explain the Â² dressing issues. work them\"*): `hasSum_inv_pow_inv_hbarQ` and `hasSum_succ_mul_inv_pow_inv_hbarQ_sq` in the same Lean file (sorry-free) give 1/hbar_q and 1/hbar_q^2 as integer-lattice sums of the Laplace densities of 1/ln q and q/(ln q)^2.",
    },
  ],
});
