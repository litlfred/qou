import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-standard-model:prop:local-aether-q",
  label: "rem:q-deformed-double-slit",
  title: "Macroscopic scattering and the $q$-deformed double slit",
  uses: [
    "meqou-standard-model:ex:photon-wavefront",
    "meqou-standard-model:rem:breit-wheeler-vertex",
    "meqou-standard-model:def:double-slit-q-phase",
  ],
  tags: ["double-slit", "q-deformation", "scattering", "reeb", "torsion", "dirac", "wavefront", "color-content"],
  simulator: { ref: "sim:q-double-slit" },
});
