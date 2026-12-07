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
});
