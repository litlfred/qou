# Preregistration: F18, the number of Higgs doublets N_H (2026-12-26)

Written and committed **before** the probe `f18_higgs_doublet_count_probe.py` exists or runs, and
before the Lean file `QOU/StandardModel/F18HiggsDoubletCount.lean` is written. The results section of
the audit `docs/audits/2026-12-26-f18-higgs-doublet-count.md` records hits and misses and does not
edit this file.

## Question

Row F18 of the F table derives `N_H = 1` from the triangle `T(B(N_g, N_H)) = -1320 (N_H - 1)` and from
"reproducing the 27 SM rows". Both are circular (`ntable-fit-audit-2026-12-25/verify.md` claim 2: the
weights `(115, -333, 218)` are `-(1,1,1) x B(3,1)`). Is there a non-circular route to `N_H = 1` from the
model's own structure, and which premise does it need?

## Fixed inputs (all from main or from rulings; no measured value anywhere)

- Seifert genus of the torus link `T(p,k)`: its fibre is the Milnor fibre of `x^p - y^k`, with
  `chi = p + k - pk` and `gcd(p,k)` boundary components, so `2g = pk - p - k + 2 - gcd(p,k)`
  (Milnor 1968; Rolfsen 1976).
- N12 as restated by the owner 2026-12-20: three carriers, genus `<= 3`, total genus `6 = -chi(Sigma_4)`,
  carriers maximise the total even-twist trace; W = T(2,4), Z = T(2,6), and (owner 2026-12-26) T(2,8)
  carries the Higgs **doublet**, the boson h being its A+ part. N12/N26 two-component rule: one strand per
  weight of the rank-two doublet V.
- N34: generating object `5 = W (+) V`, `Lambda^3 W = 1`, `Lambda^2 V = 1`, so `3 y_W + 2 y_V = 0`; in
  units of `6Y`: `y_W = -2`, `y_V = +3`.
- Axiom 3(b): vacuum algebra of the fundamental object Noetherian iff fibre rank `<= 2`.
- Even-twist trace witness: Lucas sequence `f = 2, 7, 47, 322, 2207, ...` (`d = 3`), genus `g` at index
  `g + 1`, as in `EWHiggsTorusLinkTripletReduction` (PR 19909).

## Expected verdicts per route

1. **Carrier count.** *Conditional*, not derived.
   - 1A (restated N12, count three, with W, Z occupying two carriers): the third carrier has genus 3; the
     genus-3 sub-saturating torus links are T(2,7), T(2,8), T(3,4), T(4,4). Among them the doublet
     carriers (even component count `2N`, one component per weight) are T(2,8) with `N = 1` and
     **T(4,4) with `N = 2`**. So N_H = 1 needs the two-component rule; without it `N_H = 2` on T(4,4)
     passes count three, total 6 and the window.
   - 1B (no count three): with the budget counted **with multiplicity**, species-distinct genera, genus
     `>= 1` and W, Z, H each present, every multiplicity is 1 (so N_H = 1 and count three both follow).
     With the budget read on the **set** of genera (the reading of `EWEulerBudget`), a second T(2,8)
     copy is invisible and N_H is unbounded.
   - Maximality without count three selects **{3,3}** (two genus-3 carriers, no W or Z) over {1,2,3}
     on the Lucas witness, so maximality does not replace the count.
2. **Multiplicity of V.** Schur / End V = H / the unique invariant line fixes the *type* of the scalar
   and its vacuum direction, not its multiplicity: *fails* as a bound. Counting in `Lambda^* 5`: exactly
   **2 states (one doublet)** have weak count 1 and `6Y = +3`, and 2 have `6Y = -3`. So N_H = 1 is
   *conditional* on "the scalar is the V summand of the single generating object 5" (generation copies
   of the generating object would give N_g).
3. **Axiom 3(b).** *Conditional* on the same premise as route 2: if every doublet is a summand of the
   fundamental fibre, rank `2 N_H <= 2` forces `N_H = 1`; a second doublet added as a separate generator
   with its own coform passes 3(b), so 3(b) alone is silent.
4. **Anomalies / hypercharge.** *Fails*, as expected: the four one-generation anomaly sums in `6Y` units
   (`Y^3`, `Y SU(2)^2`, `Y SU(3)^2`, `Y grav`) vanish and do not involve scalars; `Y_H` is fixed per
   doublet, not the number of doublets. Not claimed.

## Probe expectations (`f18_higgs_doublet_count_probe.py`, exact integer arithmetic)

- P1: torus links `T(p,k)`, `2 <= p <= k`, with `1 <= g <= 3` are exactly
  T(2,3), T(2,4), T(2,5), T(2,6), T(2,7), T(2,8), T(3,3), T(3,4), T(4,4); none with `k > 8`.
- P2: third carrier of genus 3 given W, Z: {T(2,7), T(2,8), T(3,4), T(4,4)}; doublet carriers
  T(2,8) (N=1), T(4,4) (N=2).
- P3: multisets of two-component carriers containing W, Z, H with total genus 6 (multiplicity): only
  {W, Z, H}. Set reading: {W, Z, H} with any H multiplicity.
- P4: Lucas totals over partitions of 6 with parts in [1,3]: maximum at {3,3} (4414), {1,2,3} = 2576.
- P5: `Lambda^* 5` counts as stated in route 2; the (1,2) isotypic part at `6Y = +3` is one doublet;
  doublet multiplicities by `6Y`: +3: 1, +1: 3, -1: 3, -3: 1.

What would refute: any P1-P5 count different from the above; for route 1A, a genus-3 doublet carrier
other than T(2,8), T(4,4); for route 2, a second `6Y = +3` doublet in `Lambda^* 5`.

## Literature (read before deriving)

- 2HDM review: Branco, Ferreira, Lavoura, Rebelo, Sher, Silva, Phys. Rep. 516 (2012) 1. N_H is a free
  parameter of the gauge theory; arguments for one doublet are minimality and natural flavour
  conservation (Glashow–Weinberg, Phys. Rev. D 15 (1977) 1958; Paschos, ibid. 1966).
- rho = 1 at tree level for any number of doublets (Veltman 1977; Branco et al. §2), so rho does not fix
  N_H.
- Scalars do not contribute to gauge anomalies (Adler 1969; Bell–Jackiw 1969; Witten SU(2), Phys. Lett.
  117B (1982) 324 counts fermion doublets). In supersymmetry the higgsinos make the count even; QOU has
  no superpartners.
- Unification: the SM one-loop couplings do not meet; the "B test" (Giveon–Hall–Sarid 1991) is not met
  at N_H = 1, so a unification argument would not select N_H = 1 in any case.
- Torus-link genus: Milnor, *Singular points of complex hypersurfaces* (1968); Rolfsen, *Knots and
  Links* (1976).

Scope: research only. No content block, named-choice row or owner-facing status changes.
