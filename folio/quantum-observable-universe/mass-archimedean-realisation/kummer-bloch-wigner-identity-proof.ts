import { proof } from "../../schema/builders";

export default proof({
  label: "prf:kummer-bloch-wigner-identity",
  title: "Proof of Kummer's identity for the Bloch–Wigner dilogarithm",
  uses: ["thm:kummer-bloch-wigner-identity", "thm:ideal-tetrahedron-law-of-sines"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): original wording: \"We show that both sides change at the same rate, so their difference is constant along the ray. We then show the difference is zero at $r = 1$,\" and \"We use three standard facts about it \\cite{milnor1982}:\" and \"The [law of sines](#thm:ideal-tetrahedron-law-of-sines) $\\lVert z\\rVert = \\sin\\theta_2/\\sin\\theta_3$\"" },
  ],
});
