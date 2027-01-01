import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:surface-symmetry-skin-and-alpha-quartet-hypothesis",
  lean: {
    ref: "qou:QOU.Nuclear.SurfaceSymmetrySkinAndAlphaQuartet.SurfaceSymmetrySkinAndAlphaQuartetPremises",
    validation: "leanok",
  },
  title:
    "Nuclear-droplet symmetry-skin, Fock--Slater charge-symmetry-breaking, Strutinsky $k^2 = 4$ periodic-orbit, and surface $K_4$ quartet realization hypotheses (conditional)",
  uses: [
    "meqou-standard-model:thm:surface-symmetry-skin-and-alpha-quartet",
    "meqou-foundations:def:aether-parameter",
    "meqou-standard-model:def:borromean-baryon",
  ],
  cites: [
    "myers-swiatecki1969",
    "danielewicz2003",
    "nolen-schiffer1969",
    "strutinsky1967",
  ],
  tags: [
    "conditional-hypothesis",
    "nuclear-physics",
    "symmetry-energy",
    "nolen-schiffer",
    "strutinsky",
    "alpha-decay",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Zero-instance (`0` global instances) Stage-T2 premise class `SurfaceSymmetrySkinAndAlphaQuartetPremises` in `QOU/Nuclear/SurfaceSymmetrySkinAndAlphaQuartet.lean`, separating the unconditional ring and strict-order identities of `thm:surface-symmetry-skin-and-alpha-quartet` from the physical nuclear many-body mapping premises audited across seven zero-fit ablation arms (`selected = 'none'`, `fitted_parameters = 0`) in `computations/nuclear/surface-symmetry-skin-and-alpha-quartet.witness.json`.",
    },
  ],
});
