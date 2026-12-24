import { simulator } from "../../schema/builders";

export default simulator({
  label: "sim:torus-at-q",
  title: "Torus at $q$: shears, traces and quantum traces of Bring's systole torus",
  html: "simulators/torus_at_q.html",
  uses: ["rem:bring-systole-torus-skein"],
  tags: ["bring", "one-holed-torus", "shear-coordinates", "quantum-torus", "root-of-unity", "interactive"],
  defaultView: {
    name: "default",
    title: "Bring's systole torus at $N = 5$",
    params: { N: 5, depth: 5 },
  },
});
