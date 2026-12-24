---
doc_id: arxiv-1706.08520v1
doc_title: "Typeset in JHEP format IPMU17-0083"
section_id: sec-034-63-hilbert-series-for-spinning-particles
section_title: "Hilbert series for spinning particles"
section_number: 6.3
pages: 64-67
source_pdf: 1706.08520v1.pdf
source_sha256: e54cd4b54826eea8
toc_source: outline
---
Consider ann-point amplitude involving particles with spin. As discussed in section 2—
see eq. (2.15)—the amplitude can be decomposed into a ﬁnite number of tensor structures
(which depend on the polarization tensors) multiplying scalar functions of the Mandelstam
invariants. In this helicity amplitude decomposition [54] there is a tensor structure for each
independent helicity conﬁguration.37
In this section we explore how the Hilbert series reﬂects this amplitude decomposition.
Recently, [32] developed a general procedure for counting these tensor structures. We will
show how the Hilbert series also computes this number, as well as provides information
about the underlying algebra, in connection with section 5.4.4. The authors of [32] obtain
their results primarily in the language of decomposing conformal correlation functions (the
correspondence is between CFTd−1 and QFTd [10, 26–28, 32]); to aid in accessibility, in
appendix F we re-derive the results of [32] from the scattering viewpoint.
We ask what operators belong to the operator basisK for a ﬁxed numbern of ﬁelds
Φ1,..., Φn (possibly with spin, possibly identical,etc.) and arbitrary numbers of deriva-
tives. Let HG
spin(t) be the Hilbert series for this set, i.e. HG
spin(t) = ∑
kcktk where ck
37For our purposes, the word “helicity” refers to the spin states under the relevant little group,SO(d− 1)
for massive particles orSO(d− 2) for massless particles.
– 62 –
is the number of independent operators schematically of the formΦ1··· Φn∂k. As usual,
G = (S)O(d)× Σ, Σ⊆ Sn, is the symmetry group we impose invariance under. Further,
let HG
scalar(t) denote the Hilbert series corresponding ton scalar ﬁelds.
The number of tensor structures is read oﬀ by taking the ratio of spin to scalar Hilbert
series and sendingt→ 1:
# tensor structures= lim
t→1
HG
spin(t)
HG
scalar(t) (6.24)
This formula follows from the notion—discussed in sec. 5.4.4—that the appropriate algebra
when spin is involved is ﬁnitely generated over the algebra for scalars.
Table2liststheHilbertseriesfor n = 4gaugeﬁeldsind = 4, 5dimensions, whileTable3
does the same forn = 5 gauge ﬁelds. In these tables we arranged the denominators of the
Hilbert series to be equal to the denominators of the corresponding scalar Hilbert series.
In every case, the number of tensor structures agrees precisely with [32] (the corresponding
problem in CFTd−1 is for conserved currents).
As an example, taken = 4 identical photons ind = 4. The Hilbert series is38
HSO(4)×S4
F 4 (t) = 3 + 5t2 +t4− 2t6
(1−t4)(1−t6) . (6.25)
Thed = 4 Hilbert series forn = 4 identical scalars is1/(1−t4)(1−t6). Hence, the number
of SO(4) tensor structures forn = 4 identical gauge ﬁelds is equal to 7,
(
3 + 5t2 +t4− 2t6)⏐⏐
t→1 = 7
Note that the Hilbert series contains a negative sign in the numerator; in particular, it is
impossible to bring eq. (6.25) to a form like eq. (5.33) with a numerator of strictly positive
terms. This implies the underlying algebra isnot Cohen-Macaulay.
As a second example, theO(4)×S5 Hilbert series forn = 5 identical gauge ﬁelds is
shown in table 3. The number of terms in the numerator is
(
O(4), n= 5 gauge numerator
)⏐⏐
t→1 = 192
The O(4) Hilbert series forn = 5 identical scalars is given in Table 1; in particular, the
numerator indicates there are 6 secondary invariants. Therefore, the number of tensor
structures is equal to192/6 = 32 = 25.
The number of tensor structures is simply the number of independent helicity am-
plitudes. Intuitively, when setting up a scattering experiment one picks a helicity state
for each external particle; therefore, the number of independent helicity conﬁgurations is
bounded byN (n)
h,max≡∏n
i=1hi, wherehi is the number of possible helicity states for the
ith particle. Symmetry may relate conﬁgurations and reduce this number, as long as the
symmetry operation preserves the kinematics of the scattering conﬁguration.
38In terms of chiral ﬁeldsFL,R—special to 4d—we haveHF 4
L
= HF 4
R
= (1 +t2−t6)/[(1−t4)(1−t6)],
HF 3
LFR =HFLF 3
R
=t2/[(1−t4)(1−t6)], andHF 2
LF 2
R
= 1/[(1−t2)(1−t4)].
– 63 –
Hilbert series forn = 5 gauge ﬁelds ind = 4, 5
G G Numerator G # tensor
SO(4) 32(1 + 5 t2− 4t4) 32
O(4) 16(1 + 5 t2− 4t4) 32
SO(5) 22 + 95 t + 145t2 + 65t3− 35t4− 39t5− 10t6 243
O(5) 22 + 145 t2− 35t4− 10t6 122
SO(4)×S5 2
(
2t4 + 7t6 + 17t8 + 28t10 + 35t12 + 42t14 + 39t16 + 28t18 32
+18t20 + 4t22− 7t24− 8t26− 7t28− 7t30−t32 + 2t34)
O(4)×S5 2t4 + 7t6 + 17t8 + 28t10 + 35t12 + 42t14 + 39t16 + 28t18 32
+18t20 + 4t22− 7t24− 8t26− 7t28− 7t30−t32 + 2t34
SO(5)×S5 t + 5t3 + 4t4 + 16t5 + 16t6 + 30t7 + 36t8 + 51t9 + 63t10 + 73t11 243
+89t12 + 92t13 + 110t14 + 103t15 + 117t16 + 103t17 + 108t18
+91t19 + 88t20 + 71t21 + 59t22 + 49t23 + 32t24 + 27t25 + 13t26
+12t27 + 2t28 + 3t29− 3t30− 2t32−t33
O(5)×S5 4t4 + 16t6 + 36t8 + 63t10 + 89t12 + 110t14 + 117t16 + 108t18 122
+88t20 + 59t22 + 32t24 + 13t26 + 2t28− 3t30− 2t32
T able 3. Same as Table 2, but forn = 5 gauge ﬁelds. The denominators of the Hilbert series are
(1−t2)5 for distinguishable ﬁelds and(1−t4)(1−t6)(1−t8)(1−t10)(1−t12) for identical. The
corresponding HG
scalar have numerators given bySO(4) : 1 +q4; O(4), (S)O(5) : 1; (S)O(4)×S5 :
table 1;(S)O(5)×S5 : exercise for the reader. For the tensor structures, we point out that32 = 25,
243 = 35, and 122 = (35 + 1)/2 (see text).
An explicit counting of the independent helicity amplitudes is straightforward to obtain
by using momentum conservation and Lorentz transformations to ﬁx a scattering conﬁg-
uration [32]—see appendix F where we re-derive the results of [32]. If our interest is in
low-dimensional ﬁeld theories, then the most applicable result is the intuitive one:
If n>d> 4 : # tensor structures=N (n)
h,max =
n∏
i=1
hi. (6.26)
The reason every helicity conﬁguration is independent in this case is because we exhaust
all of the symmetry by rotating the momenta into some conﬁguration. Whenn = d >4,
parity can still act on the polarization tensors, and this will leave us withN (n)
h,max/2 or
(N (n)
h,max + 1)/2, for N (n)
h,max even or odd, independent tensor structures inO(d). These
results and the other cases are explained in appendix F.
– 64 –
10 20 30 40 50 60 70 80
1022
1020
1018
1016
1014
1012
1010
108
106
104
102
1
Grading dimension H f=@1D, ¶=@1D L
No. of operators
Figure 2. Growth of the number of independent scalar operators with grading dimension ([φ] = 1
and [∂] = 1) in the EFT of a real scalar ﬁeld, up to dimension 80. Red curves are when spacetime
rank conditions (Gram conditions) are not enforced, which is equivalent to considering spacetime
dimensiond≫ 1; green and blue curves include these rank conditions ind = 2 dimensions, with and
without parity (O(2) andSO(2)) imposed on the operator basis, respectively. The solid curves are
after imposing both EOM and IBP redundancy; the dashed curves are after only imposing EOM;
the dotted curves are without EOM and IBP imposed.
