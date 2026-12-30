import { remark } from "../../schema/builders";

export default remark({
  label: "rem:tetrahedral-net-symmetry",
  title: "The tetrahedral net has the full symmetry of the tetrahedron",
  tags: ["6j-symbols", "tetrahedral-net", "temperley-lieb", "recoupling"],
  uses: ["rem:pentagon-pachner-moebius"],
  cites: ["kauffman-lins1994"],
  authorNotes: [
    { kind: "note", date: "2026-12-10", body: "Owner card 2026-12-10 (tetraplectic-note salvage, cited remark). Cited background only." },
  ],
});
