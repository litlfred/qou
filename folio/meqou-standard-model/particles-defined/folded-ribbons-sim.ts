import { simulator } from "../../schema/builders";

/**
 * The particle links as closed strips of triangles on regular tetrahedra, to turn and to
 * fold step by step. Three.js r128 is served from simulators/lib/vendor.
 * Checker: computations/figures/folded_ribbons/check.mjs. Beans qou-brv0, qou-brv1.
 */
export default simulator({
  label: "sim:folded-ribbons",
  title: "Particles folded on tetrahedra",
  html: "simulators/folded_ribbons.html",
  uses: ["def:neutrino-knot", "def:electron-knot", "def:muon", "def:categorical-proton", "def:categorical-neutron", "def:higgs-field"],
  tags: ["ribbon", "tetrahedron", "simulation"],
  defaultView: { name: "default", title: "The neutrino", params: { card: "neutrino" } },
  views: [
    { name: "neutrino", title: "The neutrino", params: { card: "neutrino" } },
    { name: "electron", title: "The electron", params: { card: "electron" } },
    { name: "muon", title: "The muon", params: { card: "muon" } },
    { name: "proton", title: "The proton", params: { card: "proton" } },
    { name: "neutron", title: "The neutron", params: { card: "neutron" } },
    { name: "higgs-mass-mechanism", title: "The Higgs mass mechanism", params: { card: "figure-eight" } },
  ],
});
