import { proposition } from "../../schema/builders";

/**
 * Color SU(3) from octonionic G₂ stabilization.
 *
 * Derives color SU(3) ⊂ G₂ = Aut(𝕆) via the Günaydin–Gürsey
 * decomposition 7 = 1 ⊕ 3 ⊕ 3̄. The 3/3̄ are complex conjugates
 * (non-self-dual), passing the Sym² gate that eliminates the
 * corpus's icosahedral T₁.
 *
 * ANTI-FITTING: The G₂ → SU(3) stabilizer is a theorem of
 * octonionic algebra (Günaydin–Gürsey 1973), not imported physics.
 * QOU's contribution is connecting this to the Bring surface / S₅
 * machinery via the McKay correspondence A₅ → E₈.
 */
export default proposition({
  label: "prop:color-su3-from-g2",
  title: "Color $\\mathrm{SU}(3)$ from octonionic stabilization",
  // def:octonion-algebra was authored 2026-08-29 (beans qou-7arp / qou-8fl1);
  // the NOTE that used to sit here, recording its absence, is discharged.
  // It sits immediately above this block in sec:color-algebra, so the edge
  // reads backward.
  uses: [
    "def:octonion-algebra",
    "prop:fano-symmetries-lift-to-octonions",
    "prop:octahedral-quartic-pencil",
  ],
  // lean.ref repointed 2026-09-03 (bean qou-lvux / qou-8fl1 item 3).
  //
  // Previously `QOU.Eightfold.Sym2Gate.sym2_dim_3 : 3*(3+1)/2 = 6`, an
  // arithmetic tautology that derived nothing this block claims (AGENTS.md
  // "Strict Lean Discipline" item 5). The block's one load-bearing Lean-able
  // sentence is its last: "a self-dual 3 would carry a singlet in Sym² and
  // fail the gate" — i.e. passing the Sym² gate at dimension three forces
  // complex type. That is exactly
  //   QOU.Eightfold.Sym2GateFSTrichotomy.gate_forces_complex_of_dim_three
  // (sorry-free; hypotheses: the gate passes, quaternionic irreps have even
  // dimension, dim = 3; conclusion: a complex-type irrep is present), with
  // `real_triple_fails_gate` as the T₁ corollary.
  //
  // What is still NOT backed, and must not be read as machine-checked:
  //  - the character table of PSL(2,7), the Fermat comparison and the
  //    geometry of the pinch. The lift of the Fano symmetries is proved in
  //    prop:fano-symmetries-lift-to-octonions, and the pencil and the absence
  //    of an S₄-stable pair in prop:octahedral-quartic-pencil (2026-12-27);
  //  - the Frobenius–Schur singlet count `sym2Singlets` is the model, cited
  //    (frobenius-schur1906), not derived.
  // That the Günaydin–Gürsey triple IS complex type is proved sorry-free in
  // QOU/StandardModel/OctonionColourTripletComplexType.lean
  // (`colourTriple_not_selfConjugate`, `colourTriple_sym2_singlet_eq_zero`).
  cites: [
    "gunaydin-gursey1973",
    "frobenius-schur1906",
    "greenberg1964",
    "han-nambu1965",
    "dixon1994",
    "furey2016",
    "furey2018",
    "todorov2018",
    "dubois-violette-todorov2018",
    "boyle2020",
  ],
  lean: { ref: "qou:QOU.Eightfold.Sym2GateFSTrichotomy.gate_forces_complex_of_dim_three" },
  computation: {
    engine: "python+mpmath",
    script:
      "computations/eightfold_way/eightfold_colourweight_threegen_su3fibre_probe.py",
    witness:
      "computations/eightfold_way/eightfold-colourweight-threegen-su3fibre.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Issue #20709, bean qou-fnlf. The lift of the Fano collineations was cited and is now prop:fano-symmetries-lift-to-octonions. The stabiliser facts, the invariant quartics, the singular parameters and the absence of a stable pair were computations and are now proved there and in prop:octahedral-quartic-pencil. The row of the table for the seven-dimensional irreducible representation called it natural on the imaginary octonions; the action on the seven units is 1 + 6, so the row was corrected." },
    { kind: "note", date: "2026-12-14", body: "Relocated from the block prose by the jargon/voice drain (2026-12-14): Two steps are machine-checked. | proof and by exact-arithmetic computation, not in Lean." },
    { kind: "note", date: "2026-12-07", body: "Statement fix (review ew.json, verdict disagree): added a Scope note under the headline naming the two machine-checked steps (the $\\mathrm{Sym}^2$ gate at dimension three forces complex type, in the Frobenius--Schur singlet-count model cited as frobenius-schur1906; the Günaydin--Gürsey triple is complex type) and marking the Fano/$\\mathrm{PSL}(2,7)$/$S_4$/degeneration content as argument plus exact-arithmetic computation, not Lean. The proof and the body called the triple's complex type a cited input; `OctonionColourTripletComplexType.lean` proves it sorry-free, so both now cite `colourTriple_not_selfConjugate` and `colourTriple_sym2_singlet_eq_zero`, consistent with prop:schur-weyl-eightfold." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): and machine-verified in exact $\\mathbb{Z}[i]$ arithmetic\n(`s4_genus3_competitor_fermat.py`: element-order profile" },
  ],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/color-su3-from-g2-0.svg", blockIndex: 0, hash: "fc871d90938d" },
  ],

});
