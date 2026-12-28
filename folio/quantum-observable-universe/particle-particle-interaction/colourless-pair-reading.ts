import { definition } from "../../schema/builders";

export default definition({
  label: "def:colourless-pair-reading",
  title: "The colour reading of two colourless particles",
  defines: ["colour-reading"],
  lean: { ref: "qou:QOU.TwoParticleReading.read" },
  uses: ["prop:colour-singlet-flavour-generator"],
  cites: ["temperley-lieb1971", "kauffman-lins1994"],
  tags: ["temperley-lieb", "colour-singlet", "transcription"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "Lean: the module State, the maps e, pos, neg, the vector singlets and the functional read in QOU/Nuclear/TwoParticleReading.lean; the Temperley-Lieb relations are `relations`. That this rank five module is the space of invariants in the six-fold tensor power of the colour representation is the standard Temperley-Lieb model and is cited, not proved in Lean.",
    },
  ],
});
