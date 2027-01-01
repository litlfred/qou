import { definition } from "../../schema/builders";

export default definition({
  label: "def:pion-length-scale-maps",
  renamedFrom: ["conj:miyazawa-mec-twostage-mb-and-cat6-pion-scales-conjecture"],
  title: "Pion length maps for scattering, polarizabilities and deconfinement",
  uses: ["meqou-standard-model:thm:miyazawa-mec-twostage-mb-and-cat6-pion-scales", "meqou-standard-model:def:borromean-baryon", "meqou-foundations:def:aether-parameter", "conj:deuteron-counit-skein-binding", "def:pion-exchange-magnetic-shift"],
  cites: ["ericson-weise1988"],
  tags: ["nucleon-scattering", "proton-polarizability", "deconfinement", "model-choice"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Restated under the owner's card of 2027-01-01, option tapped \"A Yes, one rule (Recommended)\": a choice of the model becomes a definition, and the accuracy rows that rest on it are Selected (rule of 2026-12-10). Kind conjecture -> definition; no computed number changed. Split from `conj:miyazawa-mec-twostage-mb-and-cat6-pion-scales-conjecture`, item 3. Corrected: the former text called the polarizability a Goldberger-Treiman loop; the relation used is m_p g_A = 4 pi f_pi, as the theorem already says. The formulas are those of computations/standard_model/miyazawa_mu_twostage_mb_and_cat6_scales_probe.py. Item 1 also rests on `conj:deuteron-counit-skein-binding`. Bean qou-j4nu. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-nuclear-model-terms/`." },
  ],
});
