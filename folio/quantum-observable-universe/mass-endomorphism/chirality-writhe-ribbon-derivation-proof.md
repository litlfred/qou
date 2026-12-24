Changing the framing by $w$ full twists multiplies each Wedderburn channel of the Markov trace by a power of $q$. That power is $q^{2w\kappa_\lambda}$, where $\kappa_\lambda$ is the total content of $\lambda$. Each such factor is $1 + w\kappa_\lambda h$ to first order in $h = q - q^{-1}$. Averaging over the channels with the weights the trace gives them turns the first-order term into $w\,h$ times the *average content* $\langle c\rangle_\beta$ of the statement.

**The framed factor.** Work at real $q > 0$, and write the [Markov trace](#thm:jones-markov-trace) on $H_n(q)$ in Wedderburn form, $\mathrm{tr}_M = \sum_{\lambda \vdash n} y_\lambda \chi^\lambda$. Here $\chi^\lambda$ is the irreducible character and $y_\lambda$ is the Young-diagram weight. Changing the framing of the closure by the writhe $w$ inserts $w$ copies of the central full twist $\Delta_n^2$. The ribbon-framed chirality factor of the statement is the ratio of the twisted trace to the untwisted one:

$$
  a^{\mathrm{fr}}_K(\beta) = \frac{\mathrm{tr}_M(\beta\,\Delta_n^{2w})}{\mathrm{tr}_M(\beta)},
$$

which is defined whenever $U := \mathrm{tr}_M(\beta) = \sum_\lambda y_\lambda\chi^\lambda(\beta) \neq 0$. By hypothesis each $y_\lambda$ and each $\chi^\lambda(\beta)$ is regular at $q = 1$, so the hypothesis that $U$ does not vanish at $q = 1$ keeps $U$ away from $0$ on a neighbourhood of $q = 1$.

**Step 1: the twist acts by $q^{2\kappa_\lambda}$ on $V_\lambda$.** Realise $V_\lambda$ in
[Hoefsmit's seminormal form](#prop:hoefsmit-seminormal-form) (it is proved there that the seminormal modules are the irreducible $H_n(q)$-modules), with basis $v_T$ indexed by the
standard tableaux $T$ of shape $\lambda$, and write $c_T(k)$ for the content of the box
holding $k$. The multiplicative Jucys–Murphy elements are $L_1 = 1$ and
$L_{k+1} = \sigma_k L_k \sigma_k$. The claim, proved by induction on $k$, is $L_k v_T = q^{2c_T(k)} v_T$.
For $k = 1$ the entry $1$ sits in the corner box, of content $0$. For the step, fix $T$ and
let $x = c_T(k)$, $y = c_T(k{+}1)$, $\rho = y - x$. If the swap $s_k T$ is not standard,
$\sigma_k$ acts on $v_T$ by $a_{\pm 1}$, that is by $q$ when $\rho = 1$ and by $-q^{-1}$ when
$\rho = -1$, so $L_{k+1} v_T = a_\rho^2 q^{2x} v_T = q^{2(x+\rho)} v_T = q^{2y} v_T$.
Otherwise $\sigma_k$ acts on the span of $v_T, v_{s_k T}$ by the $2 \times 2$ block with
diagonal $a_\rho, a_{-\rho}$ and off-diagonal product $a_\rho a_{-\rho} + 1$, and $L_k$ acts
there by $\mathrm{diag}(q^{2x}, q^{2y})$, the contents of $k$ in $T$ and in $s_k T$. The
conjugate $\sigma_k L_k \sigma_k$ is $\mathrm{diag}(q^{2y}, q^{2x})$ because of one identity,

$$
  a_\rho\,\bigl(q^{2y} - q^{2x}\bigr) = h\, q^{2y},
$$

which is the definition $a_\rho = h/(1 - q^{-2\rho})$ multiplied out. Indeed, the
$(1,1)$ entry of the conjugate is $a_\rho^2 q^{2x} + (a_\rho a_{-\rho} + 1) q^{2y}$, and
$a_\rho q^{2x} + a_{-\rho} q^{2y} = h q^{2y} - a_\rho(q^{2y} - q^{2x}) = 0$ (using
$a_{-\rho} = h - a_\rho$), so it equals $q^{2y}$. The off-diagonal entries carry the same
vanishing factor, and the $(2,2)$ entry is $q^{2x}$ by the same computation.

Next, the full twist is the product of these elements, $\Delta_n^2 = L_1 L_2 \cdots L_n$. This
uses only the braid and far-commutation relations: $L_k$ commutes with $\sigma_1, \dots,
\sigma_{k-2}$, hence with the half twist $\Delta_{k-1}$ on the first $k-1$ strands, and
$\Delta_k^2 = \Delta_{k-1}^2 L_k$ follows. So $\Delta_n^2$ acts on $v_T$ by
$\prod_k q^{2c_T(k)} = q^{2\sum_k c_T(k)}$. As $k$ runs over $1, \dots, n$ the box holding $k$
runs over every box of $\lambda$ exactly once, so $\sum_k c_T(k) = \kappa_\lambda$ for every
$T$. The full twist therefore acts on $V_\lambda$ by the scalar $q^{2\kappa_\lambda}$. For
example, on $H_2$ it is $\sigma_1^2$, acting by $q^2$ on the symmetric channel ($\kappa = 1$)
and by $q^{-2}$ on the alternating one ($\kappa = -1$); on $H_3$ the contents $3, 0, -3$ of
$(3), (2,1), (1^3)$ give $q^6, 1, q^{-6}$.

Since a central element acts on each $V_\lambda$ by a scalar, $\chi^\lambda(\beta\,\Delta_n^{2w}) = q^{2w\kappa_\lambda}\chi^\lambda(\beta)$, and therefore

$$
  a^{\mathrm{fr}}_K(\beta) - 1 \;=\; \frac{1}{U}\sum_\lambda y_\lambda\,\chi^\lambda(\beta)\,\bigl(q^{2w\kappa_\lambda} - 1\bigr).
$$

Each factor is a multiple of $h$, since $q^{2m} - 1 = q^m(q^m - q^{-m}) = h\,q^m[m]_q$ for every integer $m$. Taking $m = w\kappa_\lambda$ gives the closed form stated after the proposition, with no remainder. Steps 2 and 3 separate its first-order part from the rest.

**Step 2: each twist factor to second order, exactly.** Fix an integer $m$ and look at $f_m(q) = q^{2m} - 1 - m\,h$. It vanishes at $q = 1$, and so does its derivative there, $2m - m(1 + 1) = 0$; so $f_m$ is divisible by $(q - 1)^2$. Since $h^2 = (q - 1)^2 (q + 1)^2 / q^2$, the quotient $f_m / h^2$ has no pole at $q = 1$. Concretely, for $m = n \ge 0$,

$$
  q^{2n} - 1 - n\,h = (q^2 - 1)\,q^{-1}\sum_{k < n}\bigl(q^{2k+1} - 1\bigr)
  = (q - 1)^2 (q + 1)\,q^{-1} \sum_{k < n} \sum_{j \le 2k} q^j ,
$$

because each $q^{2k+1} - 1$ is $(q - 1)$ times the geometric sum $\sum_{j \le 2k} q^j$. Writing $G_n(q) = \sum_{k<n}\sum_{j \le 2k} q^j$ and clearing the remaining denominators gives

$$
  (q + 1)^2 (q^{-1} + 1)^2 \bigl(q^{2m} - 1 - m\,h\bigr) = h^2\, r_m(q),
  \qquad r_n(q) = (q^{-1} + 1)^2\, q (q + 1)\, G_n(q),
$$

and the case $m = -n < 0$ is the same identity with $q$ and $q^{-1}$ exchanged (which sends $h$ to $-h$ and fixes $h^2$). Each $r_m$ is a Laurent polynomial, and $G_n(1) = \sum_{k<n}(2k + 1) = n^2$ gives $r_m(1) = 8m^2$. Since $(q + 1)^2(q^{-1} + 1)^2 = (q + q^{-1} + 2)^2$ equals $16$ at $q = 1$, this says $q^{2m} = 1 + m\,h + h^2 \rho_m(q)$ with $\rho_m = r_m/(q + q^{-1} + 2)^2$ regular at $q = 1$ and $\rho_m(1) = m^2/2$.

**Step 3: assembling.** Apply Step 2 with $m = w\kappa_\lambda$ in each of the finitely many channels, multiply by $y_\lambda\chi^\lambda(\beta)$ and sum. With $K = \sum_\lambda y_\lambda\chi^\lambda(\beta)\kappa_\lambda$ and $T = \mathrm{tr}_M(\beta\,\Delta_n^{2w})$ this gives the single identity

$$
  (q + q^{-1} + 2)^2\,\bigl(T - U - w\,h\,K\bigr) = h^2 \sum_\lambda y_\lambda\,\chi^\lambda(\beta)\, r_{w\kappa_\lambda}(q).
$$

Dividing by $(q + q^{-1} + 2)^2\,U$, which is $16\,U(1) \neq 0$ at $q = 1$ and so nonzero near it,

$$
  a^{\mathrm{fr}}_K(\beta) = 1 + w\,h\,\frac{K}{U} + h^2\,\frac{\sum_\lambda y_\lambda\chi^\lambda(\beta)\, r_{w\kappa_\lambda}(q)}{(q + q^{-1} + 2)^2\, U}.
$$

The middle term is $w\,h\,\langle c\rangle_\beta$. The last term is $h^2$ times a ratio of functions regular at $q = 1$ whose denominator does not vanish there, so it is $O(h^2)$. This is the claimed expansion: the first-order coefficient is linear in the writhe and weighted by the average content.

Two consequences can be read off directly. For $w = 0$, for instance an amphichiral closure, the linear term vanishes and $a^{\mathrm{fr}}_K = 1 + O(h^2)$. For a braid whose trace lies entirely in the symmetric channel of $H_2$ ($\kappa = 1$), $\langle c\rangle_\beta = 1$, and the statement's $1 + w h$ holds exactly to first order. ∎

**Remarks (not part of the proof)**

The eigenvalue of Step 1 is the classical statement that the full twist is central in $H_n(q)$
and acts on the Specht module $S^\lambda$ by $q^{2\kappa_\lambda}$ \cite[Ch. 3]{mathas1999}; in a
ribbon category it is the twist of the simple object of type $\lambda$, which is how a change of
framing by $w$ full twists enters \cite{kassel1995}. The
Markov trace in Wedderburn form is Jones's \cite{jones1987}.
