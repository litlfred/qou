import { remark } from "../../schema/builders";

export default remark({
  label: "rem:bring-kepler-small-stellated",
  title: "Bring's curve as Kepler's small stellated dodecahedron",
  tags: ["brings-surface", "icosahedral", "kepler-poinsot", "regular-map"],
  uses: [
    "def:brings-surface",
    "conj:klein-bring-icosahedral-bridge",
  ],
  cites: ["weber2005", "klein1884ikosaeder"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): Lean declarations: `QOU.Brings.IcosahedralExtensions.s5_involutions` and `sl25_involutions`." },
  ],
});
