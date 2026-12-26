import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:polarization-line-real-structures",
  title: "On the cone the Reeb j is a quaternionic structure with no real circle, while every unit cj plus dk gives a real structure, and the dictionaries for different phases differ by a rotation",
  lean: { ref: "qou:QOU.Tetraplectic.realStr_involutive" },
  uses: ["prop:photon-polarization", "def:bring-cone-tetraplectic-structure"],
  tags: ["polarization", "real-structure", "hopf-map", "quaternion"],
  proofs: ["prf:polarization-line-real-structures"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster M part 1). Covers PolarizationRealStructure (namespace QOU.Tetraplectic). Commutative ring. . Sorry-free, no measured value." },
  ],
});
