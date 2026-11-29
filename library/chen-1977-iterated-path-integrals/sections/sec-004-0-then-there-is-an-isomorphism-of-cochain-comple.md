---
doc_id: chen-1977-iterated-path-integrals
doc_title: "Iterated path integrals"
section_id: sec-004-0-then-there-is-an-isomorphism-of-cochain-comple
section_title: "Then there is an isomorphism of cochain complexes"
section_number: 0
pages: 37-41
source_pdf: chen-1977-iterated-path-integrals.pdf
source_sha256: 762365a91217091b
toc_source: inferred
doc_brief: "Iterated path integrals — 9 sections: Front matter; Integration and chain complexes.; (K'-w'HK'-4"
---
(4.2.3) 
A(N)® 
B(A)^Aj 
given by v ® [w,| • • • \wr] (-> 7jy*i; A / * / W I • • • wr 
PROOF. The formula (4.2.2) is designed so that the map (4.2.3) commutes 
with the differential. If A{N) ® B(A) is equipped with the filtration {A(N) 
® FsB(k,A,k)}, then the map (4.2.3) also respects the filtration. It suffices to 
show that the associated graded map is an isomorphism, or, equivalently, 
that, for s > 1, the map 
(4.2.4) 
A(N)® Bs(k,A,k)-±A}(-s)/A}(-s 
+ 1) 
given by v ® [w,| • • • \ws] |-* rfv A ƒ*ƒH'i • • • w* + A'f( — s + 1) is an 
isomorphism. 
Since the map (4.2.4) is evidently surjective, we are going to establish its 
injectiveness. Let y0 G Af andj^0 = (^o^i)- We claim that, given any p-sim-
plex o: Ap -> N and any compact plot chain c of P(M\x0,xx) on U strongly 
of order s, there exists a compact plot chain c of Ef such that 
(4.2.5) Uf*vAf*fwi- 
'-wr,c\ -
when r < s. 
(v,o)l 
\wx • • -w5,c\ 
when r = s. 
(See Definition I.6.3.) 
There are sufficiently many /?-simplices of the differentiable space N to 
separate elements of AP(N) via integration, and there are sufficiently many 
compact plot chains of P(M;x09xx) strongly of order s to separate elements of 
Bs(k,A,k) 
owing to Lemma 2.2.3. Therefore it remains to verify the men-
tioned claim, which implies that the map (4.2.4) is an injection. 
By reparametrizing the plot chain c if necessary, we may assume that c is a 
linear combination of plots of P(M;x09xx), each of which starts and ends 
smoothly. Construct a/?-simplex à of P(N) which ends smoothly such that 
5(0(0) = <*(£) and a(|)(l) = y0, V£ G AP. Let a0 and 5, be /?-simplices of 
P(M) such that, for £ E Ap and t G /, 
(/ô(o)(0-(ôo(0(0^i(€)(l-0)-
Let 7r: AP X (ƒ-> Ap denote the projection. Then both a0 X c and <jj ° 7r are 
well-defined plot chains on Ap X [/. Furthermore c' = (a0 X c) • (öl ° 7r) is a 
well-defined plot chain on Ap X [/. (See §1.6.) Observe that c = (a ° 7r,c') is a 
plot chain of £y c N X P(M) on A^ X U. 
Write w = rfv Af*Jw\ • • • wg. We may assume that deg w = p + dim t/. 
As a form on A^ X U, 
u-c = (TT/Ü)-A ( f* ƒ w, • • 
w\ 
where (trfv)^ - t ) a x l and, according to (1.6.1) and (1.6.2), 
Since the plot chain c is strongly of order s, (Jw/+1 • • -Wj)c = 0 if / > 0 or 
j < r or deg Wj • • -ws > dim U. On the other hand, va = 0 if deg D > />. In 
summarizing, we obtain 
va X J ƒ w, • • -w5 J 
when deg t; = p, 
0 
when deg Ü ¥= p. 
Repeating the above argument, we also conclude that, for r < s> 
lrfvAf*fw\- 
--wJ =0. 
Hence the theorem is proved. 
REMARK. In case of A0 containing k properly, demand that dA° -_Al n 
dA°(M). Choose a differential graded subalgebra A of A such that A0 - k 
and A1 = A1 © dA°. Then the above theorem gives rise to an isomorphism 
(4.2.6) 
A(N 
)®B(Â)**Â}*A}. 
The fact that A} = A} follows from formulas (4.1.2)-(4.1.4) [24]. (For this 
purpose, ƒ (x0) and f(xY) in those formulas need to be replaced by ƒ ° p0 and 
ƒ ° px respectively.) 
COROLLARY. Under the hypotheses of the theorem, the E{ term of the spectral 
sequence of Aj- is isomorphic to HDR(N) ® B{H{A)). 
4.3. A theorem on the pullback cohomology. The next assertion can be 
proved by using the Serre spectral sequence and Weil's work [68]. A proof in 
detail will appear elsewhere. 
THEOREM 4.3.1. Let M and N be manifolds with M being simply connected 
and H^(M) of finite type. Let A be a differential graded subalgebra of A(M) 
such that the inclusion A c A(M) induces an isomorphism H(A) œ H%R(M). 
If Ej is the pullback of the free path fibration via a differential map ƒ: 
N —> M X M as in (4.2.1), then there is an isomorphism 
H(A})œH*(Ef;k) 
through integration over simplices of Ef. 
Wu [72] has treated the pullback cohomology of a simplicial fibration 
through minimal models. Our construction of Aj- is analytical. 
APPENDIX. THE COBAR CONSTRUCTION 
Let M be a differentiable space with x0 E M. Assume that H0(M) = Z. 
Recall that A(M)XQ is the chain complex spanned by simplices of M whose 
vertices are at x0. For simplicity, write C = 
A(M)XQ. 
The cobar construction F(C) is the graded free associative ring generated 
by the set of simplices of C excluding the 0-simplex. 
Let <7P . . ., ar be simplices of positive degree of C. Denote by [aj the 
generator of F(C) corresponding to the simplex or We assign deg [aj = — 1 
+ deg a, and write [ox\ • • -\or] = [a{] • • -[aj. Set [a,| • • -|ar] = 1 when r = 
0. 
There is an augmentation eF: F(C)-^ Z given by eF[a,| • • -|ar] = 1 or 0 
according as r = 0 or > 0. 
Equip F(C) with a differential dF, which respects the multiplication such 
that, for any «-simplex a of C, 
</f[o]-[9o]- S ( - l ) ' M ^ - ) ] 
where (/)a and a(7) are respectively the first /- and the lasty-faces of a. 
The purpose of this Appendix is to construct a natural chain map 
liF:F(C)-»C*(tiM) 
(on the category of pointed differentiable spaces), where C* denotes the 
normalized cubical chain complex. (Recall that our convention specifies 
degeneracy with respect to the first coordinate.) 
Theorem A4.1 is an adaptation of a theorem of Adams [1] that, for a 
simply connected topological space M,\iF induces a homology isomorphism. 
The naturality of fxF makes such an isomorphism differentiably meaningful 
for topological differentiable spaces. For example, if M is a simply connected 
manifold, then the isomorphism 
^ : / / ( F ( A ( M ) X o ) ) « ^ ( Q M ) 
becomes valid in the smooth sense. 
Our construction of fiF differs technically from that of Adams in order to 
take care of differentiability requirements and to allow possible applications 
to certain nonsimply connected cases. On the large, we follow Adams' 
original work, which is geometrical and suits the needs of this Appendix. A 
recent result of Dwyer [32] seems to indicate that Theorem A4.1 can be 
improved to include the case where irx(M) acts nilpotently on HJQM). 
Al. Moore paths. A usual Moore path is a map [0,#] -» Af, where a > 0. 
Moore paths possess the advantage of having an associative multiplication. In 
the same spirit, we define a Moore path of a differentiable space M to be a 
pair (y,a), where y: / -» M is a (smooth) path, and a is a nonnegative number 
which can become zero only when y is a constant path. Denote by P(M) the 
differentiable subspace of P(M) X R consisting of all Moore paths of M. 
If (y\a') and (y",a") are Moore paths of M with y'(l) = y"(0), define the 
product 
(y,a) - (yV) * (y",a") 
such that a = a' + a" and 
J y W < ) > 
for/e[0,fl'/a], 
|y"((ö' - a') I a") 
for/ 
e[a'/a,\]9 
provided a' > 0 and a" > 0. When a' = 0 (resp. a" = 0), define y = y" (resp. 
y'). Of course, the product exists only when the map y: I -> M is indeed a 
plot of M. 
Let ÜM (resp. P(M;-,x0), 
P(M;x0,-)) be the differentiable subspace of 
P(M) consisting of all Moore paths (y,#) with y E ÜM (resp. P(M\ — ,x0), 
P(M;x0,-)). 
Every plot <*:[/-» P(M) can be taken as a pair (a,a) where a: U'-» P(M) 
is a plot and a: U --> R is a nonnegative valued function on £/. We say that a 
plot a = (a,#) of P(M) is smoothed if a is strictly positive and if the plot a 
starts and ends smoothly. (See §2.2.) 
Let a: U-+ P(M) and a': U' -* £(M) be smoothed plots with a(£)0) = 
JC0 = a'(£')(0), V(£,0 E U X U'. Let 77 and 77' be projections from U X U' to 
(/ and I/' respectively. Define 
a *«' = (0, a + a'): 1/ X 
Uf->P(M) 
by (£,£') h> a(0 * «'(£')• According to Corollary, Lemma 2.2.1, /? is a plot of 
P(M) resulting from the plots a ° m, a' ° m' and the function a /(a + a'). 
Moreover, the plot /? starts and ends smoothly. Thus there is an associative 
multiplication for the set of smoothed plots of ÏÏM. In particular, if a and a' 
are smoothed cubes of QM, verify that 
(Al.l) 
a (a * a')-da 
* a' + (-l)de8^a * 3a'. 
Write r}Xo = (yXofi) EÜM. Then the 0-cube (TJX^ serves as a unit element 
for the multiplication * of smoothed plots of ÜM. 
Let t>0,..., vn be the vertices of the standard «-simplex A", which is 
embedded in Rn+l so that v0 = (1,0,. . . , 0), vx = (0,1,0,..., 0 ) , . . . , vn = 
(0 
0,1). 
In the remainder of this section, we are going to construct, inductively on 
n > 1, cubes 0n: 7"-1-» P(A": v0,vn), which will be used to construct the 
chain map \iF. 
A cube <t>: In -> U C Rm is said to be constant along normals to /" if, if 
there exists e > 0 such that, for any J e f , 9<^/3|' = 0 when either £' < e 
or 1 - £' < e, 1 < i < n. 
LEMMA Al.l. Let U be a convex subset of Rm. Let \p: / w + i-» U be a 
continuous map such that its restriction to each n-face of In+l is smooth and 
constant along normals to its boundary. Then \p can be extended to a smooth 
map<t>:In+l-+ U. 
PROOF. First extend \p to a neighborhood N of 7W+I in 7"+1 such that ^ is 
constant along normals to ƒn+1. Choose x0 G U and set
