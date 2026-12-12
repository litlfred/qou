import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:quantum-weyl-colour-swap-is-lusztig",
  title: "The explicit colour swap is Lusztig's quantum Weyl element",
  tracking: ["qou-qwls"],
  uses: ["prop:quantum-weyl-colour-swap"],
  cites: ["lusztig1993"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Split from prop:quantum-weyl-colour-swap (owner standing rule 2026-12-11: no real proof → conjecture + tracking bean). The identification was checked only by the exact probe computations/braiding/quantum_weyl_colour_swap_probe.py, which is not a proof. Tracking bean qou-qwls.",
    },
  ],
  tags: ["colour", "quantum-group", "braid-group", "lusztig"],
});
