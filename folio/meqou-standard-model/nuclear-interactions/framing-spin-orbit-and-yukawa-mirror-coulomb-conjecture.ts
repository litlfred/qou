import { definition } from "../../schema/builders";

export default definition({
  label: "def:framing-spin-orbit-and-yukawa-mirror-coulomb",
  renamedFrom: ["conj:framing-spin-orbit-and-yukawa-mirror-coulomb"],
  title:
    "The model's choice of the framing Thomas--Dirac spin--orbit energy carrier, charge-symmetric mirror placement, and single-Yukawa packed-site Coulomb potential",
  lean: {
    ref: "qou:QOU.Nuclear.FramingSpinOrbitShellAndYukawaMirrorCoulomb.FramingSpinOrbitAndYukawaMirrorCoulombClass",
  },
  tracking: ["qou-ac6s", "qou-10v9"],
  uses: [
    "prop:framing-spin-orbit-shell-and-yukawa-mirror-coulomb",
    "def:strong-charge-symmetric",
    "def:site-packed-charge",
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
    { kind: "note", date: "2027-01-02", body: "Symbol corrected on the owner's card tap of 2027-01-02 09:05Z: the scale squares q - 1/q (Lean `hSkeinUnit`, the next proposition and the computation), not hbar_q = 1 - 1/q. No computed value changed. The scale is free of the theorem's premises: `QOU.Nuclear.LateChoicesFree.magic_pattern_every_scale`." },
    { kind: "status", date: "2027-01-01", body: "Kind conjecture -> definition on the owner's card tap of 2027-01-01 18:04Z, \"Apply all 12, open one PR\" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMFbRowKhrbJ7FRYK9pY4ogd), under the one-rule relabelling of the same day: the block fixes a choice of the model, so it is a definition. The Lean class is kept as the formal statement of the choice. No predicted value changed. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-nuclear-interactions/`." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): FramingSpinOrbitAndYukawaMirrorCoulombClass" },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): forward-link [strong charge symmetry](#conj:strong-charge-symmetric) | forward-link [packed $\\Lambda_{\\mathrm{FCC}}$ sites](#conj:site-packed-charge)" },
    {
      kind: "status",
      date: "2026-12-08",
      body: "Explicit `[Conditional]` hypothesis carrier (`FramingSpinOrbitAndYukawaMirrorCoulombClass` in `QOU/Nuclear/FramingSpinOrbitShellAndYukawaMirrorCoulomb.lean`, `0` global instances, integer consistency witness `trivialModelFramingSpinOrbitAndYukawaMirrorCoulomb`) for bean `qou-ac6s` (parent `qou-10v9`), separating the proved Stage-T2 algebraic theorems of `prop:framing-spin-orbit-shell-and-yukawa-mirror-coulomb` from the physical scale and single-Yukawa site-convolution hypotheses evaluated in `rem:framing-spin-orbit-shell-and-yukawa-mirror-coulomb-comparison`.",
    },
  ],
});
