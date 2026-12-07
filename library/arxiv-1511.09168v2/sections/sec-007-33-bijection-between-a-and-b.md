---
doc_id: arxiv-1511.09168v2
doc_title: "MULTISPECIES TOTALLY ASYMMETRIC ZERO RANGE PROCESS"
section_id: sec-007-33-bijection-between-a-and-b
section_title: "Bijection between A and B"
section_number: 3.3
pages: 8-9
source_pdf: arxiv-1511.09168v2.pdf
source_sha256: 9523f56c49eba4c7
toc_source: outline
---
(
x, (i, a, k)
)
∈A . It implies 1 ≤ k≤ xa
i+1− xa−1
i ,
hence xa−1
i < x a
i+1 holds. Suppose that xb−1
i < x b
i+1 holds for a≤ b≤ c until it ceases to do so at
b = c + 1, namely xc
i≥ xc+1
i+1 . Due to the convention xn+1
i = 0, such c∈ [a, n] exists uniquely. We
deﬁne the map T by
T :A→B ;
(
x, (i, a, k)
)
↦→
(
(i, c, l), y
)
,
y = (yb
j ), y b
j = xb
j except ( yb
i , yb
i+1) =
{
(xb
i + xb
i+1− xb−1
i , xb−1
i ) if b∈ [a + 1, c],
(xa
i + k, xa
i+1− k) if b = a,
l =
{
k if c = a,
xc
i+1− xc−1
i if c > a.
(3.8)
When c = a, the case b∈ [a + 1, c] can just be omitted. It is easy to see TA⊆B . In fact from
(3.7) and (3.8) it suﬃces to check yb
i≥ 0 (b∈ [a + 1, c]), ya
i+1≥ 0 and 1 ≤ l≤ yc
i− yc+1
i+1 . They all
follow from the deﬁnition straightforwardly.
Similarly pick any
(
(i, a, k), x
)
∈B . It implies 1 ≤ k≤ xa
i− xa+1
i+1 hence xa
i > x a+1
i+1 holds.
Suppose that xb
i > x b+1
i+1 holds for d ≤ b ≤ a until it ceases to do so at b = d− 1, namely
xd−1
i ≤ xd
i+1. Due to the convention x0
i = 0, such d∈ [1, a] exists uniquely. We deﬁne the map S
by
S :B→A ;
(
(i, a, k), x
)
↦→
(
y, (i, d, m)
)
,
y = (yb
j ), y b
j = xb
j except ( yb
i , yb
i+1) =
{
(xa
i− k, xa
i+1 + k) b = a,
(xb+1
i+1 , xb
i + xb
i+1− xb+1
i+1 ) b∈ [d, a− 1],
m =
{
k if d = a,
xd
i− xd+1
i+1 if d < a.
(3.9)
When d = a, the case b∈ [d, a− 1] can just be omitted. Again SB⊆A is easily seen.
MULTISPECIES TAZRP I 9
Focusing on the i-th and the ( i + 1)-th columns of the tableaux x and y, we set ( αb, βb) =
(xb
i , xb
i+1) for simplicity. Then their nontrivial changes in (3.8) and (3.9) look as follows:
xb
i xb
i+1
αc+1 βc+1
αc βc
...
αa+1 βa+1
αa βa
αa−1 βa−1
≥
<
<
<
<
(i)
T
↦−→
yb
i yb
i+1
αc+1 βc+1
∗ αc−1
...
∗ αa
∗ βa−k
αa−1 βa−1
(ii)
xb
i xb
i+1
αa+1 βa+1
αa βa
αa−1 βa−1
...
αd βd
αd−1 βd−1
>
>
>
>
≤
(iii)
S
↦−→
yb
i yb
i+1
αa+1 βa+1
αa−k ∗
βa ∗
...
βd+1 ∗
αd−1 βd−1
(iv) (3.10)
Here∗ signiﬁes the integers so chosen that the sum is conserved in each ro w. It implies that the
dots in the diagram like (3.5) always move horizontally to the left (resp . right) neighbor slot by T
(resp. S).
Proposition 3.4. T and S are bijections satisfying T S = id B and ST = id A.
Proof. Thanks to Lemma 3.3 it suﬃces to prove ST = id A. Let T :
(
x, (i, a, k)
)
↦→
(
(i, c, l), y
)
.
The right hand side is depicted in (ii) of (3.10) and we have already seen that it belongs to B after
(3.8). First we show that (ii) satisﬁes the inequalities in (iii) (a,d)→(c,a). In fact the bottom one
βa− k≥ αa−1, for example, follows from the condition ( i, a, k)∈A x (3.6). The rest are similar.
Now we can inscribe the same numbers as (ii) into (iii) (a,d)→(c,a). Then the rule (iii) ↦→(iv)
reproduces x. Second we check that m given in (3.9) returns to the original value k when applied
to (ii). For d = a this is obvious. For d < a we have m = (bottom∗ in (ii))−αa = (αa +k)−αa = k
as desired. Thus ST reproduces ( i, a, k) as well as x. □
Example 3.5. For x and ( i, a, k)∈A x in Example 3.2, the image of
(
x, (i, a, k)
)
under T reads
(
x, (1, 1, 1)
)
↦→
(
(1, 1, 1),


0 0 1
2 1 0
2 0 2
2 0 4


)
,
(
x, (2, 1, 1)
)
↦→
(
(2, 2, 1),


0 0 1
2 1 0
2 1 1
1 2 3


)
,
(
x, (2, 1, 2)
)
↦→
(
(2, 2, 1),


0 0 1
2 1 0
2 1 1
1 3 2


)
,
(
x, (2, 1, 3)
)
↦→
(
(2, 2, 1),


0 0 1
2 1 0
2 1 1
1 4 1


)
,
(
x, (2, 1, 4)
)
↦→
(
(2, 2, 1),


0 0 1
2 1 0
2 1 1
1 5 0


)
,
(
x, (2, 2, 1)
)
↦→
(
(2, 2, 1),


0 0 1
2 1 0
2 1 1
1 1 4


)
,
(
x, (3, 1, 1)
)
↦→
(
(3, 1, 1),


0 0 1
2 1 0
2 0 2
0 1 5


)
.
Reversing these arrows provides examples of the image under S.
