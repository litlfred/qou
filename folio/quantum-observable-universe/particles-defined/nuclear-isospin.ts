import { definition } from "../../schema/builders";

export default definition({
  label: "def:nuclear-isospin",
  title: "Nuclear isospin",
  tags: ["quark", "isospin", "flavour", "named-choice"],
  defines: ["nuclear-isospin"],
  lean: { ref: "qou:QOU.StandardModel.Particles.NuclearIsospin.LightQuark", validation: "not_checked" },
  uses: ["prop:transcription-fibre-rank-two", "sec:introduction-named-choices"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Chosen, not derived (named choice N71). Owner ruling 2026-12-27 16:36Z, verbatim: \"should be different in model\"; definition approved on a card at 16:46Z, option \"Yes, open a draft PR\". The Lean checks that Q = I3 + B/2 equals T3 + Y for both handednesses and that the weak step moves I3 by one." },
    { kind: "caveat", date: "2026-12-27", body: "Covers the up and down quarks only. The heavier quarks keep the weak weight 2T3 of V as their marker (def:quark). The labelled mass reads one word in colour and in F, which takes F to cross as V does; with the other direction, words not conjugate to their mirror, such as the meson word, could change. Not computed." },
  ],
});
