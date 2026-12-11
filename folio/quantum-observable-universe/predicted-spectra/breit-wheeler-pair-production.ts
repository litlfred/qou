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
  uses: ["def:photon", "def:positron-knot", "sec:knot-notation-convention"],
  cites: ["kazhdan-lusztig1979"],
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Owner, 2026-12-07: \"Fix all issues and keep trying to close gaps.\" The sentence \"the positron's word ... its amplitude in the product is open\" is replaced by the proved identity of the 2026-12-07 audit: in the mirror basis the coefficient of sigma0^-1 sigma1^-1 sigma0^-1 in gamma(phi)gamma(psi) is phi01 psi0 + phi1 psi01, the electron's, because the mirror basis is unitriangular over the standard basis (Kazhdan-Lusztig 1979). Lean: `breitWheelerProduct_mirror_ce`, `mirrorCoords_ce`, `positronWord_eq`, `ofMirror_mirrorCoords`, `mirrorCoords_ofMirror` in the sibling .lean (lean-direct, exit 0, no sorry). No producer, witness, number or q0 changed.", see: "docs/audits/2026-12-07-breit-wheeler-positron-amplitude.md" },
  ],
  lean: { ref: "qou:QOU.MassTheory.BreitWheelerPairProduction",
    validation: "not_checked",
  },
});
