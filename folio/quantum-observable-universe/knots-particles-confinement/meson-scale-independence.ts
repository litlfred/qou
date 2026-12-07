import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:meson-scale-independence",
  title:
    "The meson mass scale $m_\\pi$ is independent of $(m_\\mathfrak{e}, q_0)$",
  lean: {
    ref: "qou:QOU.ParticleInteractions.ratios_do_not_fix_scale",
  },
  uses: [
    "def:categorical-meson",
    "prop:frobenius-lepton-meson-bridge",
    "prop:hoefsmit-binding-amplitude",
  ],
  cites: [
    "jones1987",
    "wenzl1988c",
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
      date: "2026-11-29",
      body: "The Lean declaration meson_scale_independence proves that the Hopf-link complement volume is $0$, that the Borromean complement volume is positive, and that $m_e \\cdot 0 \\cdot \\hbar_q^{-2} = 0$; the independence of $m_\\pi$ from $(m_e, q_0)$ is not formalised.",
    },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Lean now carries the non-identifiability: `ratios_do_not_fix_scale` (any solution of the ratio constraints m_j = r_j · m_π with m_π ≠ 0 rescales to another solution with a different m_π, over any field) and `volume_normalisation_zero`. The vanishing of the Hopf-complement volume is cited (Seifert-fibred complement), not formalised.",
    },
  ],
});
