import { definition } from "../../schema/builders";

export default definition({
  label: "def:blowup-yekutieli",
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Corrected (bean qou-dlx3). The definition wrote kappa_n(v) for n >= 1 as if the class were a function of v, and stated that v is smooth exactly when all kappa_n(v) vanish. The class depends on the lifts chosen below level n (`QOU.LiftingDescent.TowerLifting.exists_choice_dependent`). Smoothness is now defined by a compatible sequence of lifts, and the obstruction level by the absence of a lift. The equivalence, under the hypothesis that it needs, is prop:tower-lifting-obstruction." },
    { kind: "status", date: "2026-12-23", body: "Owner, 2026-12-23, card \"Restate the lifting proposition so that every part is proved?\": \"Split it into two theorems\". The central extensions are given data, no longer produced by the brane tower. The brane tower supplies no central extension: the kernel of $TG \\to G$ is $\\mathrm{Lie}(G)$ with the adjoint action, and the extension splits (`prop:tangent-torsor-lifting`; bean qou-plof)." },
    {
      kind: "refined-framing",
      date: "2026-12-07",
      body: "Reclassified from proposition `prop:blowup-yekutieli` to definition (owner: \"Fix all as proposed\", 2026-12-07): the block defines smoothness through the tower and the obstruction level; it proves nothing beyond them. The gerbe hypothesis of prop:yekutieli-lifting is now stated. The Sobolev-regularity section (\"Blowup as cohomological obstruction\") moved, in its original wording, to the remark rem:blowup-yekutieli-sobolev. Previous title: \"Blowup mechanism as Yekutieli lifting obstruction in the brane tower\". The first section previously read: \"The recursive brane tower with jet prolongations produces a sequence of central extensions of gerbes [...] A velocity field $v$ on the state bundle is **smooth** if and only if it lifts through the entire tower. It admits a compatible representative at every level $A_n$.\"",
    },
    {
      kind: "note",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`, `qou-88nf`): `2026-08-30-conditional-classes-still-vacuous-after-bundle-removal.lean` records replacing the vacuous blow-up rate existential on `QOU.AlgebraicSubstrate.BlowupYekutieli` with this proposition's obstruction-vanishing equivalence.",
      see: "docs/audits/2026-08-30-conditional-classes-still-vacuous-after-bundle-removal.lean",
    },
    {
      kind: "note",
      date: "2026-11-24",
      body: "Formalisation refutability witness (`qou-x60n`, `qou-88nf`): `2026-08-30-qns-carriers-are-refutable.lean` proves refutation (`¬ BlowupYekutieli 0 False`) and level-3 non-vanishing obstruction satisfiability for `BlowupYekutieli`.",
      see: "docs/audits/2026-08-30-qns-carriers-are-refutable.lean",
    },
    { kind: "note", date: "2026-11-21", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: break each loop): The [regularity breakdown](#conj:regularity-breakdown) at $q = 1$ is a **cohomological obstruction** in the [Yekutieli lifting](#prop:yekutieli-lifting) framework." },
  ],
  lean: { ref: "qou:QOU.LiftingDescent.TowerLifting.LiftsThrough" },
  title:
    "Smoothness through the brane tower and obstruction level",
  uses: [
    // conj:regularity-breakdown removed (2026-06-08 §3b): this prop is the
    // unconditional reformulation "NS blowup ⟺ obstruction level n*", not a
    // result that assumes blow-up occurs; conjecture kept as a prose cross-ref.
    "prop:yekutieli-lifting",
    "prop:tangent-torsor-lifting",
    "def:quantum-characteristic-classes",
    "prop:descent-condition",
    "def:local-cohomology-group",
  ],
  tags: [
    "blowup",
    "yekutieli",
    "obstruction",
    "cohomology",
    "brane-tower",
    "gerbe",
    "millennium-problem",
  ],
});
