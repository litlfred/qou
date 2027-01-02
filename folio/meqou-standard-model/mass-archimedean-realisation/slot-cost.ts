import { definition } from "../../schema/builders";

export default definition({
  label: "def:slot-cost",
  title: "The cost of a slot and the energy of a word",
  defines: ["slot-cost", "energy-of-a-word"],
  tags: ["mass-tower", "energy"],
  uses: ["def:mass-tower-colour-fidelity", "rem:mtower-assumed-principles"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner card taps by Carl 2026-12-29: 20:12:40Z \"Yes, all six\" on \"Split rows N5, N18, N28, N47, N64 and N69 as drafted?\". The draft said that the energy of a word is lambda times the sum of the logarithms of its slot factors; the weights and the vacuum subtraction of def:mass-tower-colour-fidelity are written out here." },
  ],
});
