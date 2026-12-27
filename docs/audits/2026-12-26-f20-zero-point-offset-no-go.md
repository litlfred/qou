# F20: the bag offset Z carries a renormalisation constant (2026-12-26)

Thread "Find what is tractable in the N table", asked by the coordinator to try F20 after the day's survey. Audit only: no row, label, witness or code changes.

## Where F20 stands

[The pressure-balance audit](2026-12-26-f20-bag-radius-pressure-balance.md) reduced F20's open choice to one number. Stationarity of the bag energy gives `M r = (4/3)(3x₀ − Z)` for massless quarks. Here `Z` collects every `1/r` term besides the three quark modes, and choosing `R_Bor` is the same as choosing `Z = 3x₀ − 3G_q`. Lean `QOU.Nuclear.BagRadiusUndetermined` shows that no function of `(M, x₀)` alone fixes the radius. [The packing audit](2026-12-26-f20-rbor-kepler-noncircularity.md) showed that close packing at the N47 spacing excludes `R_4` (rms reading) but does not single out `R_Bor`.

## Can Z be derived?

`Z` has three parts:

- **Centre of mass.** This is finite and computable from the cavity modes; the Peierls–Yoccoz recoil the F20 probe already uses is one form of it.
- **Gluon exchange.** This is finite at a given coupling. It needs `α_s` at the bag scale, which the model does not fix independently of `R`.
- **Zero-point (Casimir) energy of the fields confined to the bag.** This one is the obstruction.

For massive Dirac fields with MIT bag boundary conditions, treated inside the bag on its own, Elizalde, Bordag and Kirsten find that "the final result contains several constants undergoing renormalization, which can be determined only experimentally": E. Elizalde, M. Bordag, K. Kirsten, *Casimir energy in the MIT bag model*, J. Phys. A 31 (1998) 1743–1759, [arXiv:hep-th/9707083](https://arxiv.org/abs/hep-th/9707083). The scalar Dirichlet case is the same: M. Bordag, K. Kirsten, E. Elizalde, S. Leseduarte, Phys. Rev. D 56 (1997) 4896–4904, [arXiv:hep-th/9608071](https://arxiv.org/abs/hep-th/9608071). Bernotas and Šimonis ([arXiv:1206.6764](https://arxiv.org/abs/1206.6764)) accordingly fit this term. I read the two abstracts, not the full papers.

So the zero-point part of `Z` contains a renormalisation constant. Any value of `Z`, and with it `R_Bor`, needs one external number or a new principle that fixes that constant. A regularisation alone does not fix it: zeta regularisation, used elsewhere in the corpus for `dim_q A`, leaves the same freedom when the heat-kernel coefficient that controls the pole is non-zero.

## Verdict

F20 cannot be closed inside the bag model with the inputs on main. The missing number `Z` contains a renormalisation constant of the confined zero-point energy, which the cited literature says only experiment determines. Closing F20 would need one of these:

- a QOU principle that fixes that constant, for example a reason the confined zero-point energy vanishes or takes a canonical value on the aether;
- an independent derivation of the bag pressure `B`;
- a nucleon radius that does not come from the bag.

None of these is on main. F20 stays "Conditional on an open choice of the bag radius". F28 and the F20 part of F25 inherit this.
