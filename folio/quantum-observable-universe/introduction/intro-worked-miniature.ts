import { prose } from "../../schema/builders";

// Intro fast pass, owner card 2026-12-04 18:26Z ("Worked miniature only", bean
// qou-vayp): one exact example of the whole pipeline, braid word -> element of
// the Hecke algebra -> Convention-D Markov trace in Q(q) -> value at q0, with a
// figure generated from the word (owner 18:26Z: "need figure of braids").
export default prose({
  label: "prose:intro-worked-miniature",
  title: "A worked miniature: the Hopf link from braid word to number",
  tags: ["introduction", "plain-voice", "worked-example", "hopf-braid", "markov-trace"],
  uses: [
    "thm:jones-markov-trace",
    "prop:trm-hopf-sigma1-sq-closed-form",
    "prose:intro-aether-parameter",
  ],
  lean: {
    ref: "qou:QOU.QBeta.JonesNormalisation.trace_sigma_sq_conventionD",
    validation: "not_checked",
  },
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-04",
      body:
        "The figure is generated from the braid word by `python3 scripts/braid-word-tikz.py 2 \"1 1\" --closure`; " +
        "re-run it rather than editing the TikZ by hand. Exact steps are Lean-checked in " +
        "`HeckeTemperleyLieb/JonesNormalisation.lean` (`trace_sigma_sq_conventionD`, `hopf_link`). " +
        "The only number not in $\\mathbb{Q}(q)$ is $q_0$, substituted in the last step and labelled as the proton pin.",
    },
  ],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/intro-worked-miniature-0.svg", blockIndex: 0, hash: "8e415acdda82" },
  ],
});
