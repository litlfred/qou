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
    "sec:introduction-named-choices", "def:antiparticle"],
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Owner rulings 2026-12-07 (approved on cards): the antiparticle is the CP image, the mirror word (P) with the dual weights (C); this supersedes the 2026-12-05 Route A note below. Equal particle and antiparticle masses are the readout rule N32. Record: docs/audits/2026-12-07-antiparticle-cp-image.md." },
    { kind: "status", date: "2026-12-05", body: "Owner card answer 08:41Z 2026-12-05 (msg via thread 'Close and group the N1–N29 items'), verbatim \"Route A: weights flip\": the antiparticle is the dual-weight map (T3 ↦ −T3, word unchanged); crossing reversal is time reversal. Record: docs/audits/2026-12-05-borromean-vs-positive-quark-crossings.md." },
    { kind: "status", date: "2026-12-01", body: "Rewritten to the Hopf class σ₀^{±2} per owner ruling 2026-12-01, verbatim \"Meson = Hopf (Rec.),Seek swap-breaker\" (owner-rulings #10757; evidence F18 #10726, docs/audits/2026-12-01-gluon-meson-selection.md, Lean computations/probes/mtower/gluon_meson_selection.lean: comps_M1, gen_inv, word_isUnit). Values that move: NF(M₊) was 0.209σ₁ + 1.044L₊ + 0.044L₋ + 0.218e⁻ (net +1.515); now 1 + hσ₀ (sum of coefficients 1 + h ≈ 1.2091 at q₀). Downstream blocks that still use the old word are listed in the PR body and flagged, not edited." },
  ],
});
