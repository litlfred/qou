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
- `leanok` on both examples: see §11.5.

## 8. The reading "$x_0, x_1$ are space"

Owner, 2026-12-31: test this as a reading; the paper keeps its text. The paper calls $x_0,x_1$ the weak (pair)
coordinates and $x_2,x_3,x_4$ the colour coordinates.

**Statement 3 (proved here).** Let $C(\mathcal B)\subset\mathbb C^5$ be the cone $\sum x_j=\sum x_j^2=\sum x_j^3=0$.

1. On $C(\mathcal B)$ the colour coordinates are the three roots of
   $$T^3+(x_0+x_1)T^2+(x_0^2+x_0x_1+x_1^2)T+(x_0+x_1)(x_0^2+x_1^2)=0 .$$
2. $(x_0,x_1)\colon C(\mathcal B)\to\mathbb C^2$ is finite of degree 6 and is the quotient by the permutations
   $S_3$ of the colours: $C(\mathcal B)/S_3=\mathbb C^2$. Only the vertex lies over $0$.
3. It is branched over six complex lines, the zeros of the sextic $D(x_0,x_1)$ of `prop:color-elliptic`.
4. Blowing up the vertex above and the origin below gives a map of line bundles over
   $z=(x_0:x_1)\colon\mathcal B\to\mathbb P^1$, of degree 6, which sends the exceptional divisor $\mathcal B$ to the
   exceptional divisor $\mathbb P^1$. Self-intersections agree: $-6=6\cdot(-1)$.

*Proof.* Newton's identities express the elementary symmetric functions of $x_2,x_3,x_4$ through their power
sums $-(x_0+x_1)$, $-(x_0^2+x_1^2)$, $-(x_0^3+x_1^3)$, which gives item 1. Conversely the roots of this cubic, in any order,
satisfy the three equations. So the fibres are the $S_3$-orbits, and the quotient, which is normal, is
$\mathbb C^2$. At $x_0=x_1=0$ the cubic is $T^3$. The discriminant of the cubic is $-D$, and $D$ has no repeated
factor (checked in exact arithmetic). Item 4: the blow-ups are the total spaces of $\mathcal O(-1)$, and the map is linear
on their fibres, with $z^*\mathcal O(-1)=\mathcal O(-1)|_{\mathcal B}$. Riemann–Hurwitz agrees: $6=6(-2)+18$, with
three simple ramification points over each of the six. $\square$

Item 4 is the "projection" and the "blow-up of the space coordinates to Bring's surface" of the owner's message, as
exact statements. $\mathcal B\to\mathbb P^1$ is the Galois closure of the degree 3 covering by the colour curve.

**What the words can mean.** $x_0,x_1$ are two *complex* numbers, so $\mathbb C^2$ has four real dimensions:
the common scale $r$, the common phase, and $z\in\mathbb P^1$. The common phase is the circle of the Reeb flow, which the owner
ruled to be time (2026-12-28). So "$x_0,x_1$ are space" cannot hold for all four dimensions together with that ruling.
Two versions are consistent in themselves:

| | Time | Space | With the ruling |
|---|---|---|---|
| **S1** | common phase (circle) | $\mathbb C^2/U(1)=\mathbb R^3$, by $(x_0,x_1)\mapsto(2x_0\bar x_1,\ \lvert x_0\rvert^2-\lvert x_1\rvert^2)$ | agrees |
| **S2** | scale $s=\log r$ | the sphere $S^3$ | contradicts |

In S1 the pair coordinates give a three-dimensional space and the time circle. The distance from the origin is $r^2$, the
direction is $z$, and the exceptional divisor $\mathbb P^1$ is the sphere of directions. Above this $\mathbb R^3$ the
cone is a covering with six sheets, branched along six rays. Space then is not closed, so §2.4 does
not forbid static solutions. S1 is a **reading**; it is the version that fits both of the owner's statements.

**Which coordinates carry V, W, L** (reading): V the pair $(x_0,x_1)$, W the colours $(x_2,x_3,x_4)$, L the common
factor in $\mathbb C^*$, whose phase is the time circle. Only $\mathbb C^*$ and the permutations $S_2\times S_3$ act on the cone.
$SU(2)$ acts on $\mathbb C^2$ and does not lift, because it moves the six branch lines; $SU(3)$ does not preserve the
equations. So the gauge groups act on fibres of bundles, not on the coordinates.

**Statement 4: an $SU(2)$ solution on the cone.** Let $A$ be the instanton of Belavin, Polyakov, Schwarz and
Tyupkin on $\mathbb C^2=\mathbb R^4$, of charge 1 and centred at the origin (**classical**):
$$A=\operatorname{Im}\frac{\bar x\,dx}{\rho^2+|x|^2},\qquad x \text{ the quaternion of } (x_0,x_1).$$
Its pull-back to $C(\mathcal B)\setminus\{0\}$ is smooth, is (anti-)self-dual for the pulled-back metric
off the branch lines, and has six times the action. It depends on $s$, and it is invariant under the common phase.

*Proof.* The map is holomorphic, so the pull-back of a smooth form is smooth. Off the branch lines it is a local isometry that
preserves orientation, so the equation is preserved. It has degree 6 and the branch lines have measure 0, which gives
the action. Write the phase as left multiplication $x\mapsto ux$ with $|u|=1$: then $\bar x\,dx$ does not change. $\square$

*Cost.* The pulled-back metric is flat with cone angle $4\pi$ along the lines above the branch lines. There the
pulled-back form $\operatorname{Im}(\bar x\cdot dx)$ of $S^3$ has $d\Theta=0$, so it is not a contact form on those 18 circles. The form
$\operatorname{Im}\sum_j\bar x_jdx_j$ on the link is a contact form everywhere, but for its metric this $A$ is not
known to be a solution.

So candidate A has an explicit non-abelian solution, and under S1 it is static. This is candidate **F**. It is refuted as a model
if the metric must be smooth on $C(\mathcal B)\setminus\{0\}$.

## 9. Unstable defects of $SU(2)\times U(1)\to U(1)$ (classical, from memory, sources not read)

With vacuum manifold $S^3$ there is no stable vortex or monopole. Three unstable or conditional objects exist.

- **Sphaleron.** $\pi_3(SU(2))=\mathbb Z$ gives non-contractible loops *of field configurations*, not loops on $S^3$,
  which is simply connected. The largest energy along a loop, minimised over loops, gives a static saddle point. It is unstable, with one
  negative mode in the usual range of the Higgs mass.
- **Embedded Z-string.** The Nielsen–Olesen vortex of the $U(1)$ of the Z inside the theory. It solves the equations and is
  not protected by topology. It is stable only for a mixing angle with $\sin^2\theta_W$ near 1 and a light Higgs, and
  unstable at the physical angle.
- **Its ends.** A Z-string can end on a Nambu monopole, which is confined by the string and not isolated.

The sphaleron number already used in the paper's baryogenesis pages is a rate input and is not affected.

## 10. Result of the tests

| | Outcome |
|---|---|
| A | stands. Static on closed $M$: flat. Explicit solutions E (abelian) and F ($SU(2)$) |
| B | ruled out at $q=1$ for the central metric with $q$ real; not computed for $q\ne1$ |
| C | ruled out for the connection of `rem:brings-qou-4tuple` item 4 |
| D | always correct; no example |

A is the only direction left with solutions. The choice is the owner's.

## 11. Neighbouring pages: each finding checked, with proposed text

None lands without the owner's approval.

**11.1 `rem:c-aether-via-levi`.** The inclusion is false. On a 4-dimensional $H$ with the orientation $(d\varTheta)^2$,
$\Lambda^{1,1}=\mathbb R\,d\varTheta\oplus\Lambda^-$.

- Before: "Because $\Lambda^{1,1} H^* \subset \Lambda^+ H^*$ on the 4-dimensional distribution $H$, the Tanaka–Webster metric and Killing form define a natural contraction"
- After: "When $H$ has rank four, $d\varTheta|_H$ is a self-dual form for the Levi metric and the orientation $(d\varTheta)^2$. Hence the Levi metric and the Killing form define a contraction"

**11.2 `ex:calabi-yau`.** The sign is an orientation, not an error: $F^+=0$ for the complex orientation is
$F^-=0$ for the opposite one. The sentence on $q$ is wrong in both. An anti-self-dual form on a Kähler surface satisfies
$\langle\omega,F\rangle=0$, so the formula gives $q=1$ and nothing interpolates.

- Before: "The categorical instanton condition reduces to the anti-self-duality equation $F_A^+ = 0$ on $X$."
- After: "For the orientation of $X$ opposite to the complex one, the categorical instanton condition is the anti-self-duality equation $F_A^+ = 0$ of the complex orientation."
- Before: "The aether deformation parameter $q(p)$ interpolates between this instanton connection and the Reeb component."
- After: "Such a curvature is orthogonal to the Kähler form, so its contraction with the Kähler form vanishes."

**11.3 `rem:brings-qou-4tuple`.**

*Item 1, contact form.* The Liouville form has the geodesic flow as Reeb flow, and `reeb-decomposition` needs a circle action.

- Before: "The CR manifold is the unit circle bundle $M_S = \{(p,\eta) \in T^*S : \lvert\eta\rvert_{g_S} = 1\}$, where $g_S$ is the Fubini–Study metric restricted to $S$. The Liouville $1$-form $\lambda = \eta\,dz$ on $T^*S$ restricts to a contact form $\varTheta = \lambda\big|_{M_S}$"
- After: "The CR manifold is the set of unit vectors $M_S = \{x \in C(S) : \lvert x\rvert = 1\}$ of the cone over $S$ in $\mathbb{C}^5$, a circle bundle over $S$. The form $\varTheta = \operatorname{Im}\sum_j \bar{x}_j\,dx_j$ restricts to a contact form on $M_S$, and its Reeb flow is the common phase $x \mapsto e^{it}x$"
- In item 4, "where $\varTheta = \eta\,dz\big|_{M_S}$ and" becomes "where".

Here $d\varTheta$ is twice the Kähler form of $\mathbb C^5$ up to sign, and it is positive on the complex line $H$.

*Item 2, degree.*

- Before: "The branched covering $\pi\colon S \to \mathbb{P}^1(\mathbb{C})$ (degree $3$, six branch points) lifts to"
- After: "The color curve is a covering of $\mathbb{P}^1(\mathbb{C})$ of degree $3$ with six branch points, and $z\colon S \to \mathbb{P}^1(\mathbb{C})$, of degree $6$, is its Galois closure. This covering lifts to"

*Item 4, curvature.* Two statements conflict: $A$ is flat, and $\lVert F_A^+\rVert$ is maximal at the branch points. Also
$F_A^+$ is not defined, as $H$ has rank 2. This cannot be repaired by wording: $q(p)$ needs another definition
on this $M_S$, or the sentence goes. **Owner's decision**; no text proposed.

**11.4 `rem:brings-qou-axiom-map` (W2).** $H$ is a real plane and $V$ a complex one, so the Levi form is not $\epsilon$.

- Before: "$V$ is the rank-$2$ defining representation carried by the state bundle fibre $\mathcal{S}_p \cong \mathbb{C}^2$ (…). The non-degenerate epimorphism $\epsilon \colon \Lambda^2 V \to \emptystrand$ is instantiated by the Levi form $L_\varTheta = -id\varTheta|_{H \times H}$ (…). Because $L_\varTheta$ is alternating and non-degenerate on the rank-$2$ real distribution $H = \ker\varTheta$ \cite{dragomir-tomassini2006}, it furnishes the symplectic pairing that makes $V$ self-dual."
- After: "$V$ is the rank-$2$ defining representation, whose projective line is the state bundle fibre $\mathcal{S}_p = \mathbb{P}(V)$ (…). The non-degenerate epimorphism $\epsilon \colon \Lambda^2 V \to \emptystrand$ is the complex volume form of $V$ (…), and it is the pairing that makes $V$ self-dual. The Levi form is a different object: a real $2$-form on the contact distribution $H = \ker\varTheta$."

The references in brackets stay as they are.

**11.5 `leanok` on `ex:instanton` and `ex:self-dual-curvature`.** Both use `QOU.InstantonConnection`, whose
docstring (bean `qou-dx7g`) says that it does not encode the definition. The dimension hypothesis `n = 2` is there, but the
curvature is a real function, the star is an arbitrary involution, and self-duality is a field of the structure, so
`self_dual_curvature` returns its own hypothesis. Proposed: `validation: "leanok"`
becomes `"not_checked"` on both. No prose changes. The other pages with `leanok` in this chapter were not examined.

## Literature checked

Searches were made on the web; arXiv is not reachable from this container, so the papers below were **seen as
search summaries only and not read**. None is used in a proof. Each must be read before it is cited.

- Pauly, Math. Ann. 311 (1998) 125–146, and arXiv:2210.13754: singular monopoles on closed 3-manifolds.
- arXiv:1404.5616: smooth monopoles on closed 3-manifolds are trivial, the statement of §2.4.
- arXiv:1703.08848: the Bradlow bound.
- arXiv:1401.5140: contact instantons in dimension 5.
- arXiv:1104.0425 and arXiv:1103.0419: Hodge operators on the four-dimensional calculus; an instanton on a
  quantum 4-sphere. The first bears on §5 for $q\ne1$.

For §8 and §9 no search was made beyond the repository (which has no page on $C(\mathcal B)/S_3$). The sources to read are
Belavin–Polyakov–Schwarz–Tyupkin 1975; Manton 1983 and Klinkhamer–Manton 1984 (sphaleron); Nambu 1977, Vachaspati 1992
and James–Perivolaropoulos–Vachaspati 1993 (Z-string). These are named from memory.

MathSciNet and zbMATH were not searched. No claim of novelty is made. The form in §3 is the usual $L^2$ harmonic form
of a disc bundle (as on Eguchi–Hanson space), and a source should be found for it.
