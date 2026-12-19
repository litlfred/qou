import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pieri-photon-shift",
  title:
    "Multiplication by a degree-one Hecke element is a non-commutative Fourier shift (Pieri rule)",
  lean: {
    ref: "qou:QOU.Photon.photon_pieri_tensor",
    validation: "not_checked",
  },
  uses: ["lem:degree-one-braid-trivial-volume", "def:photon", "prop:wedderburn-as-noncomm-fourier"],
  cites: ["fulton1997", "kassel1995", "jimbo1986", "ram1997"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-23",
      body:
        "**Lean closed 2026-11-23.** The 2026-11-21 caveat said the containment was stated with an honest `sorry` over an " +
        "abstract `PieriInterface` that could not be proved. `pieri_one_box_shift` is now proved, sorry-free, for every " +
        "$m$ and every partition: it re-exports `QOU.SchurWeyl.SeminormalRep.pieri_support`, which derives the rule from the " +
        "seminormal branching (`compress_seminormalRep_heckeIncl`). It covers case 2 up to the restriction to " +
        "$V_\\square^{\\otimes(n+1)}$; the three-row component vanishing there is the Schur–Weyl step of the narrative proof. " +
        "Case 1 is `commute_photon_of_commute` (and `supportedOn_mul_left`). The $a = n$ case stays out of scope, as the statement says.",
    },
    {
      kind: "note",
      date: "2026-12-13",
      body:
        "**Photon-named support theorems (issue #14121).** A blind review on 2026-12-13 found that no Lean theorem named the photon, " +
        "case 1 had no support theorem, and the two-row containment was narrative only. Now: `photon_supportedOn_same_level` (case 1), " +
        "`photon_pieri_support` (case 2, $\\mu \\supset \\lambda$), `photon_pieri_twoRow` (two-row $\\mu$ is $\\lambda \\pm \\square$) and " +
        "`photon_pieri_threeRow` (the only three-row shape is $(\\lambda_1, \\lambda_2, 1)$), all for the photon `heckePhoton` built from Hecke generators. " +
        "The Schur–Weyl step is formal too: `photon_pieri_tensor` says that on $V_{1/2}^{\\otimes(n+1)}$, through Jimbo's R-matrix action, " +
        "$\\gamma\\beta_m$ acts by zero iff its $\\lambda \\pm \\square$ blocks vanish, using `JimboActionKernel.jimbo_eq_zero_iff_twoRow_blocks_vanish`.",
    },
  ],
  tags: [
    "pieri-rule",
    "non-commutative-fourier",
    "young-diagrams",
    "hecke-algebra",
    "photon",
    "raising-lowering-operator",
  ],
});
