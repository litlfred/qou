import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:miyazawa-mec-twostage-mb-and-cat6-pion-scales-conjecture",
  title:
    "Physical-bridge assignments for two-body isovector pion magnetic exchange, Sweedler heavy-doublet decoupling, and pion-Compton Category-6 scale maps (conditional)",
  uses: [
    "thm:miyazawa-mec-twostage-mb-and-cat6-pion-scales",
    "def:aether-parameter",
    "def:borromean-baryon",
    "conj:deuteron-counit-skein-binding",
  ],
  cites: [
    "miyazawa1951",
    "ericson-weise1988",
    "pendleton-ross1981",
    "borsanyi-et-al-2015",
  ],
  tags: [
    "conditional-hypothesis",
    "nucleon-magnetic-moments",
    "two-higgs-doublet",
    "nucleon-scattering",
    "proton-polarizability",
    "deconfinement",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Conditional physical-bridge conjecture (`0` global instances) separating the unconditional Stage-T2 `[CommRing R]` / `[IsStrictOrderedRing R]` algebra of `thm:miyazawa-mec-twostage-mb-and-cat6-pion-scales` from the three physical bridge identifications evaluated unadjusted (`selected = 'none'`, `fitted_parameters = 0`) in `computations/standard_model/miyazawa-mu-twostage-mb-and-cat6-scales.witness.json`.",
    },
  ],
});
