import { remark } from "../../schema/builders";

/**
 * U-spin, V-spin, and the Coleman-Glashow relation.
 *
 * The THIRD member of the eightfold-way null-result family:
 *
 *   - rem:meson-mass-splitting     GMO is an identity        -> content-FREE
 *   - rem:decuplet-equal-spacing   equal spacing is an identity -> content-FREE
 *   - rem:u-spin-coleman-glashow   CG is an identity         -> content-FREE
 *   - rem:vector-meson-nonet       mixing is UNCONSTRAINED   -> content-BEARING
 *
 * ANTI-FITTING: nothing here is fitted and nothing is wired. PDG values
 * are comparators. This block records a NEGATIVE result — the relation
 * vanishes identically for all six first-order parameters, so
 * reproducing it is evidence for no mechanism.
 *
 * One genuine difference from the other two nulls, and it is stated
 * rather than smoothed over: CG rests on a CONJUNCTION of premises
 * (isospin exact in the strong sector AND the EM self-energy a U-spin
 * scalar), and dropping the second makes the combination non-zero. So
 * it does test those two premises — just nothing beyond them.
 *
 * Also closes half of the qou-7lio "no baryon octet block" gap: the
 * octet previously appeared only as a passing paragraph inside
 * borromean-decuplet-derivation, and this gives it real content.
 *
 * Created 2026-08-15 (bean qou-7lio). The U-spin question was flagged
 * in the SM/eightfold cheat sheet as "plausibly the same null-result
 * class, worth checking rather than assuming" — checked, and it is.
 */
export default remark({
  label: "rem:u-spin-coleman-glashow",
  title: "U-spin and the Coleman–Glashow relation: a third null result",
  interprets: "prop:borromean-decuplet",
  // The ref names a DECLARATION, following rem:meson-mass-splitting and
  // rem:decuplet-equal-spacing. `cg_cannot_discriminate` is the negative
  // result: two different six-parameter breaking patterns give the same
  // (vanishing) combination, so the relation selects no mechanism.
  lean: {
    ref: "qou:QOU.EightfoldWay.ColemanGlashowIdentity.cg_cannot_discriminate",
  },
  uses: [
    "prop:borromean-decuplet",
    "rem:meson-mass-splitting",
    "rem:decuplet-equal-spacing",
  ],
  cites: ["colemanglashow1961"],
  computation: {
    engine: "python+mpmath",
    script:
      "computations/eightfold_way/eightfold_quark_nf_coleman_glashow_probe.py",
    witness:
      "computations/eightfold_way/eightfold-quark-nf-coleman-glashow.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): This is\na theorem, machine-checked in\n`QOU/EightfoldWay/ColemanGlashowIdentity.lean`: the combination" },
    {
      kind: "note",
      date: "2026-11-23",
      body: "Microscopic Borromean `V³` U-spin QED realization (`qou-8fw2`, `qou-8fl1`): `QOU/EightfoldWay/USpinColemanGlashowLambdaSigma.lean` proves over any `[Field K]` (`3 ≠ 0`, `q ≠ 0`) that on the connected Borromean `V³` adjacent-charge trace (`u = +2/3`, `d = s = -1/3`), each individual doublet splitting `p - n`, `Σ⁺ - Σ⁻`, and `Ξ⁰ - Ξ⁻` is a non-zero rational function of `q` (`borromeanV3_all_three_doublet_splittings_nonzero_at_two`) while their alternating Coleman–Glashow sum vanishes identically (`coleman_glashow_borromeanV3_connected`). Verified at 80 dps in `computations/probes/sm8w_eightfold_clasp_diquark_gmo/sm8w_eightfold_clasp_diquark_gmo_probe.py` (`sm8w-eightfold-clasp-diquark-gmo.witness.json`).",
    },
  ],
});
