# N63 merged into N64, and N70 made a definition (2026-12-26)

Owner card taps 2026-12-26: 21:39:04Z "Add clause, retire N63", 21:39:24Z "Make it a definition". Counted choices go from 15 to 13 and the top level from six to five.

## N63: does the cut at dimension four need its own choice?

**Answer.** Not beyond N64, given its fourth clause: the couplings of the lattice action, counted in units of the lattice spacing, are elements of the vacuum ring. They then carry no second length. With that clause, the error order that N64 already states gives the cut. Without it, the cut fails at every dimension.

The closure of 24 December was reopened because it assumed couplings that are dimensionless in lattice units without naming the assumption. This result names the assumption, proves that it is enough at tree level, and gives the exact condition.

Lean: `QOU/PreTranscription/T2LatticeWeightCut.lean`, block `thm:lattice-weight-cut`. It compiles with no `sorry` and only the standard axioms, over any commutative ring. The ratio e = a/L is a formal variable, so no size, order or measured value enters.

| Statement | Lean |
|---|---|
| The quadratic actions of N64 fix the dimensions of the fields: 1 with two derivatives, 3/2 with one | `kinetic_marginal_iff` |
| Let the couplings lie in the ring. A local action agrees up to e^2 with an action cut at dimension four exactly when the couplings up to dimension four agree and those of dimension five are zero | `agrees_iff` |
| The cut action is unique | `cut_unique` |
| Let a coupling depend on e. An operator of dimension D is of order e^n exactly when its coupling has order at least n + 4 - D | `term_small_iff` |
| A coupling (L/a)^(D-4) keeps an operator of any dimension D at order one | `second_length_survives` |
| A product with s insertions of terms of order e^2 has order at least e^(2s) (tree diagrams) | `insertions_small` |

## What is new for the table

- The cut in N63 is what the error order in N64 means, given the clause. This is the same treatment as N66, whose domain-wall clause moved into N64 on 26 December.
- N64's error order says more than N63: it also excludes operators of dimension five. In the Standard Model the operator of that kind is the neutrino mass operator with two lepton and two Higgs fields. It enters at order a/L, so a neutrino mass from it lies outside the actions that N64 covers.

## What is not proved

- Loop corrections. Operators above the cut also shift the couplings below it, with logarithms of a/L. Reisz's lattice power counting theorem (Commun. Math. Phys. 116 (1988) 81) controls the limit. Its conditions ask that vertices and propagators depend on momenta and masses only through a k and a m. That is the same clause.
- The theorem compares couplings operator by operator. It takes the list of operators, their dimensions and their independence as given.
- The clause itself is chosen, not derived. Heavy scales, such as the one in row F2, are numbers in lattice units, so the cut holds only for wavelengths long against them too.

## N70

The [Bring resolvent](../../folio/quantum-observable-universe/mass-habiro-plancherel/bring-residue-resolvent.md) is a definition. No residue on Bring's surface is claimed. Lean: `T2BringResolventResidue`: `any_value_is_residue` (any ring element is a residue) and `no_finite_pole_set` (one differential with finitely many poles cannot give the formula for every torus knot). The results proved for the formula stay in the row.

The text used to name the value at n = 10 as the colour-tube weight of the proton-neutron averaging. That is corrected (owner tap 2026-12-27). Over a commutative ring, one weight F for all nine quark pairs has average F; F = 1 only when h = 0, and F is unchanged under q -> 1/q only when h(q^n + q^-n) = 0. For q > 1 in an ordered ring neither holds, for any n. The binding code never used F: `pn_interface_offset` in `tools/pyhecke/python/pyhecke/constants.py` uses the coefficient 1/2 - delta/4. Lean: `resolvent_not_average_weight`, `pn_averaging_split_bar_iff`.

What this leaves chosen: the coefficient 1/2 - delta/4. It is unchanged under q -> 1/q only when delta h^2 = 0, and whether it must be unchanged is itself an assumption.

## Literature

- Giedt, *Power-counting theorem for staggered fermions*, arXiv:hep-lat/0606003, sections 3.2 and 3.3, read in the PDF: Reisz's theorem, with conditions V1 and C1 (vertices and propagator denominators depend on the spacing only through ka and ma).
- Weisz, *Renormalization and lattice artifacts*, arXiv:1004.3462, section 4.2, read in the PDF: Symanzik's effective action is stated as a conjecture, with coefficients thought to depend on the spacing only through logarithms. It expects errors of order a^2 in pure Yang-Mills theory and of order a with Wilson fermions, whose operators of dimension five are not excluded.
- In the paper already: `N63NegativeCouplingUnit` and `N63CouplingCutFiniteness` (equivalent forms of the premise).

## Previous rows

|  | :defterm[N63]{#named-choice-n63} | **Reopened**: the Wilsonian weight $a^{D-4}$ assumes that couplings are dimensionless in lattice units, which restates the cut. Former closure, kept as a record and not accepted: Merged into :refterm[N64]{#named-choice-n64}: power-counting cut $D \le 4$ (fermion $\tfrac32$, scalar $1$, field strength $2$, derivative $1$, reproducing the $27$ Standard-Model rows plus the constant and $\mathrm{SU}(2)/\mathrm{U}(1)$ $\theta$ terms under :refterm[N34]{#named-choice-n34}, :refterm[N37]{#named-choice-n37}, and $N_H = 1$ from retired `F18`; [flat $d \le 4$ operator exhaustion](#prop:qou-flat-d4-operator-exhaustion)). On Bring's four-dimensional $A_4^*$ lattice (:refterm[N64]{#named-choice-n64}, matching the rank-two vacuum algebra $\mathrm{Vac} \otimes \overline{\mathrm{Vac}}$ Gelfand–Kirillov dimension $D = 4$ with degree-$k$ rank $\binom{k+3}{3}$ and Koszul dual $(1 + t)^4$ vanishing identically above degree $4$), every local operator of mass dimension $D$ carries lattice-spacing weight $a^{D - 4}$: leading-order $O(a^0)$ long-wavelength survival holds if and only if $D \le 4$, while every irrelevant operator $D \ge 5$ is strictly suppressed by $0 < (a/\xi)^{D - 4} \le a/\xi < 1$ across $0 < a/\xi < 1$ (entering at $(a/\xi)^2$ for $D = 6$, matching the admitted :refterm[N64]{#named-choice-n64} error order). Equivalently, in a $\mathbb Z$-graded lattice coupling ring without zero divisors where nonzero dimensionless couplings are units, any single non-invertible positive-degree infrared mass scale forces zero negative-dimension couplings, the cut $D \le 4$, and finitely many coupled operator degrees (and closes the vertex-graph strand bound `F13`). | :refterm[N64]{#named-choice-n64}, :refterm[N34]{#named-choice-n34}, :refterm[N37]{#named-choice-n37} |

|  | :defterm[N70]{#named-choice-n70} | The Bring residue: the aether evaluation of the residue of $\sigma$ on Bring's surface, at the simple pole attached to the torus knot $T(p, k)$, is the [Bring resolvent](#def:bring-resolvent) $F_n(q) = 1/(1 - h_q q^n)$ with $n = \alpha_{\text{shift}}(p, k)$. Proved over every ordered commutative ring without retiring the choice: (i) on $H^{1,0}(\Sigma_4) \cong \mathbf{4}_{\mathrm{std}}$, $S_5$-equivariance ($\sum_{g\in S_5}\chi_{\mathrm{std}}(g)^2 = 120 = \lvert S_5\rvert$) forces any $S_5$-equivariant Reeb transfer operator to be scalar $\lambda_n I_4$ with normalised Fredholm resolvent $\tfrac{1}{g_{\mathrm{Bring}}}\mathrm{Tr}((I_4 - \mathcal{L}_n)^{-1}) = (1 - \lambda_n)^{-1}$ (sharing `F7`'s Schur-handle ratio $r = 1/g_{\mathrm{Bring}} = 1/4$); (ii) the parameter-free Reeb shift $D_{n+1} - q D_n = 1 - q$ (equivalently the :refterm[N64]{#named-choice-n64} bulk-gap step $D_n - D_{n+1} = \lvert Q\rvert(q + 1)q^n$ or second-order recurrence $D_{n+2} - (q+1)D_{n+1} + q D_n = 0$) collapses all rungs $\infty \to 1$ to a single scalar $c = \lambda_0/h_q$, and matching the $H_3(q)$ skein deck-norm $(1 - c h_q)(1 + c h_q) = 1 - h_q^2$ with strict enhancement $F_0 > 1$ uniquely pins $c = 1$; (iii) for every $q > 1$ and every cutoff $N$ with $D_N(q) > 0 > D_{N+1}(q)$, pole non-vanishing satisfies the exact finite tower ceiling $D_n(q) > 0 \iff n \le N$; on the exact window $r_{16} < q < r_{15}$, where $r_n$ is the root $> 1$ of $q^{n-1}(q^2 - 1) = 1$, this gives $N = 15$, discharging $n = 0, 3, 4, 10$ inside the strict contraction disk; the reading $n_{\max} = 15$ is Selected (measured-value dependent: $q_0$ lies 0.88 ppm below $r_{15}$); (iv) stepping one rung down to $n = -1$ unifies :refterm[N70]{#named-choice-n70} directly with `F7`, yielding $D_{-1}(q) = q^{-2}$ ($F_{-1}(q) = q^2$) and $\lambda_{-1}(q) = 1 - q^{-2}$, the exact polylogarithm fugacity of `F7`'s $\Delta_{B_3}(q) = \zeta(3) - \mathrm{Li}_3(D_{-1}(q))$; (v) its :refterm[N32]{#named-choice-n32} deck dual satisfies $D_n\overline{D}_n = 1 - h_q W_{\mathrm{FG}}(n) - \lvert Q\rvert(\lvert Q\rvert + 4)$ and $\overline{D}_{2m+1}(q) = 1 + h_q K_m$ (matching :refterm[N18]{#named-choice-n18} and retired :refterm[N20]{#named-choice-n20} at $x = h_q$); and (vi) in `QOU.StandardModel.F7N70HeatKernelAndSzegoContourBridge`, the Selberg-zeta determinant $Z_n(t) = \det(I_4 - t\mathcal{L}_n) = (1 - t\lambda_n)^4$ obeys the exact logarithmic-derivative lock $F_n(q) = 1 - Z_n'(1)/(4 Z_n(1))$ and the unified Mellin–Selberg bridge $4(1-x)(1-q^{-2}x)Z_{-1}(1)(P_1 - P_q) = (-Z_{-1}'(1))q^{-2}x$ identifying `F7`'s Schwinger Bose–Einstein propagator difference with Bring's $n = -1$ Selberg-zeta logarithmic derivative. What stays open is constructing the non-perturbative analytic $q$-deformed Riemann-surface Szegő kernel on Bring's surface $\Sigma_4$. | — |
