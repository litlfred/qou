import { remark } from "../../schema/builders";

export default remark({
  label: "rem:magic-A-binding-formula",
  renamedFrom: ["prop:magic-A-binding-formula", "conj:magic-A-binding-formula"],
  title:
    "Doubly-magic light-nucleus binding formula: $\\mathfrak{B}(^A_Z\\mathfrak{X}) = \\rho_F \\cdot \\mathfrak{m}_e \\cdot A \\cdot 8G$ (a reading)",
  cites: ["jones1987", "wenzl1988"],
  uses: [
    // The first is the condition in the `.md` banner (bean `qou-s3zd`). It is not
    // transitively reachable, so it is not redundant under `prune-transitive-deps.ts`.
    "def:binding-scale-catalan",
    "rem:binding-alpha-shift-extension",
  ],
  defines: [],
  tags: [
    "binding",
    "magic-A",
    "doubly-magic",
    "shell-closure",
    "borromean-residue",
    "no-fitting",
    "regime-dispatch",
    "reading",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 18:37Z, verbatim option \"Apply all, one PR per group\" (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMTYxy6EDPi1j9JpaMqRgHPy, \"Apply the verdicts for the Habiro-Plancherel, surreal and predicted-spectra conjectures?\"), applying Carl's Jan 1 rule (ruling PR #22398): conjecture to remark, marked as a reading. The closed form is empirical: rho_F is set per regime (rho_F = 2 for 4He), not derived, so the statement is a reading. The Lean ref QOU.BraidKnot.magic_A_binding_formula is dropped from the block: the class MagicABindingFormula carries the formula as a field, so the theorem restates its hypothesis. The Lean file stays. The older notes below (conditional theorem, flip back) are superseded by this one. Pre-edit text in fsh-guts retired-text/habiro-plancherel-relabels-2027-01-01." },
    { kind: "note", date: "2026-12-27", body: "The condition on conj:magic-numbers-bring is dropped (owner card 2026-12-27): that conjecture is false (prop:bring-lattice-ranks), and the formula uses only the list of magic numbers." },
    { kind: "status", date: "2026-12-01", body: "Demoted from proposition to conjecture: uses `conj:magic-numbers-bring` and `conj:gravity-spectral-prefactor` (owner: propagation runs both ways). The Lean class `MagicABindingFormula` carries the formula itself as a field and neither conjecture class is a hypothesis, so this is not a §3b-cond conditional. Flip back when `conj:magic-numbers-bring` and `conj:gravity-spectral-prefactor` are proved." },
    {
      kind: "deprecated",
      date: "2026-09-05",
      body: "Retired as a knot-selection route by owner ruling 2026-09-05. See docs/audits/2026-09-05-binding-route-consolidation-no-knot-selection.md.",
    },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). The underlying categorical content is generic; the formula is stated over $\\mathbb{R}$ for the MeV comparison." },
    {
      kind: "status",
      body: "**Theorem (conditional on class hypothesis).** The Lean statement\n[`qou:QOU.BraidKnot.magic_A_binding_formula`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/magic-A-binding-formula.lean)\nasserts the formula\n$\\mathfrak{B}(^A_Z\\mathfrak{X}) = \\rho_F \\cdot \\mathfrak{m}_e \\cdot A \\cdot 8G$\nmodulo a single class hypothesis `MagicABindingFormula` recording the\nsubstrate-determined $\\rho_F$. The §3b-cond pattern (AGENTS.md\n§3b-cond) makes this a rigorous-conditional theorem: fully verified\nmodulo the axiomatised class.\n\n**Reanalysis.** What was initially framed in this block\nas \"Open Math A\" and \"Open Math B\" turned out to be structurally\nalready answered in the framework. Both items reduce to verification\n/ formalisation, not derivation. See audit\n[`docs/audits/2026-05-31-binding-magic-A-wireup.md`](../../docs/audits/2026-05-31-binding-magic-A-wireup.md)\nfor the full reanalysis. Summary:\n\n- **$\\rho_F$ derivation (was \"Open Math A\"):** structurally answered\n  by\n  [`conj:kashaev-density-equals-sdp-multiplicity`](../mass-archimedean-realisation/kashaev-density-equals-sdp-multiplicity.md)\n  (Rule-14 owner-authorised). The identity is\n  $\\rho_F = \\nu_{\\mathrm{SDP}}$, exact on the three SDP-confirmed\n  hyperbolic atoms (D, T, $^3$He). Only the $\\nu_{\\mathrm{SDP}}(^4\\mathrm{He})$\n  numerical verification (joint-tower SDP solver) is open.\n- **$A=3$ p/n asymmetry (was \"Open Math B\"):** structurally answered\n  by\n  [`conj:inter-nucleon-channel-color-tube`](../knots-particles-confinement/inter-nucleon-channel-color-tube.md)\n  (Bring color-tube weighting; proton's $(u, u, d)$ vs neutron's\n  $(u, d, d)$ color-sheet content via $\\mathrm{SO}(3)$-fiber action),\n  with the substrate-pure formula\n  $f_{\\mathrm{pn}} = z - h \\cdot (1/2 - \\delta/4)$\n  ($\\delta = \\Delta m_{n-p}/M_N \\approx 1.37 \\times 10^{-3}$, PROVED) already implemented in\n  [`closed_form_tau_M.py`](../../computations/closed_form_tau_M.py)\n  under `pn_convention=\"bring_color_weighted\"`. Numerical check at\n  $q_0$: +180.9 ppm uniform correction across the four light nuclei\n  (each has one pn arc); the T vs $^3$He f-factor spread reported by\n  [`binding_shell_enhancement_derivation.py`](../../computations/binding_shell_enhancement_derivation.py)\n  arises from the **arc-composition asymmetry** (T = pn+nn vs.\n  $^3$He = pp+pn) at the closed-form-ratio scale, not from a missing\n  scalar $q$-factor.\n\nThe remaining genuinely open items are: Lean formalisation of\n`conj:inter-nucleon-channel-color-tube` (conditional on\n`conj:s5-so3-fiber-action`); re-evaluation of\n`binding_shell_enhancement_derivation.py` against the\nBring-weighted ratio (does the 15% f-spread close?); SDP solver\nextension to verify $\\nu_{\\mathrm{SDP}}(^4\\mathrm{He}) = 2$. All\nthree are verification / formalisation, not derivation.",
    },
  ],
});
