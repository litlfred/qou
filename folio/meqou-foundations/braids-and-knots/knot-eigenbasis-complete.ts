import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Restated over a commutative ring (owner 2026-12-23: \"If a proof is over a field, reprove COMMRING r\"). `TwoRow.tensor_tower_decomposition` (`BraidKnotOctonion/TensorTowerComplete.lean`): $R$ commutative, $q$ and $q^{2k} - 1$ units for $1 \\leq k \\leq \\max(n, 2)$; no field, characteristic or domain hypothesis. Item 5 is `exists_act_mult`, `mult_simple`, `mult_hom_eq_zero`, `seminormal_simple`, `seminormal_hom_eq_zero`. New over a ring: $V_\\lambda$ as an explicit eigenspace of the $\\sigma_i$, free with the basis $F^k v$; the commutant; the faithful Temperley--Lieb action, `tlAct_injective`, for every unit $q$. The field version `QuantumGL.tensor_tower_decomposition` stays in `BraidKnotOctonion/TensorTowerDecomposition.lean`, which other modules import. Bean qou-ttcr." },
    { kind: "status", date: "2026-12-22", body: "Proved for every $n$; it was cited to Jimbo 1986 and Wenzl 1988 before. `tensor_tower_decomposition` (`BraidKnotOctonion/TensorTowerDecomposition.lean`) proves, over any field of characteristic $0$ and $q \\neq 0$ not a root of unity: $H_n(q)$ is semisimple; it acts through $\\sigma_i \\mapsto q - e_i$ onto $\\mathrm{TL}_n$, which is isomorphic to the commutant of $U_q(\\mathfrak{sl}_2)$; $V^{\\otimes n} \\cong \\bigoplus V_\\lambda \\otimes S_\\lambda$ with $V_\\lambda = 0$ exactly when $\\lambda$ has more than two rows; the $V_\\lambda$ and the $S_\\lambda$ are simple and pairwise non-isomorphic; and $V_\\lambda$ has spin $(\\lambda_1 - \\lambda_2)/2$. The statement now names the characteristic. Bean qou-vaxh." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): forward announcement of the two conjectures that follow (each opens by citing this proposition); original wording: \"That every summand is detected by a braid closure is [the detection conjecture](#prop:knot-eigenbasis-detection), and that the summands span the direct limit of the tower is [the spanning conjecture](#conj:knot-eigenbasis-spanning).\"" },
    { kind: "status", date: "2026-12-11", body: "Owner card 2026-12-11, verbatim: \"Cite item 1, conj 2–3 (Recommended)\". Item 1 (semisimplicity and the decomposition of V^{⊗n}) is proved in jimbo1986 and wenzl1988 (provedIn); bean qou-vaxh formalises it in Lean (owner 2026-12-11: \"external citation counts as a proof.... but then needs bean to formalize in lean\"). Item 2 (detection) is prop:knot-eigenbasis-detection (bean qou-eocf); item 3 (spanning) is conj:knot-eigenbasis-spanning (bean qou-lxvm). lean.ref moved from knot_eigenbasis_complete, whose input structure assumed its conclusion, to two_strand_decomposition, the genuine n = 2 case." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration knot_eigenbasis_complete takes the decomposition of $V^{\\otimes n}$, Alexander's theorem and the detection of each summand as fields of its input structure and concludes that every vector lies in a detected summand; semisimplicity, the Temperley--Lieb factorisation and summand detection are not derived." },
    {
      kind: "refined-framing",
      date: "2026-11-15",
      body: "Corrected on owner ruling (2026-11-15). Part (1) said H_n = End_{B_n}(V^{⊗n}); H_n maps onto the Temperley–Lieb quotient TL_n, which is the SU_q(2) commutant. Part (3) built the direct limit from inclusions induced by the unit η: 1 → V, which is the zero map since Hom(1, V) = 0 for the fundamental; it now uses x ↦ x ⊗ v₀, which is H_n-equivariant but not SU_q(2)-equivariant. The Lean `KnotEigenbasisData` still carries completeness as a field (self-assuming); that is for the Lean-foundations work.",
    },
    {
      kind: "refined-framing",
      date: "2026-11-15",
      body: "Rescoped on owner ruling (2026-11-15): summands are labelled by partitions with at most two rows, not by knot types, and part (2) now claims only that every summand is detected by some braid closure. The knot-type eigenbasis and Feynman-integral reading moved to `rem:knot-eigenbasis-complete-reading`.",
    },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:knot-eigenbasis-complete",
  cites: ["jimbo1986", "wenzl1988", "geckpfeiffer2000"],
  lean: { ref: "qou:QOU.SchurWeyl.TwoRow.tensor_tower_decomposition", validation: "leanok" },
  title: "Complete decomposition of the tensor tower",
  tags: ["braid-group", "hecke-algebra", "knot-invariant", "schur-weyl"],
  uses: ["prop:braid-action-tensor"],
  proofs: ["prf:knot-eigenbasis-complete"],
});
