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
    "prop:ideal-gluing-presentation",
    "thm:kummer-bloch-wigner-identity",
    "prop:ideal-tetrahedron-relabelling-invariance",
    "thm:ideal-tetrahedron-law-of-sines",
  ],
  cites: [
    "mostow1968","thurston1978", "neumann-zagier1985", "culler2024", "ohtsuki2016", "riley1972", "ratcliffe"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): original wording: \"Since $|y_1| > 1$ ([shape bounds](#lem:five-two-shape-bounds)), the :refterm[power series]{#power-series} of $\\mathrm{Li}_2$ does not converge at $y_1$, which is why item 1 uses the continued function.\" The point now closes lem:five-two-shape-bounds." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): formal status: \"The volume conjecture for $5_2$ \\cite{ohtsuki2016} is not formalised.\"" },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"The formalisation proves the edge equations at $y_1$; it does not state the converse.\"" },
    {
      kind: "note",
      date: "2026-12-07",
      body:
        "Narrative updated on the owner's card choice 'Both remarks (recommended)' (2026-12-07T17:57:49Z, milestone qou-rtxm, PR #13013). Lean: `QOU.Archimedean.KnotComplementVolume.quotientVolume_fiveTwo` proves `quotientVolume (rileyGroup₅₂ hu) = ofReal VOL_5_2`, and `fiveTwoTriangulation_quotientVolume` gives `FiveTwoTriangulation y₁ vol` with `vol` that covolume, both conditional on the named class `FiveTwoFundamentalDomain hu` (no instance; no 5₂ fundamental domain is computed). Cited, not formalised: Riley's faithfulness theorem, Thurston's hyperbolisation, Mostow rigidity.",
    },
    {
      kind: "note",
      date: "2026-12-07",
      body:
        "Wording updated on the owner's card 'Merge PRs 13013, 13069 and 13126, and update the volume wording?', choice 'Merge all three, update wording' (2026-12-07T21:42:34Z, milestone qou-rtxm). The named fundamental-domain class is now derived from the one shared hypothesis `QOU.Archimedean.IdealPoincare.IdealPoincarePolyhedron` (Poincaré's polyhedron theorem, ideal form; no instance). Lean: `QOU.Archimedean.KnotComplementPoincare.fiveTwoFundamentalDomain_of_poincare` (instance, at `u₀ = 1 − y₁`), `quotientVolume_fiveTwo_of_poincare` (lean/QOU/Transcendental/MassTheory/KnotComplementPoincare/FiveTwoVolume.lean) and `fiveTwoTriangulation_of_poincare` (lean/QOU/Transcendental/MassTheory/KnotComplementPoincare.lean). Proved without hypothesis: the three-tetrahedron triangulation in Riley's coordinates (`QOU.Core.RileyIdealTriangulations`), face pairings, edge holonomies 1 and pairing group equal to Riley's image (`QOU.Core.RileyPoincareWords`, `pairGroup₅₂`), and the angle (2α + 3β = 2π), edge, cusp and consistency conditions `D52_conditions`. Cited, not formalised: Poincaré's polyhedron theorem (Ratcliffe §11.2), Riley's faithfulness theorem, Thurston's hyperbolisation, Mostow rigidity.",
    },
  ],
});
