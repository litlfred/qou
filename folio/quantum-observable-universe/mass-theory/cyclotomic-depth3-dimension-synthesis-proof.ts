import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cyclotomic-depth3-dimension-synthesis-sketch",
  renamedFrom: ["rem:cyclotomic-depth3-dimension-synthesis-sketch"],
  sketch: true,
  of: "conj:cyclotomic-depth3-dimension-synthesis",
  title: "Upper-bound sketch for cyclotomic depth3 dimension synthesis",
  uses: ["conj:cyclotomic-depth3-dimension-synthesis"],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([Borel's theorem partially discharges the depth correspondence's sharpness target — explicit dimensions](#prop:borel-partial-resolution))" },
  ],
});
