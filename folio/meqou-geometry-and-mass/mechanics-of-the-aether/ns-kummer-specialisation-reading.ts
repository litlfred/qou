import { remark } from "../../schema/builders";

export default remark({
  label: "rem:ns-kummer-specialisation-reading",
  title: "Reading the Kummer class as the $q = 1$ specialisation of the NS obstruction",
  interprets: "prop:ns-kummer-specialisation",
  uses: [
    "prop:ns-kummer-specialisation",
    "meqou-foundations:thm:qu-to-qou",
    "lem:bring-cone-reeb-quaternionic-twist",
    "meqou-foundations:def:reeb-bundle",
    "rem:aether-gm-torsion",
    "conj:ns-obstruction-computation",
    "thm:ns-singularity-descartes",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Split out of the former `conj:ns-kummer-specialisation` (owner card 2027-01-01, option \"Kummer (Recommended)\": \"Becomes the cited textbook statement. The two unproved readings move to a remark.\"). The text is the former block's, minus the cohomological argument now proved in `prf:ns-kummer-specialisation`. The two identifications named in the first paragraph are not derived anywhere in the paper." },
  ],
  tags: ["kummer", "specialisation", "obstruction", "navier-stokes", "reading"],
});
