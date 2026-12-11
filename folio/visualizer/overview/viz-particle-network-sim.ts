import { simulator } from "../../schema/builders";

/**
 * Graph networks and braid-word reconnection on the ring-mesh stepper (qou-mesh, compiled to
 * WebAssembly): Kirchhoff networks over Z/N, Bring's graph, and vortex crossing counts.
 */
export default simulator({
  label: "sim:viz-particle-network",
  title: "Networks and braid-word reconnection on a finite ring (Rust/WASM)",
  html: "simulators/qou_ring_mesh.html",
  uses: ["quantum-observable-universe:def:electrical-network", "quantum-observable-universe:prop:discrete-quantum-pressure"],
  tags: ["visualizer", "particle-network", "vortex-reconnection", "braid", "simulation"],
  defaultView: {
    name: "borromean-flip",
    title: "Borromean braid word, third letter flipped",
    params: { scene: "bring", model: "kirchhoff", word: "1 -2 1 -2 1 -2", strands: 3, flip: 2 },
  },
  views: [
    {
      name: "hopf",
      title: "Hopf link: one linking number",
      params: { scene: "k4", model: "kirchhoff", word: "1 1", strands: 2 },
    },
    {
      name: "bring-network",
      title: "Bring's graph as a network (edge resistance 29/60)",
      params: { scene: "bring", model: "kirchhoff" },
    },
  ],
});
