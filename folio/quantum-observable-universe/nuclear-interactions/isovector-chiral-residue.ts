import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:isovector-chiral-residue",
  proofs: ["prf:isovector-chiral-residue"],
  title: "Binding isovector coefficient as the $W_\\lambda$ chiral residue (conditional)",
  uses: [
    "prop:mirror-baseline-cancellation",
    "rem:archimedean-chirality",
  ],
  lean: {
    ref: "qou:QOU.BraidKnot.binding_isovector_mirror_from_chiral",
  },
  tags: [
    "delta-lambda",
    "isovector",
    "chirality",
    "bring-surface",
    "conditional",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-01", body: "Status unchanged. Removed `conj:chirality-residue-mass-term` from uses: the mirror slope is derived from the hypothesis class `WLambdaChiralBinding` alone (Lean `binding_isovector_mirror_from_chiral`); the chiral/non-chiral split is cited to name the chiral component, and the prose link is kept (owner: propagation runs both ways)." },
    {
      kind: "note",
      date: "2026-11-24",
      body:
        "Relocated intact from `appendix-mass-binding-algorithms/mba-sidecar-isovector-chiral-residue` to Chapter 12 (`nuclear-interactions`) under `qou-mba8`, preserving label `prop:isovector-chiral-residue`. Consequence: once chiral weight $\\kappa$ is fixed by `BWVacuumRowIsHecke`, the mirror slope $b = 4\\kappa$ is parameter-free and unfitted.",
    },
  ],
});
