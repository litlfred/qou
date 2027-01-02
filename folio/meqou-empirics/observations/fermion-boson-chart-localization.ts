import { remark } from "../../schema/builders";

export default remark({
  label: "rem:fermion-boson-chart-localization",
  title:
    "Fermion--boson sectors as chart-glue data of $\\mathbb{P}_q(V)$",
  tags: [
    "fermion",
    "boson",
    "affine-chart",
    "projective-line",
    "substrate-parameter",
    "interpretation",
  ],
  uses: ["meqou-foundations:rem:observation-fermion-action", "meqou-foundations:rem:affine-chart-origin-of-i-and-q"],
  interprets: "meqou-foundations:def:fermion-boson-decomposition",
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-12 integration of PR #22020 (QOU.Nuclear.WhiteDwarfChandrasekharVirialInstabilityBridge; " +
        "witness white-dwarf-chandrasekhar-and-benchmarks.witness.json): Chandrasekhar limits " +
        "1.456 (ideal C/O), 1.420 (Salpeter), and 1.256 M_sun (Fe-56 core collapse), exact " +
        "Lane-Emden constants to 10^-98, and HST white-dwarf benchmarks (40 Eri B -0.08 sigma, Sirius B).",
    },
  ],
});
