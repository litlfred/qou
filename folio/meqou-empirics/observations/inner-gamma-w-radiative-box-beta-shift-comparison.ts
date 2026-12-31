import { remark } from "../../schema/builders";

export default remark({
  label: "rem:inner-gamma-w-radiative-box-beta-shift-comparison",
  title:
    "Zero-fit inner $\\gamma W$ radiative box, $\\mathrm{SU}(6)$ Born axial dressing, variational Thomas--Fermi atomic electron-binding boundary shifts, and conditional comparison against free-neutron $\\tau_n$ and superallowed $0^+ \\to 0^+$ $\\mathcal{F}t$",
  interprets: "meqou-standard-model:prop:inner-gamma-w-radiative-box-beta-shift",
  uses: [
    "meqou-standard-model:prop:inner-gamma-w-radiative-box-beta-shift",
    "meqou-standard-model:prop:fcc-gamow-teller-selection",
    "rem:fcc-gamow-teller-halflife-benchmarks",
    "meqou-standard-model:prop:borromean-diquark-quadrupole-split",
    "rem:borromean-diquark-quadrupole-split-comparison",
    "conj:inner-gamma-w-radiative-box-beta-shift",
  ],
  cites: [
    "sirlin1967",
    "sirlin1978",
    "marciano-sirlin2006",
    "seng-et-al2018",
    "wilkinson1982",
    "cirigliano-et-al2022",
    "hardy-towner2020",
    "ame2020",
    "ame2020tables",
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
    "comparison-boundary",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "Wave-14 F38, F24, and F25 nuclear-weak closure (#22056): added Lagrange-variance strict convexity proof of w_i = min(1, 3/d) without a priori S_d symmetry (F38), 11-stage pure zero-fit QOU outer-crust BPS equilibrium ladder and neutron drip rho_drip = 5.533e11 g/cm^3 (F24 inner-crust pasta and G_N kept open), and native Delta_R^V = 0.024737 (+0.304 sigma vs Seng 2018) plus 3.115x 0vbb half-life lift (F25 shell-model delta_C and M_0v kept open). Backed by 11 Lean theorems and 120/100/85-dps dual-engine witness (max_diff 1.27e-84, 0 fits, 0 fake retirements).",
      see: "docs/audits/2026-12-30-vol34-wave14-bhseeds-superrad-ftable.md",
    },
    {
      kind: "status",
      date: "2026-12-08",
      body:
        "85-dps proton-anchored comparison witness (`computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json`, `QOU_WITNESS_STRICT_FLOAT64=1`, `0` float64, `0` `nonexact-compute-audit` hits) packaging `InnerGammaWRadiativeBoxAndAtomicShiftClass` (`QOU/Nuclear/InnerRadiativeBoxAndAtomicBetaShift.lean`, `0` global instances, `conj:inner-gamma-w-radiative-box-beta-shift`) for bean `qou-ac1r`: zero-fit `Delta_R^V(q_0) = 0.0231377` (`-1.24 sigma` vs Marciano-Sirlin 2006), Born `delta_RC^lambda = +0.3073%` (`Sym^3`) / `+0.3013%` (`shared-G`), `tau_n`: `916.04 s` (`+4.29%`) -> `890.80 s` (`+1.41%`, `3.03x` cut) on `Sym^3` and `898.90 s` (`+2.33%`) -> `878.58 s` (`+0.020%`, `+0.35 sigma`) / `874.20 s` (`-0.48%`) on `shared-G`, superallowed `Ft`: `3113.46 s` (`+1.34%`) -> `3043.05 s` (`-0.95%`, implied `|V_ud| = 0.974393`, `+0.068%`), and variational Thomas-Fermi `beta^+` atomic phase-space shifts `-0.200%` to `-0.295%` across `34Cl..74Rb`.",
    },
  ],
});
