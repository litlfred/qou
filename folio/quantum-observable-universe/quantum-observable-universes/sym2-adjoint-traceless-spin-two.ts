import { proposition } from "../../schema/builders";

/**
 * The traceless symmetric square of the adjoint of the gauge SU(2) is the
 * single spin-2 summand V₂. The Lean declaration lives in the QOU library
 * (`QOU.Eightfold.Sym2AdjointSpinTwo`) because it reuses
 * `QOU.Eightfold.Sym2GateParity` and `QOU.SpinLabels`. The Clebsch–Gordan
 * decomposition is cited; the Lean checks the bookkeeping on the index model
 * `Sym2GateParity.sym2Indices`, which encodes that decomposition as a
 * definition.
 */
export default proposition({
  label: "prop:sym2-adjoint-traceless-spin-two",
  tracking: ["qou-re46"],
  title:
    "The traceless part of $\\mathrm{Sym}^2(V_1)$ is the spin-$2$ object $V_2$",
  lean: {
    ref: "qou:QOU.Eightfold.Sym2AdjointSpinTwo.adjoint_sym2_traceless_is_spin_two",
  },
  uses: [
    "thm:su2-emergence",
    "prop:spin-labels",
    "ex:spin-labels-su2",
    "thm:ew-triplet-charge-spin-from-involution",
    "prop:su2-clebsch-gordan",
  ],
  cites: ["fulton-harris1991"],
  provedIn: { cite: "fulton-harris1991", locator: "Lecture 11, §11.2" },
  tags: ["spin", "gauge-group", "symmetric-square", "clebsch-gordan"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Cited result (owner card 2026-12-11, verbatim option \"Cite + Lean bean (Recommended)\"): the result is proved in fulton-harris1991 (see provedIn), and this paper does not re-prove it in Lean. The lean.ref `QOU.Eightfold.Sym2AdjointSpinTwo.adjoint_sym2_traceless_is_spin_two` checks the spin labels on an index model that encodes the decomposition as a definition; it is a wrapper around the cited theorem. Formalising the cited theorem in Lean is bean qou-re46." },
    { kind: "note", date: "2026-12-08", body: "provedIn (result-completeness case c): the decomposition Sym^2(V_1) ≅ V_0 ⊕ V_2 for SU(2) (sl_2 C) is the plethysm of Fulton–Harris, Lecture 11, §11.2 \"A Little Plethysm\" (section verified against the Springer chapter page and the table of contents; no finer number confirmed). Its use here for the gauge group G = Aut(τ) ≅ SU(2) goes through thm:su2-emergence." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration adjoint_sym2_traceless_is_spin_two proves the label computation: the spins in $\\mathrm{Sym}^2$ of spin $1$ are $0$ and $2$, with $6 = 1 + 5$; the isomorphism $\\mathrm{Sym}^2(V_1) \\cong V_0 \\oplus V_2$ of representations is not formalised." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): **Encoding of the label.** The electroweak spin label $2s$ of [the charge–spin theorem](#thm:ew-triplet-charge-spin-from-involution) is defined from a two-valued sector, singlet or doublet, so it takes only the values $0$ and $2$. It is proved that this label never takes the value $4$, and that any map from doubled spin to a two-valued sector gives the same value to two of the spins $0, 1, 2$. The obstruction therefore comes from having two values, not from the particular values chosen. A graded spin label $2s \\in \\mathbb{N}$, in the $2j$ convention of the spin labels, is also defined. Its projection to the sector recovers the sector of every electroweak carrier, and the value $2s = 4$ lies outside the image of the two-valued encoding. The graded label and the label of this proposition share the $2j$ convention; no proved statement connects them." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): **Scope of the formalisation.** The Lean declaration `QOU.Eightfold.Sym2AdjointSpinTwo.adjoint_sym2_traceless_is_spin_two` does not prove the Clebsch–Gordan decomposition. That decomposition enters as the definition `Sym2GateParity.sym2Indices`, the set of $k \\le 2j$ with $k \\equiv 2j \\pmod 2$. On this index model the Lean proves four facts: | The Lean sibling of that theorem proves that it never takes the value $4$ (`spinDouble_ne_four`), and that any map from doubled spin to a two-valued sector gives the same value to two of the spins $0, 1, 2$ (`bool_sector_not_injective_on_spins`). | The same file defines `GradedSpin`, a label $2s \\in \\mathbb{N}$ in the $2j$ convention of the spin labels. Its projection to the sector recovers the sector of every electroweak carrier (`GradedSpin.toSector_spinDouble`), and the value $2s = 4$ lies outside the image of the two-valued encoding (`GradedSpin.spinTwo_not_ofSector`). `GradedSpin` and the label of this proposition share the $2j$ convention; no Lean statement connects them." },
  ],
});
