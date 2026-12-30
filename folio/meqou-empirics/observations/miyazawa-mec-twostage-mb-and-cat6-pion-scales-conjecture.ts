import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:miyazawa-mec-twostage-mb-and-cat6-pion-scales-conjecture",
  title:
    "Physical-bridge assignments for two-body isovector pion magnetic exchange, Sweedler heavy-doublet decoupling, and pion-Compton Category-6 scale maps (conditional)",
  uses: [
    "meqou-standard-model:thm:miyazawa-mec-twostage-mb-and-cat6-pion-scales",
    "meqou-foundations:def:aether-parameter",
    "meqou-standard-model:def:borromean-baryon",
    "conj:deuteron-counit-skein-binding",
  ],
  cites: [
    "miyazawa1951",
    "ericson-weise1988",
    "hotqcd2019",
    "chanowitz-ellis-gaillard1977",
    "buras-ellis-gaillard-nanopoulos1978",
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
    { kind: "status", date: "2026-12-26", body: "Owner card tap by Carl 2026-12-26 22:48Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMX84hDWvZgkMZPf9N8kojSe), verbatim option \"Free integer, scan 1 to k_R\" on \"Record k_H as a free named integer instead of selected k_H = 2?\"; consequence on the card: \"The register lists k_H as a free named integer between 1 and k_R, with the no-go noted. The 1.691 TeV rung becomes one display row, not a selection.\" Basis: the preregistered K1-kH no-go of 2026-12-26, summarised in rem:second-doublet-rung-not-fixed. Wording only: no number, label or Lean statement changed. Item 2 now states k_H as a free named integer, 1 <= k_H <= k_R (k_H = 0 excluded by N12), the item taking the rungs 1 <= k_H <= 6 below M_4C; the closing paragraph no longer lists k_H among the conditional hypotheses. Former wording: \"decouples at an integer Sweedler rung $M_{H_2}^{(k_H)}(q_0) = M_Z(q_0)(q_0^2 - 1)^{-k_H}$ ($1 \\le k_H \\le 6$), switching\" and \"Because identifying a particular two-quark loop normalization, Sweedler decoupling integer $k_H$, or thermal holonomy map\"." },
    { kind: "status", date: "2026-12-26", body: "Owner card tap by Carl 2026-12-26 21:09:35Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMFqZW3vDETEpLa9njbVCoe7), verbatim option \"UV hook state, flag its mass\" on \"How should the paper treat the heavy second doublet H₂?\". Basis: docs/audits/2026-12-26-h2-second-doublet.md (H₂ = the H₃(q) (2,1)-hook idempotent, Lean QOU.StandardModel.Sm36HookIdempotent row28_hook; no carrier word; k_H = 2 selected against data, as in docs/audits/2026-12-17-stage-t2-fit-audit.md). Wording only: no number, statement, label or Lean changed. Item 2 now names the second doublet H₂ as a non-carrier Hecke (2,1)-hook state of H₃(q) in the ultraviolet threshold sector rather than an electroweak torus-link carrier. Former wording: \"the second Higgs doublet decouples at an integer Sweedler rung\". The conjecture's statement of k_H as a conditional hypothesis is unchanged." },
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Conditional physical-bridge conjecture (`0` global instances) separating the unconditional Stage-T2 `[CommRing R]` / `[IsStrictOrderedRing R]` algebra of `thm:miyazawa-mec-twostage-mb-and-cat6-pion-scales` from the three physical bridge identifications evaluated unadjusted (`selected = 'none'`, `fitted_parameters = 0`) in `computations/standard_model/miyazawa-mu-twostage-mb-and-cat6-scales.witness.json`.",
    },
  ],
});
