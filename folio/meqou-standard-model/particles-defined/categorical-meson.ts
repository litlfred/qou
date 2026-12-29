import { definition } from "../../schema/builders";

export default definition({
  label: "def:categorical-meson",
  defines: ["categorical-meson"],
  title: "Meson (categorical)",
  tags: ["meson", "hadron", "knot", "categorical", "quark-antiquark"],
  lean: { ref: "qou:QOU.StandardModel.Particles.MesonPairState.state",
    validation: "not_checked",
  },
  uses: [
    // The colour singlet of a quark strand and an antiquark strand.
    "def:quark", "def:labelled-mass-trace", "prop:meson-octet-decomposition",
    // The closure of the mass word is a hadron with two constituents.
    "def:hadron",
    "def:quark-antiquark-production",
    // Establishes L_+ / L_-, which the crossing-pair table uses unexplained.
    "meqou-foundations:sec:knot-notation-convention",
    "meqou-foundations:sec:introduction-named-choices", "def:antiparticle"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Owner card tap 2026-12-27 14:00:04Z (card cmsg_01H9cBvdoT3vcjHkS7QAyTqgS6MLpCHbqtW9voK1wuSH9e), option verbatim \"Quark pair, σ₀² for mass\": a meson is a quark strand and an antiquark strand in the colour singlet, and the Hopf class is kept as its mass word. This narrows the 2026-12-01 ruling \"Meson = Hopf\" to the mass word. The Lean reference moved from QOU.Torsion.CategoricalMeson, a record of the word replaced in 2026-12-01, to the state." },
    { kind: "note", date: "2026-12-25", body: "Clarity drain: the paragraph on the earlier word moved here. An earlier form of this definition used $(\\sigma_0\\sigma_1)^2\\sigma_1\\sigma_0 \\in B_3$, built as $T_{01}\\cdot\\mathcal{B}\\cdot T_{10}$ from two quark--antiquark productions and the binding pair $\\mathcal{B} = \\sigma_0\\sigma_1$. That word has six crossings and closes to the cinquefoil $T(2,5)$, a knot with one component, so it is not a two-constituent closure; it was replaced by the Hopf class." },
    { kind: "status", date: "2026-12-07", body: "Owner rulings 2026-12-07 (approved on cards): the antiparticle is the CP image, the mirror word (P) with the dual weights (C); this supersedes the 2026-12-05 Route A note below. Equal particle and antiparticle masses are the readout rule N32. Record: docs/audits/2026-12-07-antiparticle-cp-image.md." },
    { kind: "status", date: "2026-12-05", body: "Owner card answer 08:41Z 2026-12-05 (msg via thread 'Close and group the N1–N29 items'), verbatim \"Route A: weights flip\": the antiparticle is the dual-weight map (T3 ↦ −T3, word unchanged); crossing reversal is time reversal. Record: docs/audits/2026-12-05-borromean-vs-positive-quark-crossings.md." },
    { kind: "status", date: "2026-12-01", body: "Rewritten to the Hopf class σ₀^{±2} per owner ruling 2026-12-01, verbatim \"Meson = Hopf (Rec.),Seek swap-breaker\" (owner-rulings #10757; evidence F18 #10726, docs/audits/2026-12-01-gluon-meson-selection.md, Lean computations/probes/mtower/gluon_meson_selection.lean: comps_M1, gen_inv, word_isUnit). Values that move: NF(M₊) was 0.209σ₁ + 1.044L₊ + 0.044L₋ + 0.218e⁻ (net +1.515); now 1 + hσ₀ (sum of coefficients 1 + h ≈ 1.2091 at q₀). Downstream blocks that still use the old word are listed in the PR body and flagged, not edited." },
  ],
});
