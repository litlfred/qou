import { remark } from "../../schema/builders";

export default remark({
  label: "rem:bring-z5-descent",
  renamedFrom: ["meqou-standard-model:rem:bring-z5-descent"],
  title: "$\\mathcal{X}_5$ is not a quotient of Bring's surface",
  tags: ["descent", "sylow", "bring", "z5", "hyperelliptic"],
  uses: ["meqou-geometry-and-mass:prop:x5-z5-automorphism", "meqou-geometry-and-mass:prop:bring-quotient-genus"],
  interprets: "meqou-geometry-and-mass:prop:x5-z5-automorphism",
  cites: ["riera-rodriguez-1992"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Corrected. The remark said that the quotient of Bring's surface by a 5-cycle is the genus-2 curve X_5. prop:bring-quotient-genus (proved, in Lean too) gives genus 0. The old text is in the Recycle Bin, retired-blocks/2027-01-02-varying-euler." },
  ],
});
