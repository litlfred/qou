import { proposition } from "../../schema/builders";

/**
 * Jucys–Murphy central elements at the QOU substrate.
 *
 * Murphy (1981) showed that, in the Iwahori–Hecke algebra
 * H_n(q), the elementary symmetric polynomials in the
 * Jucys–Murphy elements
 *
 *     e_ℓ(J_1, J_2, …, J_n)  ∈  Z(H_n(q))
 *
 * lie in the centre.  By Schur's lemma, each acts as a scalar
 * on every Wedderburn block V_λ; the scalar is the elementary
 * symmetric polynomial in the JM-eigenvalues
 *
 *     c_ℓ(λ)  =  e_ℓ\big(\{q^{2c(\square)} : \square \in \lambda\}\big)
 *
 * where c(□) = j − i is the cell content.
 *
 * Application to QOU: the GB-filtration level ℓ correction to
 * the mass formula is the τ-extraction of e_ℓ(J_1,…,J_n)|_{ht=ℓ+1}
 * — a CENTRAL element with closed-form spectrum.  This converts
 * every "level ℓ correction term" (α_5 shell correction, etc.)
 * from an AME-fitted parameter into a derivable q-rational
 * combinatorial sum.
 *
 * The block instantiates Murphy 1981 in the QOU formalism and
 * is the engine that powers prop:mass-formula-iterative-lp-dual.
 */
export default proposition({
  label: "prop:jucys-murphy-central-elements-qou",
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-22",
      body: "`lean.ref` names one theorem for the whole statement, `jm_commute_central_spectrum`: the $J_k$ commute, the $e_\\ell(J_1, \\dots, J_n)$ are central, and each is the scalar $e_\\ell(\\{q^{2c(\\square)}\\})$ on the block of shape $\\lambda$, for every $n$, over any commutative ring in which $q$ and every $1 - q^m$, $m \\neq 0$, are units. Nothing is cited any more, so `provedIn` is removed.",
    },
    {
      kind: "status",
      date: "2026-12-22",
      body: "`lean.ref` now points at `jm_esymm_central_and_spectrum` (`lean/BraidKnotOctonion/JucysMurphySpectrum.lean`), which proves the spectrum as well as the centrality, for every $n$ and every degree $\\ell$: on the seminormal representation of shape $\\lambda \\vdash n$, $e_\\ell(J_1, \\dots, J_n)$ is the scalar $e_\\ell(\\{q^{2c(\\square)} : \\square \\in \\lambda\\})$. Centrality holds over any commutative ring in which $q$ is a unit; the spectrum also needs every $1 - q^m$, $m \\neq 0$, to be a unit. No `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound` only. Bean qou-x1ex. This supersedes the notes below, which describe the spectrum as cited; the `HeckeJMSpectrum` structure that assumes it stays in the sibling file.",
    },
    {
      kind: "status",
      date: "2026-12-09",
      body: "While commutation and symmetric-polynomial centrality of the multiplicative Jucys–Murphy elements in $H_n(q)$ are proved in Lean (`jm_elements_commute_hecke`, `jm_esymm_central_hecke`), their closed-form content spectrum $e_\\ell(\\{q^{2c(\\square)} : \\square \\in \\lambda\\})$ on each Specht/Wedderburn block is cited (`provedIn`) to Mathas Ch. 3, Thm. 3.20 and Cor. 3.29 (after Murphy 1992).",
    },
    { kind: "caveat", date: "2026-12-07", body: "Commutation of the Jucys–Murphy elements and centrality of their elementary symmetric polynomials are derived from the Hecke relations of H_{n+1}(q) over any commutative ring with q·q⁻¹ = 1 (jm_elements_commute_hecke, jm_esymm_central_hecke; multiplicative J_{k+1} = σ_k J_k σ_k). The spectrum on each Wedderburn block (Murphy 1992) is still a field of HeckeJMSpectrum, not derived." },
  ],
  title:
    "Elementary symmetric polynomials in Jucys–Murphy elements are central in $H_n(q)$ with closed-form spectrum on each Wedderburn block",
  lean: {
    ref: "qou:QOU.SchurWeyl.JucysMurphySpectrum.jm_commute_central_spectrum",
    validation: "leanok",
  },
  uses: ["meqou-foundations:prop:hecke-jucys-murphy-central-spectrum", "meqou-foundations:rem:hecke-algebra-from-braiding"],
  cites: ["murphy1992", "jucys1974", "kassel1995", "mathas1999"],
  tags: [
    "jucys-murphy",
    "central-element",
    "hecke-algebra",
    "wedderburn-block",
    "cell-content",
    "elementary-symmetric-polynomial",
    "derived-coefficient",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/probes/jucys_murphy_central_elements_qou_probe.py",
    witness: "computations/probes/jucys-murphy-central-elements-qou-probe.witness.json",
    status: "verified",
  },
});
