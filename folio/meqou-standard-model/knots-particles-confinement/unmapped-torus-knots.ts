import { remark } from "../../schema/builders";

export default remark({
  label: "rem:unmapped-torus-knots",
  title: "Unmapped genus-$4$ torus knot generators",
  interprets: "meqou-geometry-and-mass:prop:torus-knot-generators",
  tags: [
    "torus-knot",
    "genus-4",
    "saturating",
    "unmapped",
    "strong-force",
    "weak-force",
  ],
  uses: [
    "meqou-geometry-and-mass:prop:torus-knot-generators",
    "def:beta-decay-skein",
    "ident:electroweak-higgs-torus-link-triplet",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card 2027-01-02, relayed by the swarm manager. On \"Knot T(3,5): correct the roughly 12 pages that call it the weak force or boson, so that they call it the vertex of the weak interaction (an assumption), with W, Z and Higgs as the links T(2,4), T(2,6), T(2,8)?\": \"Yes, correct them (Recommended)\". On \"Which vertex is the knot T(3,5) in the book?\": \"Beta decay (Recommended)\". The gg to c cbar reading is now a rejected alternative. The sentence that T(3,5) might encode the electroweak mixing is left out. Former wording: \"Alternatively, $T_{3,5}$ encodes the electroweak mixing between leptonic and quark sectors.\" and \"This reading is more consistent than the weak-mediator guess, which collides with the electroweak-triplet assignment $W = T_{2,4}$: the charged weak boson is a genus-zero torus link, not $T_{3,5}$. It also reconciles the [Standard-Model appendix](#meqou-annexes:prose:sm-params-quark-masses), where the quark masses are open precisely because quarks carry no independent knot: the second-generation quark is a threaded constituent leg, not a standalone carrier.\"." },
    { kind: "refined-framing", date: "2026-11-20", body: "Owner ruling 2026-11-20 (option B of `docs/audits/2026-11-20-up-quark-electron-knot-clash.md`): a quark is an unknot strand of the pure Borromean braid $\\mathcal{B}_3$ (`def:up-quark`); $T_{2,3}$ and $T_{2,3}^{\\sigma}$ are the lepton partners of $\\mathfrak{u}$ and $\\mathfrak{d}$, not their knot types. The identification in this block was reworded on that date; its mathematics was not changed. Assumed: the genus-1 to genus-3 torus knots were assigned to quarks as well as leptons. Still valid: the genus bookkeeping and the count of unused genus-4 generators, now read as the lepton sector plus the quarks' lepton partners. Needs re-scoping: the sentence 'Standard Model fermions exhaust at genus 3', since quarks (unknot strands) carry genus 0." },
  ],
});
