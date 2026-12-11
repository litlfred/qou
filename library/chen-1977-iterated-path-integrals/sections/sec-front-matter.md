---
doc_id: chen-1977-iterated-path-integrals
doc_title: "Iterated path integrals"
section_id: sec-front-matter
section_title: "Front matter"
section_number: null
pages: 1-6
source_pdf: chen-1977-iterated-path-integrals.pdf
source_sha256: 762365a91217091b
toc_source: inferred
doc_brief: "Iterated path integrals — 9 sections: Front matter; Integration and chain complexes.; (K'-w'HK'-4"
---
BULLETIN OF THF. 
AMERICAN MATHEMATICAL SOCIETY 
Volume 83, Number 5, September 1977 
ITERATED PATH INTEGRALS1 
BY KUO-TSAI CHEN 
The classical calculus of variation is a critical point theory of certain 
differentiable functions (or functional) on a smooth or piecewise smooth 
path space, whose differentiable structure is defined implicitly. Because of the 
importance of path spaces to analysis, geometry and other fields, it is 
desirable to develop a geometric integration theory or a de Rham theory for 
path spaces. Having in mind this general goal, we are going to consider a 
large class of path space differential forms, which can be constructed from 
usual differential forms by a method of iterated integration. 
Recall that the Poincaré lemma is proved through a process of integration, 
which converts every closed /?-form w on a manifold M locally to a (p — 1)-
form. The same process can be used to obtain a (p - l)-form fw defined 
globally on the total smooth space P(M) of M. More generally, given forms 
wv . . ., wr on My we may repeat the integration process r times in an 
appropriate manner and obtain a differential form fw{ • • • wr on P(M) of 
degree — r + 21</<rdeg wr Such path space differential forms and their 
linear combinations will be called iterated (path) integrals. 
Our objective is to determine the geometrical significance of such iterated 
integrals. It turns out that they play a surprisingly interesting role in relating 
analysis on a manifold (or differentiable space) to the homology of its path 
spaces. For example, Theorem 2.3.1 implies that the real loop space cohomol-
ogy of a simply connected compact manifold is isomorphic to the cohomol-
ogy of the complex of iterated integrals as differential forms on the smooth 
loop space 12 M. Iterated integrals are path space differential forms which 
permit further integration. They also provide analytic interpretation or reali-
zation of algebraic topological notions such as bar constructions [34], [12], 
Eilenberg-Moore spectral sequences [60], [61], Massey products [46], [51] and 
loop space cohomology classes of Kraines [47]. 
Our de Rham theoretical approach also produces computational tools, 
which have the advantage of dealing with commutative differential graded 
algebras of relatively simple structure. Examples will illustrate how our 
An expanded version of an address delivered before the St. Louis meeting of the Society on 
April 11, 1975; received by the editors April 5, 1976. 
AMS (MOS) subject classifications (1970). Primary 58A99, 55D35; Secondary 53B15, 53C65, 
55H20, 49F05. 
Key words and phrases. Differentiable spaces, differential forms, path space calculus, loop space 
homplogy, fundamental groups, twisting cochain, bar and cobar constructions, Eilenberg-Moore 
spectral sequence, fibration. 
Supported in part by National Science Foundation under MPS 72-04777. 
© American Mathematical Society 1977 
831 
methods can be used in the computation of homology and cohomology of 
loop spaces and other path spaces. 
We adopt a simple but very general notion of differentiable spaces, which 
will be effectively and indispensably used. 
D. Sullivan has an elegant and efficient theory of minimal models, which 
can be regarded as a de Rham homotopy theory. Though his theory and ours 
are differently motivated, their algebraic topological aspects are intimately 
related by the fact that rational homotopy and the rational loop space 
homology determine each other at least in the simply connected case accord-
ing to a theorem of Milnor and Moore [54]. On the analytical level, a precise 
relation between the two theories has yet to be satisfactorily established. For 
Sullivan's theory, see [31], [37] and [66]. 
Iterated integrals of differential 1-forms are rather obvious generalizations 
of line integrals in calculus and have long existed. See §1.1 for background 
material. 
The integral used by J. H. C. Whitehead [70] for Hopf invariants can be 
taken as a kind of twice iterated integral. A homotopy group theoretical 
approach to iterated integrals was given in [22]. It has been abandoned in 
favor of the present path space approach, which is better adapted to analysis. 
Chapter I covers the analytic aspect of this work. Chapter II is devoted 
mainly to establishing de Rham type theorems. Chapter III describes a 
method of computing loop space homology. The method involves a special 
kind of generalized linear connections satisfying a twisting cochain condition. 
Chapter IV relates the bar construction to iterated integrals and presents a de 
Rham type theorem for pullbacks of the free path fibration. Among such 
pullbacks are various subspaces of the free path space. The Appendix treats 
the cobar construction for differentiable spaces and gives a proof of Adams' 
theorem [1], which is instrumental in this work. Generally speaking, material 
in the first three chapters summarizes, improves or supplements previous 
works, while the last chapter contains mostly new material, which is included 
to indicate both the scope and the future prospect of this work. 
Our presentation will be in terms of smooth paths instead of piecewise 
paths as in [24]. The symbol / will denote the unit interval. Every manifold 
will be C°° and paracompact. The symbol k denotes the field of real (or 
complex) numbers. All vector spaces, linear maps and tensor products will be 
over k unless otherwise stated. By a differential graded algebra A, we shall 
mean a graded algebra with a differential of degree 1 such that Ap = 0 for 
p < 0 and 1 E A0. By A being commutative, we shall mean that uv = 
(-I)^ÜW, Vw EAp,vEA^p,q 
> 0. 
I am indebted to R. Bott, W. S. Massey and J. D. Stasheff for their 
valuable suggestions in connection with the loop space homology and the 
cobar construction. I also wish to take this opportunity to thank and Institute 
for Advanced Study for the stimulating environment during my visits, which 
contributed a great deal to the subsequent progress of this work. 
CHAPTER I. PATH SPACE CALCULUS 
After introducing iterated integrals of 1-forms on a manifold, we proceed 
to treat differentiable spaces, define the notion of iterated integrals in general 
and discuss their properties. A substantial part of the material in this chapter 
can be found in [24], 
1.1. Generalization of line integrals by iteration. Let us first consider the 
case of the real line R. A 1-form on R can be written as ƒ(/)<#. Let fbJ{i) dt 
denote the usual integral. For r > 1, define inductively 
(1.1.1) jjx{t)df 
••fr(t)dt=f^fjl(r)dr---fr_l(r)dr)jfr(t)dt. 
When r = 0, set the integral to be 1. Such iterated integrals occur in the 
Picard's approximation of a system of linear ordinary differential equations. 
If the real line R is replaced by the complex plane C and if fx{t\ . . . , fr(t) 
are holomorphic functions of a complex variable /, then the iterated integral 
(1.1.1) again makes sense. Parsin has considered iterated integrals of this type 
on Riemann surfaces [56]. 
More generally, let w,, w2,.. . be 1-forms on a manifold M and let y: 
ƒ -» M be a smooth path. Write 
Y*w,.=/.(0^ 
and define 
which will be referred to as an iterated line integral. There are sufficiently 
many such iterated line integrals to separate essentially distinct paths in the 
manifold M. We state the following corollary of Theorem 4.2 [15]: 
Let wv . . ., wm be 1-forms on a manifold M, which span the cotangent 
space at every point of M. Then two regular C00 paths a and ft having a 
common initial point in M differ by a parametrization if and only if 
/«w,, • • • wir = j^w,, • • • wir for r > 1, /„ . . . , ir = 1, . . . , m. 
Various aspects of iterated line integrals were considered in [13]-[22], [25], 
[26], [30]. Ree observed the shuffle multiplication of iterated line integrals in 
[57]. For other related work, see Johnson [42] and Asada [6]. 
An obvious problem at this point is to study homotopy invariant (iterated 
line) integrals, namely, linear combinations of iterated line integrals whose 
value along each path depends only on the path homotopy class. 
A simple line integral jw is homotopy invariant if and only if w is a closed 
1-form. There are many other examples of homotopy invariant integrals. (See 
[21].) If w{ and w2 are closed 1-forms such that vv1 A w2
 + ^ 1 2 = 0 ^or s o m e 
1-form w12, then the iterated line integral 
(1.1.2) 
ƒ w{w2 + wl2 = ƒ wxw2 4- ƒw12 
is homotopy invariant. This can be verified by lifting the integral to the 
universal covering manifold of M. 
EXAMPLE 1.1.1. Let Lx and L2 be the two circles in R3 respectively given by 
the equations 
y2 + z2 = 1, 
x = 0, 
and 
z2 + 
x 2 = 
4 ? 
^ ^ o 
Let w,, / = 1,2, be a closed 1-form on R3 — L, representing a generator of the 
integral cohomology group Hl(R3 — L,) via integration. Since L, and L2 are 
unlinked, wx /\ w2 must be exact on M = R3 — L{ \j L2 so that wx /\ w2 + 
du>12 = 0 for some 1-form w12, and the integral (1.1.2) is homotopy invariant 
in M. 
Let y be a loop in M which traces n times around the ellipse: 
x2/a2 +y2/b2 
= 1, 
z = 0, 
with a > 3 and 0 < b < 1. It can be verified that fywx = fyw2 = 0 and 
fywxw2 + w12 = ± n. The integer AÏ represents a higher order linking number. 
Such higher order linking numbers have been defined through Massey prod-
ucts in [50]. 
An iterated line integral can be taken as a functional in the sense of the 
calculus of variation, and a homotopy invariant integral is then a locally 
constant functional whose calculus-variational differential is everywhere zero. 
We are now interested in a differential formula for iterated line integrals. It 
will happen that the differential of an iterated line integral is again an iterated 
integral, which, of course, involves 2-forms. 
1.2. Differentiable spaces. There are two ways to define differentiable 
structures. The first is through using charts, which identify open sets with 
euclidean open sets, whose differentiable structure is known. The second is by 
mapping euclidean sets (of various dimensions) into the manifold in consider-
ation. The latter approach is implicit in classical analysis in terms of parame-
trization. J. W. Smith [62] has defined and studied general differentiable 
spaces from this approach. Using the same approach, we are going to adopt a 
notion of differentiable spaces, for which no topology is needed. 
The symbols £/, U\ Ut, . . . will denote convex sets. All convex sets will be 
finite dimensional. They will serve as models, i.e. sets whose differentiable 
structure is known. 
If dim U = /?, U can be linearly embedded in Rn, which provides U with 
coordinates £ = (£\ . . . , £"). Since U has a nonempty interior in Rn, the de 
Rham complex A([/) on U is well defined, and every (/c-valued)/?-form on U 
can be written as 
with a's being (/c-valued) C°° functions on U. 
DEFINITION 1.2.1. A differentiable space M is a set equipped with a family 
of set maps called plots, which satisfy the following conditions: 
(a) Every plot is a map of the type U -* M, where dim U can be arbitrary. 
(b) If <t>: U-» M is a plot and if 0: U' -> U is a C00 map, then <j> o $ is a 
plot. 
(c) Every constant map from a convex set to M is a plot. 
(d) Let <#>: [/-» M be a set map. If {t/,} is an open covering of U and if 
each restriction <f>\ Ut is a plot, then <J> itself is a plot. 
DEFINITION 1.2.2. A /?-form on a differentiable space M is a rule that 
assigns to each plot <j>: U -> M ap-form w^ on (/ satisfying the condition: If 
0: U' -* t/ is a C00 map, then 
(1.2.1) 
w^ = 0*^. 
Define the addition, the /c-action, the exterior multiplication and the 
exterior differentiation through the formulas: (wx + w2)^ = wl<f> + u>2<); (cw)^ 
= cw^ (w, A w2)«> = wH A H>2^ and (öfw)^ = dwr Thus we obtain a com-
mutative differential graded algebra A(M) = (A^M)}, which will be called 
the de Rham complex of the differentiable space M. We call 
def 
H*DR(M) = 
H(A(M)) 
the de Rham cohomology of M. 
EXAMPLE 1.2.1. Every manifold M (with or without boundary) is a differen-
tiable space, whose plots are C00 maps of the type <J>: U -> M. A usual p-îoîm 
w on the manifold M is identified with the /?-form w on the differentiable 
space M by setting w^ = <£>*w for every plot <£. 
EXAMPLE 1.2.2. Every subset 5 of a differentiable space M is a 
differentiable space, whose plots are maps \p such that U -^ S C M is a 
plot of A/. (We shall call the differentiable space S a differentiable subspace 
of M.) The de Rham complex A(S) reflects the richness of the differentiable 
structure of S. For example, if S is the set of rational numbers, then, as a 
differentiable subspace of the real line, S has a de Rham complex with 
AP(S) = 0 for/? > 0, for every plot of S must be a constant map. 
DEFINITION 1.2.3. Let M and M' be differentiable spaces. A set map/: 
M -* M' is a differentiable map if, for every plot <£ of M, ƒ<£ is a plot of AT. 
Both homomorphisms A(Af')—>A(M) and H%R{M')-» H%R{M) induced 
by a differentiable map ƒ will be denoted by ƒ* when there is no ambiguity. 
PROPOSITION 1.2.1. If f: M -» M' is a constant map, then f*: 
AP(M')~* 
Ap(M),p 
> 0, are trivial 
This assertion follows from the fact that ƒ factors through the singleton 
differentiable space {0}, which has a trivial de Rham complex. 
DEFINITION 1.2.4. A predifferentiable space M is a set equipped with a 
family of maps of the type U -» M also called plots, which satisfies only the 
conditions (a), (b), and (c) of Definition 1.2.1. 
Differential forms on a predifferentiable space can be defined in the same 
way as for a differentiable space. 
Every predifferentiable space M has an associated differentiable space 
structure, whose plots are set maps of the type <f>: U-* M such that there 
exists an open covering { Ut) of U with each restriction <j>\ Ut being a plot of 
the predifferentiable space M. It is easy to verify that M, as a differentiable 
space, is well defined and that the de Rham complex of the predifferentiable 
space M coincides with that of the differentiable space M. 
Sometimes it is more convenient to define a differentiable space M through 
a predifferentiable space in the above manner. We shall call such a predif-
ferentiable space a defining predifferentiable space of M. 
Hereafter M will denote a differentiable space.
