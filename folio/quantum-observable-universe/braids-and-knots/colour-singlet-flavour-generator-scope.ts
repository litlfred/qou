import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:colour-singlet-flavour-generator",
  label: "rem:colour-singlet-flavour-generator-scope",
  title: "More strands, and the singlet line as the invariant subspace",
  uses: [
    "prop:colour-singlet-flavour-generator",
    "prop:colour-singlet-invariants",
    "prop:jimbo-braiding-commutes-with-coproducts",
  ],
  cites: ["jimbo1986"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body:
        "Moved from the statement of prop:colour-singlet-flavour-generator (owner standing rule 2026-12-11, rule 3): item 1 was stated on (K^3)^{⊗n} for all n, and item 2 said the colour singlets (the U_q-invariants) form the line K·ε_q. The Lean (`QOU.Braiding.JimboGl3Singlet.colour_singlet_flavour_generator`) covers n = 2, 3 and the joint −q⁻¹-eigenspace characterisation only. Formalising the n-strand extension and the invariant-subspace statement: bean qou-o6n0.",
    },
    { kind: "note", date: "2026-12-11", body: "Bean qou-o6n0 (partial): the invariant-subspace statement on V^{⊗3} is now proved for every q ≠ 0 and moved to prop:colour-singlet-invariants (Lean BraidKnotOctonion/JimboGl3Invariants.lean, invariants_eq_line). Still argued: the n-strand extension for n ≥ 4. jimboHeckeHom (d = 3) gives the Hecke, braid and far-commutation relations on (K³)^{⊗(n+1)} for the reverse-ordered Jimbo matrix; the relabelling to this Ř and the commutation with the n-fold coproducts are not formalised." },
    { kind: "note", date: "2026-12-14", body: "The case n >= 4 is not formalised (moved from prose)." },
    { kind: "note", date: "2026-12-11", body: "Bean qou-o6n0: the n-strand extension is now proved for every n and d over a commutative ring and is prop:jimbo-braiding-commutes-with-coproducts (Lean BraidKnotOctonion/JimboCoproductCommute.lean, jimbo_braiding_commutes_with_coproducts): every element of H_{n+1}(q), acting through jimboHeckeHom, commutes with the n-fold coproducts of E, F and the group-like diagonals, and preserves their joint kernel. The colour order there is the reverse of this proposition's; the relabelling is stated in prose. The first paragraph now points there." },
    { kind: "note", date: "2026-12-18", body: "Merge of main into fill-lean W3 (reviewer R9): the 2026-12-14 note was written before prop:jimbo-braiding-commutes-with-coproducts reached this branch; with it, the case n >= 4 is formalised (note above, bean qou-o6n0)." },
  ],
  tags: ["braid-group", "colour", "hecke-algebra", "quantum-group"],
});
