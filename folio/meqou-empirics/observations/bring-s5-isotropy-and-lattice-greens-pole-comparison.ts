import { remark } from "../../schema/builders";

export default remark({
  label: "rem:bring-s5-isotropy-and-lattice-greens-pole-comparison",
  title:
    "Five-patch varying-$q(x) > 1$ rotational anisotropy profile on $W_4$ and exact physical correlation length $\\xi(q_0)$",
  interprets: "meqou-geometry-and-mass:thm:bring-s5-isotropy-and-lattice-greens-pole",
  uses: [
    "meqou-geometry-and-mass:thm:bring-s5-isotropy-and-lattice-greens-pole",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: [
    "conway-sloane1997",
    "codata2022",
    "pdg2024",
  ],
  tags: [
    "brings-surface",
    "a4-lattice",
    "correlation-length",
    "benchmarks",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-17",
      body: "85-dps proton-pinned multi-patch evaluation (`computations/standard_model/ntable-tier2-n64-bring-s5-isotropy.witness.json` and `computations/standard_model/ntable-tier1-n65-lattice-greens.witness.json`, `q0Anchor = 'proton'`, `0` float64, `0` fitted parameters, `selected = 'none'`).",
    },
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-10 integration of PR #21996 (QOU.Gravity.GZKCutoffUHECRAndA4StarLIVThresholdBridge; " +
        "witness gzk-cutoff-uhecr-and-a4star-liv.witness.json): exact quartic AM-GM inequality " +
        "27(u+v)^4 - 256 u v^3 >= 0, UHECR GZK cutoff 4.82-6.81e19 eV, and Planck lever arm " +
        "L_Pl = 6.0e4 to 2.7e7 certifying emergent Lorentz protection on 4D A_4*.",
    },
  ],
});
