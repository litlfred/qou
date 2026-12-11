import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:gs-spectral-sum-finite",
  tracking: ["qou-31mb"],
  title:
    "Finiteness of the GS residue spectral sum",
  uses: ["conj:gs-residue-at-root-existence"],
  tags: [
    "gs-filtration",
    "spectral-sequence",
    "finiteness",
    "confinement-level",
    "noncomputable-opaque",
    "audit-flag-13a",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Lean: the earlier encoding (QOU.BraidKnot.spectral_sum_finite) was the tautology that Fin n has n elements, so it said nothing about the claim; it is in fsh-guts at retired-lean/empty-conjecture-lean-2026-12-11/ (owner card 2026-12-11, \"Retire Lean + beans (Recommended)\"). The conjecture stands with no Lean link until its objects exist; the missing objects are tracked by qou-31mb." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): **Lean encoding.** Cast as a tautology over the compact domain `Fin levelBound` in `spectral_sum_finite`. The substantive claim is that `levelBound` correctly represents the confinement level.\n\nProving the bound requires formalising $\\mathrm{ConfinementLevel}$ and establishing" },
  ],
});
