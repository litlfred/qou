import { remark } from "../../schema/builders";

export default remark({
  label: "rem:branch-phase-mass-tower-witness",
  renamedFrom: ["meqou-standard-model:rem:branch-phase-mass-tower-witness"],
  title:
    "Branch-phase localisation on $\\mathcal{X}_5$ and the mass-tower " +
    "falsifiability witness",
  interprets: "meqou-standard-model:def:crossing-energy",
  tags: [
    "branch-phase",
    "phase-tube",
    "isospin",
    "mass-tower",
    "falsifiability",
    "golden-ratio",
  ],
  uses: [
    "meqou-standard-model:def:crossing-energy",
    "meqou-geometry-and-mass:rem:commutative-crossing-energy",
    "meqou-geometry-and-mass:def:hyperelliptic-quintic",
    "meqou-geometry-and-mass:rem:u1-phase-tube",
  ],
  cites: ["satula1997", "ame2020", "nolen-schiffer1969", "miller-nefkens-slaus1990"],
  computation: {
    engine: "python",
    script: "computations/isospin_mass_tower_collapse.py",
    witness: [
      "computations/branch-phase-fit-to-mass-tower.witness.json",
      "computations/isospin-mass-tower-collapse.witness.json",
    ],
    status: "verified",
  },
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): corpus history of the per-nucleon pole-order closed form: \"An earlier symbolic Hoefsmit pole-order analysis proposed $\\mathrm{ord}_{u=0}(\\mathrm{tr}_M(\\beta)) = 18Z + 21N + 1$ for the :refterm[proton]{#categorical-proton} ($Z=1, N=0$) and deuteron ($Z=N=1$). Recomputation under the canonical Markov parameter (convention D) at the proton pin does not reproduce this closed form: only helium-3 agrees (pole order $58$); the proton gives $18$, the deuteron $46$, tritium $66$ and helium-4 $78$. The closed form is therefore not asserted here, and the quoted agreement with experimental atomic masses to $\\leq 0.30\\%$ across $Z = 1 \\dots 20$ is not carried over.\"" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The symbolic pipeline ([`per_irrep_pole_atom.py`](../../../computations/per_irrep_pole_atom.py)) verifies" },
    {
      kind: "note",
      body: "The rejected Wedderburn pair-generator extension was recorded in\n`fsh-guts/deprecated/computations/rho-k-pair-gen-v2-wedderburn.witness.json`;\nthat witness is deprecated. The rejection itself (it worsens the fit\nto ~4.7% MAE) stays in the prose.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([rem:u1-phase-tube](#rem:u1-phase-tube))" },
  ],
});
