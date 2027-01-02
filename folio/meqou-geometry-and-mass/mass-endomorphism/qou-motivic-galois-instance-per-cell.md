**Per-cell $\mathrm{Frob}_p$ data for the QOU instance**

The following table records the extracted Frobenius data for the
[QOU $\mathrm{MotivicGaloisCharacter}$ instance via Habiro $\to \mathrm{Frob}_p$](#rem:qou-motivic-galois-instance)
construction, per atom and per prime.

| Word | $p=2$ | $p=3$ | $p=5$ | $p=7$ | $p=11$ | $p=13$ |
|---|---|---|---|---|---|---|
| $\mathcal{B}_p$ | $\|F\|=8$, $w=6$ | $\|F\|=1$, $w=0$ | $\|F\|=0.62$, partial | partial | partial | partial |
| $\mathcal{B}_n$ | $\|F\|=8$, $w=6$ | $\|F\|=2.65$, $w\approx1.77$ | $\|F\|=0.24$, partial | partial | partial | partial |
| two-block word in $H_6$ | $\|F\|=96$, $w\approx13.17$ | $\|F\|=4.58$, $w\approx2.77$ | $\|F\|=1.44$, partial | $\|F\|=38.74$, partial | partial | partial |

Cells marked "partial" have Habiro series that terminate before the Pochhammer truncation point ($m_{\max} < 2p$), so their $|F|$ entries are truncated partial-sum magnitudes rather than full Frobenius eigenvalues; integrality of the Galois norm in a partial sum does not by itself establish convergence to the full eigenvalue. Unmarked cells reach the truncation bound within the available data, with integer $w$ entries recording exact Weil weights ($|\sigma(\mathrm{Frob}_p)| = p^{w/2}$) and approximate non-integer $w$ entries recording effective log-norm exponents $2\log_p|F|$.

**The column $p = 2$.** The entries are values of the partial sums $\sum_m a_m(u)\,(u;u)_m$ stored for each word, not of the trace: at $u = i$ [the trace has no value in $\mathbb{Z}[i]$](#prop:markov-trace-at-roots-of-unity). For odd $p$ the value of the trace exists.
