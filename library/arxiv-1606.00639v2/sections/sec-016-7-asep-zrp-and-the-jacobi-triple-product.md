---
doc_id: arxiv-1606.00639v2
doc_title: "Product blocking measures and a particle system proof of the Jacobi triple product Márton Balázs∗ Ross Bowen †"
section_id: sec-016-7-asep-zrp-and-the-jacobi-triple-product
section_title: "ASEP, ZRP, and the Jacobi triple product"
section_number: 7
pages: 14-18
source_pdf: arxiv-1606.00639v2.pdf
source_sha256: 2797fddb31cd1d60
toc_source: outline
doc_brief: "Product blocking measures and a particle system proof of the Jacobi triple product Márton Balázs∗ Ross Bowen † — We review product form blocking measures in the general fram ework of nearest neighbor"
---
In this section we assume the setup of Section 5 for the state s pace Ω and the model
ω(t). Recall the deﬁnition (5.3), and notice that for a ∈ H n and due to ηmax − ηmin =
1 − 0 = 1 (these now play the role of ωmin and ωmax in the ASEP η(t)), (6.4) allows
to ﬁne tune N (a) in steps of 1 by simply shifting the conﬁguration. Also, for the same
reason, Corollaries 6.2 and 6.3 allow recursions of the dist ribution of N (η) w.r.t. µc
and of νn in steps of 1. This would not work in cases with ηmax − ηmin > 1.
Proof of Lemma 5.1. Pick z ∈ Ω as described in Section 5. From Np(z) < ∞ it
follows that Ln(z) has a rightmost hole, on the right of which all sites are occu pied
by a particle. In other words, both Np
(
Ln(z)
)
and Nh
(
Ln(z)
)
are ﬁnite, and we can
write
N
(
Ln(z)
)
= N
(
τ r0(z)− 1Ln(z)
)
+ r0(z) − 1 =
0∑
i=−∞
zi + n − Np(z) = n
by (6.4) and by construction of Ln. This shows Ln(z) ∈ H n.
Next pick any a ∈ H n. Not only a has a leftmost particle, but it also has a
rightmost hole which shows
(
U(a)
)
i ⁄= 0 for only a ﬁnite number of indices i ≤ 0, in
other words Np
(
U(a)
)
< ∞ and U(a) ∈ Ω.
Finally, (U ◦Ln)(z) = z for all z ∈ Ω follows from the deﬁnition, while ( Ln ◦U )(a) =
a for all a ∈ H n comes from the fact that τ changes N (a) by one and, given inter-
particle distances for ( Ln ◦ U )(a), the choice r0
(
U(a)
)
= n − Np
(
U(a)
)
+ 1 is the
only one among possible translations that results in N
(
(Ln ◦ U )(a)
)
= n and thus
(Ln ◦ U )(a) ∈ H n.
14
We now fully restrict our attention to the case of the rate 1 ZR P of Section 4.3 for
ω(t), or equivalently ASEP for η(t) = Ln(ω(t)). The stationary blocking measures will
be denoted by µ for ZRP on Ω (no constant c here since the θi’s are ﬁxed by (5.1)),
and by πc on H and ν n on H n for ASEP. The proof of Theorem 3.5 will follow from
the ergodic decomposition of πc into its components ν n, which we can fully work out
due to ηmax = 1 and ηmin = 0 in H. Then µ and πc can be compared via the functions
Ln and U.
Let
K c : =
∞∑
j=−∞
(q
p
) j2 +j
2
e− cj .
For any n ∈ Z, Corollary 6.2 gives rise to the discrete Gaussian distribu tion
πc{
N (η) = n} = 1
K c
(q
p
) n2+n
2
e− cn
by normalization. Also, (6.3) and Corollary 6.3 tell us that H decomposes into the
disjoint union of the irreducible components H n, and τ is the νn-preserving bijection
between H n’s of consecutive indices. By deﬁnition of ν n, the measure πc has ergodic
decomposition
πc =
∞∑
n=−∞
πc(· | N (η) = n) · πc{
N (η) = n} =
∞∑
n=−∞
νn · 1
K c
(q
p
) n2+n
2
e− cn.
Proof of Theorem 3.5. Fix z ∈ Ω, and n ∈ Z. As discussed in Section 5, the one-to-
one map Ln : Ω → H n and its inverse U : H n → Ω transfer the dynamics of ZRP
into that of ASEP and back:
(
Ln(
ω(t)
)
| ω(0) = z
)
d
=
(
η(t) | η(0) = Ln(z)
)
.
As both ASEP and ZRP have unique stationary distributions ν n and µ by Corollary
3.4 and the remark after Theorem 3.1, it follows that the rand om variables η and ω
with these respective distributions satisfy Ln(ω)
d
= η. Therefore,
(7.1) µ(z) = νn(
Ln(z)
)
= πc(
Ln(z)
)
πc{
N (η) = n} = K c
(p
q
) n2+n
2
ecn · πc(
Ln(z)
)
.
for any z ∈ Ω.
We now substitute everything for our speciﬁc case of ZRP for µ. Marginals (3.2)
with parameters (5.1) and θmax = 0 become Geometric(1 − ( p
q )i− 1) for sites i ≤ 0.
Similarly, for πc the marginals are Bernoulli(
ec( p
q )k
1+ec( p
q )k ) for sites k ∈ Z. This parameter
can also be written as ec
( q
p )k +ec . For simplicity we choose
n = Np(z) =
0∑
i=−∞
zi,
other choices would not lead to novelty compared to the calcu lation seen in Lemma
6.1. This results in r0(z) = 1 in (5.2). Expanding (7.1) then gives
(7.2)
{ 0∏
i=−∞
(p
q
) (i− 1)zi (
1 −
(p
q
) i− 1)}
= K c
(p
q
) n2+n
2
ecn
{ 0∏
k=−∞
1
1 + ec( p
q )k
} 0∏
i=−∞
{ ec
( q
p )r− i + ec
r1− i− 1∏
k=r− i+1
( q
p )k
( q
p )k + ec
}
15
with r− i = r− i(z) of (5.2).
We now consider the special case zi = 0 for each i ≤ 0. Then n = 0 and r− i = 1 −i,
and the above becomes, with some changes of signs of indices,
∞∏
i=0
(
1 −
(q
p
) i+1)
= K c
{ ∞∏
k=0
1
1 + ec( q
p )k
} ∞∏
i=0
ec
( q
p )i+1 + ec .
We now re-arrange the products on the right hand-side into th e left hand-side and
conclude
∞∏
i=1
(
1 −
(q
p
) i)(
1 + ec
(q
p
) i− 1)(
1 + e− c
(q
p
) i)
= K c =
∞∑
j=−∞
(q
p
) j2 +j
2
e− cj .
Substitute X =
√
q
p ∈ (0, 1) and Y 2 = e − c(q
p
) 1
2 > 0 to obtain (3.7).
We remark that many of the formulas in this proof, as well as th e Jacobi triple
product can naturally be reformulated in terms of the q-Pochhammer symbols or q-
shifted factorials, see e.g., Gasper and Rahman [16], or Bor odin and Corwin [8] and
references therein for deﬁnitions and identities of q-deformations of classical functions.
It seems tempting to try other conﬁgurations z in (7.2). Any ﬁxed value do not
seem to add much novelty to our results. A more interesting at tempt is to ﬁx a marginal
say, z0 only, and sum out all the other variables. This would make the left hand-side
particularly simple. However, on the right hand-side eithe r ﬁxing n, or ﬁxing r0 seems
a complicated issue. In the ﬁrst case, the positions ri depend on Np(z), whereas in the
second case n will depend on the same quantity. Thus, instead of reducing t o a simple
marginal, the right-hand side seems to require detailed inf ormation on the variables
zi that we wish to sum out.
Acknowledgments
The authors thank anonymous referees for their helpful comm ents on a ﬁrst version of
this manuscript.
References
[1] E.D. Andjel. Invariant measures for the zero range proce sses. Ann. Probab. ,
10(3):525–547, 1982.
[2] G.E. Andrews. A simple proof of Jacobi’s triple product i dentity. Proc. Amer.
Math. Soc. , 16:333–334, 1965.
[3] C. Bahadoran, H. Guiol, K. Ravishankar, and E. Saada. Eul er hydrodynamics
of one-dimensional attractive particle systems. Ann. Probab. , 34(4):1339–1369,
2006.
[4] C. Bahadoran, H. Guiol, K. Ravishankar, and E. Saada. Str ong hydrodynamic
limit for attractive particle systems on Z. Electron. J. Probab. , 15:no. 1, 1–43,
2010.
[5] M. Bal´ azs. Growth ﬂuctuations in a class of deposition m odels. Ann. Inst. H.
Poincar´ e Probab. Statist., 39(4):639–685, 2003.
[6] M. Bal´ azs, J. Komj´ athy, and T. Sepp¨ al¨ ainen. Microscopic concavity and ﬂuctua-
tion bounds in a class of deposition processes. Ann. Inst. Henri Poincar´ e Probab.
Stat., 48(1):151–187, 2012.
16
[7] M. Bal´ azs, F. Rassoul-Agha, T. Sepp¨ al¨ ainen, and S. Sethuraman. Existence of the
zero range process and a deposition model with superlinear g rowth rates. Ann.
Probab., 35(4):1201–1249, 2007.
[8] A. Borodin and I. Corwin. Macdonald processes. Probability Theory and Related
Fields, 158(1):225–400, 2014.
[9] A. Borodin, I. Corwin, and T. Sasamoto. From duality to de terminants for q-tasep
and asep. Ann. Probab., 42(6):2314–2382, 11 2014.
[10] M. Bramson, T.M. Liggett, and T. Mountford. Characteri zation of stationary
measures for one-dimensional exclusion processes. Ann. Probab., 30(4):1539–1575,
10 2002.
[11] M. Bramson and T. Mountford. Stationary blocking measu res for one-dimensional
nonzero mean exclusion processes. Ann. Probab., 30(3):1082–1130, 07 2002.
[12] C. Cocozza-Thivent. Processus des misanthropes. Z. Wahrsch. Verw. Gebiete ,
70(4):509–523, 1985.
[13] I. Corwin. The q-hahn boson process and q-hahn tasep. Int. Math. Res. Notices ,
14:5577–5603, 2015.
[14] P.A. Ferrari, C. Kipnis, and E. Saada. Microscopic stru cture of travelling waves
in the asymmetric simple exclusion process. Ann. Probab., 19(1):226–244, 1991.
[15] P.A. Ferrari, Joel L. Lebowitz, and Eugene Speer. Block ing measures for asym-
metric exclusion processes via coupling. Bernoulli, 7(6):935–950, 12 2001.
[16] G. Gasper and M. Rahman. Basic Hypergeometric Series. Encyclopedia of Math-
ematics and its Applications. Cambridge University Press, 2004.
[17] M.E.H Ismail. A queueing model and a set of orthogonal po lynomials. Journal
of Mathematical Analysis and Applications , 108(2):575 – 594, 1985.
[18] S. Katz, J.L. Lebowitz, and H. Spohn. Nonequilibrium st eady states of stochas-
tic lattice gas models of fast ionic conductors. Journal of Statistical Physics ,
34(3):497–537, 1984.
[19] A.W. Kemp. On modiﬁed q-Bessel functions and some statistical applica tions.,
pages 451–463. Birkhauser, 1997.
[20] T.M. Liggett. An inﬁnite particle system with zero rang e interactions. Ann.
Probab., 1:240–253, 1973.
[21] T.M. Liggett. Coupling the simple exclusion process. Ann. Probab., 4:339–356,
1976.
[22] T.M. Liggett. Continuous time Markov processes, volume 113 of Graduate Studies
in Mathematics . American Mathematical Society, Providence, RI, 2010. An
introduction.
[23] D. Ostrovsky. On barnes beta distributions, selberg in tegral and riemann xi.
Forum Mathematicum, 28(1):1–23, 2016.
[24] I. Pak. Partition bijections, a survey. The Ramanujan Journal , 12(1):5–75, 2006.
[25] A. R´ akos. Universal scaling for second-class particl es in a one-dimensional mis-
anthrope process. Journal of Statistical Mechanics: Theory and Experiment ,
2010(06):P06017, 2010.
[26] T. Sepp¨ al¨ ainen. Existence of hydrodynamics for the t otally asymmetric simple
K-exclusion process. Ann. Probab., 27(1):361–415, 1999.
[27] T. Sepp¨ al¨ ainen. Second class particles as microscop ic characteristics in totally
asymmetric nearest-neighbor K-exclusion processes. Trans. Amer. Math. Soc. ,
353:4801–4829, 2001.
17
[28] B. T´ oth and B. Valk´ o. Between equilibrium ﬂuctuation s and Eulerian scaling:
perturbation of equilibrium for a class of deposition model s. J. Statist. Phys. ,
109(1-2):177–205, 2002.
[29] H.S. Wilf. The number-theoretic content of the Jacobi t riple product identity.
S´ eminaire Lotharingien de Combinatoire [electronic only], 42:B42k, 4 p.–B42k, 4
p., 1999.
[30] R.K.P. Zia. Twenty ﬁve years after kls: A celebration of non-equilibrium statis-
tical mechanics. Journal of Statistical Physics , 138(1):20–28, 2010.
18
