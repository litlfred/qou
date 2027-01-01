import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fcc-bragg-reflection",
  lean: {
    ref: "qou:QOU.Core.FccBragg.fcc_bragg_reflection",
  },
  title: "Bragg reflection from the face-centred cubic lattice",
  cites: ["friedrich-knipping-laue1912", "bragg-bragg1913", "ashcroft-mermin1976"],
  proofs: ["prf:fcc-bragg-reflection"],
  tags: ["fcc-lattice", "crystal", "reciprocal-lattice", "bragg-law", "structure-factor"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "The Laue sum over any commutative ring, where it was over an integral domain. Owner 2026-12-23: 'If a proof is over a field, reprove COMMRING r'." },
    {
      kind: "status",
      date: "2026-12-21",
      body:
        "Lean, sorry-free: `QOU/Core/FccBragg.lean` (axioms propext/Classical.choice/Quot.sound). Over a commutative ring throughout; the Laue sum needs `ω^N = -1` and `ω^(2j) - 1` regular for `0 < j < N` (`LaueRoot`), which a primitive `2N`-th root of unity in a domain satisfies (`LaueRoot.of_isPrimitiveRoot`). Denominators are cleared (`λ²K = 1`, `d²|G|² = 1`, `A·g = 1`). Part (i) is `inRecip_iff`; (ii) `structureFactor_eq`, `laueAmp_eq_zero_of_not_dvd`, `laueAmp_fcc` (with `exists_site`, `site_injOn`: the sum visits each FCC site of the block once); (iii) `bragg_law`; (iv) `cubic_spacing`, `fcc_sumSq_mod`, `fcc_sumSq_ge_three`. No measured value enters: the cube edge `A` and the wavelength `λ` are free symbols. Requested by the owner, thread 'Prove Bragg spacing for crystals' (2026-12-21).",
    },
  ],
});
