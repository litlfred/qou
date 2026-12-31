import { prose } from "../../schema/builders";

export default prose({
  label: "prose:outro-particle-interactions",
  title: "Chapter close — Particle Interactions and Nuclear Structure",
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Integrated PR #21907 (QOU.Nuclear.NuclearGDRAndDipolePolarizabilityBridge; witness computations/nuclear/nuclear-gdr-and-dipole-polarizability.witness.json: TRK sum rule, Migdal-Droplet dipole polarizability 48Ca..208Pb, SJ/GT hybrid GDR, Danos-Okamoto splitting, polarizability-skin correlation) and PR #21908 (QOU.Nuclear.NeutronStarEOSTOVAndGW170817Bridge; witness computations/nuclear/neutron-star-eos-tov-and-gw170817.witness.json: zero-fit #21820 saturation EOS/TOV/GW170817 clearing all 4 astrophysical benchmarks).",
    },
  ],
});
