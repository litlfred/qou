import { remark } from "../../schema/builders";

export default remark({
  label: "rem:miyazawa-mec-twostage-mb-and-cat6-pion-scales-comparison",
  title:
    "Empirical comparison: Miyazawa isovector magnetic exchange on $\\mu_p/\\mu_n$, two-stage Sweedler $M_{H_2}$ running of $\\overline{m}_b(\\overline{m}_b)$, and pion-Compton hadronic observables",
  interprets: "meqou-standard-model:thm:miyazawa-mec-twostage-mb-and-cat6-pion-scales",
  uses: [
    "meqou-standard-model:thm:miyazawa-mec-twostage-mb-and-cat6-pion-scales",
    "def:pion-exchange-magnetic-shift",
    "def:second-doublet-threshold",
    "def:pion-length-scale-maps",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: [
    "miyazawa1951",
    "ericson-weise1988",
    "pendleton-ross1981",
    "chetyrkin-kniehl-steinhauser1997",
    "pdg2024",
    "codata2022",
    "hotqcd2019",
    "chetyrkin1997-mass",
    "vermaseren-larin-vanritbergen1997",
    "dumbrajs1983",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/standard_model/miyazawa_mu_twostage_mb_and_cat6_scales_probe.py",
    witness: "computations/standard_model/miyazawa-mu-twostage-mb-and-cat6-scales.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  tags: [
    "benchmarks",
    "nucleon-magnetic-moments",
    "bottom-quark-mass",
    "nucleon-scattering",
    "proton-polarizability",
    "deconfinement",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Owner card tap by Carl 2026-12-26 22:48Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMX84hDWvZgkMZPf9N8kojSe), verbatim option \"Free integer, scan 1 to k_R\" on \"Record k_H as a free named integer instead of selected k_H = 2?\"; consequence on the card: \"The register lists k_H as a free named integer between 1 and k_R, with the no-go noted. The 1.691 TeV rung becomes one display row, not a selection.\" Basis: the preregistered K1-kH no-go of 2026-12-26, summarised in rem:second-doublet-rung-not-fixed. Wording only: no number, label or Lean statement changed. The k_H = 2 entry is one display row of the scan, not a selection. Former wording: \"at $k_H = 2$, the :refterm[selected]{#estimate-status-selected} rung, chosen against this comparison and not derived)\"." },
    { kind: "status", date: "2026-12-26", body: "Owner card tap by Carl 2026-12-26 21:09:35Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMFqZW3vDETEpLa9njbVCoe7), verbatim option \"UV hook state, flag its mass\" on \"How should the paper treat the heavy second doublet H₂?\". Basis: docs/audits/2026-12-26-h2-second-doublet.md (H₂ = the H₃(q) (2,1)-hook idempotent, Lean QOU.StandardModel.Sm36HookIdempotent row28_hook; no carrier word; k_H = 2 selected against data, as in docs/audits/2026-12-17-stage-t2-fit-audit.md). Wording only: no number, statement, label or Lean changed. The k_H = 0 endpoint is now labelled a scan point with two doublets at M_Z, outside the one-doublet electroweak sector, not claimed; the k_H = 2 rung is labelled selected against this comparison, not derived. This qualifies the \"selected = 'none'\" of the note below. Former wording: \"the pure two-doublet endpoint ($k_H = 0$: $\\overline{m}_b\" and \"$M_{H_2} \\approx 1.691\\;\\mathrm{TeV}$ at $k_H = 2$)\"." },
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "85-dps proton-pinned zero-fit comparisons (`WORK_DPS = 95`, `fitted_parameters = 0`, `selected = 'none'`) certified in `computations/standard_model/miyazawa-mu-twostage-mb-and-cat6-scales.witness.json` against CODATA 2022, PDG 2024, Nijmegen PWA, and lattice QCD.",
    },
  ],
});
