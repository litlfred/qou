import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:photon-seen-by-some-reading",
  title: "Only the empty photon is missed by every reading",
  tags: ["photon", "observation", "pairing", "hecke-algebra", "trace"],
  lean: { ref: "qou:MathlibExt.HeckePlaneReading.unread_iff", validation: "not_checked" },
  uses: ["def:photon", "meqou-foundations:rem:hecke-algebra-from-braiding"],
  proofs: ["prf:photon-seen-by-some-reading"],
});
