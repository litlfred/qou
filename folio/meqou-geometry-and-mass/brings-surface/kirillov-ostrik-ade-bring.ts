import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:kirillov-ostrik-ade-bring",
  lean: {
    ref: "qou:QOU.BringsSurface.KirillovOstrikADE.kirillovOstrik_icosahedral_level",
    validation: "leanok",
  },
  title:
    "Kirillov–Ostrik algebras at the icosahedral level: $E_8$ at $k = 28$ carries the Fibonacci twist",
  uses: [
    "conj:klein-bring-icosahedral-bridge",
    "prop:separable-algebras-level-k",
    "prop:type-d-algebra-level-k",
    "prop:exceptional-algebras-level-k",
    "prop:exceptional-algebras-local-modules",
    "prop:type-d-algebra-local-modules",
  ],
  cites: ["kirillov-ostrik2002", "mckay1980graphs", "klein1888"],
  tags: [
    "icosahedral",
    "triangle-2-3-5",
    "roots-of-unity",
    "ade",
    "mckay",
    "fibonacci",
    "temperley-lieb",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-23", body: "Issue #18382: the list itself is now prop:separable-algebras-level-k, proved for every level. Type D is constructed in prop:type-d-algebra-level-k, types E6 and E8 in prop:exceptional-algebras-level-k. The list of local modules of the E8 algebra is prop:exceptional-algebras-local-modules (bean qou-kos1)." },
    {
      kind: "status",
      date: "2026-12-05",
      body: "Owner card 2026-12-05 (add a block in the Bring chapter). Lean: QOU/BringsSurface/KirillovOstrikADE.lean (twist test, E6/E8 local weights, Coxeter spectra, McKay, two-label S-positivity to level 120), HeckeTemperleyLieb/KirillovOstrikDEven.lean (D series), QOU/Transcendental/HeckeTemperleyLieb/KirillovOstrikSPositivityReal.lean (the one archimedean step). The classification itself and the E8 local-module list are cited. Audit: docs/audits/2026-12-04-kirillov-ostrik-ade.md.",
    },
    { kind: "note", date: "2026-12-14", body: "The three further facts are proved by the same Lean library (moved from prose)." },
  ],
});
