import { remark } from "../../schema/builders";

export default remark({
  label: "rem:multiscale-block-spin-and-ir-safe-sunset-comparison",
  title:
    "IR-safe two-loop sunset ceiling ($6.13\\times t_{\\mathrm{phys}}$), six-shell dyadic photon covariance split, Dyadic-Trace Lieb--Tropp $4^4$--$24^4$ thresholds, and honest infinite-volume quarantine at 120 dps",
  interprets:
    "meqou-geometry-and-mass:thm:multiscale-block-spin-and-ir-safe-sunset",
  computation: {
    engine: "python+mpmath",
    status: "verified",
    script:
      "computations/alpha/alpha_em_multiscale_sunset_and_block_spin_probe.py",
    witness:
      "computations/alpha/alpha-em-multiscale-sunset-and-block-spin.witness.json",
  },
  uses: [
    "meqou-geometry-and-mass:thm:multiscale-block-spin-and-ir-safe-sunset",
    "rem:adstar-generic-homology-rhombus-and-small-t-window-comparison",
    "prop:em-coupling-fixed-point",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: [
    "glimm1981",
    "wilson1971",
    "amelunxen-lotz-mccoy-tropp2014",
    "codata2022",
  ],
  tags: [
    "alpha-em",
    "block-spin",
    "sunset-bound",
    "dyadic-shells",
    "empirical-comparison",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Zero-fit dual 135-dps FLINT `arb` + 136-dps `mpmath` + exact SymPy (120-dps output, max dual-engine discrepancy `4.66e-130`, max certified FLINT ball radius `1.58e-130`) comparison summary for `thm:multiscale-block-spin-and-ir-safe-sunset`, backed by `computations/alpha/alpha-em-multiscale-sunset-and-block-spin.witness.json` (`selected = 'none'`, `fitted_parameters = 0`, `fake_retirements = 0`). Records the `6.13x t_phys` IR-safe sunset lift, 6-shell dyadic fluctuation ratios `< 0.14`, `4^4` unconditional crossing (`1.355x t_phys`), `84,555x` volume-independent plateau lift, and the honest remaining gap on `8^4`--`24^4` and `L -> infinity`.",
    },
  ],
});
