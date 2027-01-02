import { simulator } from "../../schema/builders";

/**
 * Little red dot throat, a labelled schematic of a CONDITIONAL conjecture
 * (owner card 2026-12-15, "Draw a labelled schematic"): Gabriel's horn r = 1/x
 * (exact volume π(1 − 1/X), area ≥ 2π ln X) with the three u-regimes of
 * conj:three-phase-balmer-cutoff as bands. No value of q₀ is drawn. Sympy
 * mirror computations/figures/lrd_throat/lrd_throat.py. Bean qou-2foe.
 */
export default simulator({
  label: "sim:lrd-throat",
  title: "Little red dot throat (conditional schematic)",
  html: "simulators/lrd_throat.html",
  uses: ["conj:three-phase-balmer-cutoff", "meqou-standard-model:thm:gabriels-horn-differential-redshift"],
  tags: ["little-red-dots", "gabriels-horn", "conditional", "schematic", "simulation"],
  defaultView: {
    name: "default",
    title: "Horn to depth $8$ with the three bands",
    params: { X: 8, mouth: "2", throat: "7/2" },
  },
});
