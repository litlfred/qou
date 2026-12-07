# M_tower F16n: how big is the nucleon coloured-Jones recursion, and which slopes should it have?

2026-12-01. Lead assignment F16n, supporting F10's compiled engine for F12f H7 (memo
`2026-12-01-mtower-f12f-newton-slopes-stokes.md`). Owner, verbatim: *"work all tractable"*,
with the standing rule *"formalize first.... only reduce fittings from here on out.. do not add"*.
Probe only; no paper content changed; no fitted or selected quantity introduced.

Files (`computations/probes/mtower/`):
- `f16n_preregistration.md`: states honestly that the degree table came first and pre-registers
  the test, which is F10's recursion.
- `f16n_degree_probe.py` (+ `.out.txt`): exact Fractions.
- `f16n_bounds.lean`: lean-direct exit 0. `gl_order_bound_huge` uses only `propext`; the other
  two use `propext`, `Classical.choice`, `Quot.sound`; no sorry.

Convention: as in F12f. J_k is the framed coloured Jones of the closure, all strands colour k;
z = q^k; slopes are read at z = ∞ from the points (j, deg_z a_j).

## 1. A priori upper bound: exists, unusable

Garoufalidis–Lê, *The colored Jones function is q-holonomic* (library `0309214v3`):
- Thm 5 (citing Wilf–Zeilberger §5.2): a multisum of a proper q-hypergeometric term with r
  summation variables, S numerator and T denominator q-Pochhammer factors, and coefficient
  size B satisfies a recursion of order at most J* = (4STB²)^r / r!.
- Prop 3.7 and Rem 3.8: the R-matrix state sum of a diagram with c crossings has r = c (or c + 1)
  summation variables.
- For the 11-crossing nucleon words, even the smallest admissible counts S = T = 11, B = 1 give
  J* ≥ 8·10²¹ (Lean `gl_order_bound_huge`).
- §5.1: the corresponding degree bounds are "of theoretical interest only".

**Verdict: DERIVED that no usable a priori colour count follows from the literature bound.**

## 2. Exact degree data (k = 1..7)

J_k is a Laurent polynomial in q. Its maximum and minimum degrees are read exactly from the bit
length and the 2-adic valuation of J_k evaluated at q = 2⁶⁴. The readings agree at q = 2⁹⁶, which
certifies that every coefficient is below 2⁶².

| sequence | Δ²δ_max | Δ²δ_min |
|---|---|---|
| trefoil (control) | 0 | −6 |
| Hopf (control) | 0 | −4 |
| trefoil # trefoil (control) | 0 | −12 |
| a (wr 5) | 0, 2, 0, 2, 0 (period 2, mean 1) | −14 |
| b (wr 3) | 8 | −14 |
| c (wr 3) | 4 | −10 |
| d = e (wr 1) | 8 | −10 |
| f (wr −1) | 12 | −6, −4, −12, −4, −6 (not yet periodic) |
| **p** = (a+b+c+d)/4 | **8** | **−14** |
| **n** = (b+d+e+f)/4 | **12** | **−14** |

## 3. Slope prediction

- **R1 (DERIVED).** For q > 1, J_k grows like q^{δ_max(k)}. If Δ²δ_max = μ, then J_k is a solution
  of slope μ at z = ∞, so μ is a slope of its minimal recursion.
- **R2 (empirical, 3/3 controls).** −Δ²δ_min is also a slope at z = ∞, and the two together are
  the **outer** edges of the polygon. The controls were checked against recursions found by the
  guesser in F12f:
  - trefoil {0, 6}
  - Hopf {0, 4}
  - trefoil # trefoil {0, 12}, with an interior slope 6 that the degrees do not show.

  R2 is not proved here. A route: J_k(q⁻¹) is the mirror's J_k, and the mirror recursion is the
  q ↦ q⁻¹ transform of the original.
- **Prediction (outer slopes at ∞):**
  - p {8, 14}; n {12, 14}
  - a {1, 14}; b {8, 14}; c {4, 10}; d {8, 10}
  - f: 12 on the max side; the min side is undetermined at k ≤ 7.
- **Consequence, conditional on R2:** p and n each have ≥ 2 distinct slopes. So they carry
  nonzero q-Stokes data: dim 𝓕 ≥ 6 for p and ≥ 2 for n by the RSZ formula with multiplicities ≥ 1.
  This would close F12f H7's slope count. F12f H8 (the orientation is not a sector datum) does
  not depend on it.
- **Slope Conjecture.** Garoufalidis' conjecture, proved for families in Kalfagianni–Lee (library
  `arxiv-1501.01574v3`) and others, is stated for knots: Jones slopes are boundary slopes. The
  nucleon closures are 2-component links, so no boundary-slope prediction is used. Only R1/R2 are
  used, and they are statements about this sequence alone.

## 4. Lower bounds on the guesser's size (for F10)

- **Order.** The order is at least the number of distinct slopes, so r ≥ 2.
- **Degree.** The z-degree is at least the vertical extent of the polygon. Under R2,
  D ≥ 8 + 14 = 22 for p and D ≥ 12 + 14 = 26 for n.
- **Colours.** The guesser needs (r+1)(D+1) unknowns, plus r shifts, plus 10 held-out rows. So
  K ≥ 81 for p and K ≥ 93 for n (Lean `guesser_size_p`, `guesser_size_n`).
- This is consistent with F12f: its K = 100 search excluded r = 2 with D ≤ 28, and r = 3 with
  D ≤ 20.
- **Heuristic, not a bound.** On the controls D ≈ 1.7–2 × extent, and the order rises with the
  number of independent lift words. That suggests r ≈ 4–8, D ≈ 40–60, and K ≈ 250–500 colours.

## Verdicts

| item | verdict |
|---|---|
| (1) a priori bound on order / z-degree / colours | **DERIVED**: the bound exists (≥ 8·10²¹) and is unusable; no a priori K |
| (2) Newton-polygon prediction for p, n | **OPEN-with-route**: outer slopes predicted as {8, 14} and {12, 14} (R1 derived, R2 empirical on 3/3 controls). The test is F10's recursion. The Slope Conjecture is not applicable (links). |
| (3) finite pieces in Lean | **DONE**: the three arithmetic facts above |
| lower bounds for F10 | r ≥ 2; D ≥ 22 / 26; K ≥ 81 / 93 (conditional on R2); sent to F10 2026-12-01 |

## Not established

- R2 for the nucleons.
- The interior slopes.
- The period of f's minimum degree.
- Whether J_k(q⁻¹) gives a proof of R2.
