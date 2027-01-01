import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "note", date: "2026-12-10", body: "Formalised for every $n$ (owner card 2026-12-10, \"Formalise general n\"): `braid_action_tensor V m : BraidGroup m →* Aut (tensorPow V (m + 1))` out of the corpus Artin presentation, from `far_comm` and `braid_rel` (induction on $n$, generators indexed from 0) and `topGen_braid` (coherence plus `yang_baxter_braiding`). No ring, no `sorry`, no custom axiom; axioms propext, Classical.choice, Quot.sound. Compiled single-threaded 2026-12-10." },
  ],
  label: "prop:braid-action-tensor",
  lean: { ref: "qou:QOU.Braiding.braid_action_tensor_spec",
    validation: "not_checked",
  },
  title: "Braid-group action on tensor powers",
  tags: ["braid-group", "braided-monoidal", "yang-baxter"],
  uses: ["def:quantum-observable-universe"],
  proofs: ["prf:braid-action-tensor"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/braid-action-tensor-0.svg", blockIndex: 0, hash: "53f1ba09bdc7" },
  ],

});
