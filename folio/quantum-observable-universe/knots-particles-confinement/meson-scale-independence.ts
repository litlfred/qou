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
    "prop:frobenius-lepton-meson-bridge",
    "prop:hoefsmit-binding-amplitude",
  ],
  cites: [
    "jones1987",
    "wenzl1988c",
    "gromov1982",
    "thurston1978",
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
      body: "The Lean declaration meson_scale_independence proves the ratio statement over an ordered commutative ring: positive mass assignments satisfying a family of ratio conditions $b\\, m_i = a\\, m_j$ are closed under rescaling, so the conditions do not determine $m_\\pi$. The vanishing of the volume normalisation on the Hopf link (zero simplicial volume of a Seifert-fibred complement) is cited in the remark after the statement and not formalised.",
    },
  ],
});
