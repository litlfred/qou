import { example } from "../../schema/builders";

export default example({
  interprets: "meqou-foundations:def:localized-knot",
  label: "ex:photon-wavefront",
  title: "Continuing example: photon wavefront through a double slit",
  tags: ["photon", "wavefront", "double-slit", "empty-knot", "diffraction", "color-content"],
  uses: [
    "meqou-foundations:rem:wavefront-propagation",
    "meqou-foundations:rem:instanton-on-shell",
    "rem:knot-basis-color-content",
  ],
  cites: ["huygens1690"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Provenance: Huygens (1690, Traité de la Lumière, Ch. I & V) formulates wavefront propagation via envelopes of spherical/spheroidal secondary wavelets and birefringent ray splitting; the Reeb term (1 - q^{-1}) iota_xi nabla supplies its q-deformed vertical contact dressing.",
    },
  ],
});
