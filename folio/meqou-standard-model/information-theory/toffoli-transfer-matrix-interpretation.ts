import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-geometry-and-mass:prop:toffoli-transfer-matrix",
  label: "rem:toffoli-transfer-matrix-interpretation",
  title: "Explicit q-AND amplitudes at the aether value $q_0$",
  uses: [
    "meqou-geometry-and-mass:prop:toffoli-transfer-matrix",
    "prop:local-aether-q",
  ],
});
