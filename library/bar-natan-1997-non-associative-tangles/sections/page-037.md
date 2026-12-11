---
doc_id: bar-natan-1997-non-associative-tangles
doc_title: "Non-associative tangles"
section_id: page-037
section_title: "Page 37"
section_number: null
pages: 37-37
source_pdf: bar-natan-1997-non-associative-tangles.pdf
source_sha256: e0dc094cec9aab7f
toc_source: undetermined
doc_brief: "Non-associative tangles — Following Drinfel’d, Kontsevich and Piunikhin, we study the iterated integral expression for the holonomy of the formal Knizhnik-Zamolodchikov con- nection, ﬁnding that by"
---
NON-ASSOCIATIVE TANGLES
37
AP_n in the order specified by ord, going up at first and then down, up,
down, ...
In[27]:= ZInfinity[m_] := ZInfinity[m] = AP2CD[{3,2,1},Phi[m]]
In[28]:= ZInfinityInverse[m_] :=
ZInfinityInverse[m]=ModDegree[m+1,Invert[ZInfinity[m]]]
In[29]:= ZInfinityInverse[4]
Out[29]=
1 −[1212]
24
+ [12123434]
5760
+ [12132434]
960
−[12314234]
5760
The notation [12132434] means: write the sequence 1, 2, 1, 3, 2, 4, 3, 4
counterclockwise around a circle and connect by chords any pair of
equal numbers, as shown on the right.
1
3
1
2
4
3
4
2
Just for fun, let’s evaluate the result for the unknot using the HOMFLY weight
system (which, using standard notation, depends on the N of SL(N) and on h =
log q), and let us compare it with the well known value of the HOMFLY polynomial
on the unknot:
In[30]:= Expand[WHOMFLY[N,h][ZInfinityInverse[4]]]
Out[30]=
N −h2 N
24
+ 7 h4 N
5760 + h2 N 3
24
−h4 N 3
576 + h4 N 5
1920
In[31]:= z=(Exp[h N/2]-Exp[-h N/2])/(Exp[h/2]-Exp[-h/2])
Out[31]=
−e
−(h N)
2
+ e
h N
2
−e
−h
2 + e
h
2
In[32]:= Series[z,{h,0,4}]
Out[32]=
N +
Ã−N
24 + N 3
24
!
h2 +
Ã 7 N
5760 −N 3
576 + N 5
1920
!
h4 + O(h)5
Computing the invariant of the trefoil:
2
4
1
3
In[33]:= ModDegree[5,AP2CD[{1,3,4,2},
Act[1,2,{3,4}][Phi[4]]**
Act[2,3,4][PhiInverse[4]]**
Act[2,3][RInverse[4]]**
Act[2,3][RInverse[4]]**
Act[2,3][RInverse[4]]**
Act[3,2,4][Phi[4]]**
Act[1,3,{2,4}][PhiInverse[4]]]**
ZInfinityInverse[4]**ZInfinityInverse[4]]
Notice the conﬂicting conven-
tions — tangles are composed
from bottom to top, while
mathematica multiplies from
top to bottom.
