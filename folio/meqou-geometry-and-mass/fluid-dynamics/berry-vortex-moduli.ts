import { remark } from "../../schema/builders";

export default remark({
  interprets: "rem:geodesic-vortices",
  label: "rem:berry-vortex-moduli",
  title: "Berry phase on the vortex moduli space",
  cites: ["berry1984", "pancharatnam1956"],
  uses: ["prop:helicity-conservation"],
  tags: ["berry-phase", "geometric-phase", "moduli-space", "vortex", "adiabatic"],
});
