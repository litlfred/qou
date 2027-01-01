import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-weight-multiplicities",
  uses: ["meqou-foundations:prop:quantum-group-weight-multiplicities"],
  title: "Highest-weight modules of $\\mathcal{U}_q(\\mathfrak{g})$ have the weight multiplicities of $\\mathfrak{g}$",
  lean: {
    ref: "qou:QuantumWeight.quantum_weight_multiplicities",
    validation: "leanok",
  },
  cites: ["rosso1988", "chari1994guide", "lusztig1993"],
  tags: ["drinfeld-jimbo", "highest-weight", "weight-multiplicity", "classical", "quantum-group"],
  computation: {
    engine: "python+mpmath",
    script:
      "computations/eightfold_way/eightfold_lattice_statmech_bring_weierstrass_probe.py",
    witness:
      "computations/eightfold_way/eightfold-lattice-statmech-bring-weierstrass.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body: "Proved in Lean for every semisimple type and every $q$ in a field of characteristic $0$ that is not a root of unity (`QuantumWeight.quantum_weight_multiplicities`, `MathlibExt/QuantumCasimir/WeylInvariance.lean`; bean `qou-07pq`). This supersedes the note of 2026-12-22. The Cartan matrix enters through `FinType a d` (diagonal $2$, positive symmetrising integers, positive definite symmetrised form) and $a_{ij} \\leq 0$ for $i \\neq j$. Modules of type $1$ are weight modules with finitely many weights. The module $L(\\lambda)$ of $\\mathfrak{g}$ is the case $q = 1$, over any field of characteristic $0$. Axioms: propext, Classical.choice, Quot.sound.",
    },
    {
      kind: "status",
      date: "2026-12-22",
      body: "Marked as cited, not proved in Lean (owner card, 2026-12-22): `quantum_weight_multiplicities_and_uq_casimir` takes the equality of weight multiplicities as its hypothesis `h_int_form`, so clause (iii) of the note below assumes the claim; the source is `provedIn`. Proved without that hypothesis for $\\mathfrak{sl}_{n+1}$ and $q$ transcendental over $\\mathbb{Q}$, in `MathlibExt/QuantumGenericTypeA.lean`: classification (`classification_transcendental`), complete reducibility (`isCompl_transcendental`), weight multiplicities (`finrank_transcendental`) and the tensor product rule (`tensor_rule_transcendental`). Proved for $\\mathfrak{sl}_{n+1}$ and every $q$ in a field of characteristic $0$ that is not a root of unity, algebraic $q$ included: classification (`classification_notRoot`) and weight multiplicities (`finrank_notRoot`) in `BraidKnotOctonion/QuantumWeightNotRootOfUnity.lean`, complete reducibility of tensor products of two simple modules (`tensor_reducible_notRoot`), the tensor product rule (`tensor_rule_notRoot`) in `BraidKnotOctonion/QuantumTensorRuleNotRoot.lean`, complete reducibility of every finite-dimensional weight module (`exists_isCompl_notRoot`) in `BraidKnotOctonion/QuantumReducibleNotRoot.lean`. So the whole statement is proved for $\\mathfrak{sl}_{n+1}$. For the other simply-laced types, complete reducibility follows from that of tensor products of two simple modules and the existence of the simple modules (`exists_isCompl_of_tensor`, `MathlibExt/QuantumWeightDual.lean`). Open in Lean: those two inputs for types $D$, $E$, and the types that are not simply laced (bean `qou-07pq`).",
    },
    {
      kind: "status",
      date: "2026-12-16",
      body: "Lean (`qou-bfmq`, `qou-pcit`): `QOU.EightfoldWay.quantum_weight_multiplicities_and_uq_casimir` formalises the Stage-T2 `[CommRing R]` (`q * q⁻¹ = 1`) algebraic core: (i) Cartan simple-reflection Weyl involutivity $s_i(s_i(\\mu)) = \\mu$ whenever $A_{i,i} = 2$; (ii) explicit division-free type-1 Drinfeld–Jimbo $\\mathcal{U}_q(\\mathfrak{sl}_2)$ highest-weight module $L_q(n)$ on `Fin (n + 1) → R` satisfying $K K^{-1} = 1$, $K E = q^2 E K$, $q^2 K F = F K$, cleared commutator $(q - q^{-1})[E, F] = K - K^{-1}$, $q \\to 1$ classical limit $K|_{q=1} = \\mathrm{id}$, and uniform central quantum Casimir eigenvalue $q^{n+1} + q^{-(n+1)}$ with distinct-weight separation $(q^{m+1} + q^{-(m+1)}) - (q^{n+1} + q^{-(n+1)}) = (q^{m-n} - 1)(q^{n+1} - q^{-(m+1)})$; and (iii) Lusztig integral-form formal-character equality $\\chi_q(\\lambda) = \\chi_{\\mathrm{cl}}(\\lambda)$, Weyl-reflection invariance, and classical tensor-product multiplicity decomposition $\\chi_q(\\lambda_1)\\chi_q(\\lambda_2) = \\sum_\\nu c_{\\lambda_1,\\lambda_2}^\\nu \\chi_q(\\nu)$. Axioms: propext, Classical.choice, Quot.sound.",
    },
    { kind: "note", date: "2026-12-07", body: "Added `provedIn`: Chari--Pressley Ch. 10 (§10.1) states and proves the whole result for $q$ not a root of unity, crediting Lusztig and Rosso. Rosso 1988 Thm 2 (checked in library/rosso-1988-cmp-117-581) proves classification by highest weight and complete reducibility but not the equality of weight multiplicities with the classical ones, so it is not used as the single `provedIn` source; Lusztig 1988 (Adv. Math. 70) is not in references.bib." },
    { kind: "caveat", date: "2026-12-01", body: "(Updated 2026-12-16: type-1 $\\mathcal{U}_q(\\mathfrak{sl}_2)$ highest-weight modules, Casimir separation, Cartan reflections, and Lusztig integral-form character invariance formalised in `QOU.EightfoldWay.quantum_weight_multiplicities_and_uq_casimir`.) Lean pending for general higher-rank Verma/integrable quotient construction over $\\mathcal{U}_q(\\mathfrak{g})$. Tracked in bean 07pq." },
  ],
});
