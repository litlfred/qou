import { simulator } from "../../schema/builders";

/**
 * Ring Mesh Stepper: one amplitude per site in the integers mod N, stepped by
 * ring operations (qou-mesh, Rust compiled to wasm). Scenes: square grid,
 * fold ribbon, double slit, tetrahedron, Bring map graph; models: step
 * dynamics and the Kirchhoff network. The step rules are readings, not
 * theorems. Figures made from it carry a provenance record in figures/.
 */
export default simulator({
  label: "sim:ring-mesh-stepper",
  title: "Ring Mesh Stepper",
  html: "simulators/qou_ring_mesh.html",
  uses: ["quantum-observable-universe:prop:kron-reduction"],
  tags: ["visualizer", "ring-mesh", "electrical-network", "finite-ring", "simulation"],
  defaultView: {
    name: "default",
    title: "Square grid, integers mod 101, $q = 3$",
    params: { scene: "grid", model: "step", mod: 101, q: 3 },
  },
  views: [
    {
      name: "slit-60-steps",
      title: "Double slit after 60 pressure steps, integers mod 101, $q = 3$",
      params: { scene: "slit", model: "step", mod: 101, q: 3, rule: "pressure", steps: 60 },
    },
    {
      name: "bring-kirchhoff",
      title: "Bring map graph as an electrical network, integers mod 101",
      params: { scene: "bring", model: "kirchhoff", mod: 101, q: 3 },
    },
  ],
});
