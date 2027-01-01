Each of the seven claims follows directly over the strictly ordered :refterm[commutative ring]{#commutative-ring} $R$ and the natural numbers $\mathbb{N}$ with truncated natural subtraction $(a - b)_+ = \max(a - b, 0)$.

1. *Cleared curvature algebra and trace invertibility.* Expanding the definitions over $R$ yields
   $$
     P_{\mathrm{Ric}}(D_{\mathrm{ring}}) + P_{\mathrm{Weyl}}(D_{\mathrm{ring}})
       = 6 D_{\mathrm{ring}}(D_{\mathrm{ring}} + 1) + D_{\mathrm{ring}}(D_{\mathrm{ring}} + 1)(D_{\mathrm{ring}} + 2)(D_{\mathrm{ring}} - 3)
       = D_{\mathrm{ring}}^2(D_{\mathrm{ring}}^2 - 1) = P_{\mathrm{Riem}}(D_{\mathrm{ring}})
   $$
   and $P_{\mathrm{Weyl}}(D_{\mathrm{ring}}) = (D_{\mathrm{ring}} + 1)(D_{\mathrm{ring}} + 2)\bigl(D_{\mathrm{ring}}(D_{\mathrm{ring}} - 3)\bigr)$ by commutative algebra in $R$. Substituting $D_{\mathrm{ring}} = 2$ gives $T_E(2, R_{\mathrm{scal}}) = (2 - 2) R_{\mathrm{scal}} = 0$, and substituting $D_{\mathrm{ring}} = 3$ gives $P_{\mathrm{Weyl}}(3) = 3 \cdot 4 \cdot 5 \cdot 0 = 0$. When $2 < D_{\mathrm{ring}}$ and $R_{\mathrm{scal}} \neq 0$, the strict order on $R$ implies $2 - D_{\mathrm{ring}} < 0$, hence $2 - D_{\mathrm{ring}} \neq 0$, so $T_E(D_{\mathrm{ring}}, R_{\mathrm{scal}}) = (2 - D_{\mathrm{ring}}) R_{\mathrm{scal}} \neq 0$.

2. *Exact natural divisibility and additive split.* For every $D_{\mathrm{nat}} \in \mathbb{N}$, one of $D_{\mathrm{nat}}$ and $D_{\mathrm{nat}} + 1$ is even, so $2 \mid D_{\mathrm{nat}}(D_{\mathrm{nat}} + 1)$ and $2 N_{\mathrm{Ric}}(D_{\mathrm{nat}}) = D_{\mathrm{nat}}(D_{\mathrm{nat}} + 1)$. Writing $D_{\mathrm{nat}} = 3 + m$ ($m \in \mathbb{N}$), among the three consecutive integers $3 + m, 4 + m, 5 + m$ one is divisible by $3$, and testing parity of $m$ shows that $4 \mid (3 + m)(4 + m)(5 + m) m$; since $\gcd(3, 4) = 1$, $12 \mid D_{\mathrm{nat}}(D_{\mathrm{nat}} + 1)(D_{\mathrm{nat}} + 2)(D_{\mathrm{nat}} - 3)_+$ and $12 N_{\mathrm{Weyl}}(D_{\mathrm{nat}}) = D_{\mathrm{nat}}(D_{\mathrm{nat}} + 1)(D_{\mathrm{nat}} + 2)(D_{\mathrm{nat}} - 3)_+$. Writing $(D_{\mathrm{nat}}^2 - 1)_+ = (m + 2)(m + 4)$ verifies the natural cleared identity $D_{\mathrm{nat}}^2(D_{\mathrm{nat}}^2 - 1)_+ = 6 D_{\mathrm{nat}}(D_{\mathrm{nat}} + 1) + D_{\mathrm{nat}}(D_{\mathrm{nat}} + 1)(D_{\mathrm{nat}} + 2)(D_{\mathrm{nat}} - 3)_+$, which implies $12 \mid D_{\mathrm{nat}}^2(D_{\mathrm{nat}}^2 - 1)_+$, $12 N_{\mathrm{Riem}}(D_{\mathrm{nat}}) = D_{\mathrm{nat}}^2(D_{\mathrm{nat}}^2 - 1)_+$, and $12 N_{\mathrm{Riem}}(D_{\mathrm{nat}}) = 12(N_{\mathrm{Ric}}(D_{\mathrm{nat}}) + N_{\mathrm{Weyl}}(D_{\mathrm{nat}}))$, hence $N_{\mathrm{Riem}}(D_{\mathrm{nat}}) = N_{\mathrm{Ric}}(D_{\mathrm{nat}}) + N_{\mathrm{Weyl}}(D_{\mathrm{nat}})$.

3. *Weyl-to-helicity proportionality lock.* For $d \ge 2$, writing $d = 2 + m$ shows $2 \mid (d + 1)(d - 2)_+$, so $2 n_{\mathrm{TT}}(d) = (d + 1)(d - 2)_+$. Combining this with item 2 at $D_{\mathrm{nat}} = d + 1 \ge 3$ gives
   $$
     12 N_{\mathrm{Weyl}}(d + 1) = (d + 1)(d + 2)(d + 3)(d - 2)_+ = (d + 2)(d + 3)\bigl(2 n_{\mathrm{TT}}(d)\bigr) = 2(d + 2)(d + 3) n_{\mathrm{TT}}(d),
   $$
   and cancelling the factor $2$ yields $6 N_{\mathrm{Weyl}}(d + 1) = (d + 2)(d + 3) n_{\mathrm{TT}}(d)$.

4. *Propagation threshold.* For $d \in \{1, 2\}$, truncated subtraction gives $(d + 1 - 3)_+ = 0$ and $(d - 2)_+ = 0$, so $N_{\mathrm{Weyl}}(d + 1) = 0$ and $n_{\mathrm{TT}}(d) = 0$; contrapositively, either $0 < N_{\mathrm{Weyl}}(d + 1)$ or $0 < n_{\mathrm{TT}}(d)$ forces $d \ge 3$. Conversely, for $d \ge 3$, every factor in $(d + 1)(d + 2)(d + 3)(d - 2)_+$ and in $(d + 1)(d - 2)_+$ is strictly positive, so $12 N_{\mathrm{Weyl}}(d + 1) > 0$ and $2 n_{\mathrm{TT}}(d) > 0$, giving both $N_{\mathrm{Weyl}}(d + 1) > 0$ and $n_{\mathrm{TT}}(d) > 0$.

5. *Lovelock invariant split and zero-extra threshold.* By Euclidean division by $2$ with truncated natural subtraction, for $d \ge 2$ the identity $\lfloor d / 2 \rfloor = 1 + \lfloor (d - 2)_+ / 2 \rfloor$ yields $N_{\mathrm{Lov}}^{\mathrm{dyn}}(d + 1) = 1 + N_{\mathrm{Lov}}^{\mathrm{extra}}(d + 1)$. Likewise, for $d \ge 1$ the equality $\lfloor (d - 2)_+ / 2 \rfloor = 0$ holds if and only if $(d - 2)_+ < 2$, i.e. $d \le 3$ (with $(1 - 2)_+ = 0$ at $d = 1$), and $2 \cdot 2 = 4$ holds by arithmetic.

6. *Joint satisfaction of the two selection criteria.* Combining item 4 ($0 < N_{\mathrm{Weyl}}(d + 1) \iff 3 \le d$ and $0 < n_{\mathrm{TT}}(d) \iff 3 \le d$) with item 5 ($N_{\mathrm{Lov}}^{\mathrm{extra}}(d + 1) = 0 \iff d \le 3$) yields both equivalences with $3 \le d \wedge d \le 3$, i.e. $d = 3$.

7. *Finite census ($d = 1 \dots 9$).* Evaluating the closed-form natural quotients with truncated subtraction for $D = 2, \dots, 10$ ($d = 1, \dots, 9$) confirms every entry of the census tuple together with $N_{\mathrm{Ric}}(4) = 4 \cdot 5 / 2 = 10$.
