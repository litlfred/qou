---
doc_id: arxiv-1602.00764v1
doc_title: "INHOMOGENEOUS GENERALIZATION OF MULTISPECIES TOTALLY ASYMMETRIC ZERO RANGE PROCESS"
section_id: sec-006-41-combinatorial-formula
section_title: "Combinatorial formula"
section_number: 4.1
pages: 10-14
source_pdf: arxiv-1602.00764v1.pdf
source_sha256: 861a472e1d7c54fe
toc_source: outline
---
a basic sector S(m) of the n-iTAZRP in the periodic chain ZL, deﬁne ℓ1, . . . , ℓn by
ℓa = m1 + m2 + · · · + ma (4.1)
so that 1 ≤ ℓ1 < ℓ 2 < · · · < ℓ n. Associated with the data we introduce the ﬁnite sets
B(m) = Bℓn ⊗ · · · ⊗ Bℓ1 = {x = xn ⊗ · · · ⊗ x1 | xa = (xa
1, . . . , xa
L) ∈ Bℓa},
Bℓ = {(x1, . . . , xL) ∈ (Z≥0)L | x1 + · · · + xL = ℓ},
(4.2)
where ⊗ may just be regarded as the direct product of sets. Elements in B(m) were called multiline
states in [16] in analogy with [8]. The B(m) is endowed with the structure of a crystal [11] of the
the quantum aﬃne algebra Uq( ˆslL) [6, 10], although this aspects will not be used in the sequel.
Our main task, which will be detailed in the next subsection, is to formu late a projection π and a
weight function W
π : B(m) → S(m), W : B(m) → {wp1
1 · · · wpn
n | p1, . . . , pn ∈ Z≥0} (4.3)
such that the following formula holds:
Theorem 4.1. The steady state probability in Theorem 3.1 in the sector S(m) is expressed as
P(σ ) =
∑
x∈π−1(σ )
W (x),
or equivalently, the steady state is constructed as
|PL(m)⟩ =
∑
x∈B(m)
W (x)|π(x)⟩.
The proof will be given after Remark 4.2.
5 The convention of labeling the particle species here is oppo site from [16] causing many changes.
INHOMOGENEOUS TAZRP 11
4.2. Construction of the maps π and W . The map π has been constructed in [16, Sec.4]. Let
us recall it in the form adapted to the present convention. The weig ht function W , which is new,
will also be determined in the course of it. Our construction is recurs ive with respect to n.
Let a ∈ [2, n]. Associated with any xa ∈ Bℓa we introduce the maps 6
Φ xa :S(m1, . . . , ma−1) → S(m1, . . . , ma),
̟xa :S(m1, . . . , ma−1) → {wp1
1 · · · wpa
a | p1, . . . , pa ∈ Z≥0}. (4.4)
Note that S(m1, . . . , ma−1) and S(m1, . . . , ma) are the sets of conﬁgurations of ( a − 1)-iTAZRP
and a-iTAZRP in the basic sectors. The map Φ xa called TAZRP embedding rule in [16] and ̟xa
are deﬁned through Step 0 – Step 3 in the sequel.
Step 0. Draw the ( a − 1)-iTAZRP conﬁguration σ above and the xa ∈ Bℓa below in the two-row
diagram as the following example for L = 7 , a = 4 , ℓa = 9 , x4 = (0 , 2, 1, 2, 0, 1, 3) ∈ B9 and the
3-iTAZRP state σ = (∅, 13, 2, 3, ∅, 12, 11) in multiset representation 7.
3-iTAZRP state σ
x4
3
1 2 3 2
1
1
1
•
• • •
• • •••
The element xa ∈ Bℓa is depicted as a dot pattern. The positions of the dots and the part icles
(numbers in the top row) within a box do not matter. Each dot is either colored or uncolored.
Initially they are all uncolored.
Step 1. Do the pairing procedures (1) , (2), . . . ,(a−1) in this order, where ( b) is to connect the
species b particles upstairs to partner dots downstairs according to ( b − i) and ( b − ii) below, where
“W”(west) and “left” are meant in the periodic sense, namely, W or le ft to the leftmost column is
the rightmost one.
(b − i) Pick any species b particle8 and draw a line from it to its SW neighbor box via the left
adjacent box9. If there are uncolored dots in the SW neighbor box, any one of the m can be
chosen as the partner. If uncolored dots are absent there, the line should further proceed
to the left until it ﬁrst encounters an uncolored dot. If there are more than one uncolored
dots in the same box, any one of them can be made the partner. Tre at the so captured
partner dot as colored onward. The line connecting b and its partner shall be called an
H-line with color b.
(b − ii) Repeat ( b − i) for all the remaining species b particles upstairs.
Step 2. Regard the colored dots captured by color b H -lines as species b particles for b ∈ [1, a−1].
Regard yet uncolored dots as species a particles. Then the bottom line gives the a-iTAZRP
conﬁguration Φ xa(σ ).
Step 3. From the diagram obtained by completing Step 1, ̟xa(σ ) is determined as
̟xa(σ ) = w−1
a η1η2 · · ·ηL, η i =
{
wa if col i = ∅,
wmin(coli) otherwise, (4.5)
where col i (i ∈ ZL) is the set of colors of the H-lines that cross the border of the i-th and the
(i + 1)-th boxes in the bottom row horizontally.
6The notation Φ xa is slightly incomplete in that the a-dependence becomes invisible when xa is written gen-
erally as y for example. However we prefer it for simplicity. A proper al ternative is to formulate it as a map
S(m1, . . . , ma− 1) × Bℓa − →S(m1, . . . , ma). A similar caution applies to ̟xa .
7 This is an abbreviation of ( ∅, {1, 3}, {2}, {3}, ∅, {1, 2}, {1, 1}) as in Example 2.1.
8The arbitrariness of the choice does not spoil the well-deﬁn edness. See Remark 4.2 (i).
9Hence every line starts from a particle with the shape ⌈ rather than ⌋.
12 ATSUO KUNIBA, SHOUYA MARUYAMA, AND MASATO OKADO
In our ongoing example, doing (1) to the previous diagram leads to
3
1 2 3 2
1
1
1
•
• • •
• • •••
... ...
Doing (2) to this diagram leads to
3
1 2 3 2
1
1
1
•
• • •
• • •••
... ...
One of the color 2 H-line is making extra 90 ◦ turns just before capturing the partner dot rather
than going straight. This is just by the presentational reason to a void the intersection of H-lines
and has no signiﬁcance. Doing (3) similarly to this diagram leads to
3
1 2 3 2
1
1
1
•
• • •
• • •••
... ...... ...
Step 1 is completed. In the next diagram we display the 4-iTAZRP state Φ xa(σ ) obtained as the
result of Step 2 together with the quantities ηi’s in (4.5).
3
1 2 3 2
1
1
1
•
• • •
• • •••
... ...... ...
Φ x4 (σ ) ∅ 23 2 11 ∅ 1 134✻
η1=w4
✻
η2=w3
✻
η3=w2
✻
η4=w1
✻
η5=w1
✻
η6=w4
✻
η7=w1
In this way we obtain the 4-iTAZRP conﬁguration Φ x4(σ ) = ( ∅, 23, 2, 11, ∅, 1, 134) in multiset
representation and ̟x4(σ ) = w3
1w2w3w4.
Having formulated the maps (4.4), we can now deﬁne π and W in (4.3) as
π(xn ⊗ · · · ⊗ x1) = σ n, W (xn ⊗ · · · ⊗ x1) =
n∏
a=2
̟xa(σ a−1). (4.6)
Here σ a is the a-iTAZRP conﬁguration in the basic sector S(m1, . . . , ma) constructed as
σ a = Φ xa(σ a−1) = Φ xa ◦ Φ xa−1 ◦ · · · ◦ Φ x2(x1) ( a ∈ [2, n]) (4.7)
by identifying x1 = ( x1
1, . . . , x1
L) ∈ Bℓ1=m1 with the 1-iTAZRP conﬁguration ( x1
1, . . . , x1
L) in mul-
tiplicity representation, or equivalently (1 x1
1, . . . ,1x1
L) in multiset representation. It is in the basic
sector S(m1). In particular when n = 1 we understand these deﬁnitions as π(x1) = σ 1 = x1 and
W (x1) = 1.
Remark 4.2.
(i) Step 1 is a part of the algorithm for the combinatorial R for Uq( ˆslL) known as the NY-rule
[20, Rule 3.11]. In ( b − i) and ( b − ii), the H-lines depend on the order of choosing species
b particles from σ . However the resulting Φ xa(σ ) and ̟xa(σ ) are independent of it due
to [20, Prop.3.20].
INHOMOGENEOUS TAZRP 13
(ii) In (4.5), η1 · · · ηL is always divisible by wa. To see this, notice that there remains exactly
ma ≥ 1 uncolored dots after Step 1 because the numbers of the particles upstairs is ℓa−1
and the dots downstairs is ℓa = ℓa−1 + ma. Thus there is at least one box in the bottom
row containing at least one uncolored dot. The left border of such a box must not be
crossed by an H-line as it contradicts the rule under which they are drawn. Thus the
factor ηi assigned to this border is wa. In the above example, η6 is it. (There can be more
than one such ηi in general.)
We have completed the description of the maps π and W . The nested construction (4.7) based
on the combinatorial R resembles the combinatorial Bethe ansatz [13]. However it is not kn own
to us if W has a natural interpretation in crystal theory like energy [20].
Proof of Theorem 4.1 . The claim is actually the combinatorial interpretation of the matrix
product formula in Theorem 3.1. We explain it along the factor A(a)
µ(a−1)
i ,µ(a)
i
in (3.5). For simplicity
write it as A(a)
(µ1,...,µa−1),(α1,...,αa) and consider its summand involving Kr with r ∈ [1, a − 1] given
in (3.1):
wrδ 0, ......, 0
αr+1,...,αaP+(µ)(
r−1
/bracehtipdownleft /bracehtipupright/bracehtipupleft /bracehtipdownright
k ⊗ · · · ⊗ k ⊗d ⊗
a−1−r
/bracehtipdownleft /bracehtipupright/bracehtipupleft /bracehtipdownright
1 ⊗ · · · ⊗ 1)P−(α), (4.8)
P+(µ) = ( a+)µ1
⊗ · · · ⊗ (a+)µa−1
, P −(α) = ( a−)α1
⊗ · · · ⊗ (a−)αr
⊗
a−1−r
/bracehtipdownleft /bracehtipupright/bracehtipupleft /bracehtipdownright
1 ⊗ · · · ⊗ 1,
where we have taken the condition αr+1 = · · · = αa = 0 in P−(α) into account. The operator (4.8)
acts on the vectors of the form |s1⟩ ⊗ · · · ⊗ |sa−1⟩ ∈ F ⊗a−1. We interpret it as the local situation
in the two-row diagram obtained by Step 1 in which there are sb H-lines with color b coming into
the i-th bottom box from the left or from the above as follows 10:
1..
1
/bracehtipdownleft/bracehtipupright/bracehtipupleft/bracehtipdownrightµ1
...
a−1..
a−1
/bracehtipdownleft/bracehtipupright/bracehtipupleft/bracehtipdownrightµa−1
✛
✛
• ✛ 1..
• ✛ 1α1
...
.......
• ✛ r..
• ✛ rαr
✛ r◦✛ r◦
}
≥ 1
.......
/bracehtipdownleft /bracehtipupright/bracehtipupleft /bracehtipdownright
P+(µ)
..
..✛ a−1
✻
ηi−1 = wr
{
{
/bracehtipdownleft/bracehtipupright/bracehtipupleft/bracehtipdownright
#{color b H -lines} = sb
(b ∈ [1, a − 1])
The a+ and a− at the b-th tensor component of P+(µ) and P−(α) work as the emission and
absorption of H-lines of color b, respectively. On the other hand k compels the complete absorption
allowing no H-lines to penetrate the left border while d = 1 − k demands at least one H-line with
color r does penetrate leading to ηi−1 = wr as marked by ◦ in the above diagram. The term
involving waKa similarly selects the situation in which all the H-lines are absorbed and assigns it
with the factor ηi−1 = wa. □
10Possible incoming H-lines originating from the NW neighbor box have not been dra wn here for simplicity but
are included in the argument.
14 ATSUO KUNIBA, SHOUYA MARUYAMA, AND MASATO OKADO
Example 4.3. Let us consider 4-iTAZRP on the length L = 4 chain and the conﬁguration σ =
(3, 14, ∅, 22) in multiset representation. It is in the basic sector S(1, 2, 1, 1). The steady state
probability is given by P(σ ) = w2
2w2
3w2
4(w1w2w4 + w2w3w4 + w1w3w4 + w1w2w3). The relevant set
(4.2) is B(m) = B5 ⊗ B4 ⊗ B3 ⊗ B1. We have π−1(σ ) = {y1, y2, y3, y4}, where yj ∈ B(m) reads
y1 = (1, 2, 0, 2) ⊗ (2, 1, 1, 0) ⊗ (1, 2, 0, 0) ⊗ (0, 1, 0, 0),
y2 = (1, 2, 0, 2) ⊗ (2, 1, 1, 0) ⊗ (0, 2, 0, 1) ⊗ (1, 0, 0, 0),
y3 = (1, 2, 0, 2) ⊗ (2, 1, 1, 0) ⊗ (0, 2, 0, 1) ⊗ (0, 1, 0, 0),
y4 = (1, 2, 0, 2) ⊗ (2, 1, 0, 1) ⊗ (1, 2, 0, 0) ⊗ (0, 1, 0, 0).
Then the data (4.5), (4.6) and (4.7) are determined as follows.
y y1 y2 y3 y4
σ 1 (∅, 1, ∅, ∅) (1 , ∅, ∅, ∅) ( ∅, 1, ∅, ∅) ( ∅, 1, ∅, ∅)
σ 2 (1, 22, ∅, ∅) ( ∅, 22, ∅, 1) ( ∅, 22, ∅, 1) (1 , 22, ∅, ∅)
σ 3 (22, 3, 1, ∅) (22 , 3, 1, ∅) (22 , 3, 1, ∅) (22 , 3, ∅, 1)
̟y2(σ 1) w3
2 w3
2 w1w2
2 w3
2
̟y3(σ 2) w1w2
3 w3
3 w3
3 w3
3
̟y4(σ 3) w3
4 w3
4 w3
4 w1w2
4
W (y) w1w3
2w2
3w3
4 w3
2w3
3w3
4 w1w2
2w3
3w3
4 w1w3
2w3
3w2
4
Thus P(σ ) = W (y1) + W (y2) + W (y3) + W (y4) indeed holds.
