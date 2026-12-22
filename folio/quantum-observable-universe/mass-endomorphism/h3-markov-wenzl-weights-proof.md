Three steps, each forced.

**Step 1 — $y_{(1^3)} \equiv 0$ (Temperley–Lieb quotient).** The Jones
polynomial factors through the Temperley–Lieb algebra
$\mathrm{TL}_n(q)$ (Kauffman bracket), which is the quotient of
$\mathrm{H}_n(q)$ annihilating every $V_\lambda$ with more than two
rows. For $n = 3$ the only such partition is $(1^3)$, so the
Jones-normalised Markov trace assigns it weight zero **identically in
$q$**. Step 3 also uses the algebraic identity

$$
  [2]_q^{3} - 2\,[2]_q - [4]_q \;=\; 0,
$$

verified by direct expansion: with $[2]_q = q + q^{-1}$,
$[2]_q^3 = q^3 + 3q + 3q^{-1} + q^{-3}$, so
$[2]_q^3 - 2[2]_q = q^3 + q + q^{-1} + q^{-3} = [4]_q$.

**Step 2 — Markov normalisation.** $\mathrm{tr}_M(\mathbf{1}_3) = 1$
(the identity braid closes to the 3-component unlink, whose Jones
value is exactly the normalising $[2]_q^2$). With
$d_{(3)}, d_{(2,1)}, d_{(1^3)} = 1, 2, 1$ and Step 1:

$$
  y_{(3)}(q) + 2\, y_{(2,1)}(q) \;=\; 1.
$$

**Step 3 — uniqueness from the Borromean closed form.** For
$\beta_{\mathrm{Bor}}$ (writhe $0$, image $\mathrm{id} \in S_3$),
$\chi^{(3)}(\beta_{\mathrm{Bor}}) = 1$ exactly and
$\chi^{(2,1)}(\beta_{\mathrm{Bor}}) = 2 - 3h^4 - h^6$ with
$h = q - q^{-1}$. Substituting Steps 1–2:

$$
  \mathrm{tr}_M(\beta_{\mathrm{Bor}})
  \;=\;
  1 + y_{(2,1)}(q)\,\bigl(\chi^{(2,1)}(\beta_{\mathrm{Bor}}) - 2\bigr)
  \;=\;
  1 - y_{(2,1)}(q)\,\bigl(3h^4 + h^6\bigr).
$$

Comparing with the closed form
$\mathrm{tr}_M(\beta_{\mathrm{Bor}}) = (4 + h^2 - 3h^4 - h^6)/(h^2+4)
= 1 - (3h^4 + h^6)/(h^2 + 4)$, and noting that
$3h^4 + h^6 = h^4\,[3]_q$ is invertible when $h$ and $[3]_q$ are:

$$
  y_{(2,1)}(q) \;=\; \frac{1}{h^2 + 4} \;=\; \frac{1}{[2]_q^{2}}
  \qquad\text{(uniquely, when } h \text{ and } [3]_q \text{ are invertible)}.
$$

The formula itself holds wherever $[2]_q$ is invertible, by the direct computation on
the normal-form basis in the Lean proof; at $q = 1$ it gives $1/4$. The Lean proof also gives uniqueness of the
three weights whenever $[3]_q$ is invertible, without the condition on $h$.

Then Step 2 gives $y_{(3)} = 1 - 2/[2]_q^2 = ([2]_q^2 - 2)/[2]_q^2
= [4]_q / [2]_q^3$ using Step 1's identity.

**Direction of the argument.** Step 3 determines $y_{(2,1)}$ *from* the
Borromean closed form, which already uses the Jones–Temperley–Lieb parameter $z = q^3/(q^2+1)$. The step is
therefore an internal consistency computation at $z = q^3/(q^2+1)$ rather than an independent selection of $z$ over other members of the Ocneanu trace family — reading it as a selection argument would be circular. The independent
characterisation of $z = q^3/(q^2+1)$ is the Temperley–Lieb uniqueness argument
($y_{(1^3)}(z) = 0$ has the unique non-trivial root $z = q^3/(q^2+1)$), whose premise — that the
relevant fibre functor lands in $\mathrm{Rep}(\mathrm{SU}_q(2))$, so that the
trace factors through $\mathrm{TL}_3$ — has two parts. The first is derived:
the fibre has rank two, because the Noetherian vacuum algebra, condition 3(b)
of the [quantum observable universe](#def:quantum-observable-universe), bounds
the rank by two, the volume form excludes rank zero, and two-strand chirality,
condition 5, excludes rank one
(`QOU.QuantumObservableUniverse.fibreRank_eq_two_of_chiral`). The second is
that the fibre braiding is the Kauffman crossing $p + p^{-1}U$ found below, on
which the $q$-antisymmetriser of $\mathrm{H}_3(q)$, $q = p^2$, acts as zero on
$V^{\otimes 3}$. It acts as zero also for the crossing of
[the exclusion remark](#rem:exclusion-forces-convention-d), which satisfies the
same Hecke relation up to the scalar $p$ but has different off-diagonal entries. Over a domain, and
for a fibre free of finite rank, the Kauffman form follows from the coform once
the crossing satisfies a Hecke relation with two eigenvalues: the one that
condition 5 gives the volume form, and $p$ with $p^4 \neq 1$. That relation
remains a premise: it is not one of the axioms.

The reason is a quarter turn. Write $B$ for the crossing of $V$ with itself,
$\varepsilon : V \otimes V \to \mathbf 1$ for the volume form,
$\eta : \mathbf 1 \to V \otimes V$ for the coform, dual to $\varepsilon$ by the
two snake identities ([fundamental object](#def:fundamental-object)), and $U = \eta\varepsilon$
for the cup–cap. Bending one strand of a crossing around with $\eta$ and
$\varepsilon$ gives, by naturality of the braiding, the inverse crossing
$B^{-1}$; bending one strand of the identity gives $U$. So a quadratic relation
$B^2 = aB + b$, written as $B = a + bB^{-1}$, turns into $B^{-1} = bB + aU$, which ties the crossing to the
cup–cap. Now suppose the relation is $(B - p)(B + s^{-1}) = 0$, where
$-s^{-1}$ is the eigenvalue that condition 5 puts on the volume form. Multiplying
the formula for $B^{-1}$ by $B$ gives a linear relation between $B$, $1$ and
$U$, and eliminating $U$ leaves $(1 - p^3 s^{-1})(B + s^{-1}) = 0$. The crossing
is not a scalar, since a scalar crossing would make $V \otimes V$ factor through
$\mathbf 1$, which rank two forbids. So over a domain, where the free
fibre makes the endomorphisms of $V \otimes V$ torsion-free, $s = p^3$
(`QOU.QuantumObservableUniverse.twistScalar_eq_cube`). If also
$p^4 \neq 1$, the linear relation can be solved for $B$:

$$
  B \;=\; p + p^{-1}\,U ,
$$

the Kauffman crossing (`QOU.QuantumObservableUniverse.braiding_eq_kauffman`). With $q = p^2$ the generators of $\mathrm{H}_3(q)$ act
as $pB_i = q + U_i$. Expanding the $q$-antisymmetriser in the $U_i$ and using
$U_i^2 = -[2]_q\,U_i$ and $U_1U_2U_1 = U_1$, every coefficient cancels, so it
acts as zero on $V^{\otimes 3}$
(`QOU.QuantumObservableUniverse.antisymmetriser_eq_zero`). This is what the
trace needs in order to factor through $\mathrm{TL}_3$. Rank two without the
coform would not be enough. The $\mathrm{GL}(1|1)$-type Hecke crossing also acts
on a rank-two fibre, and, with $q$ now its own Hecke parameter, a direct computation, not part of the Lean proof, shows
that its $q$-antisymmetriser has entries such as $1 + q^{-2}$. For
$q^4 \neq 1$ it is therefore non-zero, and by the argument above this crossing
admits no such coform. The semisimple rigid monoidal categories with the fusion rules of
$\mathrm{SL}_N$ are classified in \cite{kazhdanwenzl1993}; the argument here
uses neither that classification nor the fusion rules.
$\square$
