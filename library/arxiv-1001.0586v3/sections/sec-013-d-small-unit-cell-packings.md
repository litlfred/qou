---
doc_id: arxiv-1001.0586v3
doc_title: "Dense Crystalline Dimer Packings of Regular Tetrahedra Elizabeth R. Chen ∗"
section_id: sec-013-d-small-unit-cell-packings
section_title: "D Small unit cell packings"
section_number: null
pages: 37-43
source_pdf: arxiv-1001.0586v3.pdf
source_sha256: d04fd8d4f8c696ae
toc_source: outline
doc_brief: "Dense Crystalline Dimer Packings of Regular Tetrahedra Elizabeth R. Chen ∗ — 15 sections: Front matter; I Introduction; II Analytical construction"
---
D1 The clusters are
+B1 = +B[o,p,q,r ]
The cluster vertices are
o =⟨+1, +1, +1⟩
p =⟨+1,−1,−1⟩
q =⟨−1, +1,−1⟩
r =⟨−1,−1, +1⟩
The neighbors of B1 are
B1 +a B1 +b B1 +c
B1−a B1−b B1−c
B1 +a +b B1 +b +c B1 +c +a
B1−a−b B1−b−c B1−c−a
B1 +a +b +c
B1−a−b−c
The linear incidence conditions are
E[o,p ]∩ (E[q,r ] +a)⁄=∅
E[o,q ]∩ (E[r,p ] +b)⁄=∅
E[o,r ]∩ (E[p,q ] +c)⁄=∅
F [o,p,q ]∩ (V [r] +a +b)⁄=∅
F [o,q,r ]∩ (V [p] +b +c)⁄=∅
F [o,r,p ]∩ (V [q] +c +a)⁄=∅
V [o]∩ (F [p,q,r ] +a +b +c)⁄=∅
optimize (3 free parameters)
The lattice vectors are
a =
⟨
+2,− 1
3,− 1
3
⟩
b =
⟨
− 1
3, +2,− 1
3
⟩
c =
⟨
− 1
3,− 1
3, +2
⟩
The lattice volume and packing density are
V = det[a,b,c ] = 196
27
φ = 1· 8
3/V = 18
49
D2 The clusters are
+B1 = +B[o,p,q,r ]
−B1 =−B[o,p,q,r ]
The cluster vertices are
o =⟨+1, +1, +1⟩
p =⟨+1,−1,−1⟩
q =⟨−1, +1,−1⟩
r =⟨−1,−1, +1⟩
The neighbors of B1 are
B1 +a +b B1 +b +c B1 +c +a
B1−a−b B1−b−c B1−c−a
B1 + 2a +b +c B1 + 2b +c +a B1 + 2c +a +b
B1− 2a−b−c B1− 2b−c−a B1− 2c−a−b
B1 + 2a + 2b + 2c
B1− 2a− 2b− 2c
d− B1 +a d − B1 +b d − B1 +c
d− B1−a d − B1−b d − B1−c
d− B1 +a +b +c
d− B1−a−b−c
The linear incidence conditions are
E[o,r ]∩ (E[p,q ] +a +b)⁄=∅
E[o,p ]∩ (E[q,r ] +b +c)⁄=∅
E[o,q ]∩ (E[r,p ] +c +a)⁄=∅
F [o,q,r ]∩ (V [p] + 2a +b +c)⁄=∅
E[o,r,p ]∩ (V [q] + 2b +c +a)⁄=∅
F [o,p,q ]∩ (V [r] + 2c +a +b)⁄=∅
V [o]∩ (F [p,q,r ] + 2a + 2b + 2c)⁄=∅
F [o,q,r ]∩ (d−F [o,q,r ] +a)⁄=∅
F [o,p,q ]∩ (d−F [o,p,q ]−b)⁄=∅
F [o,r,p ]∩ (d−F [o,r,p ]−c)⁄=∅
F [o,p,q ]∩ (d−F [o,p,q ] +a +b +c)⁄=∅
F [p,q,r ]∩ (d−F [p,q,r ]−a−b−c)⁄=∅
optimize (2 free parameters)
The lattice vectors are
a = 1
3
⟨
−7 +
√
10,−19 + 7
√
10, +16− 4
√
10
⟩
b = 1
3
⟨
+7− 1
√
10,−7 + 1
√
10,−10 + 4
√
10
⟩
c = 1
3
⟨
−1 + 1
√
10, +25− 7
√
10, +2− 2
√
10
⟩
d = 1
3
⟨
−1 + 1
√
10, +9− 3
√
10,−8 + 2
√
10
⟩
The lattice volume and packing density are
V = 2 det[a,b,c ] = det[a +b,b +c,c +a] = 16
27(139− 40
√
10)
φ = 2· 8
3/V = 9/(139− 40
√
10)
D3 The clusters are
+B1 = +B[o,p,q,r ]
−B1 =−B[o,p,q,r ]
TB1 =TB [o,p,q,r ]
The cluster vertices are
o =⟨+1, +1, +1⟩
p =⟨+1,−1,−1⟩
q =⟨−1, +1,−1⟩
r =⟨−1,−1, +1⟩
T = 1
3
[
+1 −2 −2
−2 +1 −2
−2 −2 +1
]
reﬂection through the plane +x +y +z = 0
The neighbors of B1 are
B1 +a−b B1 +b−c B1 +c−a
B1−a +b B1−b +c B1−c +a
B1 + 2d
B1− 2d
−B1−a − B1−a − B1−c
TB1 +d +a T B1 +d +b T B1 +d +c
TB1−d +a T B1−d +b T B1−d +c
The linear incidence conditions are
E[r,p ]∩ (V [q] +a−b)⁄=∅
E[p,q ]∩ (V [r] +b−c)⁄=∅
E[q,r ]∩ (V [p] +c−a)⁄=∅
V [o]∩ (F [p,q,r ] + 2d)⁄=∅
F [o,q,r ]∩ (−F [o,q,r ]−a)⁄=∅
F [o,r,p ]∩ (−F [o,r,p ]−b)⁄=∅
F [o,p,q ]∩ (−F [o,p,q ]−c)⁄=∅
E[o,p ]∩ (TE [o,q ] +d +a)⁄=∅
E[o,q ]∩ (TE [o,r ] +d +b)⁄=∅
E[o,r ]∩ (TE [o,p ] +d +c)⁄=∅
F [p,q,r ]∩ (TF [p,q,r ]−d +a)⁄=∅
F [p,q,r ]∩ (TF [p,q,r ]−d +b)⁄=∅
F [p,q,r ]∩ (TF [p,q,r ]−d +c)⁄=∅
The lattice vectors are
a =⟨+1,−1, 0⟩
b =⟨0, +1,−1⟩
c =⟨−1, 0, +1⟩
d =
⟨
+ 2
3, + 2
3, + 2
3
⟩
The lattice volume and packing density are
V = 2 det[d +a,d +b,d +c] = 12
φ = 3· 8
3/V = 2
3
D5 The clusters are
+B5 = +(F2∪ Bp∪ Bq∪ Br)
F2 =B[o,p,q,r ]∪B[so,p,q,r ]
Bp =d +TpB[sp,q,r,o ]
Bq =e +TqB[sq,r,o,p ]
Br =f +TrB[sr,o,p,q ]
The cluster vertices are
o =⟨+1, +1, +1⟩
p =⟨+1,−1,−1⟩
q =⟨−1, +1,−1⟩
r =⟨−1,−1, +1⟩
s =− 5
3
Tθ
⟨i,j,k⟩ = (cosθ)
[
1 0 0
0 1 0
0 0 1
]
+ (sinθ)
[
0 −k +j
+k 0 −i
−j +i 0
]
+ (1− cosθ)
[
ii ji ki
ij jj kj
ik jk kk
]
rotation by θ about the unit vector⟨i,j,k⟩
Tp =Tα
⟨−1,+1,+1⟩/
√
3
Tq =Tβ
⟨+1,−1,+1⟩/
√
3
Tr =Tγ
⟨+1,+1,−1⟩/
√
3
The neighbors of B5 are
B5 +a B5 +b B5 +c
B5−a B5−b B5−c
B5 +a−b B5 +b−c B5 +c−a
B5−a +b B5−b +c B5−c +a
The linear incidence conditions are
F [o,q,r ]∩ (d +TpF [o,q,r ])⁄=∅
F [o,r,p ]∩ (e +TqF [o,r,p ])⁄=∅
F [o,p,q ]∩ (f +TrF [o,p,q ])⁄=∅
(f +TrE[o,q ])∩ (d +TpE[o,q ])⁄=∅
(d +TpE[q,r ])∩ (e +TqE[o,r ])⁄=∅
(e +TqE[r,o ])∩ (f +TrE[o,p ])⁄=∅
E[o,p ]∩ (E[so,q ] +a)⁄=∅
(d +TpE[sp,q ])∩ (E[so,r ] +b)⁄=∅
(e +TqF [sq,o,p ])∩ (V [so] +a)⁄=∅
(f +TrE[o,q ])∩ (E[so,p ] +b)⁄=∅
(d +TpE[sp,r ])∩ (E[so,q ] +c)⁄=∅
(e +TqE[sq,o ])∩ (f +TrE[sr,p ] +c)⁄=∅
(f +TrE[sr,o ])∩ (e +TqE[sq,p ] +b)⁄=∅
(d +TpE[r,o ])∩ (f +TrE[sr,q ] +c)⁄=∅
(e +TqV [sq])∩ (d +TpF [sp,q,r ] +a−b)⁄=∅
(f +TrE[sr,o ])∩ (e +TqE[sq,p ] +b−c)⁄=∅
(d +TpE[q,r ])∩ (f +TrE[sr,o ] +c−a)⁄=∅
F [so,q,r ]∩ (f +TrV [sr] +c−a)⁄=∅
optimize (3 free parameters)
The lattice vectors are
a⟨+2.59649957, +0.85417034, +1.06467162⟩
b⟨−0.14944338, +2.53196005, +0.58678219⟩
c⟨−0.02900844,−0.61508232, +2.49547175⟩
d⟨+0.02462012,−0.05626441, +0.08088453⟩
e⟨−0.03576085,−0.12004584,−0.08428499⟩
f⟨−0.04295985, +0.03620318,−0.00675668⟩
α +.07518716
β−.08591647
γ +.04543238
The lattice volume and packing density are
V = det[a,b,c ]17.82301085
φ = 5· 8
3/V. 74809657
D6 The clusters are
+F2 = +(B[o,p,q,r ]∪B[p,q,r,s ])
−F2 =−(B[o,p,q,r ]∪B[p,q,r,s ])
−B1 =−B[o,p,q,r ]
+B1 = +B[o,p,q,r ]
The cluster vertices are
o =⟨+1, +1, +1⟩
p =⟨+1,−1,−1⟩
q =⟨−1, +1,−1⟩
r =⟨−1,−1, +1⟩
s =
⟨
− 5
3,− 5
3,− 5
3
⟩
The neighbors of F2 are
F2 +a−b F2 +b−c F2 +c−a
F2−a +b F2−b +c F2−c +a
F2 +d
F2−d
e +f− F2−a e +f− F2−b e +f− F2−c
e− B1 +a e − B1 +b e − B1 +c
f + B1 +a f + B1 +b f + B1 +c
The linear incidence conditions are
V [p]∩ (F [o,q,r ] +a−b)⁄=∅
V [q]∩ (F [o,r,p ] +b−c)⁄=∅
V [r]∩ (F [s,p,q ] +c−a)⁄=∅
E[o,p ]∩ (E[s,r ] +d)⁄=∅
F [s,q,r ]∩ (e +f−F [s,q,r ]−a)⁄=∅
F [s,r,p ]∩ (e +f−F [s,r,p ]−b)⁄=∅
F [s,p,q ]∩ (e +f−F [s,p,q ]−c)⁄=∅
F [o,p,q ]∩ (e−F [o,p,q ] +a)⁄=∅
F [o,q,r ]∩ (e−F [o,q,r ] +b)⁄=∅
F [o,r,p ]∩ (e−F [o,r,p ] +c)⁄=∅
E[o,p ]∩ (f +E[q,r ] +d +a)⁄=∅
E[o,q ]∩ (f +E[r,p ] +d +b)⁄=∅
E[o,r ]∩ (f +E[p,q ] +d +c)⁄=∅
(f +F [o,q,r ] +d +a)∩ (e−F [o,q,r ] +c)⁄=∅
optimize (1 free parameter)
The lattice vectors are
a = 1
4104
⟨
−3069 + 11
√
396129,−2382 + 2
√
396129,−3369− 1
√
396129
⟩
b = 1
4104
⟨
+17694− 34
√
396129, +27651− 37
√
396129, +3777− 7
√
396129
⟩
c = 1
4104
⟨
−14625 + 23
√
396129,−25269 + 35
√
396129,−408 + 8
√
396129
⟩
d = 1
4104
⟨
+22629− 19
√
396129,−30903 + 65
√
396129, +4152 + 8
√
396129
⟩
e = 1
4104
⟨
+4131− 5
√
396129, +2382− 2
√
396129,−3777 + 7
√
396129
⟩
f = 1
1026
⟨
−2838 + 2
√
396129, +2865− 7
√
396129, +1116− 4
√
396129
⟩
The lattice volume and packing density are
V = det[d +a,d +b,d +c] = 1
701784(97802181− 132043
√
396129)
φ = 6· 8
3/V = 11228544/(97802181− 132043
√
396129)
D10 The clusters are
+E5 = +(B1∪ E4)
−E5 =−(B1∪ E4)
B1 =B[t,u,v,w ]
E4 =B[o,p,v,w ]∪B[p,q,v,w ]∪B[q,r,v,w ]∪B[r,s,v,w ]
The cluster vertices are
o =
√
6
⟨
− 4
9,− 4
9,− 7
9
⟩
p =
√
6
⟨
− 2
3,− 2
3, + 1
3
⟩
q =
√
6⟨0, 0, +1⟩
r =
√
6
⟨
+ 2
3, + 2
3, + 1
3
⟩
s =
√
6
⟨
+ 4
9, + 4
9,− 7
9
⟩
t =⟨+1, +1,−2⟩
u =⟨−1,−1,−2⟩
v =⟨−1, +1, 0⟩
w =⟨+1,−1, 0⟩
The neighbors of E5 are
E5 +a +b E5 +b +c E5 +c +a
E5−a−b E5−b−c E5−c−a
d− E5 +a d − E5 +b d − E5 +c
d− E5−a d − E5−b d − E5−c
d− E5 +a +b +c
d− E5−a−b−c
The linear incidence conditions are
V [t]∩ (F [p,q,v ] +a +b)⁄=∅
E[r,v ]∩ (E[p,w ] +b +c)⁄=∅
F [q,r,w ]∩ (V [u] +c +a)⁄=∅
F [t,u,v ]∩ (d−F [t,u,v ] +b)⁄=∅
F [t,u,w ]∩ (d−F [t,u,w ]−c)⁄=∅
F [o,p,v ]∩ (d−F [o,p,v ]−a)⁄=∅
F [r,s,w ]∩ (d−F [r,s,w ] +a)⁄=∅
F [q,r,v ]∩ (d−F [q,r,v ] +c)⁄=∅
F [p,q,w ]∩ (d−F [p,q,w ]−b)⁄=∅
F [r,s,v ]∩ (d−F [r,s,v ] +a +b +c)⁄=∅
F [o,p,w ]∩ (d−F [o,p,w ]−a−b−c)⁄=∅
optimize (1 free parameter)
The lattice vectors are
a = 1
21540
⟨
+16713 + 14822
√
6,−25455 + 13840
√
6, 0
⟩
b = 1
7180
⟨
−2656 + 561
√
6, +14440− 2385
√
6,−7285− 4835
√
6
⟩
c = 1
7180
⟨
−2656 + 561
√
6, +14440− 2385
√
6, +7285 + 4835
√
6
⟩
d = 1
7180
⟨
0, 0,−4339 + 1889
√
6
⟩
The lattice volume and packing density are
V = 2 det[a,b,c ] = 1
370146232(7885808912 + 1639809563
√
6)
φ = 10· 8
3/V = 29611698560/(23657426736 + 4919428689
√
6)
