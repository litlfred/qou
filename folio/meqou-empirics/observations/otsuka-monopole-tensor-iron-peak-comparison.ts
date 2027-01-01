import { remark } from "../../schema/builders";

export default remark({
  label: "rem:otsuka-monopole-tensor-iron-peak-comparison",
  title:
    "Zero-parameter $85$-dps $A = 17\\dots 56$ iron-peak Otsuka monopole tensor and $T = 0$ quasideuteron comparison ($327$ nuclides, ${}^{16}\\mathrm{O} / {}^{40}\\mathrm{Ca}$ zero-shift invariants, and ${}^{56}\\mathrm{Fe}$ closure)",
  interprets: "meqou-standard-model:prop:otsuka-monopole-tensor-iron-peak",
  uses: [
    "meqou-standard-model:prop:otsuka-monopole-tensor-iron-peak",
    "meqou-standard-model:prop:jucys-murphy-four-row-wigner-cusp",
  ],
  cites: [
    "otsuka2005",
    "teichmann-wigner1952",
    "ame2020",
    "codata2022",
    "pdg2024",
  ],
  tags: [
    "otsuka-tensor-force",
    "iron-peak",
    "iron-56",
    "calcium-40",
    "nickel-56",
    "quasideuteron-pairing",
    "benchmarks",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "85-dps proton-pinned zero-parameter benchmark comparison for prop:otsuka-monopole-tensor-iron-peak, certified in computations/nuclear/otsuka-monopole-tensor-pf.witness.json (0 float64, 0 fitted parameters, selectedArm = 'none') for bean qou-w5n3.",
    },
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-12 integration of PR #22019 (QOU.Nuclear.NuclearRotationalBandsSuperfluidInertiaAndGrodzinsBridge; " +
        "witness nuclear-rotational-bands-superfluid-inertia-and-grodzins.witness.json): R_(4/2) " +
        "collective triad, 10/10 superfluid moment-of-inertia bracket J_irrot < J_exp < J_rigid " +
        "with zero-fit Migdal pairing inertia, and Grodzins E(2_1^+) B(E2) product rule.",
    },
  ],
  computation: {
    engine: "mpmath",
    script: "computations/nuclear/otsuka_monopole_tensor_pf_probe.py",
    witness: "computations/nuclear/otsuka-monopole-tensor-pf.witness.json",
    status: "experimental",
  },
});
