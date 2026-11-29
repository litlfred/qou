import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `seifert_ratio_T25_T23` proves only that the Seifert Euler-characteristic ratio for $T(2,5)$ over $T(2,3)$ is $9/5$; the factorisation of $\\mathfrak{m}_K/\\mathfrak{m}_\\pi$ is the definition `mesonMassRatio`, not a derived statement, and the identification of the ratio with $(V_S(T(2,5))/V_S(T(2,3)))^2$ is not formalised." },
  ],
  label: "prop:meson-kaon-pion-hecke-seifert",
  title:
    "Kaon-to-pion mass ratio from Hecke characters and Seifert volumes",
  uses: [
    "def:categorical-meson",
    "prop:hoefsmit-binding-amplitude",
  ],
  cites: [
    "jones1987",
    "kassel1995",
  ],
  lean: {
    ref: "qou:QOU.Mass.seifert_ratio_T25_T23",
  },
  tags: [
    "meson",
    "kaon",
    "pion",
    "hecke-character",
    "seifert-volume",
    "torus-knot",
    "mass-ratio",
  ],
});
