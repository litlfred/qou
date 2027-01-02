import { remark } from "../../schema/builders";

export default remark({
  label: "rem:level-3a-two-row-isobaric-parabola-benchmark",
  title:
    "Empirical comparison of $\\Lambda_{\\mathrm{FCC}}$ Pauli kinetic symmetry restoration across $153$ heavy isobars and $1{,}009$ $\\beta^-$ transitions",
  interprets: "meqou-standard-model:prop:level-3a-two-row-isobaric-parabola",
  uses: [
    "meqou-standard-model:prop:level-3a-two-row-isobaric-parabola",
  ],
  cites: ["ame2020", "codata2022", "cook-dallacasa1987", "pdg2024", "wigner1937"],
  tags: [
    "isobaric-parabola",
    "symmetry-energy",
    "beta-decay",
    "ame2020",
    "benchmark",
    "pauli-exclusion",
    "fcc-lattice",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body: "85-dps proton-pinned comparison-boundary evaluation (`0` fitted parameters, `CAL-1` $m_e$, `CAL-2` $m_p$, `CAL-3` $m_{\\pi^\\pm}$ only, citing `cook-dallacasa1987` strictly as FCC nuclear-lattice prior art per `qou-ugl9` / `qou-uk3z`) backed by `computations/probes/level-3a-isobaric-symmetry-parabola.witness.json` and `QOU/Transcendental/Nuclear/FccPauliKineticSymReal.lean`.",
    },
  ],
  computation: {
    engine: "mpmath",
    script: "computations/probes/level_3a_isobaric_symmetry_parabola_probe.py",
    witness: "computations/probes/level-3a-isobaric-symmetry-parabola.witness.json",
    status: "experimental",
  },
});
