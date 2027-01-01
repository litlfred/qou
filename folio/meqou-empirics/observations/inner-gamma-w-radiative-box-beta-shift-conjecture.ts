import { remark } from "../../schema/builders";

/**
 * Conditional hypothesis packaging the pre-fibre Bring-Schwinger inner gamma-W radiative box
 * Delta_R^V(q_0), constituent SU(6) elastic Born axial dressing delta_RC^lambda(q_0), and
 * opposite-sign atomic electron-binding endpoint shift Delta B_e(Z). Formalised as
 * `InnerGammaWRadiativeBoxAndAtomicShiftClass` with zero global instances.
 */
export default remark({
  label: "rem:inner-gamma-w-radiative-box-beta-shift",
  renamedFrom: ["conj:inner-gamma-w-radiative-box-beta-shift"],
  title: "Reading: the inner $\\gamma W$ radiative box, the $\\mathrm{SU}(6)$ Born axial dressing and the neutral-atom binding shifts in beta decay",
  lean: {
    ref: "qou:QOU.Nuclear.InnerRadiativeBoxAndAtomicBetaShift.InnerGammaWRadiativeBoxAndAtomicShiftClass",
  },
  uses: [
    "meqou-standard-model:prop:inner-gamma-w-radiative-box-beta-shift",
    "ident:electroweak-vev-fixed-point",
    "conj:weak-axial-cabibbo-cayley",
    "conj:neutron-lifetime-weak-bridge",
    "rem:neutron-outer-radiative-dressing",
    "conj:fcc-gamow-teller-halflife-selection",
  ],
  cites: [
    "sirlin1967",
    "sirlin1978",
    "marciano-sirlin2006",
    "cirigliano-et-al2022",
    "hardy-towner2020",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/probes/inner_gamma_w_radiative_box_beta_probe.py",
    witness:
      "computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  tags: [
    "beta-decay",
    "radiative-corrections",
    "electroweak",
    "neutron-lifetime",
    "superallowed-fermi",
    "atomic-binding",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 18:23:13Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM3zGKXcaDhR2xb3mQuP3bnB), option \"Yes, the eight, one PR each\", applying the one-rule ruling of 2027-01-01. Was conj:inner-gamma-w-radiative-box-beta-shift. The bundle identifies the hadronic gamma-W structure function and chiral counterterms with model thresholds and Born terms, objects the model does not define on its own, so it is a reading (remark), not a conjecture. Its algebra is already the proposition prop:inner-gamma-w-radiative-box-beta-shift. The Lean class InnerGammaWRadiativeBoxAndAtomicShiftClass is kept as its formal shape, and the lifetime rows stay conditional on it. Old text in fsh-guts/retired-blocks/one-rule-2027-01-01-dtg4/ (31800fda80). Bean qou-nlwm. No number changes." },
    {
      kind: "status",
      date: "2026-12-08",
      body:
        "Tracked by bean qou-ac1r (parent qou-10v9, addressing qou-serz): packages the Stage-T2 hypothesis class `QOU.Nuclear.InnerRadiativeBoxAndAtomicBetaShift.InnerGammaWRadiativeBoxAndAtomicShiftClass` (`0` global instances, Plancherel `M_Z/M_W` linkage `plancherel_mz_sub_mw_and_innerBracket_scale`, cleared `Ft_rad` and `Gamma_n * Ft_rad` theorems, and constructive rational consistency witness `innerGammaWRadiativeBox_rational_consistent` at `q = 2`) and 85-dps witness `computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json`.",
    },
  ],
});
