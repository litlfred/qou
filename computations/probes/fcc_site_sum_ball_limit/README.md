# Numerical check of `prop:fcc-site-sum-ball-limit`

Not a probe: these scripts check a proved statement (the limit and its `A^(-2/3)` rate), and the
Madelung-coefficient conjecture stated in the same block. No measured value is used. float64 numpy,
same site order as `coulomb_lattice_strand_sum/lattice_strand_sum_probe.py::fcc_ball` (|x|², then lexicographic).

* `ce_limit.py`: `c_E(A)` for the point site sum against `c_fcc = 0.829004…`, and `(c_E/c_fcc − 1)·A^{2/3}`.
* `madelung_coefficient.py`: `(S_A − (3/5)A²/ρ_A)/A` against `−M/a = −1.146215` (M = 0.895873, FCC Wigner lattice).

Outputs (2026-12-14):

```
ce_limit.py
A      c_E                 c_E/c_fcc-1   ×A^{1/3}   ×A^{2/3}
40     0.9185170905408536  0.107976      0.36927    1.26290
208    0.8586052763097767  0.035707      0.21156    1.25351
1000   0.8398001110003326  0.013023      0.13023    1.30228
8000   0.8319282931629732  0.003527      0.07055    1.41090
32000  0.8301982125899935  0.001440      0.04573    1.45175

madelung_coefficient.py
A      (S_A − ball)/A       −M/a
1000   −1.0626376211904862  −1.146214731423921
4000   −1.102914115374995   −1.146214731423921
16000  −1.124559668905742   −1.146214731423921
64000  −1.1445173618174158  −1.146214731423921
```
