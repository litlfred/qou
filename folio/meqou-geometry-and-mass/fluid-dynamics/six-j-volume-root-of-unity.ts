import { remark } from "../../schema/builders";

export default remark({
  label: "rem:six-j-volume-root-of-unity",
  lean: { ref: "qou:QOU.HyperbolicVolume.TruncatedTetrahedron.sixJVolume", validation: "leanok" },
  title: "Growth of the quantum $6j$ symbol at a root of unity and truncated tetrahedra",
  uses: ["prop:root-of-unity-truncation", "prop:quantum-six-j-identities"],
  cites: ["costantino2007"],
  tags: ["6j-symbols", "hyperbolic-volume", "root-of-unity", "volume-conjecture", "scope"],
});
