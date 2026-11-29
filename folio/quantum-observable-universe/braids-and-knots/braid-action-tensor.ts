import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `braid_action_tensor` builds the representation of $B_3$ on $V^{\\otimes 3}$ from the Yang–Baxter equation; the homomorphism $B_n \\to \\mathrm{Aut}(V^{\\otimes n})$ for general $n \\geq 2$ is not formalised." },
  ],
  label: "prop:braid-action-tensor",
  lean: { ref: "qou:QOU.Braiding.braid_action_tensor",
    validation: "not_checked",
  },
  title: "Braid-group action on tensor powers",
  tags: ["braid-group", "braided-monoidal", "yang-baxter"],
  uses: ["def:quantum-observable-universe"],
  proofs: ["prf:braid-action-tensor"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/braid-action-tensor-0.svg", blockIndex: 0, hash: "0d1faa325318" },
  ],

});
