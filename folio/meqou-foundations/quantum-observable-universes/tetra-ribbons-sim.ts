import { simulator } from "../../schema/builders";

/**
 * The braids, operators and particles of the book drawn one way: a crossing is
 * one regular tetrahedron and its ribbons are the middle thirds of the faces;
 * no crossing, no tetrahedron. One named view for each figure fig:ribbon-*.
 * Checker: computations/figures/tetra_ribbons/check.mjs. Bean qou-brv1.
 */
export default simulator({
  label: "sim:tetra-ribbons",
  title: "Braids as ribbons on tetrahedra",
  html: "simulators/tetra_ribbons.html",
  uses: ["def:braid-group"],
  tags: ["braid-group", "ribbon", "tetrahedron", "simulation"],
  defaultView: { name: "default", title: "A crossing and its inverse", params: { card: "crossing" } },
  views: [
    { name: "crossing", title: "A crossing and its inverse", params: { card: "crossing" } },
    { name: "braid-relation", title: "The braid relation", params: { card: "braid-relation" } },
    { name: "hecke-relation", title: "The Hecke relation", params: { card: "hecke-relation" } },
    { name: "time-of-a-pair", title: "The turn of a pair", params: { card: "time-of-a-pair" } },
    { name: "snake", title: "The snake identities", params: { card: "snake" } },
    { name: "cap-and-cup", title: "Cap and cup between strands", params: { card: "cap-and-cup" } },
    { name: "pairing", title: "The Frobenius pairing is a cap", params: { card: "pairing" } },
    { name: "time-by-parts", title: "Stokes for the time difference", params: { card: "time-by-parts" } },
    { name: "discrete-stokes", title: "Stokes: the difference crosses the pairing as its transpose", params: { card: "discrete-stokes" } },
    { name: "stokes-crossings", title: "Once round two lines is round each in turn", params: { card: "stokes-crossings" } },
    { name: "dirac-braiding", title: "The Dirac operator of a crossing, and its square", params: { card: "dirac-braiding" } },
    { name: "dirac-connection", title: "The Dirac operator of a connection", params: { card: "dirac-connection" } },
    { name: "dirac-twisted", title: "The twist of a connection by a one-form", params: { card: "dirac-twisted" } },
    { name: "strands", title: "The strands V, W and L", params: { card: "strands" } },
    { name: "photon", title: "The photon", params: { card: "photon" } },
    { name: "electron", title: "The electron", params: { card: "electron" } },
    { name: "positron", title: "The positron, mirror picture", params: { card: "positron" } },
    { name: "muon", title: "The muon", params: { card: "muon" } },
    { name: "tau", title: "The tau lepton", params: { card: "tau" } },
    { name: "neutrino", title: "The neutrino", params: { card: "neutrino" } },
    { name: "pion", title: "The pion π⁺", params: { card: "pion" } },
    { name: "proton", title: "The proton", params: { card: "proton" } },
    { name: "neutron", title: "The neutron", params: { card: "neutron" } },
    { name: "beta-vertex", title: "The word of beta decay", params: { card: "beta-vertex" } },
    { name: "w-boson", title: "The mass word of the W boson", params: { card: "w-boson" } },
    { name: "z-boson", title: "The word of the Z boson", params: { card: "z-boson" } },
    { name: "higgs", title: "The mass word of the Higgs boson", params: { card: "higgs" } },
  ],
});
