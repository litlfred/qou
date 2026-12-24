import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:framing-spin-orbit-and-yukawa-mirror-coulomb",
  title:
    "Conditional identification of the framing Thomas--Dirac spin--orbit energy carrier, charge-symmetric mirror placement, and single-Yukawa packed-site Coulomb potential",
  lean: {
    ref: "qou:QOU.Nuclear.FramingSpinOrbitShellAndYukawaMirrorCoulomb.FramingSpinOrbitAndYukawaMirrorCoulombClass",
  },
  tracking: ["qou-ac6s", "qou-10v9"],
  uses: [
    "prop:framing-spin-orbit-shell-and-yukawa-mirror-coulomb",
    "conj:strong-charge-symmetric",
    "conj:site-packed-charge",
  ],
  cites: ["mayer1949", "haxel-jensen-suess1949", "nolen-schiffer1969"],
  tags: [
    "spin-orbit",
    "magic-numbers",
    "mirror-nuclei",
    "coulomb",
    "yukawa-potential",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): FramingSpinOrbitAndYukawaMirrorCoulombClass" },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): forward-link [strong charge symmetry](#conj:strong-charge-symmetric) | forward-link [packed $\\Lambda_{\\mathrm{FCC}}$ sites](#conj:site-packed-charge)" },
    {
      kind: "status",
      date: "2026-12-08",
      body: "Explicit `[Conditional]` hypothesis carrier (`FramingSpinOrbitAndYukawaMirrorCoulombClass` in `QOU/Nuclear/FramingSpinOrbitShellAndYukawaMirrorCoulomb.lean`, `0` global instances, integer consistency witness `trivialModelFramingSpinOrbitAndYukawaMirrorCoulomb`) for bean `qou-ac6s` (parent `qou-10v9`), separating the proved Stage-T2 algebraic theorems of `prop:framing-spin-orbit-shell-and-yukawa-mirror-coulomb` from the physical scale and single-Yukawa site-convolution hypotheses evaluated in `rem:framing-spin-orbit-shell-and-yukawa-mirror-coulomb-comparison`.",
    },
  ],
});
