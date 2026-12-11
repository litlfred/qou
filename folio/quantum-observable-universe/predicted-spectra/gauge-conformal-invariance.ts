import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:gauge-conformal-invariance",
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration gauge_conformal_invariance proves that a common positive factor $\\alpha$ cancels in $\\alpha\\lambda^n/(\\alpha\\lambda^m)$ at a single value of $q$; the comparison between $q$ and $q'$ is not formalised." },
  ],
  title: "Gauge conformal invariance",
  lean: {
    ref: "qou:QOU.Archimedean.GaugeConformal.gauge_conformal_invariance_deformation",
    validation: "not_checked",
  },
  tags: [
    "conformal-shift",
    "emission-gaps",
    "jwst",
  ],
  uses: ["prop:spectrahedral-phase-collapse"],
});
