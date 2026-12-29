import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-normal-word-basis",
  title: "The normal words of $H_{m+1}(q)$ are a basis of $(m+1)!$ elements",
  lean: { ref: "qou:QOU.SchurWeyl.HeckeGS.normalWords_basis_card" },
  uses: ["def:hecke-normal-form", "prop:nuclear-groebner-reduction", "unital-groebner-bases:thm:ugb-main-theorem"],
  cites: ["kangleeleeoh2002", "bokut2001"],
  tags: ["hecke-algebra", "normal-form", "groebner-basis", "bruhat-order", "ring-first"],
  proofs: ["prf:hecke-normal-word-basis"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-29",
      body: "Moved to Volume I from items 1 to 3 of `prop:shell-closure-normal-form` and the basis half of its proof, so that Volume II applies it to the sequential nuclear build in one line (owner plan DR-3662, issue #21446, step 5; owner card \"All five\", 2026-12-29). Lean: `QOU.SchurWeyl.HeckeGS.normalWords_basis_card` (lean/HeckeTemperleyLieb/HeckeGroebnerShirshovNormalWords.lean, generic `[CommRing K]`); confluence `heckeCompleted_isGrobnerShirshovBasis` (QOU/GrobnerShirshov/HeckeCompletion.lean). No Lean change.",
    },
  ],
});
