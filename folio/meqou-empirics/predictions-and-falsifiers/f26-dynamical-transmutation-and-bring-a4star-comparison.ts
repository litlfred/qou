import { remark } from "../../schema/builders";

export default remark({
  label: "rem:f26-dynamical-transmutation-and-bring-a4star-comparison",
  title:
    "Zero-fit ten-candidate $G_N / M_{\\mathrm{Pl}}$ dynamical census, $A_4^*$--Bring UV ratios, and the $1.6\\,\\mathrm{ppm}$ $\\alpha_s(M_Z)$ RG wall at 85 dps",
  interprets:
    "meqou-standard-model:thm:f26-dynamical-transmutation-and-bring-a4star-obstructions",
  computation: {
    engine: "python+mpmath",
    status: "verified",
    script:
      "computations/standard_model/f26_gn_mpl_dynamical_closure_probe.py",
    witness:
      "computations/standard_model/f26-gn-mpl-dynamical-closure.witness.json",
  },
  uses: [
    "meqou-standard-model:thm:f26-dynamical-transmutation-and-bring-a4star-obstructions",
    "rem:generic-gravity-planck-and-koszul-supertrace-comparison",
    "meqou-standard-model:conj:gravitational-coupling-fefferman",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: [
    "codata2022",
    "pdg2024",
    "regge1961",
    "bring1786",
  ],
  tags: [
    "gravity",
    "dimensional-transmutation",
    "brings-surface",
    "falsifiers",
    "empirical-comparison",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "120/85-dps dual FLINT `arb` + `mpmath` (max relative discrepancy `6.38e-130`) comparison summary for `thm:f26-dynamical-transmutation-and-bring-a4star-obstructions`, backed by `computations/standard_model/f26-gn-mpl-dynamical-closure.witness.json` (`q0Anchor = 'proton'`, `selected = 'none'`, `fitted_parameters = 0`, `fake_retirements = 0`, `f26_verdict = 'OPEN'`). Records all 10 zero-fit candidates (5 direct instantons vs. 5 two-stage RG x Bring/A_4* ratios), the `~117.7x`--`128.9x` RG amplification wall, and the explicit OPEN status of Newton's constant.",
    },
  ],
});
