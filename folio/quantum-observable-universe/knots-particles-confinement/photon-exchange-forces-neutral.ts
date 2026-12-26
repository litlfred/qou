import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:photon-exchange-forces-neutral",
  title: "Two commuting photons whose product is the vertex cube are both neutral",
  lean: { ref: "qou:QOU.TwoPhotonExchange.hecke_exchange_forces_neutral_unconditional" },
  uses: ["prop:two-photon-exponent-three", "def:photon", "prop:borromean-two-photon-factorisation", "prop:borromean-photon-factorisations"],
  tags: ["photon", "two-photon", "neutrality", "groebner"],
  proofs: ["prf:photon-exchange-forces-neutral"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster B). Covers TwoPhotonExchange. Domain; the Hecke algebra is modelled on explicit six-coordinate elements whose associativity, Hecke and braid relations are proved in the module. Sorry-free." },
  ],
});
