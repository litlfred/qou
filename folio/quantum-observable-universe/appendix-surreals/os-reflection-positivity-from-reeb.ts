import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:os-reflection-positivity-from-reeb",
  tracking: ["qou-64kc"],
  title:
    "Osterwalder--Schrader reflection positivity from the Reeb $\\mathbb{Z}_2$",
  uses: [
    "prop:reeb-u1-chart-swap",
    "def:reeb-thermal-circle",
    "def:reeb-charge-circle",
    "rem:reeb-u1-five-roles",
    "conj:categorical-reeb-exists",
    "def:contact-affine-chart",
    "def:frobenius-hopf-aether",
    "def:archimedean-realization-functor",
    "speculative-open-problems:rem:yang-mills-surreal-bound",
    "thm:quantum-gap-collapse",
    "rem:kashaev-as-archimedean-realization",
  ],
  cites: [
    "osterwalder1973",
    "osterwalder1975",
    "glimm1981",
    "faddeev1994",
  ],
  tags: [
    "tier:S",
    "yang-mills",
    "mass-gap",
    "millennium-problem",
    "wightman-axioms",
    "osterwalder-schrader",
    "reflection-positivity",
    "reeb",
    "open-problem",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Lean: the earlier encoding took reflection positivity as a free proposition, so it said nothing about the claim; it is in fsh-guts at retired-lean/empty-conjecture-lean-2026-12-11/ (owner card 2026-12-11, \"Retire Lean + beans (Recommended)\"). The conjecture stands with no Lean link until its objects exist; the missing objects are tracked by qou-64kc." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): 3. **Mathlib infrastructure.** A complete proof requires a Frobenius structure on the categorical $C^*$-completion and the Wightman reconstruction theorem—neither in Mathlib today. The conjecture is packaged as the typeclass `QOU.AppendixSurreals.OSReflectionPositivity`, with one field stating the positivity inequality. Granting the class instance, the surreal bound completes OS reconstruction." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): This follow-up programme is stated as [Wenzl positivity at $q_0$ implies substrate $C^*$-Frobenius positivity](#conj:wenzl-positivity-implies-aether-positivity). Closing that bridge conjecture makes the substrate axiom derived from Wenzl's classical result, discharging the OS-reflection-positivity-as-axiom assumption." },
  ],
});
