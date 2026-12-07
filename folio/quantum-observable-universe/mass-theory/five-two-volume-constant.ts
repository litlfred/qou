import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:five-two-volume-constant",
  title:
    "The $5_2$ volume constant $3\\,D(y_1)$: angle and dilogarithm forms, a three-tetrahedron triangulation, and edge equations equal to the saddle cubic",
  tags: [
    "hyperbolic-volume",
    "ideal-tetrahedron",
    "gluing-equations",
    "five-two",
    "bloch-wigner",
  ],
  lean: {
    ref: "qou:QOU.Knot.FiveTwoVolume.VOL_5_2_two_forms",
    validation: "leanok",
  },
  uses: [
    "thm:kummer-bloch-wigner-identity",
    "prop:ideal-tetrahedron-relabelling-invariance",
    "thm:ideal-tetrahedron-law-of-sines",
  ],
  cites: ["thurston1978", "neumann-zagier1985", "culler2024", "ohtsuki2016", "riley1972"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-07",
      body:
        "Narrative updated on the owner's card choice 'Both remarks (recommended)' (2026-12-07T17:57:49Z, milestone qou-rtxm, PR #13013). Lean: `QOU.Archimedean.KnotComplementVolume.quotientVolume_fiveTwo` proves `quotientVolume (rileyGroup₅₂ hu) = ofReal VOL_5_2`, and `fiveTwoTriangulation_quotientVolume` gives `FiveTwoTriangulation y₁ vol` with `vol` that covolume, both conditional on the named class `FiveTwoFundamentalDomain hu` (no instance; no 5₂ fundamental domain is computed). Cited, not formalised: Riley's faithfulness theorem, Thurston's hyperbolisation, Mostow rigidity.",
    },
  ],
});
