import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:jet-prolongation",
  lean: { ref: "qou:MathlibExt.JetProlongation.jet_prolongation", validation: "leanok" },
  title: "Jet Prolongation",
  tags: ["jet-bundle", "frobenius-hopf", "prolongation"],
  examples: ["ex:jet-prolongation-su2", "rem:prolongation-categorical", "ex:brane-tower-levels"],
  uses: ["def:quantum-observable-universe", "def:categorical-jet"],
  proofs: ["prf:jet-prolongation"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "After an independent reading of the text against the Lean. The clause \"so that $TG$ is not reductive\" is dropped from the end of the statement: the argument does not use it and it was not proved. The statement now says that $\\mathcal{O}(TG)$ has no nonzero integral, left or right; right integrals reduce to left ones by the antipode (`MathlibExt.HopfIntegralAntipode.rightIntegral_eq_zero`). `jet_prolongation` now also states that the description of the points is natural in the coefficient algebra, that $\\ell$ and $r$ are the pull-backs along the projection and the zero section, and that $\\mathrm{Lie}(G)(S) = \\mathrm{Lie}(G) \\otimes_R S$ when the cotangent space at the identity is finite and projective. Two facts have their own declarations: that smooth $G$ satisfies this last hypothesis (`MathlibExt.JetProlongation.jet_prolongation_lie_of_smooth`), and $J^1(A) = A \\oplus \\Omega^1_{A/R}$ (`TangentAlgebra.jetEquivTrivSqZeroExt`). Lean assumes only that $A$ is a commutative Hopf algebra over a commutative ring $R$, and for the truncation only a commutative algebra; the other axioms of a quantum observable universe are not used, so the Lean statement is more general than the text. Where the first note of 2026-12-22 says that `jet_prolongation` states every clause, this note replaces it." },
    { kind: "status", date: "2026-12-22", body: "Every clause is proved; the citation in provedIn and the tracking bean are removed (bean qou-jetg). lean.ref is now `MathlibExt.JetProlongation.jet_prolongation` (`MathlibExt/JetProlongationTheorem.lean`), which states the clauses together: the truncation (`MathlibExt.TangentAlgebraTruncation`), $r \\circ \\ell = \\mathrm{id}$ as bialgebra maps, $TG = G \\ltimes \\mathrm{Lie}(G)$ with the adjoint action on points in every commutative $R$-algebra (`MathlibExt.TangentGroupSemidirect`), and the no-integral clause from $\\dim G \\ge 1$ (`MathlibExt.HopfPointDerivation`, `MathlibExt.TangentHopfIntegral`). Statement changes: smoothness is no longer assumed for the semidirect product, since $\\mathrm{Lie}(G)(S)$ is defined by derivations, and it is used only for $\\mathrm{Lie}(G)(S) = \\mathrm{Lie}(G) \\otimes_R S$ (`TangentGroup.smoothLieEquiv`); the no-integral clause says that $G$ is of finite type. The previous text read: \"which is $G \\ltimes \\mathrm{Lie}(G)$ when $G$ is smooth over $R$\" and \"when $\\dim G \\geq 1$ and $R$ is a field of characteristic zero\". Supersedes the notes below that call these parts cited or not formalised." },
    { kind: "status", date: "2026-12-22", body: "lean.ref moved to `TangentAlgebra.retrHom_comp_inclHom`, the splitting $r \\circ \\ell = \\mathrm{id}_A$ as maps of Hopf algebras; the Hopf structure on $T(A)$ is constructed in the same module (`MathlibExt.TangentHopfAlgebra`) and the no-integral clause is `TangentAlgebra.integral_eq_zero` (`MathlibExt.TangentHopfIntegral`). Not formalised: the truncation $T(A)_{\\le 1} = J^1(A)$, the implication from $\\dim G \\ge 1$ to $\\mathrm{Lie}(G) \\ne 0$, and the identification $TG = G \\ltimes \\mathrm{Lie}(G)$. Lean works with $R$-modules and uses only that $A$ is a commutative Hopf algebra, not the other axioms of a quantum observable universe. The notes below that call these cited or not formalised are superseded, including the other note of 2026-12-22, whose `jet_prolongation_proved_part` covers the splitting and the additive group only." },
    { kind: "status", date: "2026-12-22", body: "lean.ref moved to `jet_prolongation_proved_part` (`lean/QOU/LiftingDescent/TangentNoIntegral.lean`), which bundles the splitting $r \\circ \\ell = \\mathrm{id}_A$, $r(\\Omega^1_{A/R}) = 0$, and the vanishing of left integrals on the additive group in characteristic zero. Cited, with formalisation tracked by qou-h7tg: the Hopf structure $T(\\mathcal{O}(G)) = \\mathcal{O}(TG)$ with $\\ell$, $r$ Hopf maps, and the no-integral clause for $TG$ itself." },
    { kind: "note", date: "2026-12-07", body: "lean.ref moved from the structure `QOU.JetProlongation`, which takes the Hopf data as fields, to `QOU.LiftingDescent.tangentRetract_comp_tangentSection`, the splitting the proof derives. The structure is kept." },
    { kind: "refined-framing", date: "2026-12-07", body: "The no-integral clause now carries the hypothesis $\\dim G \\geq 1$ (owner: \"Fix all as proposed\", 2026-12-07): for finite $G$, $\\mathrm{Lie}(G) = 0$, $TG = G$ and the obstruction does not arise. The previous text read: \"in characteristic zero $\\mathcal{O}(TG)$ has no nonzero integral, since $TG$ contains the vector group $\\mathrm{Lie}(G)$.\"" },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration JetProlongation is a structure whose fields record base and jet Frobenius–Hopf objects with maps $\\ell$, $r$ and $r \\circ \\ell = \\mathrm{id}$; the tangent algebra $T(A) = \\mathrm{Sym}_A(\\Omega^1_{A/R})$ and its Hopf structure are not formalised." },
    {
      kind: "refined-framing",
      date: "2026-11-22",
      body:
        "Owner ruling 2026-11-22: at tower levels $n \\ge 1$ the proposition requires only the Hopf structure " +
        "on $T(A)$ and the splitting $r \\circ \\ell = \\mathrm{id}_A$; the Frobenius requirement is dropped and " +
        "$(\\mathbf{C}, T(A), \\tau', q)$ is no longer claimed to be a quantum observable universe. Backup routes, " +
        "kept on owner instruction and not pursued: (i) a non-invariant Frobenius form on $T(A)$, with no proof on " +
        "record; (ii) a super or $q \\neq 1$ tower that escapes the characteristic-zero obstruction.",
    },
    {
      kind: "caveat",
      date: "2026-11-22",
      body:
        "The Frobenius form on $T(A)$ cannot be a Haar integral in characteristic zero. Proved (scope b, " +
        "invariant: a left integral kills every derivative): on the coordinate algebra $k[X]$ of the additive " +
        "group, $\\Delta X = X \\otimes 1 + 1 \\otimes X$, a left integral satisfies $\\lambda(p') = 0$ for every " +
        "$p$, hence $\\lambda = 0$ over a characteristic-zero domain (`QOU.LiftingDescent.additive_no_integral`, " +
        "`QOU/LiftingDescent/TangentNoIntegral.lean`, sorry-free). Cited, not formalised: $TG = G \\ltimes " +
        "\\mathrm{Lie}(G)$ contains the vector group $\\mathrm{Lie}(G)$, and a commutative Hopf algebra over a " +
        "field of characteristic zero has a nonzero integral exactly when its group is linearly reductive " +
        "(Sweedler 1969; Sullivan 1971). So $\\mathcal{O}(TG)$ has no nonzero integral, and a Frobenius form on " +
        "$T(A)$, if any, is not the Haar integral. Not excluded: a non-invariant Frobenius form, a " +
        "graded or super variant, and the non-commutative or $q \\neq 1$ settings.",
    },
    {
      kind: "refined-framing",
      date: "2026-11-22",
      body:
        "Owner ruling 2026-11-22: the prolongation object is the tangent algebra " +
        "$T(A) = \\mathrm{Sym}_A(\\Omega^1_{A/R})$, not $J^1(A)$. The splitting $r \\circ \\ell = \\mathrm{id}_A$ " +
        "of the structure map and the augmentation is formalised " +
        "(`QOU.LiftingDescent.tangentRetract_comp_tangentSection`, " +
        "`QOU/LiftingDescent/TangentAlgebraSplitting.lean`, sorry-free). Cited, not formalised: for " +
        "$A = \\mathcal{O}(G)$, $T(A) = \\mathcal{O}(TG)$ with $TG = G \\ltimes \\mathrm{Lie}(G)$ a group, so " +
        "$T(A)$ is a commutative Hopf algebra and both maps are Hopf maps. Still open: the Frobenius form " +
        "and the vanishing condition on $T(A)$. The proof's step deriving them from $A$ being a direct " +
        "summand is not a valid argument, and for compact $G$ the group $TG$ is not compact, so no " +
        "Haar-normalised integral is available. Non-commutative case: the two-sided jet " +
        "$A \\ltimes M$ splits (`QOU/LiftingDescent/NoncommJet.lean`), and a square-zero skew-primitive " +
        "escapes the characteristic-zero obstruction (`QOU.LiftingDescent.skewPrimitive_sq`); for " +
        "$A = k[\\mathbb{Z}/2]$, $A \\ltimes \\Omega^1_u(A)$ has Sweedler's four-dimensional Hopf presentation " +
        "(cited). Sweedler's algebra itself is formalised as a Hopf algebra over any commutative ring " +
        "(`QOU.LiftingDescent.Sweedler.instHopfAlgebra`, `QOU/LiftingDescent/SweedlerJet.lean`, sorry-free), " +
        "with an algebra map into any square-zero extension $A \\ltimes M$ from an involution $g$ and an " +
        "element $m$ with $m g = -g m$ (`Sweedler.toJet`). For $A = k[\\mathbb{Z}/2]$ and $m = dg$ in the universal " +
        "differentials $\\Omega^1_u(A) = \\ker(A \\otimes A \\to A)$ the map is an isomorphism of $k$-algebras " +
        "$H_4 \\cong k[\\mathbb{Z}/2] \\ltimes \\Omega^1_u$ over any commutative ring $k$ " +
        "(`QOU.LiftingDescent.Sweedler.jetEquiv`, `QOU/LiftingDescent/SweedlerJetIso.lean`, sorry-free). The Hopf " +
        "structure is transported along this algebra isomorphism; it is not derived from $A$.",
    },
    {
      kind: "caveat",
      date: "2026-11-22",
      body:
        "The Frobenius–Hopf inheritance is false for $J^1(A) = (A \\otimes A)/I^2$ in the commutative " +
        "characteristic-zero case. Proved (scope b, invariant: a square-zero primitive vanishes in " +
        "characteristic zero): for $A = k[X]$ with $X$ primitive, no multiplicative comultiplication on " +
        "$J^1(A)$ makes both jet sections $a \\mapsto [a \\otimes 1]$ and $a \\mapsto [1 \\otimes a]$ " +
        "compatible (`QOU.LiftingDescent.jet_polynomial_no_bialgebra`, " +
        "`QOU/LiftingDescent/JetNoBialgebra.lean`, sorry-free). Cited, not formalised: by Cartier's " +
        "theorem (Waterhouse 1979, §11.4) a commutative Hopf algebra over a field of characteristic zero " +
        "is reduced, while $I/I^2 \\subset J^1(A)$ is a nonzero square-zero ideal whenever " +
        "$\\Omega^1_{A/k} \\neq 0$. So for $A = \\mathcal{O}(\\mathrm{SU}(2))$ no commutative Hopf structure " +
        "exists on $J^1(A)$ at all. Not excluded: a non-commutative or braided ($q \\neq 1$) setting, " +
        "and a different jet object such as the tangent-bundle algebra $\\mathrm{Sym}_A(\\Omega^1_A)$.",
    },
    {
      kind: "refined-framing",
      date: "2026-11-22",
      body:
        "On the owner ruling of 2026-11-22 the jet object is $(A \\otimes A)/I^2$, $I = \\ker m$. That " +
        "object contains $A$ as a direct summand (`lem:jet-prolongation-categorical-jet`), which the old " +
        "$A \\otimes \\Omega^1(A)$ did not. The Frobenius–Hopf inheritance is still open for the new object: " +
        "for a commutative Hopf algebra $I$ is a Hopf ideal, but $I^2$ is not a coideal in general, so " +
        "$(A \\otimes A)/I^2$ is not obviously a quotient bialgebra.",
    },
    {
      kind: "caveat",
      date: "2026-11-21",
      body:
        "The proof cites `lem:jet-prolongation-categorical-jet` for the claim that $J^1(A)$ inherits " +
        "$(\\Delta', \\varepsilon', S')$ from $A$. That claim was retracted on 2026-11-21: restricting " +
        "$\\Delta$ to $\\Omega^1(A)$ fails for every bialgebra with $m$ not injective " +
        "(`rem:jet-comul-does-not-restrict`). That step of the proof is open until a Frobenius–Hopf " +
        "structure on $J^1(A)$ is supplied some other way.",
    },
  ],
});
