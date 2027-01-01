import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-foundations:def:recursive-brane-tower",
  label: "rem:vacuum-polarization-virtual-pairs",
  title: "Virtual pairs, vacuum polarisation, and Skein resolution",
  tags: [
    "virtual-particles",
    "vacuum-polarisation",
    "pair-creation",
    "skein-resolution",
    "interpretation",
  ],
  uses: [
    "meqou-standard-model:rem:virtual-particles-exceptional-divisor",
    "rem:pair-creation-energy",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-8 integration of PR #21976 (QOU.StandardModel.CasimirVacuumEnergyPFAAndLatticeUVBridge; " +
        "witness casimir-vacuum-energy-pfa-and-lattice-uv.witness.json): exact pi^2/240 and " +
        "pi^3/360 laws (Bressi+2002 -0.445 sigma), 300 K thermal crossover 3.281 um, 4D A_4* UV " +
        "shift 2.61e-56 (> 52 decades below Decca+2007), and explicit Drude-vs-plasma quarantine.",
    },
  ],
});
