# Formal-group-law literature: light-ingest ledger

Date 2026-12-06. Companion to [`2026-12-06-quantum-hyperbolic-functions-and-formal-group-laws.md`](2026-12-06-quantum-hyperbolic-functions-and-formal-group-laws.md) section 0. Light ingest: bibliography entry plus access status plus short quotation of the cited result. No full-text ingest into `library/`. Method: text read through WebFetch (the sandbox shell cannot reach numdam, sas.rochester.edu or arxiv.org; ar5iv worked). The fetch tool returns OCR-derived text, so formulas are sometimes garbled; quotations below are only those that were legible. "Verified" means seen in fetched text, not that a page or theorem number was checked against a printed copy.

## Access status

| id | work | access | state |
|---|---|---|---|
| `lazard1955` | Lazard, BSMF 83 (1955) 251-274, doi 10.24033/bsmf.1462 | open (Numdam PDF) | read via fetch; shell download blocked |
| `quillen1969cobordism` | Quillen, Bull. AMS 75 (1969) 1293-1298, doi 10.1090/S0002-9904-1969-12401-8 | open (AMS archive PDF) | read via fetch |
| `honda1968` | Honda, Osaka J. Math. 5 (1968) 199-213 | open | read; this is what `honda68.pdf` on the Ravenel page is |
| `honda1970` | Honda, J. Math. Soc. Japan 22 (1970) 213-246, doi 10.2969/jmsj/02220213 | open (J-STAGE free access) | metadata only; PDF text not read |
| `panov1999` | Panov, arXiv math/9909081 (ar5iv rendering) | open | read, first 100k characters and last chunk |
| `drinfeld1990` | Drinfeld, Quasi-Hopf algebras, Leningrad Math. J. 1 (1990) | paywalled | entry already present; text not fetched |
| `gouldlekatsas2005` | Gould and Lekatsas, arXiv math/0504184 | open | read (twist definition) |
| `fechner2021` | Fechner, Gselmann, Székelyhidi, arXiv 2104.14322 | open | read (Chebyshev hypergroup recursion) |
| `bloomheyer2008` | Bloom and Heyer, Publ. Math. Debrecen 72 (2008) 199-225 | open | read; no product formula stated |
| Ravenel, *Complex cobordism and stable homotopy groups of spheres* | not fetched | unknown | not attempted |
| Buchstaber, Ochanine, Krichever, Witten genera (arXiv 2603.21118) | arxiv.org blocked | blocked | not read |

## Claim ledger

| Claim in audit section 0 | Source | Exact quote | Verified |
|---|---|---|---|
| Universal one-dimensional commutative FGL lives over a polynomial ring on integer coefficients (Lazard ring) | `lazard1955`, Theorem II | "Il existe un anneau A de polynômes à coefficients entiers" together with a universal abelian group law F(x, y); footnote: "Le fait essentiel est que A soit un anneau de polynômes à coefficients entiers." (OCR, formulas garbled) | yes for the statement; the audit's notation `L = Z[x_1, x_2, ...]` is not quoted (generators not legible); Lazard's title says "à un paramètre" (one parameter), matching the audit |
| Lazard ring is the coefficient ring of complex cobordism; the FGL of MU is universal | `quillen1969cobordism`, Theorem 2 and its proof | "universal formal (commutative) group law in the sense that given any such law F over a commutative ring R there is a unique homomorphism"; proof: "Let Fu over L be a universal formal group law [5]"; "Thus h is an isomorphism and the theorem is proved." | yes; the isomorphism L to the even cobordism ring is the proof of Theorem 2, not one printed sentence |
| Over a Q-algebra every one-dimensional FGL is isomorphic to the additive law via its logarithm | none fetched | no quotation | no. Standard; not located in fetched text. Panov states the recipe `F(u,v) = g^{-1}(g(u)+g(v))` only |
| Signature genus has logarithm artanh and characteristic series x/tanh x | `panov1999`, section on the signature (ar5iv) | "Q_{L}(x)=\frac{x}{\operatorname{tanh}(x)}"; "f_{L}(w)=\operatorname{tanh}(w)"; "g_{L}(u)=\operatorname{arctanh}(u)=\frac{1}{2}\ln\left(\frac{1+u}{1-u}\right)" | yes |
| The signature-genus FGL is `(u+v)/(1+uv)` | `panov1999` gives the recipe `F_\varphi(u,v)=g_\varphi^{-1}(g_\varphi(u)+g_\varphi(v))` | the explicit law `(u+v)/(1+uv)` is not printed in the portion read | partly: follows from g = arctanh and the tanh addition formula (a standard identity, checked by probe P1 in the repo), but no source quotation exists |
| Â genus has characteristic series (x/2)/sinh(x/2) | `panov1999` section 6 | "Q_{A}(x)=\frac{x/2}{\operatorname{sinh}(x/2)}=\frac{x}{e^{x/2}-e^{-x/2}}"; "g_{A}(u)=2\operatorname{arcsinh}\left(\frac{u}{2}\right)" | yes. Note: the Â law is the arcsinh law, not a tanh law; the audit does not conflate them |
| Honda theory classifies one-dimensional formal groups by height | `honda1968`, Theorem 1 | "For every h(l^h^°°) there is a formal group of height h over the prime field of characteristic p>0."; "If F and G are group laws over k and if h(F)=h(G), then F~G over k." (OCR; inequality in (i) garbled; (ii) is marked partial by the fetch) | partly. Existence for each height confirmed; isomorphism statement partial, and the base field condition (algebraically closed) is not legible |
| Chebyshev bar-even sector is a hypergroup | `fechner2021` | "the resulting hypergroup is the *Chebyshev hypergroup*"; recursion "xT_n(x) = \frac{1}{2}[T_{n-1}(x) + T_{n+1}(x)]" | partly. The hypergroup and recursion are verified. The audit's exact form `[2](qq') + [2](q/q') = [2][2']` is the cosh addition identity in `q`, not quoted. Bloom and Heyer 2008 only say the characters of a compact hypergroup are "the Chebychev polynomials of the first kind" |
| Dickson polynomials / Lattès maps as the same structure | none | no quotation | no, not searched beyond one query |
| A Drinfeld twist changes the coproduct, not the algebra | `gouldlekatsas2005`, section 4 | "Then F in H tensor H is called a twist if it is invertible and satisfies the co-unit property"; "H is also a QBA with the same co-unit epsilon but with co-product and co-associator given by" Delta_F(a) = F Delta(a) F^{-1} | partly. Twisted coproduct verified; "algebra unchanged" is an inference (same H), not their words. Drinfeld 1990 not read |
| Twist as the quantum analogue of a coordinate change on the group | none | no quotation | no. This is the audit's own heuristic; no source found that says it |

## Corrections to audit section 0 and to the owner's target list

* The Rochester file `honda68.pdf` is Honda, *Formal groups and zeta-functions*, Osaka J. Math. 5 (1968), not the J. Math. Soc. Japan 22 paper. The latter is open at J-STAGE (`honda1970`).
* `quillen1969` in the repo is *Rational homotopy theory* (Annals). The cobordism paper is `quillen1969cobordism`.
* Lazard's 1955 paper is about one-parameter formal groups; `lazard1975` in the repo is the Springer lecture notes, a different work.

## Papers to upload for anything unreachable

* Ravenel, *Complex Cobordism and Stable Homotopy Groups of Spheres*, chapter 4 (formal group laws, Lazard ring, genera): a citable statement that over a Q-algebra every FGL is isomorphic to the additive one via its logarithm, and the signature/Â laws.
* Buchstaber, Ochanine, Krichever, Witten genera (arXiv 2603.21118): an explicit printed `(u+v)/(1+uv)` for the signature genus.
* Drinfeld, *Quasi-Hopf algebras*, Leningrad Math. J. 1 (1990) 1419-1457: the twist definition in the original, to settle the coordinate-change heuristic.
* Bloom and Heyer, *Harmonic Analysis of Probability Measures on Hypergroups* (de Gruyter 1995), the Chebyshev hypergroup example: the product formula in print.
* Any reference for Dickson polynomials and Lattès maps (for example Lidl, Mullen and Turnwald, *Dickson Polynomials*): the Dickson link is unchecked.
* Honda 1970 PDF (`honda1970`, J-STAGE): only metadata was read; upload if the height classification at a prime is to be cited.
