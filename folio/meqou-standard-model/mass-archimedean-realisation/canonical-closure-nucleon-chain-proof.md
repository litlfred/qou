Neighbouring blocks share one strand with the interface letter between them, so
the closure falls apart into its blocks. For the count of meridians, we let the
group act on a vector space in which each meridian moves vectors along a single
line. Generating meridians must then have lines that span the space, and each
new nucleon adds two dimensions.

**Part 1.** Build $W$ by adding one nucleon at a time. The word so far ends on
strand $3k+2$. The interface letter $\sigma_{3k+2}^{\pm 1}$ acts on this strand
and the next one, and the block of nucleon $k+1$ begins on that next strand. So
we split twice along one shared strand, and by the
[shared-strand decomposition](#meqou-foundations:prop:closed-braid-connected-sum) the new closure
is a connected sum of the old one, the closure of a single crossing on two
strands, and $N_{k+1}$. The single crossing closes to the unknot, and a
connected sum with the unknot changes nothing. What remains is a connected sum
of the old closure and $N_{k+1}$. Induction on $k$ gives the chain.

**Part 2.** This is Artin's presentation of the group of a closed braid
\cite{birman1974}. A loop around each strand gives a generator. Carry these
loops through the word: at a crossing one of them passes unchanged, and the
other is conjugated by it. Closing the braid identifies the loop that arrives at
the end of a strand with the loop that starts there.

**Part 3, $2A+1$ meridians are enough.** Look at the last interface letter. The
word $w$ before it acts on the strands $0, \dots, n$, and the letter is
$\sigma_n^{\pm 1}$. No later crossing touches the strands below $n$, so their
loops have returned to $x_0, \dots, x_{n-1}$ when $w$ is over. The crossings of
$w$ do not change the product of its $n+1$ loops, so the loop at place $n$ is
then $x_n$ as well. The interface letter must again leave $x_n$ at place $n$,
since nothing touches that place afterwards. It puts there $x_{n+1}$ or its
conjugate by $x_n$, and so $x_n = x_{n+1}$. Therefore both $w$ and the last block
are closed up by themselves, and the argument can be repeated for $w$. Each of
the $A - 1$ interfaces makes two generators equal, which leaves at most
$3A - (A-1) = 2A+1$. That no further ones are equal follows from the bound below.

**Part 3, fewer are not enough.** The idea of bounding the number of meridians
by sending them to reflections is that of \cite{baader-blair-kjuchukova2021}.
Here we use maps of the form

$$
  r_{v,f}(x) = x + f(x)\,v, \qquad f(v) = 1,
$$

on a vector space $V$ over the field with $11$ elements, where $v$ is a vector
and $f$ a linear form. Such a map fixes the kernel of $f$ and doubles $v$, so it
is invertible. A conjugate of it has the same form.

*The bound.* Suppose the group of a closed braid acts on $V$ so that the
generator of strand $p$ acts as $r_{v_p, f_p}$, and that the vectors $v_p$ span
$V$. Then every meridian $m$ acts as $r_{u,e}$ for some $u$ and $e$, so $mx - x$
is always a multiple of $u$. Let a set $S$ of meridians generate the group, and
let $U$ be the span of their vectors $u$. Then $gx - x \in U$ for every $g$ in
the group and every $x \in V$: this holds for the elements of $S$, and it passes
to products and inverses because
$abx - x = (a(bx) - bx) + (bx - x)$. For the generator of strand $p$ and
$x = v_p$ it says $v_p \in U$. So $U = V$, and $S$ has at least $\dim V$
elements.

*One block.* For a block on three strands take $V$ of dimension $3$, with

$$
  v_0 = (1,0,0),\quad v_1 = (1,1,0),\quad v_2 = (1,0,1),\qquad f_0 = (1,0,0),
$$

and the forms $f_1, f_2$ in the following table, written by their coefficients.

| block | $f_1$ | $f_2$ |
|---|---|---|
| proton, $\sigma$ branch | $(7,5,4)$ | $(10,1,2)$ |
| neutron, $\sigma$ branch | $(2,10,6)$ | $(10,9,2)$ |
| neutron, $\sigma^{-1}$ branch | $(4,8,6)$ | $(9,4,3)$ |

A crossing replaces one of its two maps by its conjugate by the other, or by the
inverse of the other. Going through the eleven letters of the block, one finds
each time that the three maps at the end are the three maps at the start. This
is a finite calculation with residues modulo $11$. So the maps satisfy the
relations of the closed block, and the group of $N_k$ acts on $V$. The three
vectors $v_0, v_1, v_2$ are independent.

*Joining a block.* Let the word so far act on $V$ with vectors that span $V$,
and let its last strand act as $r_{v,f}$. Put $V' = V \oplus K^2$, where $K$ is
the field, and let the old group act trivially on $K^2$. The three-dimensional
space of the new block embeds in $V'$ by sending $v_0$ to $v$ and the last two
coordinates to $K^2$. Its forms extend to $V'$ by first applying $f$ on $V$. Then
the first strand of the new block acts on $V'$ exactly as the last strand of the
old word does. Two equal maps are not changed by a crossing between them, so the
interface letter holds with either sign, and all relations of the joined word
hold. The new vectors, together with those of $V$, span $V'$. So the dimension
grows by two with each nucleon.

Starting with one block, of dimension $3$, and joining $A - 1$ more gives an
action in dimension $3 + 2(A-1) = 2A + 1$ whose vectors span. By the bound, at
least $2A+1$ meridians are needed. $\square$
