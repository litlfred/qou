import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cyclotomic-depth3-dimension-synthesis-sketch",
  renamedFrom: ["rem:cyclotomic-depth3-dimension-synthesis-sketch"],
  sketch: true,
  of: "conj:cyclotomic-depth3-dimension-synthesis",
  title: "Upper-bound sketch for cyclotomic depth3 dimension synthesis",
  uses: ["conj:cyclotomic-depth3-dimension-synthesis"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Stays a sketch (bean qou-skf0, third pass). The upper bound is proved in prop:cyclotomic-dimension-upper-bound. The equality is a statement of Q-linear independence of polylogarithm values, which is open." },
    { kind: "note", date: "2026-12-23", body: "Step 2 reworked (bean qsb4). It carried an unfinished first attempt at the value of Im Li_3 at a general power of zeta_K, with a formula marked \"(?)\" and a self-correction. It is replaced by the closed form for every j, from the Fourier series already stated in prop:cyclotomic-trilog-imaginary-closed-form. The heading \"PSLQ certification\" and the sentence saying the certificate \"verifies\" the prediction are replaced by what a bounded search shows. Removed process remark: extending the search to K >= 11 uses the same formalism and takes about 30 seconds per test at 50 digits." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([Borel's theorem partially discharges the depth correspondence's sharpness target — explicit dimensions](#prop:borel-partial-resolution))" },
  ],
});
