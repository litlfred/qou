import { definition } from "../../schema/builders";

export default definition({
  label: "def:prolate-fcc-quadrupole-wkb",
  renamedFrom: ["conj:prolate-fcc-quadrupole-wkb"],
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
    { kind: "status", date: "2027-01-01", body: "Kind conjecture -> definition on the owner's card tap of 2027-01-01 18:04Z, \"Apply all 12, open one PR\" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMFbRowKhrbJ7FRYK9pY4ogd), under the one-rule relabelling of the same day: the block fixes a choice of the model, so it is a definition. The Lean class is kept as the formal statement of the choice. No predicted value changed. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-nuclear-interactions/`." },
    {
      kind: "status",
      date: "2026-12-08",
      body: "Explicit `[Conditional]` hypothesis carrier (`ProlateFccQuadrupoleWkbClass` in `QOU/Nuclear/RadialStarSelfConsistentQAlphaAndProlateWkb.lean`, `0` global instances, bean `qou-ac5a`) for the parameter-free polar-valence $\\Lambda_{\\mathrm{FCC}}$ quadrupole deformation $\\beta_2^{\\mathrm{FCC}}(A) = 4\\sqrt{\\pi/5}\\,(I_\\perp - I_z)/(I_z + 2 I_\\perp)$ above the closed $A_{\\mathrm{core}} = 208$ doubly-magic core combined with Fröman's closed-form ${}_1F_1(\\tfrac{1}{2}; \\tfrac{3}{2}; 3 B_2)$ prolate spheroidal WKB transmission and Mayer--Jensen / Racah seniority preformation (`0.125 dex` mean / `0.140 dex` median across ${}^{210,212,214}\\mathrm{Po}, {}^{222}\\mathrm{Rn}, {}^{226}\\mathrm{Ra}, {}^{238}\\mathrm{U}$; `-0.0261 dex` on ${}^{238}\\mathrm{U}$, witness `computations/probes/radial-star-qalpha-and-prolate-wkb.witness.json`). Zero fitted parameters.",
    },
  ],
});
