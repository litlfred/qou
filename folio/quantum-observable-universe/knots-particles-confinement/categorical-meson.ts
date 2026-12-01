import { definition } from "../../schema/builders";

export default definition({
  label: "def:categorical-meson",
  defines: ["categorical-meson"],
  title: "Meson (categorical)",
  tags: ["meson", "hadron", "knot", "categorical", "quark-antiquark"],
  lean: { ref: "qou:QOU.Torsion.CategoricalMeson",
    validation: "not_checked",
  },
  uses: [
    // A meson IS a valence-2 hadron; the definition is stated in these terms.
    "def:hadron",
    "def:quark-antiquark-production",
    // Establishes L_+ / L_-, which the crossing-pair table uses unexplained.
    "sec:knot-notation-convention",
    "sec:introduction-named-choices",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-01", body: "Rewritten to the Hopf class σ₀^{±2} per owner ruling 2026-12-01, verbatim \"Meson = Hopf (Rec.),Seek swap-breaker\" (owner-rulings #10757; evidence F18 #10726, docs/audits/2026-12-01-gluon-meson-selection.md, Lean computations/probes/mtower/gluon_meson_selection.lean: comps_M1, gen_inv, word_isUnit). Values that move: NF(M₊) was 0.209σ₁ + 1.044L₊ + 0.044L₋ + 0.218e⁻ (net +1.515); now 1 + hσ₀ (sum of coefficients 1 + h ≈ 1.2091 at q₀). Downstream blocks that still use the old word are listed in the PR body and flagged, not edited." },
  ],
});
