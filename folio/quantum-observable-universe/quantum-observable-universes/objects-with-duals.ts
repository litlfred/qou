import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:objects-with-duals",
  title: "The objects with duals are those with finitely generated projective fibre",
  lean: { ref: "qou:QOU.Core.FunctorialModels.objects_with_duals",
    validation: "leanok",
  },
  uses: [
    "def:quantum-universe-model",
    "def:quantum-observable-universe",
    "def:snake-identity",
  ],
  cites: ["pareigis1971"],
  proofs: ["prf:objects-with-duals"],
  tags: ["rigidity", "dual", "finite-projective", "quantum-observable-universe"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "Proved in Lean over any commutative ring, with standard axioms (bean qou-z3rb). `MathlibExt.DualizableFibre` has the general statement for a strong monoidal functor to modules; `objects_with_duals` bundles items 1 to 3. The rigidity condition of def:quantum-observable-universe was restricted to objects with finitely generated projective fibre for this reason (owner card 2026-12-28 01:07Z).",
    },
  ],
});
