---
doc_id: chen-1977-iterated-path-integrals
doc_title: "Iterated path integrals"
section_id: sec-000-13-integration-and-chain-complexes
section_title: "Integration and chain complexes."
section_number: 1.3
pages: 6-12
source_pdf: chen-1977-iterated-path-integrals.pdf
source_sha256: 762365a91217091b
toc_source: inferred
doc_brief: "Iterated path integrals — 9 sections: Front matter; Integration and chain complexes.; (K'-w'HK'-4"
---
DEFINITION 1.3.1. A plot <j>: £/-» M of a differentiable space M is compact 
if U is compact. 
If w is a p-fovm on M and if <j> is compact, define f^w = /j/W^ when 
dim U = p and j^w = 0 otherwise. We shall often write <w, </>> = J^w. 
DEFINITION 1.3.2. Let ^: I/-» M, / == 1 , . . . , /, be plots on a common 
convex set U. A linear combination 
will be called a plot chain of M on [/. 
If w is a differential form on M, define wc « Styw^. If t/ is compact, 
define <w, c> = j^w,. 
An «-simplex of M is a plot of the type a: A" -* M, where A" is the 
standard «-simplex. Define the boundary 3a in the usual way. We have 
<dw,a> = <w,3a>. Denote by A(M) = (An(M)} the free chain complex on 
simplices of M. Then An(M) consists of plot chains of M on A". Write 
H+(M) = //(A(M)), which will be referred to as the homology of the 
differentiable space M. 
An «-cube of M is a plot of the type <f>: ln ~* M. An «-cube <J>, « > 1, is 
said to be degenerate if ^(l 1,.. ., {") is independent of the first coordinate 
Let A/: Z ^ 1 -» /", 1 < i < «, e = 0,1, be given by 
({|,...,^^...,«l,)h>(€^...,«'-^e4'+^...,€,,). 
If <J> is an «-cube of M, define 
0.3.1) 
3<>- 2 
(-1)'(4>\0-*V) 
1< i < n 
which is a plot chain ofMon/"" 1. 
Denote by C'^{M) the free chain complex on cubes of M with the 
boundary operator (1.3.1) and by C^(M) the quotient of C^(M) over the 
subcomplex spanned by all degenerate cubes of M. We shall call CJ(M) the 
normalized cubical chain complex of Af. There is a natural isomorphism 
H(C*(M)) w H^(M) which can be proved by an acyclic model argument. 
See [40] and [41] for further detail on the cubical homology. 
Every topological space can be regarded as a differentiable space whose 
plots are continuous maps. If A' is a topological space, then the chain complex 
A(A") (resp. C^(X)) in the singular sense coincides with that in the differentia-
ble sense. 
DEFINITION 1.3.3. A topological differential space M is a differentiable 
space as well as a topological space (which will be denoted by TM in order to 
distinguish it from the differentiable space M) such that every plot of M is 
continuous with respect to the topology. 
Manifolds are topological differentiable spaces. So are most differentiable 
spaces we are going to consider. 
For a topological differentiable space Af, plots of M will be called smooth 
plots while those of TM will be called continuous plots. The same distinction 
applies to simplices, cubes, maps, etc. 
The next lemma gives a sufficient condition for the smooth and continuous 
homologies to be identical. 
LEMMA 1.3.1. Let M be a topological differentiable space such that, for every 
continuous simplex a: A" ~»rM with smooth (n — lyfaces, n > 1, there exists a 
continuous homotopy 
h:An X I-»TM 
relative to the boundary A" of Aw from a to a smooth n-simplex of M. Then the 
canonical map M -*TM induces a chain equivalence 
A(M)-»A(rM) 
as well as a chain equivalence k(M)Xo~* k(TM)Xo, where A(M)Xo denotes the 
subcomplex of A(Af) spanned by simplices whose vertices are at a given base 
point x0 E M. 
This lemma can be verified by a standard argument. For manifolds, the 
above chain equivalences have been proved in [33]. 
1.4. The Poincaré operators. If M, and M2 are differentiable spaces, then 
A/, X M2 is a differentiable space, which has a defining predifferentiable 
space whose plots are maps <}>{ X 02: U{ X U2 -» M{ X M2 such that <j>x and 
02 are plots of Mx and M2 respectively. 
DEFINITION 1.4.1. Let Af be a differentiable space. A A^AO-valued 
function u on / is an element of AP(I X Af) such that, for every plot ip: 
U ~* Af, the/?-form u , Xxf/ is of the type 
where 1 = 17 denotes the identity map of I and £ = ( £ \ . . . , £ " ) denotes the 
coordinates of £/. 
For example, every element of AP(I X Af) that comes from Ap(Af ) is a 
Ap(M')-valued function on ƒ. 
We shall often use u = u(t) to denote a Ap(A/')-valued function on /. Thus 
for t0 E ƒ, u(t0) is the image of u under the homomorphism induced by the 
inclusion Af = {/0} X Af c / X M'. 
If w is a AP(M')-valued function on /, define 
fbudtEAp(M'), 
a,b E / , 
Ja 
such that 
( ƒ/* *) = 2 (j[V*(''ö *)rf*'' A ' ' ' A<#-
Similarly define the AP(M')-valued function du/dt on / such that (3w/30ix^ 
is obtained by differentiating the coefficients of w1Xî// with respect to t. 
The 1-form dt is well defined on ƒ X M'. Every /?-form v on I X M' can 
be uniquely written as 
(1.4.1) 
v = dt /\v' + v" 
where v' and v" are respectively A?~X(M')- and A/?(M,)-valued functions on 
/.When/? = 0, sett/ = 0. 
We shall write t/ = (9/3/)J Ü, which coincides with the usual notation for 
an interior product in the case where M is a manifold. 
Define a (differentiable) homotopy between differentiable maps in the 
obvious way. 
LEMMA 1.4.1. Let /0,/f. M' —> M be differentiable maps. Then every homo-
topy F: I X M' -* M from f0 to fx induces a chain homotopy 
f: A(M)->A(M') 
given by w H> f}
0(d/dt) J F*w) <A swc/z r/w/ 
d[+ 
[d=ft-/$. 
PROOF. Let dM> denote the exterior differential in AT. If w G AP(M) and 
F*w = v = dt /\v' + v'\ then 
djw + (dw = ƒ dM,v' dt+ ( i-dM,vf 
+ -jrî/') * 
= i ) / r ( l ) - t ; / , ( 0 ) = i T ^ - i o ^ 
REMARK. In the special case where M = M' is a convex set in /?" and F 
representing a contraction, the above lemma is the usual Poincaré lemma. 
Therefore we call JF the Poincaré operator of the homotopy F. 
1.5. Iterated integrals. By a path in M, we mean a plot of the type y: 
I -» M. Denote by P(M) the set of all paths in M. For every set map a: 
U -» P(M% the suspension map of a is defined to be the map 
(1.5.1) 
<t>a:I X 
U^M 
given by (/,£) h»a(£)(0- Then P(A/) is a differentiable space having a 
defining predifferentiable space whose plots are maps of the type a: U -* 
P(M) such that its suspension map <j>a is a plot of A/. 
For every / G /, there is a differentiable map pf: P(M)-* M given by 
Y H» Y(/). In particular, the maps/?0 and/?, assign each path to its initial and 
end points respectively. 
Let y' be the path such that Y'(T) = y(/r). Denote by pt\ P(M)-> P(M) 
the differentiable maps given by y (-* y'. 
Denote by rjv the constant path at x in M. Denote by TJ: M -» P(M) the 
canonical differentiable map given by x h* TJ.V. Then there is a homotopy 
(1.5.2) 
/ X 
P(M)^P(M) 
from TJ°/?O to the identity map \PiM) given by (/,y) f-»y'. This is the 
homotopy obtained by contracting each path along itself. Denote by 
(1.5.3) 
ƒ : 
A(P(M))-*A(P(M)) 
the resulting Poincaré operator. 
LEMMA 1.5.1. Let F denote the homotopy (1.5.2). If v G AP(P(M)% then 
u = F*j'v is a Ap~l(P(M))-valued function on /, and 
u(s) = ƒ *( y J F*v) dt, 
s E I. 
PROOF. For every plot a: I/-» P{M), set a' = F ° (17 X a) and a" = 
F o (1; x ar): I X I X U-^>P(M), which is given by a"(M,£)(r) = a(£)(ter) 
and can be factorized as 
M x lf/ 
a' 
I X I X U -> I X U->P(M) 
where /A: ƒ X ƒ -» ƒ is such that (7,s) f-> ta. 
Write üa/ = d/ A v' + v" in the sense of (1.4.1). Then va„ = d(st) A t/(.rt) 
+ v"(st) = dt /\ sv'(st) + (ds A tv'(st) + ü"(sO). 
Hence 
IF*JV\ 
=(fv) 
= fsv\st)dt= 
jSv\t)dt. 
COROLLARY. Under the hypothesis of the lemma, ƒ ' ƒ ' = 0. 
For any element u in a graded vector space, write Ju = ( - l)degMw. 
Take note that, for any form w on M, /'/?o w = 0 because the composite 
map / X P(M) £> P(M)-?>M is given by (f, y) h>T?Y(0) and is independent 
of/. 
DEFINITION 1.5.1. For forms wv . . . , wr on A/, define fwx = ƒ'/>* ^i and, 
for r > 1, 
J H V 
-wr=flj\fwx- 
-wr_A 
AP*wr 
Set ƒ wx • • «)vr = 1 when /* = 0 and = 0 when r < 0. 
Observe that fwx • • -wr is of degree 2 1 < / < r ( - 1 + deg wt) on P(M). Since 
ƒ u^ • • -wr = 0 if deg w, = 0 for some /, 1 < / < r, it will be understood that 
each w,. is of positive degree. 
Elements of the graded subspace of A(P(M)) spanned by all ƒwx • -wr 
r > 0, will be called iterated integrals. 
PROPOSITION 1.5.2. For forms wx, . . ., wr on M, 
J 
\<i<r 
J 
- s (-lyf^i' -^
w/-i(^
w/Aw/+1)w/+2- --wr 
l < / < r 
^ 
-^0W1 A J H > 2 ' "Wr + u / " V "Wr-\J 
AP\Wr 
PROOF. The formula holds when r = 0. For r > 0, 
djwx • • -wr = </ƒ ( / ƒ u>, • • -w^J A ƒ>**>,. 
according to Lemma 1.4.1, 
" " ƒ d\ySW\' 
#'Wr-l) ApfwJ + («//^r ""V-l) A P K 
+ (~1/JV"V ••/Wr_1(rfwr)+ U/w,' --Wr-ijApfw,.. 
Hence the lemma follows by induction. 
In the cases of r = 1 and 2, we have formulas 
d ( w = ~ I dw — p$w + /?f w, 
-/>o>i AJw>2 + u / ^ i j A/^fw2-
In §1.4 [24], a constructive definition of fw{ • • • wr was given. We are 
going to verify that the present definition agrees with that definition. 
Write w/ = (9/3/) JF*pfwt and wr = F*fwx • • • wr, both of which are 
A(F (A/))-valued functions on I. Since F is a homotopy from TJ O pQ to lP(A/), 
we have 
«,(!)-ƒ W, • • 'W„, 
If a: t/-»P(M) is a plot, then 
W)i/x« = •^-i(F*P>i)itxasm 
^ 7 J ( w i k 
which is ^(a,^) as defined in [24]. Therefore, in order that the two definitions 
agree, it suffices to verify that 
( L 5' 4 ) 
*/ 
/ 
\ 
\ 
Ur{s) = i \fo\ "fo
2w'
l{t{) 
dt{ " ") A w''-i<''-»>
 dt'-') A w^
 dt'-
For r > 1, ur is a A(P(M))-valued function on ƒ such that 
wr0) = f t;'(0 * 
•'o 
where 
c'(0 = - | j F * ( y J w , - ••*,_, A ; f » , j - 
jiJ(Jur_l(t)/\F*ptwr). 
According to Lemma 1.5.1, wr_, is also a A(P(M))-valued function on I so 
that 
t/(0 = 1^,(0 A (ftJF*ptwr) 
- ^ , ( 0 A w;(r). 
Finally, (1.5.4) follows by induction. 
EXAMPLE 1.5.1. Let w be a p-îorm on M and let a: U~*P(M) be a 
compact plot with dim U = p — 1 > 0. Write 
n^ = *(/,£)<// A d^x A • • • A d¥~x 
so that 
and 
(i
JHI,xa
=i
J^ = a(a)^,A•••A^", 
Therefore 
(H -L 
EXAMPLE 1.5.2. A closed Riemann surface M of genus p can be represented 
by a disc D whose boundary is represented by a product of loops at x0 E M: 
y = ax(ïxaï%-{ 
• - • 
ap($pa-%-\ 
Construct a plot o: I -» P(M) with a(0) = TJ and a(l) = y such that the 
suspension map <j>a maps the interior oî I X I homeomorphically onto the 
interior of £>. 
Let wx and w2 be closed 1-forms on M. Then 
( IwjW^a) = \dI 
w\w2>a) 
i.e. 
( JW!W2,3a\ = / - fwx /\w2 - (p$w{) AJW>2 + JWI A/>*w2>aV 
Since /?0a and/^a are constant plots, CPo^Oo = (^î^a 
= 0 and the r.h.s. of 
the above equation becomes 
( - fw\ A w2,a\ = - ( w i A w 2 A ) = ~ ƒ Wj A w<> 
On the other hand, 3a = (y) — (TJ^, where (y) denotes the 0-simplex (or 
0-cube) of P(M) at y. Use formulas in [21] to compute the l.h.s. of the 
equation, which becomes 
(f"i»2,(y)) = 2 (/*iM«,A«f'ft"1)) 
We obtain the identity 
JM 
\<i<p\J*i 
Jh 
J«i 
Jft 
) 
which is essentially the Riemann bilinear relation for M. (See [4].) 
DEFINITION 1.5.2. Let a,j8: U-> P(M) be plots. Let r: ƒ x U -> I be a C00 
map with r(0,£) = 0 and T(1,£) = 1 Vf E £/. Then /3 is a reparametrization of 
a via r if 
i8(€)(0-a(€)(T(/,€)). 
V(/,€)e ƒ x t/. 
PROPOSITION 1.5.3. ƒƒ /? w a reparametrization of a, then
