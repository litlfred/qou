import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:beilinson-cyclotomic-zeta5-span",
  title:
    "The cyclotomic trilogarithm elements span $K_5(\\mathbb{Q}(\\zeta_5)) \\otimes \\mathbb{Q}$ (Beilinson)",
  provedIn: {
    cite: "kerr-yang2018",
    locator: "Introduction and Theorem 3.6 / Corollary 3.7: Beilinson's elements span K_{2n-1}^{(n)}(Q(zeta_N)) tensor Q, rank phi(N)/2 for N >= 3, with regulator Li_n(zeta_N^b); construction and regulator in Beilinson 1985 §7, motivic account in Huber-Wildeshaus 1998, expanded proof in Neukirch 1988",
  },
  uses: [
    "meqou-geometry-and-mass:prop:bloch-suslin-depth-two-models",
  ],
  cites: ["beilinson1985", "huber-wildeshaus1998", "neukirch1988", "kerr-yang2018", "borel1974", "borel1986"],
  tags: [
    "cited-theorem",
    "k-theory",
    "borel-regulator",
    "cyclotomic-elements",
    "trilogarithm",
    "bring-S5",
  ],
  authorNotes: [
    { kind: "note", date: "2027-01-01", body: "Split out of the former `conj:qou-infra-discharges-goncharov-zeta5` under the owner's one rule of 2027-01-01 (card tap \"Apply all, one PR per group\", decision cmsg_01CLiYvjTLE97k3bqmy2GDQMTYxy6EDPi1j9JpaMqRgHPy): the known fact is this cited proposition; the QOU route is the programme `def:qou-infra-discharges-goncharov-zeta5`. Sources checked: Kerr-Yang (arXiv:1608.07477) states the spanning and rank for general N and cites Beilinson, Borel, Rapoport and Burgos Gil; the Huber-Wildeshaus abstract (Doc. Math. 3) states the construction and regulator compatibility at roots of unity. Beilinson 1985 and Neukirch 1988 were not read directly. The statement is narrowed to the K-theory elements: as complex numbers the four values Li_3(zeta_5^k) do not give the rank-2 count: their imaginary parts are non-zero rational multiples of pi^3, and their Q-span has rank 3 exactly when zeta(3) and sqrt(5) L(3, chi_5) are Q-independent (checked at 40 digits 2027-01-01: 100 Re Li_3(zeta_5^{1,2}) = -24 zeta(3) +- 25 sqrt(5) L(3, chi_5), Im Li_3(zeta_5^{1,2}) = (4/125, 2/125) pi^3; audit 2026-11-28, conjecture audit S)." },
  ],
});
