---
doc_id: arxiv-math-0401152v2
doc_title: "Classification des variétés approximativement kähleriennes homogènes"
section_id: sec-004-5-lespace-des-drapeaux
section_title: "L'espace des drapeaux"
section_number: 5
pages: 15-19
source_pdf: 0401152v2.pdf
source_sha256: 7cac3fb9925c754a
toc_source: outline
doc_brief: "Classification des variétés approximativement kähleriennes homogènes — 9 sections: Front matter; Introduction; Préliminaires"
---
L’espace des drapeaux F(1,2) d’un espace vectoriel hermitien Æ de dimension 3 est
l’espace des couples (1, p) où 1 est une droite de E et p un plan contenant cette droite.
Il apparaît naturellement dans notre liste comme SU(3)/S1 x St mais on peut aussi
l'écrire U(3)/U(1) x U(1) x U(1) : un point ({,p) est autrement défini par une base or-
thonormée (ey, €2, e3) telle que 1 = Ce, et (e1, e2) est une base orthonormée de p; l’action
naturelle de U(3) sur E induit une action sur les drapeaux dont le groupe d’isotropie
en un point (/,p) est formé d’endomorphismes qui préservent les trois droites complexes
Ce), Ces, Ces, c'est à dire d’endorphismes diagonaux dans la base (e1, €2, e3). De façon
équivalente il existe trois fibrations F(1,2) — CP(2) à fibres isométriques à CP(1).
Sur la fibre de la première c’est la droite qui varie dans le plan, sur celle de la seconde
c’est le plan autour de la droite et sur la fibre de la troisième, la deuxième droite du
plan, Ce, est fixe et la droite / varie dans le plan orthogonal et le plan p avec elle
autour de eg. En fait chacune de ces fibrations est la fibration d’un espace de twisteurs
au-dessus d’une variété de dimension 4. Cela permet que F(1,2) soit muni naturelle-
ment de trois structures kähleriennes puis, par variation canonique de la submersion
riemannienne, d’une structure NK (voir [T4] pour la construction d’une variété NK à
partir d’une submersion kählerienne générale, [2] pour les espaces de twisteurs NK.)
Pour chercher toutes les structures NK de F(1,2) on ne privilégie aucune fibration ou
aucune direction complexe associée à un point de l’espace de drapeaux, on regarde la
représentation complexe Ad(H) de H = U(1) x U(1) x U(1) associée au plongement
naturel dans G = U(3). Tous les plongements de H dans G sont conjugués et induisent
le méme espace homogéne G/H en fin de compte car leur image est un tore maximal.
On choisit un supplémentaire m, Ad(H) invariant.

Lemme 5.1. L'espace des métriques invariantes presque hermitiennes de F(1,2) est de
dimension 3

Démonstration. La représentation complexe Ad(H) sur m (ou la représentation linéaire
isotropique) est réductible : elle se décompose en une somme de trois représentations
irréductibles. En effet si on représente habituellement U(3) par les matrices unitaires et
le sous-groupe H = St x St x S1 par les matrices diagonales, u(3) est l’ensemble des
16

matrices anti-hermitiennes et l’ensemble € des matrices avec des zéros sur la diagonale
est un supplémentaire évident de 6. Or il est Ad(H)-invariant. En fait si on note

0 a b
Va,b,ce C (a,b,c) 2 az 0 ¢
—b -t 0
| | | eT 0 0
(22) Adita,b,c) = (eit-a ep ec) où h= | 0 e 0 |eH
0 O0 et

On le scinde en trois sous-espaces invariants :
= {(a,0,0)|aeC}
m = {(0,b,0)[beC}
et n = {(0,0,c) | ce C}

On voit par (22) que
(23) (b.]=, [b,m]=m, [bn] =n

La représentation Ad(H) restreinte à , m ou n est irréductible et l’espace des produits
scalaires Ad(H)-invariants de € ou de façon équivalente l’espace des métriques invari-
antes de F(1,2) est de dimension 3. O

De plus on peut calculer
[(a, 0,0), (0,b,0)] = (0,0, —ab)
[(a,0,0),(0,0,c)] = (0, ac, 0)
[(0, b, 0), (0,0,c)] = (—bc,0,0)

et
iz 0 0
[(a, 0,0), (a’,0,0)]} = | 0 —iz 0 où z = 2/m(aa')
0 0 0
et de méme pour m et n si bien que
(24) [|] Cb, [mm] ch, [n,n] Ch
(25) [Lm =n, [mn] =, [nJ=m

Ces relations sont compatibles avec celles calculées par les auteurs de [2] p141 où notre
« ®m» est noté «m». On considère comme eux le produit scalaire sur u(3) donné par :

(X|Y) = —5Re(tr(XY))

Les trois sous-espaces invariants sont deux à deux orthogonaux, on peut donc appliquer
une homotétie dans chacun et obtenir encore une métrique invariante. En fait on les
obtient toutes de cette façon. On note g la métrique invariante associée aux coefficients
d’homotétie r, s,t €]0; +00[ c’est à dire au produit scalaire

G1) = rh de + SCT) mem + EC) cn
17

C'est la métrique d’une submersion riemannienne au-dessus de CP(2) muni de la métrique
standard si et seulement si deux paramètres, supposons r et s, sont égaux à 1. Alors n
est l’espace tangent à la fibre en l’origine et (24) exprime que les fibres sont totalement
géodésiques. Puisqu’il s’agit de la fibration d’un espace de twisteur au-dessus d’une
variété d’Einstein auto-duale de courbure scalaire égale à 24, le théorème de Hitchin
(0) ou Friedrich ([4]) dit que (F (1,2), g) est kählerienne si et seulement si le troisième
paramètre { vaut 2. De plus par un autre théorème de Friedrich dans

Theorème 5.2. Soit (M*,g) une variété riemannienne de dimension 4. Si son espace
de twisteurs Z  M, muni de la métrique 1*g + tds?, où ds? est la métrique standard
de CP(1), est d’Einstein pour un certain t > 0, alors (M, g) est auto-duale, d’Einstein,

à courbure scalaire strictement positive R, et t vaut F ou a

elle est d’Einstein si et seulement si t = 1 ou t = 2. Dans le premier cas elle est donc
Kähler-Einstein, dans le second il s’avére (voir [2], p145) qu'elle est strictement NK.
Comme en dimension 6 une variété NK est kählerienne ou d’Einstein ({6]), les seules
possibilités que la variété soit NK dans le cas où deux paramètres sont égaux, par
exemple r = s, sont finalement t = 2r = 2s ett=r=s.

A cause de (23), (24), (25), on cherche une application A : t + so(t), représentant la
connexion de Levi-Civita de g, de la forme

A(X)U = al[X,U]
A(U)A = BU, A]
MA)X = 4A, X]
MX)Y = AWU)V = A(A)B =0
ot X,Y €, U,V © met A,B en. Par (2) on a alors
A(U)X = (1—a)[U, X]
A(AJU = (1-—B)[A,U]

A(X)A = (1-)IX, A]

En prenant dans (I) X € ,Y € m,Z € n puis en permutant circulairement on obtient
les conditions, d’ailleurs suffisantes

at = (1- 4)s
(26) Br = (1-a)jt
ys = (1-£)r

Lemme 5.3. Les seules structures presque compleres invariantes de l’espace des dra-
peaux, compatibles avec g, sont celles représentées par la multiplication par +i de chacun
des trois nombres complexes intervenant dans l’écriture des matrices de €.

Démonstration. On note de la même façon J une structure presque complexe invariante
de F(1,2) ou l’endomorphisme de carré —1 de € qui la représente. Si on note

VaeC, J(a,0,0) = (a’,b’,c’)
18

er 0 0
Ad; J(a,0,0) = (eal eye cl) pourrh={ 0 e® 0 | EH
0 O et

Dans l’autre sens
Adj(a, 0,0) = (e'-a, 0,0)
On choisit de faire s = t. Alors il faut quels que soient r et s

(a',0',c) = JAdn(a, 0,0) = AdnJ(a,0,0) = (a’, eh, ec)

car l'égalité centrale doit être vraie quel que soit h € H. La seule solution est que
b' = € = 0 quel que soit a € C. On procède de la même manière pour les deux autres
sous-espaces et on trouve que J préserve , m et n. Sur ces sous-espaces de dimension 2,
ce ne peut-être que la rotation d’angle + par rapport à (.|-)|x, (-|-)|mxm ou (-|.)|nxae D

On note dans la suite €1, €2, €3 les nombres, égaux à +1, tels que
J (a,b,c) = (e1a, —€2b, eac)

Puisqu’on connait la connexion de Levi-Civita V on peut calculer VJ. En exprimant
qu’il doit être antisymétrique :

(Vx J)¥ =—-(Vy J)X

on obtient des conditions sur €1, €2,€3 et a, 3,7. Les trois sous-espaces étant préservés
par J, (VxJ)Y =0 dès que X,Y appartiennent au même. Les autres cas donnent :

(27) Bla tes) = (1—)(e1 + €2)
y(a +e) = (1—a)(e+e)

Si les trois signes sont égaux a = 1—a, c’est à dire a = à puis B= y= 3. En reportant
dans (26) on trouve r = s = t, c’est à dire que g est un multiple strictement positif de la
métrique NK connue. S’il y a deux signes distincts en revanche toutes les lignes de (27)
sont nulles c’est à dire VJ = 0 et selon desquels il s’agit un paramètre dans l’écriture de
la métrique est égal à la somme des deux autres. On appelle ces métriques g\,, (quand a
est nul : les coefficients de la métrique sont alors s = À, = pet r = A+}), g\, (lorsque
8 = 0) et g\, (7 = 0), pour chaque couple de nombres (A, y) strictement positifs. On a
démontré la

Proposition 5.4. L'espace des drapeaux peut-être muni d'une seule métrique stricte-
ment NK homogène, trois-symétrique, à un changement d'échelle près, et des seules
métriques kähleriennes homogènes g\u, Dp et Kw À, €]0; +00[. Ces dernières, lorsque
À = y, correspondent, à un changement d'échelle près, à la métrique kählerienne na-
turelle de l’espace de twisteur de CP(2), la fibration étant réalisée de trois façons dif-
férentes à partir de F(1,2).
19
