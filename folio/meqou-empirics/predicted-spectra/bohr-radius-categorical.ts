import { remark } from "../../schema/builders";

export default remark({
  label: "rem:bohr-radius-categorical",
  renamedFrom: ["conj:bohr-radius-categorical"],
  title: "The Bohr radius $a_0 = \\hbar/(m_e c\\,\\alpha_{EM})$ and what a Hecke derivation would need",
  tags: [
    "bohr-radius",
    "virial-theorem",
    "categorical-length",
    "alpha-em",
    "dimensional-analysis",
    "hartree-energy",
    "transport-sketch",
    "derivation-open",
  ],
  uses: ["meqou-geometry-and-mass:prop:bmw-section-infinite-curvature-rank", "prop:bohr-model-from-scale-balance", "cor:bohr-model-physical-scale", "rem:bohr-model-closure", "cor:bohr-kinetic-scale-from-dirac"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 09:58:00Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMJp6JHeuBVshZ4dqPV1qFFy), option \"Yes, all nine pages\". Kind conjecture -> remark: the balance it asked for is proved in cor:bohr-model-physical-scale under two scale hypotheses. Bean qou-x0k9. The former text is in the Recycle Bin (fsh-guts/retired-blocks/one-rule-2027-01-02-observations-spectra/)." },
    {
      kind: "status",
      date: "2026-12-21",
      body: "Owner card 2026-12-21 (\"Revive 14740, then derive τ\"): the balance is reduced to the scale balance of PR #14740. Phi_kin(s) = 2τ/s², Phi_Coul(s) = κ/s; at r_1 the Lean `QOU.Observations.BohrModel.bohr_virial` gives the equality, and `bohr_physical_reading` gives m_e α c r_1 = ħ under `BohrScaleHypotheses`. Open: the four premises of conj:bohr-model-closure (beans qou-ezhl, qou-5cni, qou-okca).",
    },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Open conjecture, tracked by bean qou-x0k9 (prove, cite as proved elsewhere, refute, or retire with the owner's consent).",
    },
    {
      kind: "status",
      body: "This proposition is **not yet derived from QOU/Hecke structure**.\nThe formula $a_0 = \\hbar/(m_e c \\alpha)$ is *transported* from\nthe standard QED virial-balance argument by analogy. The\ncomponents $\\Phi_{1}^{\\mathrm{kin}}$ and $\\Phi_{1}^{\\mathrm{Coul}}$\nare *postulated* (their dimensional behavior asserted by analogy\nwith QED kinetic/Coulomb energies); they have **not** been\nconstructed as Hecke-algebraic quantities.\n\nSpecifically, a direct computational test\n([`computations/h2-molecular-binding.py`](computations/h2-molecular-binding.py))\nshows that per-generator transfer-matrix updates are in general\n*multiplicative*, mixing intra-atomic (dressed/kinetic-like) and\ninter-atomic (bare/Coulomb-like) crossing contributions\nnonlinearly within each $V_i$. Round-8 below finds that the\ncross-terms $h_b \\cdot h_d$ happen to **cancel for the optimal\nordering** $[p_1, e_2, e_1, p_2]$ of $H_2$, leaving an additive\n$\\{h_b, h_d\\}$ decomposition there; but this cancellation is\npermutation-specific and does not give a uniform\nHecke-algebraic definition of $\\Phi_1^{\\mathrm{kin}}$ vs\n$\\Phi_1^{\\mathrm{Coul}}$ that holds for arbitrary molecular\nbraids.\n\nThe proposition is recorded with this caveat — not as a closed\ntheorem — to preserve the structural mapping between QOU and\nstandard physics. Genuine categorical closure remains an open\nresearch direction; five candidate routes are surveyed below.",
    },
    {
      kind: "status",
      body: "**Proposition with explicit caveat.** The formula\n$a_{0}^{\\mathrm{cat}} = \\hbar/(m_e c \\alpha_{EM})$ is asserted as\nthe structural mapping between QOU and the standard QED Bohr\nlength, with the explicit acknowledgement that the components\n$\\Phi_{1}^{\\mathrm{kin}}, \\Phi_{1}^{\\mathrm{Coul}}$ are postulated\n(not derived) and that closure requires one of options 4a–4e.\n\nThis is intentionally weaker than a closed proposition. It serves\nas a **research target**: any future categorical derivation must\nrecover this formula. It also serves as **honest documentation**\nof the present epistemic state: we know what answer the framework\nmust give, but we have not yet derived it from algebraic\nstructure.",
    },
  ],
});
