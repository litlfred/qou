import { remark } from "../../schema/builders";

export default remark({
  authorNotes: [
    { kind: "note", date: "2027-01-02", body: "Owner card answer 2027-01-02, verbatim option \"On V, charge kept apart (Recommended)\": the writhe, linking number and winding of a lepton word are counted on V." },
    { kind: "refined-framing", date: "2027-01-01", body: "Owner card 2027-01-01: a baryon is the Borromean word alone, without a separate Hopf summand. Where a note below names the oriented Hopf summand as a remaining difference between a nucleon and its mirror, that difference is withdrawn; the strand weights are the only one." },
    { kind: "status", date: "2026-12-26", body: "The amphichirality of the Borromean rings, as a link in space without an order of its components, is `QOU.MathlibExt.PL.GeomBraid.borromean_amphichiral`; `alternating_amphichiral` is the same for the closure of (σ₀σ₁⁻¹)^k, every k." },
    { kind: "refined-framing", date: "2026-12-07", body: "Reworded to the owner rulings of 2026-12-07: crossing reversal is parity P, word reversal is time reversal T, braid inversion is PT. The former reading \"time reversal corresponds to chirality reversal\" is withdrawn; the barrier is a barrier against chirality reversal, which on the palindromic electron word is braid inversion. Title reworded accordingly; the label is kept so links survive. No number and no E_flip statement changed. Left for the owner: the composite-fermion item 1 (the Borromean word is conjugate to its mirror, `borromean_isConj_mirror`, so the mirror does not separate the proton class), the neutrino row (its closure is the amphichiral unknot; only the framing changes sign), and the trefoil-first wording for the electron.", see: "docs/audits/2026-12-07-antiparticle-cp-image.md" },
    { kind: "status", date: "2026-12-07", body: "Owner, 2026-12-07: \"Fix all issues and keep trying to close gaps.\" The three items left above are now restated. Composite fermions: the Borromean rings are amphichiral (Rolfsen App. C; `borromean_isConj_mirror`), the constituents are unknots, so E_flip(p) = E_flip(n) = +infinity no longer follows from the link type; the block says so, and names the strand weights (C, not a chirality reversal) and the oriented Hopf summand as the only remaining differences. The former Milnor-invariant and constituent-trefoil items are withdrawn. Electron: now the oriented Hopf-link closure of sigma0 sigma1 sigma0 (linking number +1 against -1); the trefoil is mentioned only as the backup. Neutrino row: no link-type barrier; only the framing sign changes. The block's claim now holds for chiral oriented closures (electron, meson, muon, tau) only; the title is kept pending the owner.", see: "docs/audits/2026-12-07-antiparticle-cp-image.md" },
  ],
  label: "rem:time-reversal-energy-barrier",
  title: "Chirality reversal requires infinite energy in the observable sector",
  interprets: "meqou-standard-model:prop:antiparticle-crossing-reversal",
  uses: [
    "meqou-standard-model:def:electron-knot",
    "rem:pair-creation-energy",
    "meqou-foundations:prop:braid-crossing-mirror-markov-shift",
    "meqou-geometry-and-mass:prop:t-from-trace-cyclicity",
    "meqou-standard-model:def:antineutrino-knot",
    "meqou-standard-model:def:categorical-proton",
    "meqou-foundations:prop:milnor-triple-number",
    "meqou-foundations:prop:markov-theorem",
  ],
  tags: [
    "time-reversal", "parity", "chirality-reversal", "energy-barrier", "topological-protection",
    "electron", "proton", "neutron", "feynman-stueckelberg",
  ],
});
