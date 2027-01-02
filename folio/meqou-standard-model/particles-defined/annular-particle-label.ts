import { definition } from "../../schema/builders";

export default definition({
  label: "def:annular-particle-label",
  defines: ["annular-particle-label"],
  lean: { ref: "qou:QOU.MassTheory.InvariantsBeyondMassTrace.AnnularParticleLabel", validation: "not_checked" },
  title: "Annular particle label (closure in the solid torus)",
  tags: ["mass", "skein", "annulus", "named-choice", "conditional"],
  uses: [
    "meqou-geometry-and-mass:def:mass-identity",
    "def:labelled-mass-trace",
    "def:categorical-meson",
    "def:electron-knot",
    "meqou-foundations:sec:introduction-named-choices",
  ],
  authorNotes: [
    { kind: "note", date: "2027-01-02", body: "Owner card answer 2027-01-02, verbatim option \"On V, charge kept apart (Recommended)\": the writhe, linking number and winding of a lepton word are counted on V." },
    { kind: "status", date: "2026-12-04", body: "Owner card answer (20:22Z 2026-12-04), verbatim \"Named conditional beside mass\" on \"Use the annular class to separate electron from meson?\" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMLxqmikqNa5nPsvDHgqBTMv, thread \"Find invariants beyond mass as trace\"; bean qou-wp3y). Added beside def:mass-identity, which is unchanged. Named choice N31, carried in Lean as the conjecture class AnnularParticleLabel (no instance). The skein reduction (Turaev basis) is cited, not formalised. Survey and derivation: docs/audits/2026-12-04-invariants-beyond-mass-trace.md. No scored row uses this definition yet; q0 unchanged." },
  ],
});
