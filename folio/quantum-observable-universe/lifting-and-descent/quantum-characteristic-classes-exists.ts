import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Owner, 2026-12-23, card \"Restate the lifting proposition so that every part is proved?\": \"Split it into two theorems\". The last paragraph speaks of a central extension of gerbes instead of the gerbes of the brane tower; the statement is unchanged." },
    {
      kind: "status",
      date: "2026-12-20",
      body: "Restated at the Čech level (owner card 2026-12-20, option \"Restate at the Čech level\"). The statement is now exactly `QOU.QuantumCharClasses.defect_is_band_cocycle`: for a homomorphism with central kernel and lifts of a $G$-valued cocycle, the defect is band-valued, is a Čech 2-cocycle, and is a band-valued coboundary exactly when some lifts satisfy the cocycle identity. The gerbe form for the brane tower is the cited remark `rem:quantum-characteristic-classes-gerbe`. The caveats below concern the superseded gerbe-level statement and `QuantumCharClasses.exists`.",
    },
    {
      kind: "status",
      date: "2026-12-15",
      body: "Lean target is now `QOU.QuantumCharClasses.defect_is_band_cocycle`, not `QuantumCharClasses.exists` (kept): for a central extension and local lifts `ξ` of a cocycle `g`, the defect is band-valued, is a Čech 2-cocycle, and is a band-valued coboundary exactly when some lifts of `g` have trivial defect (`defect_coboundary_iff_lift`), so its class obstructs the lift. `defect_change_of_lift` gives well-definedness. The passage from gerbes to the Čech model is cited, not formalised. The two caveats below describe the old target (bean `qou-m0bv`).",
    },
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "The Lean declaration QuantumCharClasses.exists exhibits the zero element of $\\mathbb{Z}$ as an instance of the class structure; the class $\\kappa_n \\in H^2(\\mathcal{S}, \\mathcal{B})$ and its obstruction property for lifting an object of $\\mathfrak{G}_n$ are not formalised.",
    },
    {
      kind: "caveat",
      date: "2026-08-08",
      body:
        "**Lean sibling proves a degenerate witness, and drops the " +
        "quantifier.** `QOU.QuantumCharClasses.exists` is " +
        "`Nonempty QuantumCharacteristicClass.{0}` — a *single* inhabitant " +
        "with `κ = 0` over `ℤ` — while the statement above asserts existence " +
        "*for every* $n \\ge 0$ (Class B scope mismatch on top of the " +
        "degenerate witness). Restoring the quantifier is statable, since " +
        "`QuantumCharacteristicClass` has a `level` field, but it was " +
        "deliberately not done: a `∀ n` over classes that are all zero is no " +
        "less vacuous than one, and would only make the theorem read as " +
        "stronger. The obstruction claim itself — that $\\kappa_n$ obstructs " +
        "the lift $\\mathfrak{G}_n \\to \\mathfrak{G}_{n+1}$ — is unstatable " +
        "against the type, which carries no lift. Blocked on gerbe " +
        "infrastructure not yet in Mathlib. Narrative audit: " +
        "`docs/audits/2026-08-08-narrative-lean-equivalence-nonempty-kernels.md`.",
      see: "docs/audits/2026-08-08-narrative-lean-equivalence-nonempty-kernels.md",
    },
  ],
  label: "prop:quantum-characteristic-classes-exists",
  title: "Existence of quantum characteristic classes",
  lean: { ref: "qou:QOU.QuantumCharClasses.defect_is_band_cocycle",
    validation: "leanok",
  },
  uses: ["def:quantum-characteristic-classes"],
  proofs: ["prf:quantum-characteristic-classes-exists"],
  tags: ["existence", "characteristic-classes", "cohomology"],
});
