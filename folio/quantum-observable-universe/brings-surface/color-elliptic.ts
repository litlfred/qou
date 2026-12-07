import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:color-elliptic",
  lean: { ref: "qou:QOU.Brings.color_elliptic_of_powerSum",
    validation: "not_checked",
  },
  title: "Color cubic and its elliptic curves",
  uses: ["rem:braid-group-action", "rem:holonomy-trefoil"],
  proofs: ["prf:color-elliptic"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/color-elliptic-0.svg", blockIndex: 0, hash: "3b18553affcb" },
  ],
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "The Lean declaration color_elliptic only defines the cubic as a proposition, and color_elliptic_of_powerSum proves that any $X \\neq z$ with equal power-sum quartics satisfies it; smoothness, genus $1$, the birational map to 50a1, the branch sextic and the monodromy are not formalised.",
    },
  ],
});
