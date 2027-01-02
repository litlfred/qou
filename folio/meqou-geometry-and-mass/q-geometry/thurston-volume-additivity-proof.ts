import { proof } from "../../schema/builders";

export default proof({
  label: "prf:thurston-volume-additivity",
  title: "Proof of Thurston additivity of hyperbolic volume over ideal tetrahedra",
  uses: [
    "prop:thurston-volume-additivity",
    "thm:kummer-bloch-wigner-identity",
    "prop:torus-links-not-hyperbolic",
    "prop:torus-link-simplicial-volume-zero",
    "thm:ideal-tetrahedron-volume",
    "thm:figure-eight-complement",
  ],
  cites: ["thurston1978", "francaviglia2003"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): formal status of the cited input: \"It is cited; its Lean statement is pending.\"" },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): formal status of the cited input: \"This step is cited; its Lean statement is pending.\"" },
  ],
});
