import { remark } from "../../schema/builders";

export default remark({
  label: "rem:t1-interface-pairing-reading",
  title: "The pair bonus as the isospin-triplet interface",
  interprets: "def:t1-interface-pairing",
  uses: ["def:t1-interface-pairing", "prop:isospin-singlet-binds-more", "conj:decay-energy-scale", "prop:t1-pairing-qbeta-shifts"],
  tags: ["nuclear-binding", "pairing", "beta-decay"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Text moved out of the former conj:t1-interface-pairing when it became a definition (owner card tap 2027-01-01 18:04Z, \"Apply all 12, open one PR\", card cmsg_01CLiYvjTLE97k3bqmy2GDQMFbRowKhrbJ7FRYK9pY4ogd), so that the definition carries no measured value. No number changed. Bean qou-r6r0." },
  ],
});
