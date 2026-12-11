import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:gauge-coupling-uniqueness",
  title:
    "Uniqueness of the scalar gauge coupling on $A \\otimes A$",
  lean: {
    ref: "qou:QOU.Archimedean.gauge_coupling_uniqueness_two_strand",
    validation: "leanok",
  },
  uses: ["thm:em-spectral-completeness"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "The statement now names the two hypotheses its proof uses (result-completeness standing rule 2): the coupling vanishes on the symmetric summand e_+ E, and tr_tau(e_-) is a unit of R. lean.ref is `gauge_coupling_uniqueness_two_strand`, on the coordinates of the rank-two free module given by thm:em-spectral-completeness; it proves the form phi = lambda * tr_tau(e_-) * e_- and the uniqueness of lambda." },
  ],
  tags: [
    "uniqueness",
    "gauge-coupling",
    "singlet",
    "central-idempotent",
    "no-other-alpha",
  ],
  computation: {
    engine: "sympy",
    script: "computations/probes/gauge_coupling_uniqueness_probe.py",
    witness: "computations/probes/gauge-coupling-uniqueness-probe.witness.json",
    status: "verified",
  },
});
