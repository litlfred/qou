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
    { kind: "status", date: "2026-12-26", body: "Owner card tap by Carl 2026-12-26 21:09:35Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMFqZW3vDETEpLa9njbVCoe7), verbatim option \"UV hook state, flag its mass\" on \"How should the paper treat the heavy second doublet H₂?\". Basis: docs/audits/2026-12-26-h2-second-doublet.md (H₂ = the H₃(q) (2,1)-hook idempotent, Lean QOU.StandardModel.Sm36HookIdempotent row28_hook; no carrier word; k_H = 2 selected against data, as in docs/audits/2026-12-17-stage-t2-fit-audit.md). Wording only: no number, statement, label or Lean changed. Item 2 now names the second doublet H₂ as a non-carrier Hecke (2,1)-hook state of H₃(q) in the ultraviolet threshold sector rather than an electroweak torus-link carrier. Former wording: \"the second Higgs doublet decouples at an integer Sweedler rung\". The conjecture's statement of k_H as a conditional hypothesis is unchanged." },
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Conditional physical-bridge conjecture (`0` global instances) separating the unconditional Stage-T2 `[CommRing R]` / `[IsStrictOrderedRing R]` algebra of `thm:miyazawa-mec-twostage-mb-and-cat6-pion-scales` from the three physical bridge identifications evaluated unadjusted (`selected = 'none'`, `fitted_parameters = 0`) in `computations/standard_model/miyazawa-mu-twostage-mb-and-cat6-scales.witness.json`.",
    },
  ],
});
