import { definition } from "../../schema/builders";

export default definition({
  label: "def:breit-wheeler-pair-production",
  defines: ["breit-wheeler-pair-production"],
  title: "Breit--Wheeler pair production (categorical)",
  tags: [
    "breit-wheeler",
    "pair-production",
    "photon",
    "electron",
    "positron",
    "hecke-algebra",
    "colored-photon",
    "normal-form",
  ],
  uses: ["def:photon", "def:categorical-pair-production", "meqou-foundations:def:q-step", "def:antiparticle", "def:positron-knot", "sec:particle-knot-notation"],
  cites: [],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "The lepton channel is now a trace. The coefficient on sigma0 sigma1 sigma0, phi01 psi0 + phi1 psi01, is not a class function (sigma1 sigma0 sigma1^-1 has 1, sigma0 has 0), so it is no longer called the lepton channel. Lean: `breitWheeler_reading`, `BWHecke3.chi21`, `BWHecke3.chi21_isBlock`. Owner card 2026-12-28 17:26Z, \"All four, as drafts\"." },
    { kind: "status", date: "2026-12-22", body: "Lean link moved from the carrier `QOU.Archimedean.BreitWheelerPairProduction` (coefficients of sigma0^2, an older reading of two photons) to `QOU.Archimedean.breitWheeler_channels`, which states the product of this block. The three-strand algebra and the theorems listed below moved from the sibling .lean into the library module `QOU.MassTheory.BreitWheelerProduct`. The statement is unchanged." },
    { kind: "status", date: "2026-12-07", body: "Owner, 2026-12-07: \"Fix all issues and keep trying to close gaps.\" The sentence \"the positron's word ... its amplitude in the product is open\" is replaced by the proved identity of the 2026-12-07 audit: in the mirror basis the coefficient of sigma0^-1 sigma1^-1 sigma0^-1 in gamma(phi)gamma(psi) is phi01 psi0 + phi1 psi01, the electron's, because the mirror basis is unitriangular over the standard basis (Kazhdan-Lusztig 1979). Lean: `breitWheelerProduct_mirror_ce`, `mirrorCoords_ce`, `positronWord_eq`, `ofMirror_mirrorCoords`, `mirrorCoords_ofMirror` in the sibling .lean (lean-direct, exit 0, no sorry). No producer, witness, number or q0 changed.", see: "docs/audits/2026-12-07-breit-wheeler-positron-amplitude.md" },
  ],
  lean: { ref: "qou:QOU.Archimedean.breitWheeler_reading",
    validation: "leanok",
  },
});
