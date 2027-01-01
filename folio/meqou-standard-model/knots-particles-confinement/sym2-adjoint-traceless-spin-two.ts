import { proposition } from "../../schema/builders";

/**
 * The traceless symmetric square of the adjoint of the gauge SU(2) is the
 * single spin-2 summand V₂. The decomposition is cited (Fulton–Harris) and
 * formalised exactly in `MathlibExt.Sl2SymSquareSpinOne`: over any
 * commutative ring in which 6 is a unit, the symmetric tensors of
 * V(2) ⊗ V(2) are isomorphic to V(0) ⊕ V(4) as sl₂-modules.
 */
export default proposition({
  label: "prop:sym2-adjoint-traceless-spin-two",
  title:
    "The traceless part of $\\mathrm{Sym}^2(V_1)$ is the spin-$2$ object $V_2$",
  lean: {
    ref: "qou:SL2.unitary_sym2_adjoint",
    validation: "leanok",
  },
  uses: [
    "meqou-geometry-and-mass:prop:sl2-adjoint-symmetric-square-decomposition", "meqou-foundations:thm:su2-emergence",
    "meqou-foundations:prop:spin-labels",
    "meqou-foundations:ex:spin-labels-su2",
    "thm:ew-triplet-charge-spin-from-involution",
    "meqou-foundations:prop:su2-clebsch-gordan",
  ],
  cites: ["fulton-harris1991"],
  tags: ["spin", "gauge-group", "symmetric-square", "clebsch-gordan"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Lean reference moved to `SL2.unitary_sym2_adjoint` (MathlibExt.SL2ClebschGordan): the same isomorphism for the unitary elements of $\\mathrm{SL}_2(K)$, $K$ a field of characteristic $0$ with an involution, which for $K = \\mathbb{C}$ is $\\mathrm{SU}(2)$ (QOU.SU2.isSU2 identifies it with Mathlib's matrix group). The former QOU.SU2.sym2_adjoint was this statement read through that identification. Bean qou-wh4o." },
    { kind: "status", date: "2026-12-22", body: "Proved for the group $\\mathrm{SU}(2)$ itself, so `provedIn` is removed: `QOU.SU2.sym2_adjoint` gives $\\mathrm{Sym}^2(V_1) \\cong V_0 \\oplus V_2$ by a map that commutes with $\\mathrm{SU}(2)$. Bean su2p." },
    { kind: "note", date: "2026-12-15", body: "Lean (qou-re46, owner card 2026-12-15 \"A: exact, build sl2 layer\"): Sl2Mod.sym2_adjoint_iso states the cited result exactly. V_j is the sl_2-module V(2j) on Fin (2j+1) → R with its integral action (MathlibExt.Sl2Modules); Sym^2(V_1) is the submodule of swap-invariant tensors in V(2) ⊗ V(2); over any commutative ring R in which 6 is a unit (so over Q, R and C) it is isomorphic to V(0) × V(4) by a linear equivalence that commutes with e, f and h. The map is explicit and integral; its inverse is 1/12 times an explicit integral map (Phi_comp_Psi, Psi_comp_Phi). The same file proves V_1 ⊗ V_1 ≅ V_0 ⊕ V_1 ⊕ V_2 with V_0, V_2 symmetric and V_1 alternating (tensor_V2_V2_decomposition). Axioms: propext, Classical.choice, Quot.sound. The earlier label-bookkeeping declaration QOU.Eightfold.Sym2AdjointSpinTwo.adjoint_sym2_traceless_is_spin_two is unchanged." },
    { kind: "note", date: "2026-12-08", body: "provedIn (result-completeness case c): the decomposition Sym^2(V_1) ≅ V_0 ⊕ V_2 for SU(2) (sl_2 C) is the plethysm of Fulton–Harris, Lecture 11, §11.2 \"A Little Plethysm\" (section verified against the Springer chapter page and the table of contents; no finer number confirmed). Its use here for the gauge group G = Aut(τ) ≅ SU(2) goes through thm:su2-emergence." },
    { kind: "caveat", date: "2026-11-29", body: "(Resolved 2026-12-15: lean.ref now points at Sl2Mod.sym2_adjoint_iso, which proves the isomorphism.) The Lean declaration adjoint_sym2_traceless_is_spin_two proves the label computation: the spins in $\\mathrm{Sym}^2$ of spin $1$ are $0$ and $2$, with $6 = 1 + 5$; the isomorphism $\\mathrm{Sym}^2(V_1) \\cong V_0 \\oplus V_2$ of representations is not formalised." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): **Encoding of the label.** The electroweak spin label $2s$ of [the charge–spin theorem](#thm:ew-triplet-charge-spin-from-involution) is defined from a two-valued sector, singlet or doublet, so it takes only the values $0$ and $2$. It is proved that this label never takes the value $4$, and that any map from doubled spin to a two-valued sector gives the same value to two of the spins $0, 1, 2$. The obstruction therefore comes from having two values, not from the particular values chosen. A graded spin label $2s \\in \\mathbb{N}$, in the $2j$ convention of the spin labels, is also defined. Its projection to the sector recovers the sector of every electroweak carrier, and the value $2s = 4$ lies outside the image of the two-valued encoding. The graded label and the label of this proposition share the $2j$ convention; no proved statement connects them." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): **Scope of the formalisation.** The Lean declaration `QOU.Eightfold.Sym2AdjointSpinTwo.adjoint_sym2_traceless_is_spin_two` does not prove the Clebsch–Gordan decomposition. That decomposition enters as the definition `Sym2GateParity.sym2Indices`, the set of $k \\le 2j$ with $k \\equiv 2j \\pmod 2$. On this index model the Lean proves four facts: | The Lean sibling of that theorem proves that it never takes the value $4$ (`spinDouble_ne_four`), and that any map from doubled spin to a two-valued sector gives the same value to two of the spins $0, 1, 2$ (`bool_sector_not_injective_on_spins`). | The same file defines `GradedSpin`, a label $2s \\in \\mathbb{N}$ in the $2j$ convention of the spin labels. Its projection to the sector recovers the sector of every electroweak carrier (`GradedSpin.toSector_spinDouble`), and the value $2s = 4$ lies outside the image of the two-valued encoding (`GradedSpin.spinTwo_not_ofSector`). `GradedSpin` and the label of this proposition share the $2j$ convention; no Lean statement connects them." },
  ],
});
