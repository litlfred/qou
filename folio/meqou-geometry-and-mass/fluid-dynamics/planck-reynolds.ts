import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-foundations:def:aether-parameter",
  label: "rem:planck-reynolds",
  title: "Planck--Reynolds number at the grain scale",
  uses: ["meqou-foundations:def:information-speed-of-light", "rem:madelung-fluid", "meqou-foundations:ex:q-connection", "def:q-navier-stokes"],
  tags: ["reynolds-number", "turbulence", "planck-scale", "fluid-dynamics"],
});
