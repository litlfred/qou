import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:prolate-fcc-quadrupole-wkb",
  title:
    "Polar-valence $\\Lambda_{\\mathrm{FCC}}$ cluster inertia quadrupole above the $(82, 126)$ core and Fr\\\"oman prolate spheroidal WKB $\\alpha$-tunneling",
  uses: [
    "thm:radial-star-self-consistent-qalpha-and-prolate-wkb",
    "prop:seniority-alpha-preformation-and-qalpha-split",
  ],
  cites: [
    "nilsson1955",
    "rasmussen-segall1956",
    "froman1957",
    "gamow1928",
  ],
  tags: [
    "alpha-decay",
    "quadrupole",
    "prolate-deformation",
    "wkb",
    "actinides",
    "fcc-lattice",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body: "Explicit `[Conditional]` hypothesis carrier (`ProlateFccQuadrupoleWkbClass` in `QOU/Nuclear/RadialStarSelfConsistentQAlphaAndProlateWkb.lean`, `0` global instances, bean `qou-ac5a`) for the parameter-free polar-valence $\\Lambda_{\\mathrm{FCC}}$ quadrupole deformation $\\beta_2^{\\mathrm{FCC}}(A) = 4\\sqrt{\\pi/5}\\,(I_\\perp - I_z)/(I_z + 2 I_\\perp)$ above the closed $A_{\\mathrm{core}} = 208$ doubly-magic core combined with Fröman's closed-form ${}_1F_1(\\tfrac{1}{2}; \\tfrac{3}{2}; 3 B_2)$ prolate spheroidal WKB transmission and Mayer--Jensen / Racah seniority preformation (`0.125 dex` mean / `0.140 dex` median across ${}^{210,212,214}\\mathrm{Po}, {}^{222}\\mathrm{Rn}, {}^{226}\\mathrm{Ra}, {}^{238}\\mathrm{U}$; `-0.0261 dex` on ${}^{238}\\mathrm{U}$, witness `computations/probes/radial-star-qalpha-and-prolate-wkb.witness.json`). Zero fitted parameters.",
    },
  ],
});
