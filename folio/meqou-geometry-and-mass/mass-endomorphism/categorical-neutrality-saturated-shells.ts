import { remark } from "../../schema/builders";

export default remark({
  label: "rem:categorical-neutrality-saturated-shells",
  renamedFrom: ["conj:categorical-neutrality-saturated-shells"],
  interprets: "prop:full-twist-block-support",
  title: "Reading the saturated shells as neutral under the full twist",
  lean: {
    ref: "qou:QOU.ShellNeutrality.SaturatedShellConjecture",
    validation: "not_checked",
  },
  uses: ["def:mass-identity", "prop:full-twist-block-support"],
  cites: [
    "kassel1995",
    "geckpfeiffer2000",
    "ariki1996",
    "jucys1974",
    "murphy1992",
    "mathas1999",
  ],
  tags: [
    "magic-numbers",
    "shell-closure",
    "full-twist",
    "global-section",
    "categorical-neutrality",
    "ribbon-element",
    "framing-anomaly",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/probes/full_twist_root_of_unity_probe.py",
    witness: [
      "computations/full-twist-delta-n2-verification.witness.json",
      "computations/probes/full-twist-root-of-unity-probe.witness.json",
    ],
    status: "experimental",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-01",
      body: "Conjecture to remark under the owner's relabelling rule of 2027-01-01 (an undefined statement becomes a remark marked as a reading): $\\Phi_n$ is not defined as an element of $\\mathrm{End}(A^{\\otimes n})$. Fact 2 is QOU.BraidKnot.UnitFactor.padded_comp_braiding and braiding_comp_padded. Bean qou-cj90.",
    },
    {
      kind: "status",
      date: "2026-12-31",
      body: "Exact zero-content dichotomy proved unconditionally over `ℕ`/`ℤ` in `QOU.MassTheory.Vol1ExactAlgebraicConjecturesBridge` (`magic_two_no_zero_content_partition`, `magic_ge_eight_all_have_zero_content_partitions`): `n = 2` has no zero-content partition (`2 κ([2]) = +2`, `2 κ([1,1]) = -2`), whereas every saturated magic shell `n ∈ {8, 20, 28, 50, 82, 126}` possesses an explicit verified zero-content partition (including both self-conjugate `[6,6,2,2,2,2]` and non-self-conjugate `[6,4,4,3,3]` at `n = 20`). Identifying the physical global section `Φ_n` with the zero-content eigenspace remains open.",
    },
    {
      kind: "refined-framing",
      date: "2026-12-23",
      body: "The range was every magic $n$; it is now every magic $n \\geq 8$ (owner card 2026-12-23, \"Correct both, merge when green\"). At $n = 2$ the full twist acts on the two one-dimensional blocks by $q^{2}$ and $q^{-2}$, so for generic $q$ it fixes only $\\Phi_2 = 0$.",
    },
  ],
});
