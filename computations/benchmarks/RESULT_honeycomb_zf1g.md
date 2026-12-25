# Result: carbon colour from the honeycomb spectrum (bean qou-zf1g)

Run 2026-12-19 after the preregistration commit 5789165b6. Script `computations/benchmarks/honeycomb_zf1g.py`,
witness `computations/benchmarks/honeycomb-zf1g.witness.json`. **G1 and G2 both pass.**

| Route | Observable | QOU | Target | Verdict |
|---|---|---|---|---|
| G1 (Proved, graph only) | band function at K | 1 + w + w^2 = 0 exactly in Q(sqrt(-3)) | gapless (graphite black) | pass |
| G2 (Conditional) | single-layer absorbance pi alpha | 2.29253 % | 2.3 +- 0.1 % (Nair et al. 2008) | pass, residual -0.0075 pp |

## Reading

- G1 is exact: the honeycomb tight-binding band touches zero at the K point, so there is no gap and every photon
  energy is absorbed. This is a statement about the graph only.
- G2 passes, but as the preregistration said it tests only the value of alpha (Form C, Conditional on
  conj:alpha-em-two-loop-bloch-schwinger). The step from the Dirac-cone spectrum to A = pi alpha (the Kubo
  conductivity) is taken from the literature, not derived in the corpus. Any alpha near 1/137 passes.

## Still open (why the bean stays open)

The bean asks for G1 in Lean (MathlibExt/Electrical) and names the missing Kubo step. Neither is done here.

## Deviations from the preregistration

None.
