import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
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
  provedIn: { cite: "jimbo1986", locator: "q-Schur–Weyl duality; semisimplicity and seminormal basis at generic q: wenzl1988" },
  cites: ["jimbo1986", "wenzl1988", "geckpfeiffer2000"],
  lean: { ref: "qou:QOU.Braiding.two_strand_decomposition",
    validation: "not_checked",
  },
  title: "Complete decomposition of the tensor tower",
  tags: ["braid-group", "hecke-algebra", "knot-invariant", "schur-weyl"],
  uses: ["prop:braid-action-tensor"],
  proofs: ["prf:knot-eigenbasis-complete"],
});
