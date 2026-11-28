import { prose } from "../../schema/builders";

// Intro 0.0.4: a light pointer to the interactive simulators and to the
// compute stack they run on (owner request 2026-11-28).
export default prose({
  label: "prose:intro-simulations",
  title: "Simulators",
  tags: ["navigation", "simulator", "compute"],
  uses: [
    "sim:double-slit-analytical",
    "sim:q-double-slit",
    "sim:brings-surface",
    "sim:quantum-brings-surface",
    "sim:beta-decay-halflife",
    "sim:beta-decay-braid",
    "sim:knot-atom-diagrams",
    "sim:knot-periodic-table",
    "app:compute-libraries",
  ],
});
