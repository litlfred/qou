import { remark } from "../../schema/builders";

export default remark({
  label: "rem:root-of-unity-anyon-reading",
  interprets: "prop:root-of-unity-mtc-truncation",
  title: "Reading: the truncated category's simple objects as the aether's non-abelian anyons",
  uses: [
    "prop:root-of-unity-mtc-truncation",
    "conj:hecke-anyonic-aether",
  ],
  cites: [
    "kitaev2006",
    "nayak2008",
  ],
  tags: [
    "anyon",
    "non-abelian-anyon",
    "root-of-unity",
    "reading",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Split off from the former conj:root-of-unity-mtc-truncation under the owner's one rule of 2027-01-01 (ruling PR #22398; card tap \"Open all of them\", decision cmsg_01CLiYvjTLE97k3bqmy2GDQMXC8VFafAiNhrPZDD6DCnPF): the identification of the simple objects with the aether's anyons names no defined object on the physical side, so it is kept as a reading." },
  ],
});
