---
doc_id: arxiv-1706.08520v1
doc_title: "Typeset in JHEP format IPMU17-0083"
section_id: sec-035-64-quantifying-the-effects-of-eom-ibp-and-gram-r
section_title: "Quantifying the effects of EOM, IBP, and Gram redundancy"
section_number: 6.4
pages: 67-68
source_pdf: 1706.08520v1.pdf
source_sha256: e54cd4b54826eea8
toc_source: outline
---
It is interesting to explore some basic quantiﬁcation of the eﬀects of EOM, IBP, and Gram
redundancy. For concreteness, we do this in the context of the EFT of a real scalar ﬁeld.
Asymptotic behavior of the full partition function of scalar ﬁeld theory is known—
for a free scalar ind-dimensions the number ofall operators of mass dimension∆ grows
exponentially at large∆ [61],
ρ(d)
all ops (∆)≈ad(∆) exp
(
βd∆1−1/d)
. (6.27)
One can show that the density of scalar operators, as well as scalar primaries, have the
same exponential growth but diﬀer in the prefactor (which is a power law in∆). This im-
plies that enforcing Lorentz invariance (scalar operators) and then momentum conservation
(primaries) leads to power law suppression of the overall number of operators. However,
note that enforcing ﬁnite rank conditions leads toexponential suppression: not accounting
for linear dependencies amounts to takingd→∞ in the above equation.
We can already illustrate the comparison between the polynomial suppression of EOM
and IBP with the exponential suppression of Gram constraints by explicit evaluation of the
Hilbert series up to moderately high orders. To illustrate the Gram constraints, we take two
– 65 –
extreme cases:d = 2 andd→∞ . For thed = 2 case we evaluate the formulas we presented
above, including or omitting EOM and IBP redundancies through inclusion/omission of
the shortening of the character of the scalar ﬁeld and inclusion/omission of the momentum
(1/P) factor in the integrand. For thed→∞ we apply Molien’s formula as in [68, 76].
In order to make a reasonable comparison, we choose to work away from the canonical
scaling dimension [φ] = (d− 2)/2 and grade the Hilbert series with[φ] = 1 and [∂] = 1 for
both d = 2 and d→∞ and evaluate up to grading dimension 80. For thed = 2 case we
do this with and without parity invariance; for thed→∞ case, bothSO(d) andO(d) give
equivalent results.
The results of this are plotted in Fig. 2, and exhibit the expected exponential sup-
pression between thed→∞ (red) results and thed = 2 (green (O(2)), blue (SO(2)))
results. This is in contrast with the polynomial suppression that is apparent between the
curves enforcing neither EOM or IBP (dotted), EOM only (dashed), and EOM and IBP
(solid).39 We leave a more detailed analysis of the precise scaling (i.e. coeﬃcientsad and
βd in eq. (6.27)) to future work.
