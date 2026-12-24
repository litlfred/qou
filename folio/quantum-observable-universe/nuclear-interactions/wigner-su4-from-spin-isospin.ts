import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:wigner-su4-from-spin-isospin",
  title:
    "Wigner $\\mathrm{SU}(4) \\supset \\mathrm{SU}(2)_S \\times \\mathrm{SU}(2)_I / \\pm 1$ and the magic $A\\cdot 8G$ closure",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.WignerSU4FromSpinIsospin",
    validation: "not_checked",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Restated (issue #14953, PR #14954). Owner card tap 17:42:52Z 2026-12-15, verbatim option \"Containment, prove A=4\" on \"Fix Wigner SU(4) from spin-isospin, which says SU(4) = SU(2)×SU(2)?\". The false equation SU(4) = SU(2)_S × SU(2)_I is replaced by the containment (SU(2)×SU(2))/±1 ⊂ SU(4); the proved A = 4 singlet is now prop:wigner-spin-isospin-singlet; what remains conjectural is only the magic A·8G identification. Old wording in fsh-guts at retired-blocks/nuclear-interactions/wigner-su4-from-spin-isospin.md." },
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: FALSE + EMPIRICAL-IN-STATEMENT + VACUOUS-LEAN. \"SU(4) = SU(2)_S × SU(2)_I\" is false: SU(2)×SU(2) (dim 6) is a proper subgroup of SU(4) (dim 15); Wigner's SU(4) *contains* it. The class uses the measured B_AME in a field, and both E_gate and c are free functions, so the two \"laws\" define them. Λ⁴ℂ⁴ = trivial rep is correct.", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
    {
      kind: "note",
      date: "2026-09-05",
      body:
        "**§7c archimedean specialisation, acknowledged.** The Lean carrier " +
        "`QOU.BraidsAndKnots.WignerSU4FromSpinIsospin` is stated over `ℝ`, not over a " +
        "generic `{R : Type*}`. This is deliberate and not a §7c default violation: the " +
        "capacity law is `E_gate = E₀ · ln(1 / W_λ)`, so `Real.log` appears in the " +
        "statement itself and there is no weaker base ring that admits it. The " +
        "specialisation is confined to that one construct — no ordering, no `Real.sqrt`, " +
        "no `Real.exp` — and the block sits on the observable side of the wall, where the " +
        "Plancherel weight `W_λ` and the AME binding `B_AME` are both measured quantities.",
    },
    {
      kind: "status",
      date: "2026-09-05",
      body:
        "**Ref repointed; the previous carrier could have no instance.** This block's " +
        "`lean.ref` used to name `QOU.BraidsAndKnots.WignerSu4FromSpinIsospin` (lower-case " +
        "`u`) — a sibling stub whose only field was `holds : Prop`, i.e. a carrier " +
        "asserting nothing — while the substantive class sat unread under `namespace QOU` " +
        "at `QOU/ParticleInteractions/`. The stub is deleted and the real carrier moved to " +
        "`QOU/BraidsAndKnots/` so the declaration path matches the file path and §0a " +
        "candidate-2 resolution applies, following the disposition `TFromTraceCyclicity` " +
        "already established.\n\n" +
        "The moved carrier also needed repair, in the opposite direction from the stub's. " +
        "Its two content-bearing fields quantified over *all* reals with no hypothesis " +
        "relating them, so `E_gate = E₀ · ln(1/W_λ)` instantiated at `E_gate := 1`, " +
        "`E₀ := 0` forced `1 = 0`: no instance could exist, and every conditional theorem " +
        "on the class would have been vacuously true. The quantities are now " +
        "caller-supplied parameters, and both directions are discharged as theorems — " +
        "`wignerSU4FromSpinIsospin_refutable` (it can be false) and " +
        "`wignerSU4FromSpinIsospin_satisfiable` (an instance can exist), the latter " +
        "recorded so that \"no instance is provided\" reads as *the conjecture is open* " +
        "rather than *none could exist*.",
    },
  ],
  uses: [
    "prop:wigner-spin-isospin-singlet",
    "conj:isospin-from-canonical-bowtie",
    "prop:spin-not-from-so3-frame",
  ],
  cites: [
    "wigner1937",
    "elliott1958",
    "kashiwara1991",
    "khovanovlauda2009",
  ],
  tags: [
    "wigner-su4",
    "duality-d11",
    "spin-isospin",
    "nuclear-shell",
    "l3-binding",
    "magic-shell",
    "cluster-b-closure",
    "axiom-class",
    "open-problem",
    "conditional-on-class",
  ],
});
