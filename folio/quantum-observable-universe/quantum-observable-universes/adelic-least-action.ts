import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:adelic-least-action",
  title: "Least action at every place of the function field",
  lean: { ref: "qou:QOU.LeastAction.AdelicLeastAction.LeastActionAtEveryPlace" },
  tracking: ["qou-0fgy"],
  uses: [
    "conj:least-action-principle",
    "def:dequantised-action",
    "lem:degree-max-plus-homomorphism",
  ],
  cites: ["einsiedlerkapranovlind2006", "litvinov2007"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-29",
      body:
        "Owner card 2026-12-29, \"A + B: also adelic conjecture\" (thread \"Generalise least action beyond ordered rings\"). Stated, untested: no computation yet evaluates the selected words at the finite places of Q(q). Lean carrier is a content-bearing class with no instance.",
    },
  ],
  tags: ["least-action", "tropical", "adelic", "valuation", "selection-rule"],
});
