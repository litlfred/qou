import { definition } from "../../schema/builders";

export default definition({
  label: "def:particle-conjugacy-class",
  title: "Particle as a conjugacy class of braid words",
  tags: ["photon", "particle", "braid-group", "conjugacy", "definition"],
  uses: ["def:photon"],
  defines: ["particle-class", "common-frame"],
  cites: ["kassel2008"],
  lean: { ref: "qou:QOU.StandardModel.ParticleUpToConjugacy.conj", validation: "not_checked" },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-13",
      body:
        "Owner card tap 13:30Z, thread \"Close fundamental named choices\", option \"A. Class in B_n, joint conjugation\": a particle is the conjugacy class of its word in B_n at fixed n, without Markov stabilisation; composites are taken up to simultaneous conjugation. Lean: `ParticleUpToConjugacy.lean` (`trace_conj`, `conj_relation`) and `HeckeH3Model.lean` (`conj_vertex_not_mem_F1`, `independent_conjugation_breaks_cube`). Audit: docs/audits/2026-12-13-fundamental-named-choices.md, section \"Particle up to conjugacy\".",
      see: "https://github.com/litlfred/qou/pull/14108",
    },
  ],
});
