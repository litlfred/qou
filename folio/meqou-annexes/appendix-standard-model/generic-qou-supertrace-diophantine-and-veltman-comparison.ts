import { remark } from "../../schema/builders";

export default remark({
  label: "rem:generic-qou-supertrace-diophantine-and-veltman-comparison",
  title:
    "80-configuration $\\mathrm{Str}(1)$ Diophantine census, $\\mathrm{SU}(7)_{\\mathrm{dark}}$ swap duality, and two-loop Veltman RG audit at 85 dps",
  interprets:
    "meqou-standard-model:thm:generic-qou-supertrace-diophantine-and-veltman",
  computation: {
    engine: "python+mpmath",
    status: "verified",
    script:
      "computations/standard_model/generic_qou_supertrace_diophantine_veltman_probe.py",
    witness:
      "computations/standard_model/generic-qou-supertrace-diophantine-veltman.witness.json",
  },
  uses: [
    "meqou-standard-model:thm:generic-qou-supertrace-diophantine-and-veltman",
    "meqou-foundations:thm:twisted-koszul-and-parametric-width-pullback",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: [
    "veltman1977",
    "coleman-weinberg1973",
    "codata2022",
    "pdg2024",
  ],
  tags: [
    "supertrace",
    "diophantine",
    "veltman",
    "vacuum-energy",
    "empirical-comparison",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "135-dps FLINT `arb` + 130-dps `mpmath` + exact SymPy (85-dps output, max dual-engine discrepancy `4.21e-128`) comparison summary for `thm:generic-qou-supertrace-diophantine-and-veltman`, backed by `computations/standard_model/generic-qou-supertrace-diophantine-veltman.witness.json` (`q0Anchor = 'proton'`, `selected = 'none'`, `fitted_parameters = 0`, `fake_retirements = 0`). Records the 80-configuration supertrace census, exact `(r_D=7, nf=1)` uniqueness and parity-mod-4 graviton obstruction, 2-loop Veltman running up to `mu_V ~ 10^23 GeV`, and honest non-retirement of `a_0` and `a_2`.",
    },
  ],
});
