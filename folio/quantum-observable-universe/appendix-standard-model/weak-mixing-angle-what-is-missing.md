[The proposition](#prop:weak-mixing-bidoublet) gives $M_W^2/M_Z^2 = g^2/(g^2 + g'^2) = \cos^2\theta_W$ for every $q$, without the words $\sigma^4$ and $\sigma^6$. It leaves one number free, the ratio $r = g'^2/g^2$, and $\sin^2\theta_W = r/(1 + r)$. Each vertex is fixed only up to scale, so symmetry alone cannot supply $r$.

**A reading that fixes $r$.** Let $q > 0$ be real with $q \ne 1$. Read the double crossing of two doublet strands of equal hypercharge $Y = \pm\tfrac12$ as the exchange of the gauge fields, $q^{\,4(T \cdot T' + r\,YY')}$. Since $T \cdot T'$ is $\tfrac14$ on the triplet and $-\tfrac34$ on the singlet, this is $q^{\,1 + r}$ and $q^{\,-3 + r}$. By item 6 these are the two values of the double crossing exactly when $w = q^{\,r}$. So $r$ is the scale of the crossing, and nothing else.

- With $\ell^2 q = 1$ there is no hypercharge: $r = 0$.
- With $\ell = 1$, $r = 1$ and $\sin^2\theta_W = \tfrac12$.
- With $\ell^5 q = 1$, $r = \tfrac35$ and $\sin^2\theta_W = \tfrac38$. This is the scale for which the [joint volume form](#prop:joint-volume-form-charges) $\Lambda^5(V \oplus W^{*}) \cong \mathbf 1$ crosses every strand trivially, when $V$ and $W$ carry the same scale $\ell$ and the same $q$.

The last value agrees with the trace of the charges over one generation, reached here from the crossing.

**A second reading: areas.** The charges of the five strands are [holomorphic differentials](#prop:strand-charges-are-holomorphic-differentials) on :refterm[Bring's surface]{#brings-surface}, once the strands are matched to its five coordinates. A differential $\omega$ has an area $\int |\omega|^2$, which no symmetry of the surface changes. *Premise (area): the inverse square of the coupling of a charge is proportional to the area of its differential.* It is not derived in this paper. With it, [the lengths of the two charges](#prop:weak-charge-lengths) give $r = \tfrac35$ and $\sin^2\theta_W = \tfrac38$ for every $q$, and no mixing of the two fields. The surface has other pairings, but only one, up to scale, that treats the five strands alike.

[Non-abelian Stokes](#prop:stokes-area-on-bring) shows where this area sits in the holonomy. A closed differential has no flux through any face. Paired with a second one in $U_3$ it leaves a central term, quadratic in the two, which adds up to the pairing of periods. When the second is the Hodge dual of the first, that pairing is the area \cite{farkas-kra1992}. This locates the area; it does not say that it is the coupling.

The [canonical action](#prop:qou-canonical-action) does not supply the premise. At second order it has no term quadratic in the curvature. With the quantum trace the colour strands would weigh $[3]_q/3$ and the isospin strands $[2]_q/2$. For $q > 1$ these differ, and by item 4 of the lengths the ratio is then not $3 : 5$.

**What is missing.** Two statements separate this from the angle at the $Z$ mass.

1. One premise is needed for the value $\tfrac38$: that the double crossing is the gauge exchange with one common scale $\ell$, or the area premise. With the area premise the common scale of $V$ and $W$ is no longer a separate assumption, because $S_5$ mixes colour with isospin.
2. The value $\tfrac38$ holds for every $q$, so changing $q$ does not carry it to the $Z$ mass. That takes the running of the couplings between two energies. Its length is not fixed: [the threshold identification](#ident:two-stage-weinberg-chiral-threshold-rg) keeps its thresholds as inputs. The bidoublet does not fix the left–right threshold either. It has $B - L = 0$, so its vacuum leaves $B - L$ unbroken, and a second field with its own scale is needed.

**Where the two charges act.** [On the quadratic extension by $q$](#prop:weak-triplet-quadratic-extension) the weak triplet acts on a doublet, and the charged members exchange the roots $q$ and $q^{-1}$. Only scalars commute with it, so hypercharge is not a further operator on one copy of the doublet. On the bidoublet it acts on the second strand. On a left-handed doublet it is a scalar, seen only in the scale of the crossing.

**Relation to the mass words.** [The carrier conjecture](#conj:wz-carrier-fibre-surface-mass) gives $M_Z/M_W$ directly, with no $r$. Together with the proposition it says $r = (P_3/P_2)^2\,([2]/2)^4 - 1$. This is $0$ at $q = 1$ and grows as $\tfrac{13}{2}h^2$, where $h = q - q^{-1}$. The value $\tfrac35$ does not depend on $q$. The two are therefore not one statement: the conjecture is about the masses, and $\tfrac38$ is about the scale where the couplings are read from one crossing. No step in this paper leads from one to the other.

**Earlier work.** Watts \cite{watts1997} gauged $\mathrm{SU}_q(2)$ with four fields and one coupling. The angle is then a function of $q$, with $\sin^2\theta_W = \tfrac{3}{11}$ at $q = 1$, and $M_W = q\,M_Z\cos\theta_W$. There the vacuum is one component of a doublet. By item 3 the triplet symmetry of the masses needs the weights of the singlet, which one component does not have, and with them no factor $q$ appears.
