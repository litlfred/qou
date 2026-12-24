import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:categorical-neutrality-saturated-shells",
  title:
    "Categorical neutrality of saturated shells: full-twist identity action on $\\Phi_n$ at magic $n \\geq 8$",
  lean: {
    ref: "qou:QOU.ShellNeutrality.SaturatedShellConjecture",
    validation: "not_checked",
  },
  uses: ["conj:mass-endomorphism"],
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
    "open-problem",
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
      kind: "refined-framing",
      date: "2026-12-23",
      body: "The range was every magic $n$; it is now every magic $n \\geq 8$ (owner card 2026-12-23, \"Correct both, merge when green\"). At $n = 2$ the full twist acts on the two one-dimensional blocks by $q^{2}$ and $q^{-2}$, so for generic $q$ it fixes only $\\Phi_2 = 0$.",
    },
  ],
});
