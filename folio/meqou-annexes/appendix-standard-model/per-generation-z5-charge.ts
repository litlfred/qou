import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:per-generation-z5-charge",
  title: "Per-generation charge: one face-rotation charge labels each whole generation, and every charged-fermion frame generator is a single-step spurion",
  lean: {
    ref: "qou:QOU.StandardModel.StrongCPFluxPremise.PerGenerationZ5ChargePremise",
  },
  uses: [
    "conj:ckm-three-plus-one-lines",
    "prop:even-strand-generation",
    "meqou-geometry-and-mass:thm:nearest-neighbor-skew-cayley-su3",
    "thm:bring-a4-seesaw-pmns-weinberg-lock",
  ],
  cites: [
    "grimus-joshipura-lavoura-tanimoto2004",
    "branco-lavoura-mota1989-nni",
    "nelson1984-naturally-weak-cp",
    "barr1984-strong-cp-without-pq",
  ],
  tags: [
    "appendix",
    "standard-model",
    "strong-cp",
    "flavor",
    "conditional",
    "brings-surface",
    "generations",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-25",
      body: "Named premise, owner card 2026-12-25 18:02Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQMKtonpgw6D1bUNmXvXcGb3g), verbatim option \"Name it, Lean + conj PR\" on \"Name the per-generation Z/5 charge, on charged-fermion frames, as the strong-CP input?\". Lean: zero-instance class `PerGenerationZ5ChargePremise` in `QOU/StandardModel/StrongCPFluxPremise.lean`; consequences `per_generation_premise_gives_real_frames`, `selection_supported_im_det_zero`, `per_generation_charge_gives_rh_rule`; models `single_step_needed_model`, `right_handed_frame_model`; consistency `perGenerationZ5ChargePremise_consistent_int`, `linking_number_charges_are_three_plus_one`. Axioms: propext, Classical.choice, Quot.sound. Audit: docs/audits/2026-12-25-strong-cp-claims-audit.md.",
    },
  ],
});
