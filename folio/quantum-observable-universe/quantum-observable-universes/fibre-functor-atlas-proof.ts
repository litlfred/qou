import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fibre-functor-atlas",
  title: "Proof of Fibre functors as an affine atlas with $G$-torsor transitions",
  uses: ["prop:fibre-functor-atlas", "conj:reeb-u1-chart-swap"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «This is `iso_torsor`.» | «This is `fibre_functor_atlas`, and `fibre_functor_atlas_torsor` packages both parts.»" },
  ],
});
