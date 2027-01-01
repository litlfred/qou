import { conjecture } from "../../schema/builders";

/**
 * Conditional hypothesis packaging the pre-fibre Bring-Schwinger inner gamma-W radiative box
 * Delta_R^V(q_0), constituent SU(6) elastic Born axial dressing delta_RC^lambda(q_0), and
 * opposite-sign atomic electron-binding endpoint shift Delta B_e(Z). Formalised as
 * `InnerGammaWRadiativeBoxAndAtomicShiftClass` with zero global instances.
 */
export default conjecture({
  label: "conj:inner-gamma-w-radiative-box-beta-shift",
  title:
    "Bring--Schwinger Plancherel inner $\\gamma W$ radiative box, $\\mathrm{SU}(6)$ constituent Born axial dressing, and neutral-atom electron-binding boundary shifts in weak beta decay",
  lean: {
    ref: "qou:QOU.Nuclear.InnerRadiativeBoxAndAtomicBetaShift.InnerGammaWRadiativeBoxAndAtomicShiftClass",
  },
  uses: [
    "meqou-standard-model:prop:inner-gamma-w-radiative-box-beta-shift",
    "ident:electroweak-vev-fixed-point",
    "conj:weak-axial-cabibbo-cayley",
    "conj:neutron-lifetime-weak-bridge",
    "conj:neutron-outer-radiative-dressing",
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
    {
      kind: "status",
      date: "2026-12-08",
      body:
        "Tracked by bean qou-ac1r (parent qou-10v9, addressing qou-serz): packages the Stage-T2 hypothesis class `QOU.Nuclear.InnerRadiativeBoxAndAtomicBetaShift.InnerGammaWRadiativeBoxAndAtomicShiftClass` (`0` global instances, Plancherel `M_Z/M_W` linkage `plancherel_mz_sub_mw_and_innerBracket_scale`, cleared `Ft_rad` and `Gamma_n * Ft_rad` theorems, and constructive rational consistency witness `innerGammaWRadiativeBox_rational_consistent` at `q = 2`) and 85-dps witness `computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json`.",
    },
  ],
});
