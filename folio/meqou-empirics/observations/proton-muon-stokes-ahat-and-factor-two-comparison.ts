import { remark } from "../../schema/builders";

/** Comparison split out of prop:proton-muon-stokes-ahat-and-factor-two (restale fix f1,
 * 2026-12-18): measured values and the fitted offset 12 stay out of the result. */
export default remark({
  label: "rem:proton-muon-stokes-ahat-and-factor-two-comparison",
  title:
    "Comparison with measurement for the $\\widehat{A}$-genus carrier, Plancherel and factor-$2$ identities (fitted offset $12$)",
  interprets: "meqou-standard-model:prop:proton-muon-stokes-ahat-and-factor-two",
  uses: [
    "meqou-standard-model:prop:proton-muon-stokes-ahat-and-factor-two",
    "meqou-standard-model:thm:proton-twelve-koszul-augmentation-and-cusp-neutrality",
    "meqou-standard-model:rem:proton-muon-subtraction-offset-twelve-instance",
    "rem:proton-twelve-koszul-augmentation-and-cusp-neutrality-comparison",
    "meqou-standard-model:rem:calibration-inputs",
    "meqou-standard-model:rem:vol41-from-connector",
  ],
  cites: [
    "codata2022",
    "ame2020",
    "andersen-kashaev2014",
    "dimofte-garoufalidis-2013",
    "pandey-wong-2023",
    "arxiv-2208.14188v2",
  ],
  computation: {
    engine: "python",
    script:
      "computations/probes/proton_muon_stokes_carrier_and_counterterm_probe.py",
    witness:
      "computations/probes/proton-muon-stokes-carrier-and-counterterm-probe.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  tags: ["mass-theory", "muon", "proton", "comparison", "fitted-offset"],
});
