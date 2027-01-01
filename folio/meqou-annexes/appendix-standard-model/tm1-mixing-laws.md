*Volume 1 core:* The ring-theoretic and geometric statement below is proved in full particle-free generality in [the cleared rank-one $\mathrm{TM}_1$ projector proposition](#meqou-geometry-and-mass:prop:tm1-cleared-rank-one-projectors); this block records its Standard Model specialisation.

*Let $R$ be a commutative ring, and adjoin $\sigma$ and $i$ with $\sigma^2 = 6$ and $i^2 = -1$. Conjugation sends $i$ to $-i$ and fixes $\sigma$. For $t_1, t_2 \in R$ put $z = t_1 + i t_2$, $|z|^2 = t_1^2 + t_2^2$, $D = 1 + |z|^2$ and $N = 1 - |z|^2$. Let $\Pi_1, \Pi_2, \Pi_3$ be the matrices obtained by clearing denominators in $6D^2\,|c_1\rangle\langle c_1|$, $6D^2\,|u_2\rangle\langle u_2|$, $6D^2\,|u_3\rangle\langle u_3|$, where*

$$
  c_1 = \tfrac{1}{\sqrt 6}(2,-1,-1),\quad c_2 = \tfrac{1}{\sqrt 3}(1,1,1),\quad c_3 = \tfrac{1}{\sqrt 2}(0,-1,1),
$$
$$
  u_2 = \tfrac{1}{D}\bigl(N c_2 - 2\bar z\, c_3\bigr), \qquad u_3 = \tfrac{1}{D}\bigl(2z\, c_2 + N c_3\bigr).
$$

*Their entries lie in $R[\sigma, i]$. Rows and columns are labelled $e, \mu, \tau$. Then:*

1. *$\Pi_1 + \Pi_2 + \Pi_3 = 6D^2 \cdot 1$, each $\Pi_k$ is Hermitian with trace $6D^2$ and $\Pi_k^2 = 6D^2\,\Pi_k$, and $\Pi_j \Pi_k = 0$ for $j \neq k$.*
2. *$(\Pi_3)_{ee} = 8|z|^2$ and $3(\Pi_2)_{ee} = 6D^2 - 3(\Pi_3)_{ee}$.*
3. *$(\Pi_3)_{\tau\tau} - (\Pi_3)_{\mu\mu} = 8\sigma\, t_1 N$.*
4. *$(\Pi_2)_{e\mu}(\Pi_3)_{\mu e}$ has no component along $i$, and its component along $\sigma i$ is $4 t_2 N D^2$.*

When $6D^2$ is invertible, $\Pi_k/(6D^2)$ are the projectors onto the columns of a unitary mixing matrix whose first column is the tribimaximal one. This pattern is called $\mathrm{TM}_1$ \cite{albright-rodejohann2009}. In the usual angles, with $s_{ij} = \sin\theta_{ij}$, items 2 to 4 read

$$
  3 s_{12}^2 (1 - s_{13}^2) = 1 - 3 s_{13}^2, \qquad |U_{\tau 3}|^2 - |U_{\mu 3}|^2 = \frac{4\sqrt 6\, t_1 N}{3 D^2}, \qquad J = \frac{\sqrt 6\, t_2 N}{9 D^2},
$$

where $J$ is the invariant that measures CP violation \cite{jarlskog1985}. The first is a relation between two angles with no free parameter left in it. The other two show what each half of $z$ does. If $t_1 = 0$ the atmospheric mixing is maximal, and if $t_2 = 0$ there is no CP violation. At $t_1 = 0$ the size of $J$ is fixed by the reactor angle, $36 J^2 = 2 s_{13}^2(1 - 3 s_{13}^2)$.

The second trimaximal pattern, $\mathrm{TM}_2$, keeps the democratic column $c_2$ instead, and there $3 s_{12}^2(1 - s_{13}^2) = 1$. The two patterns move the solar angle in opposite directions. If $2 s_{13}^2 = h^2$ for an element $h$ of an ordered ring with $0 < h^2$ and $3h^2 < 2$, then

$$
  s_{12}^2 = \frac{2 - 3h^2}{3(2 - h^2)} < \frac13 \ \text{ for } \mathrm{TM}_1, \qquad s_{12}^2 = \frac{2}{3(2 - h^2)} > \frac13 \ \text{ for } \mathrm{TM}_2
$$

(`tm1_vs_tm2_q_step_solar_discriminator`, which proves the two inequalities with denominators cleared).

> **Scope.** $z$ is a free parameter, so nothing here predicts an angle. The relation $2 s_{13}^2 = h^2$, with $h = q - q^{-1}$ as the intended reading, is assumed and not derived. The residual symmetry of $A_4$ used in [the PMNS identification](#ident:bring-a4-seesaw-pmns-weinberg-lock) fixes the democratic column of the neutrino-side matrix, and so leads to $\mathrm{TM}_2$ when the charged-lepton rotation is trivial. Nothing in this paper selects $\mathrm{TM}_1$. It is recorded as the alternative that a solar angle below $\sin^2\theta_{12} = \frac13$ would favour.
