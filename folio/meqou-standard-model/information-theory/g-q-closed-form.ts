import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:gravity-spectral-prefactor",
  label: "rem:g-q-closed-form",
  title:
    "Closed $q$-rational form of $G(q)$ and Planck-unit consistency",
  uses: [
    "prop:gravity-spectral-prefactor",
    "meqou-geometry-and-mass:def:gravitational-constant",
    "rem:regime-table",
  ],
  tags: [
    "gravity",
    "newton-constant",
    "planck-units",
    "q-rational",
    "closed-form",
    "information-theory",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): forward-link [stratified length and distance scales](#rem:spacetime-length-distance-layers)" },
  ],
});
