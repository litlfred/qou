import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:organic-gb-confinement-toolbox-hypothesis",
  lean: {
    ref: "qou:QOU.Molecular.OrganicConfinementAndToolbox.OrganicConfinementToolboxClass",
  },
  title:
    "Parameter-free Hartree--Wedderburn valence bond-scale and jet-weight identification for second-row organic thermochemistry and electronic excitation spectra",
  uses: ["thm:organic-gb-confinement-toolbox"],
  cites: [
    "slater1930",
    "pauling1931",
    "bent1961",
    "cusachs1965",
    "huckel1931",
    "woodward-hoffmann1969",
  ],
  tags: [
    "organic",
    "thermochemistry",
    "alkane",
    "aromatic",
    "covalent-bonding",
    "open-problem",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Explicit `[Conditional]` hypothesis carrier (`OrganicConfinementToolboxClass` in `QOU/Molecular/OrganicConfinementAndToolbox.lean`, `0` global instances, integer consistency witness `trivialModelOrganicConfinementToolbox`, tracking `OC-6` / `qou-w7a4` follow-on organic toolbox suite) isolating the physical identification of `(eHeartree, eSigmaCC, ePiCC, wGem, wGauche)` in terms of the derived Hartree atomic unit $E_h(q_0) = m_e c^2 \\alpha_{\\mathrm{EM}}(q_0)^2$ from the proved Stage-T2 ring and combinatorial theorems of `thm:organic-gb-confinement-toolbox`.",
    },
  ],
});
