import { simulator } from "../../schema/builders";

/**
 * Double slit on the ring-mesh stepper: a grid with a wall row and two openings, stepped by
 * exact ring operations in Z/N (qou-mesh, compiled to WebAssembly).
 */
export default simulator({
  label: "sim:viz-double-slit",
  title: "Double slit on a finite-ring mesh (Rust/WASM)",
  html: "simulators/qou_ring_mesh.html",
  uses: ["quantum-observable-universe:prop:discrete-quantum-pressure"],
  tags: ["visualizer", "double-slit", "finite-ring", "quantum-pressure", "simulation"],
  defaultView: {
    name: "slit-mod-101",
    title: "Two openings, integers mod 101, pressure step",
    params: { scene: "slit", mod: 101, q: 3 },
  },
  views: [
    {
      name: "slit-mod-12",
      title: "Two openings, integers mod 12 (zero divisors)",
      params: { scene: "slit", mod: 12, q: 5 },
    },
    {
      name: "slit-kirchhoff",
      title: "Two openings as an electrical network",
      params: { scene: "slit", mod: 101, model: "kirchhoff" },
    },
  ],
});
