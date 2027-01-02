import { remark } from "../../schema/builders";

export default remark({
  label: "rem:x5-bring-prym-jacobian",
  renamedFrom: ["meqou-standard-model:rem:x5-bring-prym-jacobian"],
  title: "The same $\\mathbb{Z}_5$-characters in the cohomology, without a map",
  tags: ["jacobian", "prym", "z5", "bring", "hyperelliptic"],
  uses: [
    "meqou-geometry-and-mass:prop:x5-bring-weight-identification",
    "meqou-geometry-and-mass:prop:bring-quotient-genus",
    "rem:bring-z5-descent",
  ],
  interprets: "meqou-geometry-and-mass:prop:x5-bring-weight-identification",
  cites: ["riera-rodriguez-1992", "braden-northover-2012"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Corrected. Each non-trivial character occurs twice in the cohomology of Bring's surface, not once, and the trivial one does not occur: by prop:bring-quotient-genus the quotient by a 5-cycle has genus 0. Bring's surface does have Galois quotients of genus 2. Old text in the Recycle Bin, retired-blocks/2027-01-02-varying-euler." },
  ],
});
