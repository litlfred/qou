import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-standard-model:def:vacuum-volume-scale",
  label: "rem:skein-mass-relation",
  title: "The trace mass obeys the skein relation; a mass proportional to volume does not",
  uses: [
    "meqou-geometry-and-mass:prop:hyperbolic-volume-no-linear-skein-relation",
    "meqou-standard-model:rem:skein-decomposition",
    "meqou-foundations:thm:weight-decomposition-exists",
    "meqou-foundations:conj:categorical-reeb-exists",
    "meqou-foundations:thm:aether-parameter-exists",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/q_pinning_50_digit.py",
    witness: "computations/q-pinning-50-digit.witness.json",
    status: "verified",
  },
  authorNotes: [
    { kind: "refined-framing", date: "2026-12-28", body: "The single-level mass is the Markov trace itself (owner card tap 2026-12-28 05:53Z, \"Open it, then drop the modulus\"), a linear functional, so it satisfies the Hecke skein relation; its absolute value satisfies the inequality only. The 2026-11-16 ruling \"say Jones obeys skein, mass not\" was given for the absolute value and for the volume-proportional mass; the part on volume is unchanged." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): (`QOU.MassTheory.MuonWordFigureEightMismatch.muon_closure_ne_figureEight`)" },
    {
      kind: "refined-framing",
      date: "2026-11-16",
      body: "Corrected on owner ruling (decision card, 2026-11-16, \"say Jones obeys skein, mass not\"). The remark previously stated $q\\mathfrak{m}(L_+) - q^{-1}\\mathfrak{m}(L_-) = (q^{1/2}-q^{-1/2})\\mathfrak{m}(L_0)$ for the mass. That is false: on a crossing of $4_1$ the crossing change (unknot) and smoothing (Hopf link) have volume $0$, which would force $\\mathfrak{m}(4_1) = 0$. Lean: `no_skein_on_volume_triple`, `old_skein_mass_fails`. The $m_\\mu/m_e$ pin of $q$ is unchanged.",
    },
    {
      kind: "caveat",
      date: "2026-11-24",
      body: "Formalisation refutation guard (`qou-x60n`, `qou-z9ws`): `2026-08-30-skein-mass-relation-is-false.lean` proves the exact literal equality `q·m_p − q⁻¹·m_n = (√q − 1/√q)·m_d` formerly carried in `QOU.HadronicMass.SkeinMassRelationHolds` fails by 0.41% (`194.5164` vs `195.3202`).",
      see: "docs/audits/2026-08-30-skein-mass-relation-is-false.lean",
    },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
    {
      kind: "caveat",
      date: "2026-06-30",
      body: "**Identification: the figure-eight $4_1$ is the Higgs, not the muon.** The $4_1$ in $m_\\mu/m_e = \\mathrm{Vol}(4_1)/\\hbar_q^2$ is the Higgs (mass mechanism), not the muon. The muon's own identity knot is the torus knot $T(2,5)$ ([`prop:s5-equivariant-torus-knots`](s5-equivariant-torus-knots.md), [`lepton-meson-torus-knot-dictionary`](../../quantum-observable-universe/particle-interactions/lepton-meson-torus-knot-dictionary.md)); as a torus knot it has $\\mathrm{Vol}_q = 0$ and no intrinsic volume-mass. So $\\mathrm{Vol}(4_1)/\\hbar_q^2$ is the Higgs-coupling mass scale — the figure-eight volume that gives the muon its mass — not the muon's own knot volume. Reading this as $\\text{muon} = 4_1$ is a category error (it confuses the muon with the Higgs that gives it mass). What the formula derives is $q_0$, via the muon mass scale set by the Higgs volume, not a muon–$4_1$ identification.",
      see: "https://github.com/litlfred/qou/blob/main/docs/audits/2026-06-30-muon-knot-id-phi-q-evidence.md",
    },
    {
      kind: "deprecated",
      body: "**Substrate-density ($\\rho_q$) ansatz — leading-order only.** The relation $m_\\mu/m_e = \\mathrm{Vol}(4_1)/\\hbar_q^2$ uses the superseded substrate density $\\rho_q = 1/\\hbar_q^2$ as the dimensional factor. Per [`ident:mass-endomorphism-tower`](../../meqou-standard-model/mass-archimedean-realisation/mass-endomorphism-tower.md) and [`rem:rho-k-graded-expansion`](../../meqou-geometry-and-mass/mass-endomorphism/rho-k-graded-expansion.md), the scalar $\\rho_q$ is braid-class-independent, whereas the categorical density $\\rho_K$ varies $\\sim 30\\times$ across atoms. The Skein formula here is the leading-order substrate-truncation of the operator-valued $\\rho_K^{\\text{LO}} + \\rho_K^{\\text{single-gen}} + \\rho_K^{\\text{pair-gen}} + \\cdots$ graded expansion. The numerical match to $m_\\mu/m_e \\approx 206.77$ holds at lepton level because operator-valued corrections are small for leptons; the $+0.17\\%$ $\\mathfrak{Q}_\\beta$ residual is consistent with those corrections becoming non-negligible for hadronic observables. Re-derivation of $m_\\mu/m_e$ in canonical (graded-expansion) form is open work.",
      see: "../../meqou-geometry-and-mass/mass-endomorphism/rho-k-graded-expansion.md",
    },
  ],
  tags: ["mass", "skein"],
});
