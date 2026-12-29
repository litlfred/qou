import { definition } from "../../schema/builders";

export default definition({
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner card tap 2026-12-29 (thread \"Separate coordinate-free definitions from chart computations\", epic qou-x2v3), verbatim option \"Sum over the particles\" on \"Define lepton number as a sum over the particles present?\": lepton number is now a function of the state, the sum of the particles' lepton charges, so it no longer depends on a chosen sequence of moves or on a normal form. Conservation in beta decay and independence of the path are proved in prop:lepton-number-additive. Old wording (to the bin): \"**Lepton number** is the count of Skein smoothings applied to the nuclear normal form.\\n\\nLet $\\mathcal{N}$ be a nuclear link in Gröbner–Shirshov normal form. Let $\\mathcal{N}'$ be obtained from $\\mathcal{N}$ by a sequence of $k$ Skein crossing changes. The lepton number of this transition is $L = k$.\" The old count changed when a crossing was changed and changed back, and it mixed smoothings with crossing changes. The old Lean sibling wrapped an integer and assumed the pair sum in a structure field; it is replaced." },
  ],
  label: "def:lepton-number-categorical",
  defines: ["lepton-number-categorical"],
  title: "Lepton number",
  tags: [
    "lepton-number",
    "conservation-law",
    "categorical",
    "weak-force",
    "coordinate-free",
  ],
  lean: { ref: "qou:QOU.Archimedean.LeptonNumber" },
  uses: ["def:lepton", "def:antiparticle"],
});
