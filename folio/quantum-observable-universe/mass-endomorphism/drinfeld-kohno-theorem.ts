import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:drinfeld-kohno-theorem",
  title: "The Drinfeld--Kohno theorem: the monodromy of the Knizhnik--Zamolodchikov connection is the $R$-matrix representation",
  tracking: ["qou-86jb"],
  provedIn: { cite: "kassel1995", locator: "Thm. XIX.4.2 (after Kohno 1987 and Drinfeld 1990)" },
  cites: ["kohno1987", "drinfeld1990", "kassel1995"],
  tags: ["drinfeld-kohno", "kz-connection", "monodromy", "r-matrix", "classical"],
  authorNotes: [
    { kind: "status", date: "2026-12-20", body: "Proved in Lean for the defining module $V = \\mathbb{C}^2$ at every generic coupling. `QOU.Mass.KohnoAssembly.kz_conj_jimbo_complex_σ` (`lean/QOU/Transcendental/MassTheory/KohnoAssembly/KzConjJimboComplexSigma.lean`): if $q = e^{2\\pi i \\kappa}$ is not a root of unity, one invertible matrix conjugates every rescaled KZ monodromy generator $e^{2\\pi i\\kappa c}\\,\\theta_\\kappa(\\sigma_j)$ on $(\\mathbb{C}^2)^{\\otimes(m+1)}$ to Jimbo's $\\check R_{j,j+1}(q)$; `kz_conj_jimbo_real` covers every real $q > 0$. The residues are $P - c$ for any scalar $c$, which includes the $\\mathfrak{sl}_2$ Casimir $P - \\tfrac12$ (trace form); the Lean coupling $\\kappa$ (with $q = e^{2\\pi i\\kappa}$) and the statement's $\\lambda$ (with $q = e^{-\\pi i\\lambda}$) differ by a fixed rescaling set by the normalisation of $\\Omega$, which is not formalised. Flatness is `KZHolonomy.kzOp_commute`. `KohnoAssemblyGL.kz_conj_jimboN_complex_σ` gives the same for $\\mathbb{C}^d$ and $\\mathfrak{gl}_d$. Still cited (Kohno 1987; Drinfeld 1990): a general $\\mathfrak{sl}_2$-module $V$ (higher spin), formal $\\lambda$, and roots of unity." },
    { kind: "status", date: "2026-12-22", body: "Higher spin, step 1 of `docs/audits/2026-12-20-drinfeld-kohno-higher-spin-plan.md` (the R-matrix side): `HeckeTemperleyLieb.TLCableBraidAction.cableRep` is the braid-group action on $n+1$ blocks of $r+1$ strands in Temperley–Lieb by cable crossings, and `cableRep_comm_blockProd` shows it commutes with any element placed on every block, in particular the Jones–Wenzl projectors (over any commutative ring). Hence, through the tensor representation on $(\\mathbb{C}^2)^{\\otimes}$ (not formalised) and with $[2], \\dots, [r+1]$ invertible, the braid group acts on $V_{r+1}^{\\otimes(n+1)}$, where $V_{r+1}$ is the spin-$(r+1)/2$ module ($\\mathrm{Sym}^{r+1}\\mathbb{C}^2$ at $q = 1$). The KZ side for higher spin (cluster collision) and the comparison are not yet formalised." },
    { kind: "caveat", date: "2026-12-01", body: "Lean pending: needs KZ connection and monodromy types (no front yet). Tracked in bean rzug." },
  ],
});
