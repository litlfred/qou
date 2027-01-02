import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:meson-scale-independence",
  title:
    "Mass ratios do not fix the meson scale $m_\\pi$",
  lean: {
    ref: "qou:QOU.ParticleInteractions.meson_scale_independence",
  },
  uses: [
    "def:categorical-meson",
    "meqou-foundations:prop:frobenius-lepton-meson-bridge",
    "meqou-foundations:prop:hoefsmit-binding-amplitude",
    "meqou-geometry-and-mass:thm:closed-braid-simplicial-volume",
  ],
  cites: [
    "jones1987",
    "wenzl1988",
  ],
  tags: [
    "meson",
    "pion",
    "independence",
    "hopf-link",
    "sdp",
    "calibration",
  ],
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-12-08",
      body: "The Lean declaration meson_scale_independence proves the ratio statement over an ordered commutative ring: positive mass assignments satisfying a family of ratio conditions $b\\, m_i = a\\, m_j$ are closed under rescaling by every $c > 0$, so the conditions do not determine $m_\\pi$. That the Hecke character ratios under added crossings are conditions of this form is a hypothesis, stated in the remark after the statement as not proved. The vanishing of the volume normalisation on the Hopf link (zero simplicial volume of a Seifert-fibred complement) is cited in the remark after the statement and not formalised.",
    },
    { kind: "note", date: "2026-12-14", body: "Lean statement pending for the cited volume normalisation (simplicial volume 0 of Seifert-fibred complements) (moved from prose)." },
  ],
});
