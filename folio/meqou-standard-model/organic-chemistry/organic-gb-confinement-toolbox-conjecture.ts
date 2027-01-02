import { definition } from "../../schema/builders";

export default definition({
  label: "def:organic-gb-confinement-toolbox-hypothesis",
  renamedFrom: ["conj:organic-gb-confinement-toolbox-hypothesis"],
  lean: {
    ref: "qou:QOU.Molecular.OrganicConfinementAndToolbox.OrganicConfinementToolboxClass",
  },
  title:
    "The model's choice of Hartree--Wedderburn valence bond scales and jet weights for second-row organic thermochemistry and electronic excitation spectra",
  uses: ["thm:organic-gb-confinement-toolbox"],
  cites: [
    "slater1930",
    "pauling1931",
    "bent1961",
    "cusachs1965",
    "huckel1931",
  ],
  tags: [
    "organic",
    "thermochemistry",
    "alkane",
    "aromatic",
    "covalent-bonding",
    "model-choice",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Relabelled from conjecture to definition under the one-rule relabelling (owner card tap 2027-01-01 19:56:04Z, \"Apply the sort\", card cmsg_01CLiYvjTLE97k3bqmy2GDQMRBYdvXgKc4DVv3vNXYFeHu): the closed forms at $q_0$ are a choice of the model, not a derived statement. No value changed. The accuracy rows that rest on it read Selected. Old text in fsh-guts under retired-blocks/one-rule-2027-01-01-mass-organic/." },
    {
      kind: "status",
      date: "2026-12-09",
      body: "Explicit `[Conditional]` hypothesis carrier (`OrganicConfinementToolboxClass` in `QOU/Molecular/OrganicConfinementAndToolbox.lean`, `0` global instances, integer consistency witness `trivialModelOrganicConfinementToolbox`, tracking `OC-6` / `qou-w7a4` follow-on organic toolbox suite) isolating the physical identification of `(eHeartree, eSigmaCC, ePiCC, wGem, wGauche)` in terms of the derived Hartree atomic unit $E_h(q_0) = m_e c^2 \\alpha_{\\mathrm{EM}}(q_0)^2$ from the proved Stage-T2 ring and combinatorial theorems of `thm:organic-gb-confinement-toolbox`.",
    },
  ],
});
