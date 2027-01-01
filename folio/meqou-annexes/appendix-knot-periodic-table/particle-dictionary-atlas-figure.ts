import { diagram } from "../../schema/builders";

export default diagram({
  label: "fig:particle-dictionary-atlas",
  title: "The particle dictionary: each braid word, open and closed",
  caption: "Every particle that the dictionary assigns a braid word, drawn twice from the same word: closed (left), with the components of the closure coloured, and open (right), read bottom to top. Under each: the braid group, the number of components of the closure, the linking number or framing, and the closure's link type, all computed from the word; then the status of the identification of the word with the particle (Ruled: a stated convention of the dictionary; Defined: a definition block; Conditional and Open in grey italic) and the block that states it. The photon is drawn as its four weighted terms. A separate row gives the three torus-knot generators of Bring's surface. Rows that are not single words (quarks, the gluon octet, the graviton) are listed at the foot.",
  tags: ["figure", "braid-closure", "particle-dictionary", "annex"],
  uses: ["meqou-standard-model:rem:knot-particle-dictionary", "meqou-standard-model:def:antiparticle", "meqou-standard-model:def:photon", "meqou-standard-model:def:quark", "meqou-standard-model:def:electron-knot"],
  meta: {
    file: "figures/particle-dictionary/annex-grid.pdf",
    altFile: "figures/particle-dictionary/annex-grid.svg",
    generator: "computations/figures/particle_dictionary/gen_annex_grid.py",
  },
});
