---
doc_id: arxiv-1001.0586v3
doc_title: "Dense Crystalline Dimer Packings of Regular Tetrahedra Elizabeth R. Chen ∗"
section_id: sec-012-c-computations
section_title: "C Computations"
section_number: null
pages: 30-37
source_pdf: arxiv-1001.0586v3.pdf
source_sha256: d04fd8d4f8c696ae
toc_source: outline
doc_brief: "Dense Crystalline Dimer Packings of Regular Tetrahedra Elizabeth R. Chen ∗ — 15 sections: Front matter; I Introduction; II Analytical construction"
---
C0vec Vector space⟨x,y,z⟩
The cluster vertices are
o =⟨+2, +2, +2⟩
p =⟨+2,−1,−1⟩
q =⟨−1, +2,−1⟩
r =⟨−1,−1, +2⟩
s =⟨−2,−2,−2⟩
The cluster volume is
U = 1
6 det[o−p,o−q,o−r] + 1
6 det[s−p,s−q,s−r] = 18
The lattice vectors are
a =
⟨
ax,ay,az
⟩
b =
⟨
bx,by,bz
⟩
c =
⟨
cx,cy,cz
⟩
d =
⟨
dx,dy,dz
⟩
The lattice volume and packing density are
V = 2 det[a,b,c ] = det[a +b,b +c,c +a]
φ = 2U/V = 36/V
C0pac Packing parameter space⟨u,v,w⟩
The linear incidence conditions are
G±
a, G±
b, G±
c, G±
abc, Ga+b⟨
ax,by,cz
⟩
=
⟨
u + 27
10,v + 51
20,w + 753
320
⟩
The lattice vectors are
a =
⟨ 27
10 +u, 21
20−v,− 3
20 + 2u +v
⟩
b =
⟨
− 3
10−u, 51
20 +v, 27
20− 2u−v
⟩
c =
⟨ 129
160− 2u + 4v + 2w,− 237
320−u + 2v + 3w, 753
320 +w
⟩
d =
⟨ 1
10 +u,− 1
20 +u +v,− 1
20 +u−v
⟩
The lattice volume and packing density are
V = 2 det[a,b,c ] = 9
25(117 + 60u2− 80uv− 80v2)
φ = 36/V = 100/(117 + 60u2− 80uv− 80v2)
C1∂V /C1opt Optimal plane u = 2
5v
The lattice volume function is a rotated parabolic hyperboloid
V = 9
25(117 + 60u2− 80uv− 80v2)
The contours (of constant V ) are rotated hyperbolas
3
5u2− 4
5uv− 4
5v2 = 1
36V− 117
100
The asymptotes (of the hyperbolas) are
u = +2v
u =− 2
3v
The 2 maximal lines have slope du/dv =−6
⟨
+ 3
160, + 3
64,− 3
80
⟩
+u
⟨
1,− 1
6, + 5
6
⟩
⟨
− 3
160,− 3
64, + 3
80
⟩
+u
⟨
1,− 1
6, + 1
2
⟩
The contours have slope du/dv =−6 when
u = + 2
5v
C1a−b/C1cen Central plane u = 0
The linear incidence conditions are
G±
a, G±
b, G±
c, G±
abc, Ga+b, Ha−b⟨
by,cz
⟩
=
⟨
v + 51
20,w + 753
320
⟩
The lattice vectors are
a =
⟨ 27
10, 21
20−v,− 3
20 +v
⟩
b =
⟨
− 3
10, 51
20 +v, 27
20−v
⟩
c =
⟨ 129
160 + 4v + 2w,− 237
320 + 2v + 3w, 753
320 +w
⟩
d =
⟨ 1
10,− 1
20 +v,− 1
20−v
⟩
The lattice volume and packing density are
V = 9
25(117− 80v2)
φ = 100/(117− 80v2)
C1b+c Boundary plane +u +v−w = 33
320
The linear incidence conditions are
G±
a, G±
b, G±
c, G±
abc, Ga+b, Hb+c⟨
ax,by
⟩
=
⟨
u + 27
10,v + 51
20
⟩
The lattice vectors are
a =
⟨ 27
10 +u, 21
20−v,− 3
20 + 2u +v
⟩
b =
⟨
− 3
10−u, 51
20 +v, 27
20− 2u−v
⟩
c =
⟨ 3
5 + 6v,− 21
20 + 2u + 5v, 9
4 +u +v
⟩
d =
⟨ 1
10 +u,− 1
20 +u +v,− 1
20 +u−v
⟩
The lattice volume and packing density are
V = 9
25(117 + 60u2− 80uv− 80v2)
φ = 100/(117 + 60u2− 80uv− 80v2)
C1c+a Boundary plane−3v−w = 33
320
The linear incidence conditions are
G±
a, G±
b, G±
c, G±
abc, Ga+b, Hc+a⟨
ax,by
⟩
=
⟨
u + 27
10,v + 51
20
⟩
The lattice vectors are
a =
⟨ 27
10 +u, 21
20−v,− 3
20 + 2u +v
⟩
b =
⟨
− 3
10−u, 51
20 +v, 27
20− 2u−v
⟩
c =
⟨ 3
5− 2u− 2v,− 21
20−u− 7v, 9
4− 3v
⟩
d =
⟨ 1
10 +u,− 1
20 +u +v,− 1
20 +u−v
⟩
The lattice volume and packing density are
V = 9
25(117 + 60u2− 80uv− 80v2)
φ = 100/(117 + 60u2− 80uv− 80v2)
C1b−c Boundary plane−u + 2w = 3
32
The linear incidence conditions are
G±
a, G±
b, G±
c, G±
abc, Ga+b, Hb−c⟨
ax,by
⟩
=
⟨
u + 27
10,v + 51
20
⟩
The lattice vectors are
a =
⟨ 27
10 +u, 21
20−v,− 3
20 + 2u +v
⟩
b =
⟨
− 3
10−u, 51
20 +v, 27
20− 2u−v
⟩
c =
⟨ 9
10−u + 4v,− 3
5 + 1
2u + 2v, 12
5 + 1
2u
⟩
d =
⟨ 1
10 +u,− 1
20 +u +v,− 1
20 +u−v
⟩
The lattice volume and packing density are
V = 9
25(117 + 60u2− 80uv− 80v2)
φ = 100/(117 + 60u2− 80uv− 80v2)
C1c−a Boundary plane−u + 4v + 2w = 3
32
The linear incidence conditions are
G±
a, G±
b, G±
c, G±
abc, Ga+b, Hc−a⟨
ax,by
⟩
=
⟨
u + 27
10,v + 51
20
⟩
The lattice vectors are
a =
⟨ 27
10 +u, 21
20−v,− 3
20 + 2u +v
⟩
b =
⟨
− 3
10−u, 51
20 +v, 27
20− 2u−v
⟩
c =
⟨ 9
10−u,− 3
5 + 1
2u− 4v, 12
5 + 1
2u− 2v
⟩
d =
⟨ 1
10 +u,− 1
20 +u +v,− 1
20 +u−v
⟩
The lattice volume and packing density are
V = 9
25(117 + 60u2− 80uv− 80v2)
φ = 100/(117 + 60u2− 80uv− 80v2)
C2sym Symmetric line⟨0, 0, 0⟩ +w⟨0, 0, 1⟩
The linear incidence conditions are
G±
a, G±
b, G±
c, G±
abc, Ga+b, Ha−b,∂V⟨
by,cz
⟩
=
⟨
v + 51
20,w + 753
320
⟩
,v = 0 [min V ]
The lattice vectors are
a =
⟨ 27
10, 21
20,− 3
20
⟩
b =
⟨
− 3
10, 51
20, 27
20
⟩
c =
⟨ 129
160 + 2w,− 237
320 + 3w, 753
320 +w
⟩
d =
⟨ 1
10,− 1
20,− 1
20
⟩
The lattice volume and packing density are
V = 1053
25
φ = 100
117
C2+
min Minimal line
⟨
0, 0, + 3
64
⟩
+u
⟨
1, 0, + 1
2
⟩
The linear incidence conditions are
G±
a, G±
b, G±
c, G±
abc, Ga+b, Hb−c, Hc−a
ax =u + 27
10
The lattice vectors are
a =
⟨ 27
10 +u, 21
20,− 3
20 + 2u
⟩
b =
⟨
− 3
10−u, 51
20, 27
20− 2u
⟩
c =
⟨ 9
10−u,− 3
5 + 1
2u, 12
5 + 1
2u
⟩
d =
⟨ 1
10 +u,− 1
20 +u,− 1
20 +u
⟩
The lattice volume and packing density are
V = 9
25(117 + 60u2)
φ = 100/(117 + 60u2)
C2−
min Minimal line
⟨
0, 0,− 33
320
⟩
+u
⟨
1,− 1
4, + 3
4
⟩
The linear incidence conditions are
G±
a, G±
b, G±
c, G±
abc, Ga+b, Hb+c, Hc+a
ax =u + 27
10
The lattice vectors are
a =
⟨ 27
10 +u, 21
20 + 1
4u,− 3
20 + 7
4u
⟩
b =
⟨
− 3
10−u, 51
20− 1
4u, 27
20− 7
4u
⟩
c =
⟨ 3
5− 3
2u,− 21
20 + 3
4u, 9
4 + 3
4u
⟩
d =
⟨ 1
10 +u,− 1
20 + 3
4u,− 1
20 + 5
4u
⟩
The lattice volume and packing density are
V = 9
25(117 + 75u2)
φ = 100/(117 + 75u2)
C2+
max Maximal line
⟨
0, + 1
20,− 17
320
⟩
+u
⟨
1,− 1
6, + 5
6
⟩
The linear incidence conditions are
G±
a, G±
b, G±
c, G±
abc, Ga+b, Hb+c, Hc−a
ax =u + 27
10
The lattice vectors are
a =
⟨ 27
10 +u, 1 + 1
6u,− 1
10 + 11
6u
⟩
b =
⟨
− 3
10−u, 13
5− 1
6u, 13
10− 11
6u
⟩
c =
⟨ 9
10−u,− 4
5 + 7
6u, 23
10 + 5
6u
⟩
d =
⟨ 1
10 +u, 0 + 5
6u,− 1
10 + 7
6u
⟩
The lattice volume and packing density are
V = 9
1000(4671 + 25600
9 (u− 3
160)2)
φ = 4000/(4671 + 25600
9 (u− 3
160)2)
C2−
max Maximal line
⟨
0,− 1
20, + 3
64
⟩
+u
⟨
1,− 1
6, + 1
2
⟩
The linear incidence conditions are
G±
a, G±
b, G±
c, G±
abc, Ga+b, Hb−c, Hc+a
ax =u + 27
10
The lattice vectors are
a =
⟨ 27
10 +u, 11
10 + 1
6u,− 1
5 + 11
6u
⟩
b =
⟨
− 3
10−u, 5
2− 1
6u, 7
5− 11
6u
⟩
c =
⟨ 7
10− 5
3u,− 7
10 + 1
6u, 12
5 + 1
2u
⟩
d =
⟨ 1
10 +u,− 1
10 + 5
6u, 0 + 7
6u
⟩
The lattice volume and packing density are
V = 9
1000(4671 + 25600
9 (u + 3
160)2)
φ = 4000/(4671 + 25600
9 (u + 3
160)2)
C3orig Origin⟨0, 0, 0⟩
The linear incidence conditions are
G±
a, G±
b, G±
c, G±
abc, Ga+b⟨
ax,by,cz
⟩
=
⟨
u + 27
10,v + 51
20,w + 753
320
⟩
,⟨u,v,w⟩ =⟨0, 0, 0⟩
The lattice vectors are
a =
⟨
+ 27
10, + 21
20,− 3
20
⟩
b =
⟨
− 3
10, + 51
20, + 27
20
⟩
c =
⟨
+ 129
160,− 237
320, + 753
320
⟩
d =
⟨
+ 1
10,− 1
20,− 1
20
⟩
The lattice volume and packing density are
V = 2 det[a,b,c ] = 1053
25
φ = 36/V = 100
117
C3+
opt Optimal point
⟨
+ 3
160, + 3
64,− 3
80
⟩
The linear incidence conditions are
G±
a, G±
b, G±
c, G±
abc, Ga+b, Hb+c, Hc−a,∂V
ax =u + 27
10,u = + 3
160 [min V ]
The lattice vectors are
a =
⟨
+ 87
32, + 321
320,− 21
320
⟩
=⟨+2.71875, +1.003125,−0.065625⟩
b =
⟨
− 51
160, + 831
320, + 81
64
⟩
=⟨−0.31875, +2.596875, +1.265625⟩
c =
⟨
+ 141
160,− 249
320, + 741
320
⟩
=⟨+0.88125,−0.778125, +2.315625⟩
d =
⟨
+ 19
160, + 1
64,− 5
64
⟩
=⟨+0.11875, +0.015625,−0.078125⟩
The lattice volume and packing density are
V = 42039
1000 = 42.039
φ = 4000
4671≈.856347677156
C3−
opt Optimal point
⟨
− 3
160,− 3
64, + 3
80
⟩
The linear incidence conditions are
G±
a, G±
b, G±
c, G±
abc, Ga+b, Hb−c, Hc+a,∂V
ax =u + 27
10,u =− 3
160 [min V ]
The lattice vectors are
a =
⟨
+ 429
160, + 351
320,− 15
64
⟩
=⟨+2.68125, +1.096875,−0.234375⟩
b =
⟨
− 9
32, + 801
320, + 459
320
⟩
=⟨−0.28125, +2.503125, +1.434375⟩
c =
⟨
+ 117
160,− 45
64, + 153
64
⟩
=⟨+0.73125,−0.703125, +2.390625⟩
d =
⟨
+ 13
160,− 37
320,− 7
320
⟩
=⟨+0.08125,−0.115625,−0.021875⟩
The lattice volume and packing density are
V = 42039
1000 = 42.039
φ = 4000
4671≈.856347677156
C3+
cen Central point
⟨
0, + 1
20,− 17
320
⟩
The linear incidence conditions are
G±
a, G±
b, G±
c, G±
abc, Ga+b, Hb+c, Hc−a, Ha−b
The lattice vectors are
a =
⟨
+ 27
10, +1,− 1
10
⟩
b =
⟨
− 3
10, + 13
5, + 13
10
⟩
c =
⟨
+ 9
10,− 4
5, + 23
10
⟩
d =
⟨
+ 1
10, 0,− 1
10
⟩
The lattice volume and packing density are
V = 5256
125
φ = 125
146
C3−
cen Central point
⟨
0,− 1
20, + 3
64
⟩
The linear incidence conditions are
G±
a, G±
b, G±
c, G±
abc, Ga+b, Hb−c, Hc+a, Ha−b
The lattice vectors are
a =
⟨
+ 27
10, + 11
10,− 1
5
⟩
b =
⟨
− 3
10, + 5
2, + 7
5
⟩
c =
⟨
+ 7
10,− 7
10, + 12
5
⟩
d =
⟨
+ 1
10,− 1
10, 0
⟩
The lattice volume and packing density are
V = 5256
125
φ = 125
146
C3+
sym Symmetric point
⟨
0, 0, + 3
64
⟩
The linear incidence conditions are
G±
a, G±
b, G±
c, G±
abc, Ga+b, Hb−c, Hc−a, Ha−b,∂V
The lattice vectors are
a =
⟨
+ 27
10, + 21
20,− 3
20
⟩
b =
⟨
− 3
10, + 51
20, + 27
20
⟩
c =
⟨
+ 9
10,− 3
5, + 12
5
⟩
d =
⟨
+ 1
10,− 1
20,− 1
20
⟩
The lattice volume and packing density are
V = 1053
25
φ = 100
117
C3−
sym Symmetric point
⟨
0, 0,− 33
320
⟩
The linear incidence conditions are
G±
a, G±
b, G±
c, G±
abc, Ga+b, Hb+c, Hc+a, Ha−b,∂V
The lattice vectors are
a =
⟨
+ 27
10, + 21
20,− 3
20
⟩
b =
⟨
− 3
10, + 51
20, + 27
20
⟩
c =
⟨
+ 3
5,− 21
20, + 9
4
⟩
d =
⟨
+ 1
10,− 1
20,− 1
20
⟩
The lattice volume and packing density are
V = 1053
25
φ = 100
117
