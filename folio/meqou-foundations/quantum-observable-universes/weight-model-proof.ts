import { proof } from "../../schema/builders";

export default proof({
  label: "prf:weight-model",
  title: "Proof for the weight model",
  lean: { ref: "qou:QOU.CartanUniverse.universe_exists_every_item" },
  uses: [
    "prop:weight-model",
    "def:quantum-observable-universe",
    "def:fundamental-object",
  ],
  cites: ["kassel1995"],
  authorNotes: [
    { kind: "note", date: "2026-12-28", body: "Checked in Lean with every step proved (`QOU/Core/GroupAlgebraObservableUniverse.lean`): the prime is `exists_odd_prime`, the group algebra `hopfHaarA`, the kernel of the product `free_kerMul` and `kerFork_isLimit`, the vanishing of invariants `fixed_eq_zero`, the conjugacy class `reflections`, the two traces `truncation`, and the model `qouModel`. Rigidity comes from the right duals of representations of a group and the braiding." },
  ],
});
