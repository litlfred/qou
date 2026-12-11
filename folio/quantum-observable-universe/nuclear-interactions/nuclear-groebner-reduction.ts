import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Cited result (owner card 2026-12-11, verbatim option \"Cite + Lean bean (Recommended)\"): the result is proved in kangleeleeoh2002 (see provedIn), and this paper does not re-prove it in Lean. The lean.ref `QOU.Archimedean.nuclear_groebner_reduction` is a proposition naming the existence of a reduced normal form and is not proved; it is a wrapper around the cited theorem. Formalising the cited theorem in Lean is bean qou-z2lc." },
    { kind: "status", date: "2026-12-11", body: "Fix round after independent review rv-vol56: existence of a normal form for every element is restored to the statement. It is proved in-tree: normal_form_exists (UGB/GrobnerShirshov/Basic.lean, well-founded induction on reduction_well_founded) applied with heckeCompleted_rules_lc_isUnit; now the third conjunct of nuclear_groebner_reduction_statement. Only the ground ring Z[q, q^-1] stays in rem:nuclear-groebner-reduction-scope." },
    { kind: "status", date: "2026-12-11", body: "Standing rule 4: the statement is narrowed to what the Lean proves: for real q > 0, q != 1, the completed system is a Gröbner--Shirshov basis with unit leading coefficients and normal forms are unique coefficientwise (new resolving theorem nuclear_groebner_reduction_statement in QOU/GrobnerShirshov/NuclearGroebnerReductionStatement.lean). Existence for every word (termination) and the ground ring Z[q, q^-1] (bean qou-qspu) move to rem:nuclear-groebner-reduction-scope. The 2026-11-29 caveat is superseded." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration nuclear_groebner_reduction is a proposition naming the existence of a reduced normal form of bounded length and is not proved; that G is a Gröbner–Shirshov basis of the ideal and that the normal form is unique are not formalised." },
    {
      kind: "refined-framing",
      date: "2026-11-20",
      body: "**Gröbner--Shirshov basis corrected (owner decision, 2026-11-20; bean `qou-w12g`).** This block previously stated that $G = \\{$Hecke, Yang--Baxter, far commutativity$\\}$ is the Gröbner--Shirshov basis of $H_A(q)$. That is false for $A \\geq 4$: `QOU.GrobnerShirshov.Hecke.NotAGSBasis.hecke_not_gs_basis_four` (sorry-free) exhibits an irreducible composition. The basis is now the Bokut--Shiao completion, matching `def:hecke-normal-form` (corrected 2026-09-13, bean `qou-43co`). The Hecke-only chain reduction of `prop:tm-gs-normal-form` produces strictly increasing words, which contain no Bokut--Shiao leading word, so the chain normal forms it computes are unchanged by the completion.\n\n**Scope of the Lean support.** The GS-basis property of the completed system is machine-checked for real $q > 0$, $q \\neq 1$ (`heckeCompleted_isGrobnerShirshovBasis`), not over $\\mathbb{Z}[q^{\\pm 1}]$; the deformed type-A primary (Kang--Lee--Lee--Oh 2002) is not held (bean `qou-qspu`). Path-independence is the Diamond Lemma, proved since 2026-11-20 (`DiamondLemma.lean`; `local_confluence` is now a theorem up to `CoeffEq`, replacing an inconsistent axiom); termination (`reduction_well_founded`) is proved since the same date. The Hecke-only chain reduction itself is proved in `HeckeChainNormalForm.lean`.",
    },
  ],
  label: "prop:nuclear-groebner-reduction",
  tracking: ["qou-z2lc"],
  provedIn: {
    cite: "kangleeleeoh2002",
    locator:
      "§4, Prop. 4.3 (pp. 275–276): the quadratic relation, far commutation and the family T_{i+1,j}T_{i+1} − T_i T_{i+1,j} form a Gröbner–Shirshov basis of the type-A Iwahori–Hecke algebra (the q-deformation of the bokut2001 completion), with T = qσ and their parameter q² in this paper's convention; uniqueness of the remainder by the diamond lemma of bergman1978",
  },
  title:
    "Unique nuclear normal form via Gröbner reduction in $H_n(q)$",
  tags: [
    "groebner-basis",
    "hecke-algebra",
    "braid-word",
    "normal-form",
    "nuclear",
    "skein-relation",
    "temperley-lieb",
    "admissible-system",
  ],
  lean: { ref: "qou:QOU.GrobnerShirshov.Hecke.nuclear_groebner_reduction_statement",
    validation: "not_checked",
  },
  uses: [
    "prop:braiding-eigenvalue-extraction",
    "rem:hecke-algebra-from-braiding",
    "unital-groebner-bases:def:groebner-basis",
    "unital-groebner-bases:def:division-algorithm",
    "def:hecke-normal-form",
  ],
  cites: ["bokut2001", "bergman1978", "kangleeleeoh2002"],
});
