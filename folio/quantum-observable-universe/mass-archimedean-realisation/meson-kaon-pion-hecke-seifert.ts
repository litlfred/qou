import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "deprecated", date: "2026-12-03", body: "Superseded construction (owner card, 2026-12-03). The ratio uses the old meson words, the torus knots $T(2,3)$ and $T(2,5)$ through $\\chi^{(2,1)}(\\sigma_1^5)$. The ruled meson word is the Hopf class $\\sigma_0^{\\pm 2}$ (owner ruling 2026-12-01), on which the pion and the kaon share one word and differ only in the strand weights of their quarks, so no braid-word ratio follows. The block is kept as a record.", see: "def:kaon" },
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
    ref: "qou:QOU.MassTheory.Backing.MesonKaonPionHeckeSeifert.meson_kaon_pion_hecke_seifert",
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
