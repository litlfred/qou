import { definition } from "../../schema/builders";

export default definition({
  label: "def:pion-exchange-magnetic-shift",
  title: "Two-body pion-exchange shift of the isovector magnetic element",
  uses: ["meqou-standard-model:thm:miyazawa-mec-twostage-mb-and-cat6-pion-scales", "meqou-foundations:def:aether-parameter", "meqou-standard-model:conj:shared-spin-isospin-element"],
  cites: ["miyazawa1951", "ericson-weise1988"],
  tags: ["nucleon-magnetic-moments", "model-choice"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Restated under the owner's card of 2027-01-01, option tapped \"A Yes, one rule (Recommended)\": a choice of the model becomes a definition, and the accuracy rows that rest on it are Selected (rule of 2026-12-10). Kind conjecture -> definition; no computed number changed. Split from `conj:miyazawa-mec-twostage-mb-and-cat6-pion-scales-conjecture`, item 1. The formulas are those of computations/standard_model/miyazawa_mu_twostage_mb_and_cat6_scales_probe.py. Positivity of the four values is `positivity_of_preregistered_mec_numerators`. Bean qou-j4nu. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-nuclear-model-terms/`." },
  ],
});
