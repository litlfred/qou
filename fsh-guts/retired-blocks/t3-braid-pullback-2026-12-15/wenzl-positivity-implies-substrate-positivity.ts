import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:wenzl-positivity-implies-aether-positivity",
  renamedFrom: ["conj:wenzl-positivity-implies-substrate-positivity"],
  title:
    "Wenzl positivity at $q_0$ implies aether $C^*$-Frobenius positivity",
  lean: {
    ref: "qou:QOU.AppendixSurreals.WenzlPositivityImpliesSubstratePositivity",
    validation: "not_checked",
  },
  uses: [
    "conj:os-reflection-positivity-from-reeb",
    "def:frobenius-hopf-aether",
    "def:archimedean-realization-functor",
    "def:adelic-base-ring",
  ],
  cites: [
    "wenzl1988",
    "wenzl1990",
    "kazhdanwenzl1993",
  ],
  tags: [
    "archimedean-bridge",
    "tier:P",
    "wenzl-positivity",
    "c-star-frobenius",
    "muger-positivity",
    "yang-mills",
    "mass-gap",
    "millennium-problem",
    "derivation-of-axiom",
    "open-problem",
  ],
  authorNotes: [
    {
      kind: "deprecated",
      date: "2026-11-28",
      body:
        "**Audit 2026-11-28 (chunk S): the bridge step is false.** Not every Frobenius algebra in a unitary C*-tensor category is positive: in Hilb, $\\mathbb{C}\\oplus\\mathbb{C}$ with counit $(x,y)\\mapsto x-y$ is Frobenius but $\\langle a^*, a\\rangle = |x|^2-|y|^2$ is indefinite. Positivity holds for Q-systems ($\\Delta = \\mu^\\dagger$). The open content is that the aether is a Q-system in $\\mathrm{Rep}\\,U_{q_0}(\\mathfrak{sl}_2)$; Wenzl unitarity alone does not give it. See docs/audits/2026-11-28-conjecture-audit-S.md.",
    },
    {
      kind: "refined-framing",
      date: "2026-10-10",
      body: "This paragraph previously said unitarity \"explains why\" the substrate has $q = q_0$ and that $q_0$ is \"locked by the unitarity requirement\". Both claims contradicted this block's own statement of Wenzl's criterion, under which the admissible range is all of $\\mathbb{R}_{>0}$. The conjecture itself is unchanged.",
    },
    {
      kind: "status",
      body: "Three ingredients separate the conjecture from a theorem:\n\n1. **Müger–BKLR Frobenius framework, transcribed to the QOU\n   substrate.** Müger's theory of $C^*$-Frobenius algebras (2003)\n   and Bischoff–Kawahigashi–Longo–Rehren's framework for unitary\n   tensor categories (2015) establish the implication\n   \"unitary $C^*$-tensor category $\\Rightarrow$ every Frobenius\n   algebra has positive antipode-twisted pairing\" in full\n   generality. Transcribing this to the QOU\n   [Frobenius–Hopf substrate](#def:frobenius-hopf-aether)\n   is largely a formal exercise — the substrate is a *standard*\n   Frobenius algebra in the categorical setting, not an exotic one.\n\n2. **Wenzl's positivity at the specific value $q = q_0 \\approx\n   1.10998$.** The criterion is stated for $q \\in \\mathbb{R}_{>0}$\n   uniformly; specialising at $q_0$ is immediate.\n\n3. **Mathlib infrastructure.** Neither Müger / BKLR nor Wenzl's\n   positivity is in Mathlib; a complete Lean proof requires\n   transcribing the relevant tensor-category positivity machinery.\n   The conjecture is packaged as the typeclass\n   `QOU.AppendixSurreals.WenzlPositivityImpliesSubstratePositivity`,\n   bridging the existing `OSReflectionPositivity` typeclass on the\n   downstream side and a future\n   `WenzlPositivityAt(q₀)` typeclass on the upstream side.",
    },
  ],
});
