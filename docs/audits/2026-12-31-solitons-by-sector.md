# Solitons by sector: what the fourth direction can be (2026-12-31)

Bean `qou-s4ld`. Lean, under `folio/quantum-observable-universe/lean/`: the general statements are in
`MathlibExt/BogomolnyReduction.lean` (namespace `Bogomolny`), and the statement for the connection of four
derivations of a Frobenius–Hopf object is `QOU/Core/DimensionalReduction.lean`
(`connection_selfDual_iff_bogomolny`). Both check with `lean`-direct, without `sorry`, on the axioms `propext`,
`Classical.choice` and `Quot.sound` only.
No content block is changed here. The proposed text for the two instanton pages is in §7.

Labels: **proved** (here, in Lean or in prose as said), **classical** (standard, cited),
**conditional**, **reading** (an interpretation, not a claim).

## 1. The problem, and what was already known

`ex:instanton` and `ex:self-dual-curvature` state $F|_H = {*_H}F|_H$. This needs
$\dim_{\mathbb R} H = 4$. The explicit models have a 3-dimensional $M$ with $H$ of rank 2, and there
$\Lambda^2H^*$ is a line which the star sends to functions.

The obstruction is not new. `QOU/Core/SelfDualityDegree.lean` and
`docs/audits/2026-09-04-the-cr-dimension-decision-full-context.md` have it, and that audit already
suggested moving the curvature to the 4-manifold $T^*S$, whose unit circle bundle is $M$.
Candidates A and E below make that suggestion precise. Since then `rem:archimedean-realisations` has
been changed to rank 2, so only the instanton pages still assume rank 4.

## 2. Self-duality on a product with a line (proved, Lean)

Let $M$ be an oriented 3-manifold with metric $g$, and take $\mathbb R\times M$ with
$ds^2+g$ and orientation $ds\wedge\mathrm{vol}_M$. Write the connection as
$\nabla_s = \partial_s + \Phi$ and $D$ along $M$.

1. *Flow.* $F = {\star F}$ if and only if $[\partial_s, D_i] = (\star_3F_M)_i + D_i\Phi$
   (`selfDual_iff_flow`). For $\Phi = 0$ this is the gradient flow of the Chern–Simons functional.
2. *Bogomolny.* If nothing depends on $s$, then $F = \star F$ if and only if $F_M = -\star_3 D\Phi$
   (`selfDual_iff_bogomolny`). For the orientation $-ds\wedge\mathrm{vol}_M$ the equation is
   $F_M = \star_3D\Phi$ (`antiSelfDual_iff_bogomolny`). The frame need not commute.
3. *Scale.* Under $g\mapsto ug$ in dimension $2m$ the star on $p$-forms is multiplied by $u^{m-p}$
   (`star_conformal`), so on 2-forms in dimension 4 it does not change (`star_conformal_middle`).
   Hence item 2 holds unchanged on the cone $dr^2+r^2g = e^{2s}(ds^2+g)$, $r=e^s$.
4. *Closed base.* If $M$ is closed and the gauge group compact, every solution of item 2 has
   $F_M=0$ and $D\Phi=0$ (`flat_of_bogomolny`; Stokes' theorem is its hypothesis). Reason: the Bianchi
   identity gives $D\star D\Phi=0$, so $\int|D\Phi|^2=0$.
5. *Not vacuous.* On $\mathbb R^3$ the constant abelian field with $\Phi=-x_3$ solves item 2 with
   curvature 1 (`constantField`).

**The symplectisation.** The metric of items 1–3 is the cone metric, and the symplectic form is
$d(e^{2s}\Theta)$ up to scale. Self-duality uses the metric and orientation only, so it does not
depend on how the symplectic form is scaled.

## 3. An abelian solution on the cone (proved; the algebra in Lean, the rest here)

Let $M\to S$ be a circle bundle with connection form $\Theta$ (period $2\pi$), $d\Theta=\kappa\,\omega$,
$\omega$ the area form of $S$, $\kappa>0$ constant, and take the metric $ds^2+\Theta^2+g_S$ with
orientation $ds\wedge\Theta\wedge\omega$.

**Statement 1.** $F=d(e^{\lambda s}\Theta)=e^{\lambda s}(\lambda\,ds\wedge\Theta+\kappa\,\omega)$ is self-dual if and
only if $\lambda=\kappa$, and anti-self-dual if and only if $\lambda=-\kappa$
(`circleBundle_selfDual_iff`, `circleBundle_antiSelfDual_iff`).

**Statement 2.** Let $X$ be the disc bundle with zero section $S$ and metric
$dr^2+a(r)^2\Theta^2+b(r)^2g_S$, smooth at $r=0$ ($a\sim r$, $b(0)>0$). Then
$$f(r)=n\exp\Bigl(-\kappa\int_0^r \frac{a}{b^2}\Bigr),\qquad F=d(f\Theta),$$
is a smooth anti-self-dual form on $X$. Its flux through $S$ is $2\pi ne$ up to sign, where
$\int_S\kappa\,\omega=2\pi e$, and it is the curvature of a line bundle exactly when $k=ne$ is an integer.
Moreover
$$\Bigl|\int_X F\wedge F\Bigr| = 4\pi^2e\,\bigl(n^2-f(\infty)^2\bigr) < \infty ,$$
which is $4\pi^2k^2/e$ when $f(\infty)=0$.

*Proof.* $F=f'\,dr\wedge\Theta+f\kappa\,\omega$. In the orthonormal frame $dr,\,a\Theta$ and an orthonormal
coframe of $b^2g_S$ its two coefficients are $f'/a$ and $\kappa f/b^2$. Anti-self-duality says they are
opposite, which is the equation solved by $f$. Near $r=0$, $f=n+O(r^2)$, so $(f-n)\Theta$ is
smooth, and $F=d((f-n)\Theta)+n\kappa\,\omega$ is smooth. On $S$, $F=n\kappa\,\omega$, which gives the flux.
Since $X$ retracts to $S$, $H^2(X,\mathbb Z)=\mathbb Z$ is detected by the flux through $S$, and a closed form is
the curvature of a line bundle exactly when that flux is in $2\pi\mathbb Z$. Finally $F\wedge F=d(f^2)\wedge\Theta\wedge d\Theta$, and
$\int_M\Theta\wedge d\Theta=4\pi^2e$. $\square$

On the cone metric $\int a/b^2$ diverges, so $f(\infty)=0$. For Bring's curve $\mathcal B$, $e=6$: $X$ is the
total space of $K^{-1}$, that is, the cone $C(\mathcal B)$ with its vertex blown up, and
$S=\mathcal B$ is the exceptional divisor of self-intersection $-6$ (`rem:bring-and-exceptional-divisor`,
`rem:bring-cone-link-unit-tangent-bundle`). The field is concentrated around the exceptional divisor.

## 4. The candidates

| | Fourth direction | Result | Cost | What would refute it |
|---|---|---|---|---|
| **A** | $s=\log r$, common scale of the coordinates | equations of §2; static solutions on closed $M$ are flat | only $s$-dependent solutions carry curvature | $\Theta$ must be the Liouville form (then $M\times\mathbb R$ is not this cone with its circle action) |
| **E** | as A, vertex blown up | explicit finite-action abelian solution, flux through $\mathcal B$ (§3) | the metric near $\mathcal B$ is a choice; the solution exists for all of them | the paper's gauge field on the circle factor is not $f\Theta$ |
| **B** | inner form $\theta$ of the 4D calculus on $\mathcal O_q(SL_2)$ | **fails** for the central metric at $q=1$ (§5) | – | done |
| **C** | $\mathcal B\times\mathbb P^1$ | vortices on $\mathcal B$, at most five | **conflicts** with the connection in `rem:brings-qou-4tuple` (§6) | a connection on $P$ with central holonomy |
| **D** | none: state both pages for $\dim H=4$ | correct as it stands | no explicit model of the paper is an instanton in this sense | – |

**Recommendation.** D for the text now, with E as the candidate to develop, because E is the only one
with an explicit solution of finite action on a space the paper already constructs.
E is a construction, not a claim that physics uses it.

### By sector

| Sector | Breaking | Isolated defect | In the model |
|---|---|---|---|
| L, abelian | $U(1)\to1$ | vortex, codimension 2 | flux through $\mathcal B$ (E), no Higgs field needed |
| V, $SU(2)$ | $SU(2)\to U(1)$ | monopole, codimension 3 | none static with curvature on closed $M$ (§2.4) |
| W, $SU(3)$ | unbroken | instanton, codimension 4 | $s$-dependent only |
| V and L together, as in the paper | $SU(2)\times U(1)\to U(1)$ | no topological vortex or monopole: the vacuum manifold is $S^3$ | – |

The defects by homotopy group are **classical**. Placing them in the sectors is a **reading**.

**Bradlow bound (classical).** On a closed surface of area $\mathcal A$, with $F=\tfrac12(1-|\phi|^2)$, $N$
vortices need $4\pi N<\mathcal A$. With curvature $-\tfrac12$ and genus $g$, $\mathcal A=4\pi(2g-2)$, so $N<2g-2$; for
$g=4$, $N\le5$. The curvature $-\tfrac12$ is forced by the sphere of curvature $+\tfrac12$ in C, not by the paper.

## 5. Test of B

Let the invariant forms have a real metric of signature $(p,n)$ in dimension 4. On 2-forms
$\star^2=(-1)^n$ (**classical**). `T2BimoduleMetricRatio` and `T2CentralMetricRealForm` fix the central metric up to
scale, with signature $(1,3)$ for $SU_q(2)$ and $(3,1)$ for $SU_q(1,1)$, $q$ real. Both have odd $n$, so
at $q=1$ $\star^2=-1$ and $\star F=F$ forces $2F=0$ (`two_smul_eq_zero_of_star_sq_neg`). A real rescaling of
the star does not change the sign of $\star^2$.

Scope: this rules out B for the central metric and the two real forms with $q$ real, at $q=1$. For $q\ne1$
no star was computed. An invariant metric that is not central may be Euclidean, and the split form with
$|q|=1$ has signature $(2,2)$ at $q=1$, where $\star^2=+1$.

## 6. Test of C

$P\to M$ is trivial as a bundle, since $SU(2)$ is 2-connected and $\dim M=3$ (**classical**). So topology does
not obstruct a product. The connection does. `rem:brings-qou-4tuple` item 4 takes a flat connection whose
holonomy is generated by the trefoil matrices. The reduction to vortices needs a global $SO(3)$ acting on the
fibres and preserving the connection, so its holonomy must be central. The trefoil matrices do not commute, so
C does not apply to that connection (**proved**, conditional on item 4 as written).

The same item has a second problem: a flat connection has $F=0$, so $F^+=0$ and $q\equiv1$ away from the branch
points, which does not agree with "$\lVert F_A^+\rVert$ is maximal at the branch points".

## 7. Proposed text (needs the owner's approval)

### `ex:instanton`

Before:

> This is a connection $A$ whose curvature $F_A$, restricted to $H = \ker\varTheta$, is self-dual: $F_A|_H = {*_H}F_A|_H$. The $q$-Hodge star $\star_q$ specialises to the Tanaka–Webster Hodge star $*_H$ on $\Lambda^2 H^*$ \cite{tanaka1975,webster1978,dragomir-tomassini2006}. Consequently, $\star_q$-self-duality recovers classical $*_H$-self-duality.

After:

> Let $\dim_{\mathbb{R}} H = 4$, where $H = \ker\varTheta$. This is a connection $A$ whose curvature $F_A$, restricted to $H$, is self-dual: $F_A|_H = {*_H}F_A|_H$. Here $*_H$ is the Hodge star on $\Lambda^2 H^*$ of the Levi metric, with the orientation $(d\varTheta)^2$ \cite{tanaka1975,webster1978,dragomir-tomassini2006}. The dimension is part of the statement: $*_H$ maps $\Lambda^2 H^*$ to itself only when $H$ has rank four. On the three-dimensional $M$ of [the archimedean realisations](#rem:archimedean-realisations), $H$ has rank two and the equation is not defined.

### `ex:self-dual-curvature`, third paragraph

Before:

> The self-dual part $\int \lVert F_A^+ \rVert^2$ is a topological invariant (the second Chern number $c_2(P)$) and cannot be lowered. The anti-self-dual part carries energy with no such topological floor. Minimising the Yang–Mills functional forces $F_A^-|_H = 0$.

After:

> Suppose $A$ is pulled back from a closed four-dimensional quotient $X$ of $M$ by the Reeb flow. Then the difference $k = \int \lVert F_A^+ \rVert^2 - \int \lVert F_A^- \rVert^2$ is a topological invariant, a multiple of the second Chern number of the bundle on $X$, while neither integral is one by itself. The energy is $k + 2\int \lVert F_A^- \rVert^2$. So it is at least $k$, with equality exactly when $F_A^-|_H = 0$. If $k < 0$ the bound is $-k$, reached by the anti-self-dual connections.

Why the hypothesis is needed: $\int_M\varTheta\wedge\mathrm{tr}(F\wedge F)$ varies by
$2\int_M d\varTheta\wedge\mathrm{tr}(\delta A\wedge F)$, which is not zero for a general connection on a 5-dimensional $M$.
For connections pulled back from $X$ the integrand has five horizontal factors and vanishes.
The first paragraph of the page, "a topological floor, fixed by the bundle's second Chern number", is then correct for
$k\ge0$ and stays.

### Held findings on neighbouring pages (no text proposed)

- `rem:brings-qou-axiom-map` (W2) says the Levi form is $\epsilon$. `rem:archimedean-realisations` says $\epsilon$
  is the volume form on the complex fibre $V$. The second is right: $L_\varTheta$ is a real 2-form on the
  real plane $H$, and $\epsilon$ is a complex 2-form on $V\cong\mathbb C^2$, a different bundle.
- `rem:brings-qou-4tuple` uses the Liouville form, whose Reeb flow is the geodesic flow; `reeb-decomposition`
  needs a circle action, which is the Boothby–Wang form.
- `leanok` on both examples: the Lean definitions accept any involution as the star, so they do not check
  the dimension.

## Literature checked

Searches were made on the web; arXiv is not reachable from this container, so the papers below were **seen as
search summaries only and not read**. None is used in a proof above. Each must be read before it is cited.

- Pauly, Math. Ann. 311 (1998) 125–146, and arXiv:2210.13754: singular monopoles on closed 3-manifolds.
- arXiv:1404.5616: smooth monopoles on closed 3-manifolds are trivial, the statement of §2.4.
- arXiv:1703.08848: the Bradlow bound.
- arXiv:1401.5140: contact instantons in dimension 5.
- arXiv:1104.0425 and arXiv:1103.0419: Hodge operators on the four-dimensional calculus; an instanton on a
  quantum 4-sphere. The first bears on §5 for $q\ne1$.

MathSciNet and zbMATH were not searched. No claim of novelty is made. The form in §3 is the usual $L^2$ harmonic form
of a disc bundle (as on Eguchi–Hanson space), and a source should be found for it.
