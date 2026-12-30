import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:electron-anomalous-moment-sum-rule",
  title: "The Compton sum-rule integral for the electron's anomalous moment equals one",
  lean: { ref: "qou:QOU.StandardModel.AnomalousMomentSumRule.kappa_of_sum_rule" },
  uses: ["def:photon"],
  cites: ["pascalutsa2004", "gerasimov1966", "drellhearn1966", "schwinger1948", "eides2001"],
  tags: ["electron", "anomalous-moment", "compton-scattering", "sum-rule", "lamb-shift", "ring-first", "key-result"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-15",
      body: "Owner card 2026-12-15 (\"Open PR, add a proposition block\", thread \"Derive the anomalous moment α/2π\"). Lean, ring-first: `QOU.StandardModel.AnomalousMomentSumRule.cleared_antiderivative` (item 1), `kappa_of_sum_rule` and `lamb_constant_of_kappa` (item 3). Archimedean chain, one statement per module: `QOU.Transcendental.StandardModel.AnomalousMomentIntegral.improper_integral_eq_one` (item 2), with `AnomalousMomentIntegral/{Deriv,FTC,LogAtTop,FAtTop,LogRemainder,FAtZero}`. Sorry-free; axioms propext, Classical.choice, Quot.sound. Preregistered probe `computations/probes/anomalous_moment_dgdh/`: stage 1 exact (I = 1, C = 3/8), stage 2 re-derives the cross section of item 2 from the tree Compton graphs symbolically in x. Cited inputs: the derivative GDH sum rule (low-energy theorem plus unsubtracted dispersion relation). Named hypothesis: the photon vertex of def:photon acts on the electron as the tree Compton vertex with charge e and Dirac moment g = 2 (vertex weight 1: LambVertexWeight; g = 2: PR #14740). Follow-up: the polarised squared amplitude as a Cl(1,3) trace identity in Lean (CliffordTraces), then the angular integral as one archimedean step.",
    },
  ],
});
