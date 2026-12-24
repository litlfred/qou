import { remark } from "../../schema/builders";

export default remark({
  label: "rem:rh-period-spectral-duality",
  title: "No relations beyond the forced ones: periods and spectra across the trace formula",
  interprets: "conj:classical-riemann-hypothesis",
  uses: [
    "conj:classical-riemann-hypothesis",
    "rem:rh-mertens-convolution-form",
  ],
  lean: {
    ref: "qou:QOU.Transcendental.Zeta.SpectralLinearIndependence.log_prime_linearIndependent",
    validation: "leanok",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-04", body: "Owner question (2026-12-04 4:22 PM ET): if the periods satisfy no relations beyond the braid ones, is the spectral counterpart algebraic relations among eigen-parameters? Owner (4:23 PM ET): \"formalize, and make sure dual statements are formalized too\". Every statement is paired with its dual in QOU.Transcendental.Zeta.SpectralLinearIndependence; the geometric sides and the algebra are proved, LI, grand simplicity, the Maass conjectures and Ingham's theorem are named. Lean-direct exit 0, sorry-free, standard axioms only." },
  ],
  cites: [
    "wintner1935",
    "ingham1942",
    "odlyzko-te-riele1985",
    "rubinstein-sarnak1994",
    "sarnak2003",
    "kowalski2008",
    "littlewood1912",
    "titchmarsh1986",
  ],
  tags: ["riemann-hypothesis", "linear-independence", "explicit-formula", "trace-formula", "speculative"],
});
