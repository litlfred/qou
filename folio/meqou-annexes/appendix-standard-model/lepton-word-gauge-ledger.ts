import { remark } from "../../schema/builders";

/**
 * Owner ruling 2026-11-29 (PR #10328): the tau is the T(2,6) link class, and
 * the gauge quantum numbers live on the module and the strand slots, not on
 * the lepton word. Prose only; no number moves. Evidence:
 * /mnt/project-files/lepton-ratio-2026-11-29/tau-options/report-E.md.
 */
export default remark({
  label: "rem:lepton-word-gauge-ledger",
  title: "Gauge content of a charged-lepton word",
  interprets: "prop:neutral-lepton-fixes-charges",
  uses: [
    "prop:neutral-lepton-fixes-charges",
    "meqou-foundations:prop:split-bundle-levi-sign-involution",
    "meqou-standard-model:def:coulomb-charge",
    "meqou-geometry-and-mass:def:mass-identity",
    "meqou-standard-model:def:electron-knot",
    "meqou-standard-model:def:antiparticle-mass-readout",
  ],
  tags: ["appendix", "standard-model", "lepton", "generation", "linking-number"],
  computation: {
    engine: "python+mpmath",
    script:
      "computations/standard_model/ntable_neutral_lepton_ew_probe.py",
    witness:
      "computations/standard_model/ntable-neutral-lepton-ew.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  authorNotes: [
    { kind: "note", date: "2027-01-01", body: "Owner card tap 2027-01-01 18:16Z, \"Yes, add the note and open the PR\". M(tau) now carries the division by one loop value [2] per component of def:mass-identity (it was the undivided form, 4 at q = 1); the page says the trace mass is not the measured tau mass." },
    { kind: "status", date: "2026-12-25", body: "Hypercharge convention (owner card 2026-12-25, \"Q = T₃ + Y everywhere\"; docs/audits/2026-12-25-hypercharge-pdg-convention.md). Fixed the typo 'Q = T_3 + Y/6' to 'Q = T_3 + Y'." },
    { kind: "note", date: "2026-12-09", body: "Relocated from reader prose during Tranche 12 voice drain (qou-6dtd): Lean declaration for bar-image antiparticle mass: `QOU.StandardModel.AntiparticleCPImageMass.massCP_eq_bar`." },
    {
      kind: "status",
      date: "2026-11-29",
      body:
        "Owner ruling 2026-11-29 (PR #10328, bean qou-dsmi): tau is the T(2,6) " +
        "Markov class; options A and D of report E adopted as prose. The " +
        "neutrino-flavour question (option F) stays open.",
    },
    {
      kind: "note",
      date: "2026-12-01",
      body:
        "SL(2,Z) connector test (F18e #10683; audit docs/audits/2026-12-01-mtower-f18e-sl2z-connector-test.md; " +
        "Lean computations/probes/mtower/f18e_sl2z_connector.lean): the connectors of the two T(2,6) words " +
        "differ (K5 e^-1 trace 5, K7 e^-1 = sigma0^4 parabolic), but the test is not Markov-invariant and selects " +
        "nothing under the current rulings. Owner card answer 2026-12-01: \"No, keep link class (Rec.)\"; " +
        "tau stays the T(2,6) class. Statement unchanged.",
    },
  ],
});
