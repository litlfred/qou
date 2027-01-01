*Let $R$ be a strictly ordered :refterm[commutative ring]{#commutative-ring}, let $D_{\mathrm{ring}}, R_{\mathrm{scal}} \in R$ satisfy $2 < D_{\mathrm{ring}}$ and $R_{\mathrm{scal}} \neq 0$, and let $D_{\mathrm{nat}}, d \in \mathbb{N}$ satisfy $D_{\mathrm{nat}} \ge 3$ and $d \ge 1$. Define the cleared curvature :refterm[polynomials]{#polynomial} over $R$,*
$$
  P_{\mathrm{Riem}}(X) = X^2(X^2 - 1), \qquad
  P_{\mathrm{Ric}}(X) = 6 X(X + 1), \qquad
  P_{\mathrm{Weyl}}(X) = X(X + 1)(X + 2)(X - 3),
$$
*together with the cleared Einstein-tensor trace $T_E(X, s) = (2 - X) s$. Writing truncated natural subtraction as $(a - b)_+ := \max(a - b, 0)$ for $a, b \in \mathbb{N}$, define the natural component and Lovelock Euler-invariant counts for every $D, d \in \mathbb{N}$ by*
$$
  N_{\mathrm{Riem}}(D) = \left\lfloor \frac{D^2(D^2 - 1)_+}{12} \right\rfloor, \quad
  N_{\mathrm{Ric}}(D) = \left\lfloor \frac{D(D + 1)}{2} \right\rfloor, \quad
  N_{\mathrm{Weyl}}(D) = \left\lfloor \frac{D(D + 1)(D + 2)(D - 3)_+}{12} \right\rfloor,
$$
$$
  n_{\mathrm{TT}}(d) = \left\lfloor \frac{(d + 1)(d - 2)_+}{2} \right\rfloor, \quad
  N_{\mathrm{Lov}}^{\mathrm{dyn}}(D) = \left\lfloor \frac{(D - 1)_+}{2} \right\rfloor, \quad
  N_{\mathrm{Lov}}^{\mathrm{extra}}(D) = \left\lfloor \frac{(D - 3)_+}{2} \right\rfloor.
$$
*Then all seven structural laws hold:*

1. *Universal cleared curvature algebra and trace invertibility.* Over $R$,
   $$
     P_{\mathrm{Riem}}(D_{\mathrm{ring}}) = P_{\mathrm{Ric}}(D_{\mathrm{ring}}) + P_{\mathrm{Weyl}}(D_{\mathrm{ring}}),
     \qquad
     P_{\mathrm{Weyl}}(D_{\mathrm{ring}}) = (D_{\mathrm{ring}} + 1)(D_{\mathrm{ring}} + 2)\bigl(D_{\mathrm{ring}}(D_{\mathrm{ring}} - 3)\bigr).
   $$
   Moreover, $T_E(2, R_{\mathrm{scal}}) = 0$ identically (topological vanishing of the Einstein trace at $D_{\mathrm{ring}} = 2$), $P_{\mathrm{Weyl}}(3) = 0$ identically (vanishing Weyl curvature at $D_{\mathrm{ring}} = 3$), and $T_E(D_{\mathrm{ring}}, R_{\mathrm{scal}}) \neq 0$ since $2 < D_{\mathrm{ring}}$ and $R_{\mathrm{scal}} \neq 0$.

2. *Exact natural component divisibility and additive curvature split.* For $D_{\mathrm{nat}} \ge 3$, the denominators divide exactly—$12 N_{\mathrm{Riem}}(D_{\mathrm{nat}}) = D_{\mathrm{nat}}^2(D_{\mathrm{nat}}^2 - 1)_+$, $2 N_{\mathrm{Ric}}(D_{\mathrm{nat}}) = D_{\mathrm{nat}}(D_{\mathrm{nat}} + 1)$, and $12 N_{\mathrm{Weyl}}(D_{\mathrm{nat}}) = D_{\mathrm{nat}}(D_{\mathrm{nat}} + 1)(D_{\mathrm{nat}} + 2)(D_{\mathrm{nat}} - 3)_+$—and the independent curvature components decompose additively as
   $$
     N_{\mathrm{Riem}}(D_{\mathrm{nat}}) = N_{\mathrm{Ric}}(D_{\mathrm{nat}}) + N_{\mathrm{Weyl}}(D_{\mathrm{nat}}).
   $$

3. *Weyl-to-helicity proportionality lock.* Whenever $d \ge 2$, the independent Weyl components and transverse-traceless rank-$2$ helicity count satisfy
   $$
     6\, N_{\mathrm{Weyl}}(d + 1) = (d + 2)(d + 3)\, n_{\mathrm{TT}}(d).
   $$

4. *Propagation threshold ($d \ge 3$).* For $d \ge 1$,
   $$
     0 < N_{\mathrm{Weyl}}(d + 1) \iff 3 \le d
     \qquad\text{and}\qquad
     0 < n_{\mathrm{TT}}(d) \iff 3 \le d.
   $$
   In particular, $d = 1$ ($d + 1 = 2$) and $d = 2$ ($d + 1 = 3$) carry zero free Weyl curvature and zero propagating transverse-traceless modes \cite{witten1988gravity}.

5. *Lovelock second-order invariant split and zero-extra threshold ($d \le 3$).* For $d \ge 1$, if $d \ge 2$ then $N_{\mathrm{Lov}}^{\mathrm{dyn}}(d + 1) = 1 + N_{\mathrm{Lov}}^{\mathrm{extra}}(d + 1)$; higher-than-Einstein Lovelock Euler invariants vanish if and only if $d \le 3$ ($N_{\mathrm{Lov}}^{\mathrm{extra}}(d + 1) = 0 \iff d \le 3$); and the four-dimensional Gauss–Bonnet critical dimension satisfies $2 \cdot 2 = 4$.

6. *Joint satisfaction of the two chosen selection criteria.* Imposing the two chosen criteria—non-vanishing Weyl curvature ($0 < N_{\mathrm{Weyl}}(d + 1)$, equivalently $0 < n_{\mathrm{TT}}(d)$) together with absence of higher-than-Einstein Lovelock Euler invariants ($N_{\mathrm{Lov}}^{\mathrm{extra}}(d + 1) = 0$)—holds for $d \ge 1$ if and only if $d = 3$:
   $$
     \bigl(0 < N_{\mathrm{Weyl}}(d + 1) \;\wedge\; N_{\mathrm{Lov}}^{\mathrm{extra}}(d + 1) = 0\bigr) \iff d = 3,
   $$
   and equivalently
   $$
     \bigl(0 < n_{\mathrm{TT}}(d) \;\wedge\; N_{\mathrm{Lov}}^{\mathrm{extra}}(d + 1) = 0\bigr) \iff d = 3.
   $$

7. *Complete $d = 1 \dots 9$ ($D = 2 \dots 10$) curvature and Lovelock census.* Across $D = 2, \dots, 10$ ($d = 1, \dots, 9$), the exact counts are $N_{\mathrm{Riem}} = (1, 6, 20, 50, 105, 196, 336, 540, 825)$, $N_{\mathrm{Weyl}}(D \ge 3) = (0, 10, 35, 84, 168, 300, 495, 770)$, $n_{\mathrm{TT}} = (0, 0, 2, 5, 9, 14, 20, 27, 35)$, and $N_{\mathrm{Lov}}^{\mathrm{extra}} = (0, 0, 0, 1, 1, 2, 2, 3, 3)$, with $N_{\mathrm{Ric}}(4) = 10$ at $d = 3$ ($D = 4$).

*Reading.* Item 6 shows that $d = 3$ ($D = 4$) is the only integer $d \ge 1$ satisfying the two chosen input criteria simultaneously: requiring propagating Weyl curvature ($N_{\mathrm{Weyl}}(d + 1) > 0$ \cite{weyl1923}, which excludes $d = 1, 2$ where $D = 3$ gravity is locally flat \cite{witten1988gravity}) gives $d \ge 3$, while requiring no higher-curvature Lovelock Euler invariants beyond the Einstein–Hilbert term ($N_{\mathrm{Lov}}^{\mathrm{extra}}(d + 1) = 0$, which excludes every $d \ge 4$ where the Gauss–Bonnet density $E_4$ becomes dynamical) gives $d \le 3$. Both criteria are chosen physical inputs rather than derivations from the ring axioms; the continuum variational classification of Lovelock tensors and the Chern–Gauss–Bonnet topological theorem are likewise external continuum-level inputs, tracked separately in the Volume IB comparison remark.
