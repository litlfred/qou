import { prose } from "../../schema/builders";

export default prose({
  label: "prose:knot-stokes-data-signpost",
  title: "Signpost: promoted to Volume 1 ($q$-Series Stokes Data of $4_1$ and $5_2$)",
  uses: [
    "meqou-geometry-and-mass:chap:knot-stokes-data",
    "meqou-geometry-and-mass:sec:fivetwo-habiro-identities",
    "meqou-geometry-and-mass:sec:fivetwo-stokes-and-collision-sdp",
    "meqou-geometry-and-mass:sec:tetrahedron-index-stokes",
  ],
  tags: ["five-two", "figure-eight", "stokes-data", "signpost"],
});
