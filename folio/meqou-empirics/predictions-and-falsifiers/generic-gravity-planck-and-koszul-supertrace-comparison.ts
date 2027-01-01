import { remark } from "../../schema/builders";

export default remark({
  label: "rem:generic-gravity-planck-and-koszul-supertrace-comparison",
  title:
    "Spacetime $d = 4$ double lock, Koszul supertrace versus open $G_N$ and $\\Lambda_{\\mathrm{CC}}$ hierarchies, and sphaleron--dark-baryon windows at 85 dps",
  interprets:
    "meqou-standard-model:thm:generic-gravity-planck-and-koszul-supertrace-pullback",
  computation: {
    engine: "python",
    status: "verified",
    script:
      "computations/standard_model/generic_gravity_planck_cc_pullback_probe.py",
    witness: [
      "computations/standard_model/generic-gravity-planck-cc-pullback.witness.json",
    ],
  },
  uses: [
    "meqou-standard-model:thm:generic-gravity-planck-and-koszul-supertrace-pullback",
    "meqou-standard-model:conj:gravitational-coupling-fefferman",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: [
    "codata2022",
    "pdg2024",
    "desi2024-bao",
    "hawking1975",
    "jacobson1995",
  ],
  tags: [
    "gravity",
    "newton-constant",
    "cosmological-constant",
    "koszul-duality",
    "sphaleron",
    "asymmetric-dark-matter",
    "empirical-comparison",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "85-dps proton-pinned comparison boundary and open-hierarchy honesty summary for `thm:generic-gravity-planck-and-koszul-supertrace-pullback`, backed by `computations/standard_model/generic-gravity-planck-cc-pullback.witness.json` (`q0Anchor = 'proton'`, `selected = 'none'`, `fitted_parameters = 0`, `fake_retirements = 0`, `0` float64).",
    },
  ],
});
