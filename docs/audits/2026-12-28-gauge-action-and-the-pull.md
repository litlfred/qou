# Does a quadratic gauge action give a pull? (2026-12-28)

**Answer.** It depends on what is quadratic.

* Quadratic **in the field**: no pull in four dimensions. Proved.
* Quadratic **in the curvature**, with SU(3) link variables: there is a pull on the paper's own lattice A₄* when the coupling is strong. Proved. At the strength suggested by the paper's q the question is open.

So N64 as it stands does not give the pull. It would need a statement about the coupling as well.

"Pull" means that the energy of two opposite static charges grows in proportion to their distance (area law of the Wilson loop).

## 1. Quadratic in the field: no pull

Action: b ∑ (dA)² over plaquettes, b = 1/g². Source: a charge g at x and −g at y, at rest for the whole (periodic) time.

| Step | Status |
|---|---|
| The energy of the pair is at most 8 g²/b per time step, for all x and y (g is the charge here) | **Proved in Lean**, `StaticEnergyQuadraticAction.static_pair_le`, over any ordered commutative ring and multiplied through by b |
| It covers ℤ⁴ and A₄*: any four of the five neighbour vectors of A₄* are a basis, and plaquettes with the fifth only add nonnegative terms | **Proved** (`pt_injective`; the second half is a one-line argument by hand) |
| A mass term changes nothing: it is one more nonnegative term | By hand, same argument |
| With one space dimension the same action gives at least g² R/b at distance R, so there the pull exists | **Proved in Lean**, `ramp_energy` |
| The Wilson loop of a Gaussian field is the exponential of minus this energy | Standard formula, not formalised |
| Eight colour components | The bound holds for each component. A colour charge in one Cartan direction is covered. The path-ordered loop of noncommuting colours is not |

**Why.** Send the flux out of the charge by Polya's urn: from (a, b, c) a share (a+1)/(n+3) goes on in the first direction, where n = a+b+c, and similarly for the others. The flux is then spread evenly over the (n+1)(n+2)/2 points of layer n, so its squares add up to at most 2/((n+1)(n+2)) there, and to at most 2 in total. Flux that can spread costs a bounded amount. On a line it cannot spread, and the cost grows with the length.

**Consequence for N64.** Its error estimate holds at quadratic order in the fields. That part alone gives no pull. A pull has to come from the terms beyond it, that is from the group.

## 2. Quadratic in the curvature: a pull at strong coupling

Link variables in SU(3), Haar measure, Wilson weight exp((β/3) Re tr U) on each plaquette, β = 6/g². For long waves this is the action quadratic in the curvature. On A₄* the sum over the ten kinds of parallelogram is isotropic, because S₅ acts irreducibly on Λ²W₄ (by hand).

Already in the repository since 26 December: the area law on the cubic lattice ℤ⁴ for 0 ≤ β ≤ 1/12 (`su3_wilson_area_law`). New here is the lattice that N64 chooses.

**Theorem** (`SU3AStarAreaLaw.su3_astar_area_law`, Lean). For 0 ≤ β ≤ 1/18, on every finite set of plaquettes of A₄*, the loop of the Rt × Rx parallelogram along two neighbour vectors satisfies

|⟨Re tr U_C⟩| ≤ 3 · 2^(2(Rt+Rx)) · ρ^(Rt·Rx), with ρ = (100/9)(e^(3β/2) − 1) < 1.

So a strand's length costs at least −ln ρ per cell, up to a perimeter term. The constants do not depend on the volume.

**What was new to prove.** A link of A₄* lies on 8 plaquettes instead of 6, which narrows the range from 1/12 to 1/18. The minimal surface also needs a new argument, because the obvious projection to the plane kills the relation e₁+…+e₅ = 0. The map e₁ ↦ (1,0), e₂ ↦ (0,1), e₃ ↦ (−1,−1), e₄, e₅ ↦ 0 respects it, and sends each plaquette to one unit square or to nothing (`proj_bd`, `area_le`).

`AStarAreaLaw.centre_area_law` is the general form: any positive weight whose largest and smallest values differ by less than 9 percent, and any gauge group with a central ℤ/3.

## 3. Where the paper's q lies

| Weight on a plaquette | Pull proved on A₄* for | Status |
|---|---|---|
| Wilson | g² ≥ 108 | proved |
| Heat kernel, factor u = exp(−2g²/3) for one strand | g² above about 8.6 (u below about 0.0032) | theorem proved; the threshold was computed numerically on a grid |
| Twist value u = q^(−8/3), the version in the other thread | this is g² = 4 ln q = 0.42, u = 0.76 | outside, by a factor of about 20 in g² |

These are the ranges of this method, not the places where the pull stops. Between them and g² = 0.42 nothing is proved.

N64 says that couplings lie in the vacuum ring. That does not choose a side: β = (q−1)²/q is about 0.011 and lies in the proved range, and other elements do not. Nothing in the axioms I read picks one.

**A tension at strong coupling.** On the cubic lattice the repository proves that correlations decay by at least the factor 5β per step for β < 1/5. For β ≤ 1/18 they die out within about one spacing, so there are no long waves for N64's long-wave action to describe. A proved pull and a long-wave gluon field do not go together in this range. (I have not carried this decay over to A₄*.)

## 4. Why "lattice plus quadratic curvature" cannot be enough

* **U(1), four dimensions.** The same kind of action has an area law at strong coupling and a perimeter law at weak coupling (Guth 1980, Fröhlich and Spencer 1982, as cited in [arXiv 2107.04021](https://arxiv.org/abs/2107.04021)). So the coupling matters.
* **SO(3).** [arXiv 2605.16162](https://arxiv.org/abs/2605.16162) states that Wilson's criterion fails for it at strong coupling. So the centre of the group matters. I read a summary of the abstract, not the paper.
* **ℤ/3, four dimensions.** Perimeter behaviour at weak coupling (Cao, [arXiv 2001.05627](https://arxiv.org/abs/2001.05627), as cited in the repository's note). So the centre alone is not enough at weak coupling.
* **SU(3), four dimensions, weak coupling.** Open. My searches found no accepted proof. Some recent manuscripts claim one; I did not check them and do not rely on them.

At real q, the unmerged branch `claude/confinement-noncommuting-2026-12-27` has the strong-coupling argument for observables that do not commute, with SU_q(3) on paper only and a narrower range. The quantum-group lattice papers I looked at do not fill the gap: [arXiv 2601.03843](https://arxiv.org/abs/2601.03843) is at roots of unity, in 2+1 dimensions and by a mean-field method.

## 5. What a derived pull would need

One of these:
1. a reason, from the axioms, for a coupling in the strong range. Then the pull is a theorem, and the gluon has no long waves;
2. a proof at weak coupling. This is the open confinement problem;
3. the pull as a premise, as in option A or B of the other thread.

I see no route from the present axioms to 1. I looked at N64 and at the axiom table of the FCC thread, not at every page of the paper.

## Files
`StaticEnergyQuadraticAction.lean` (Mathlib only), `AStarAreaLaw.lean`, `SU3AStarAreaLaw.lean`, `SU3AStarAreaLawExplicit.lean`: no `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound`. The heat-kernel threshold comes from a throwaway script that is not in the repository. No measured number enters a proof. The paper is unchanged.
