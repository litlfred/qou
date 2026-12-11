---
doc_id: bar-natan-1997-non-associative-tangles
doc_title: "Non-associative tangles"
section_id: page-035
section_title: "Page 35"
section_number: null
pages: 35-35
source_pdf: bar-natan-1997-non-associative-tangles.pdf
source_sha256: e0dc094cec9aab7f
toc_source: undetermined
doc_brief: "Non-associative tangles — Following Drinfel’d, Kontsevich and Piunikhin, we study the iterated integral expression for the holonomy of the formal Knizhnik-Zamolodchikov con- nection, ﬁnding that by"
---
NON-ASSOCIATIVE TANGLES
35
Out[3]=
{1 + t12
2 , 1}
In[4]:= R[m_,0] := R[m-1]; Phi[m_,0] := Phi[m-1]
In[5]:= R[m_,1] := R[m,0]; Phi[m_,1] := Phi[m,1] =
ModDegree[m+1,Phi[m,0]-Expand[(-1+NormSquared[Phi[m,0]])/2]]
Next, deﬁne R−1, Φ−1, ψ±, ψ, ψdiﬀas in section 5. Notice that Act[{1,2},3][R]
means (∆⊗1)(R) (“the ﬁrst strand becomes the pair {1,2} and the second becomes
number 3”), and that Act[3,1,2][Phi] means Φ312 (“ﬁrst becomes number 3, second
becomes number 1, third becomes number 2”):
In[6]:= RInverse[m_,i___] := RInverse[m,i]=ModDegree[m+1,Invert[R[m,i]]]
In[7]:= PhiInverse[m_,i___] := PhiInverse[m,i]=ModDegree[m+1,Invert[Phi[m,i]]]
In[8]:= psip[m_,i_] := ModDegree[m+1, -1 + Act[{1,2},3][RInverse[m,i]]**
Phi[m,i]**Act[2,3][R[m,i]]**Act[1,3,2][PhiInverse[m,i]]**
Act[1,3][R[m,i]]**Act[3,1,2][Phi[m,i]]]
In[9]:= psim[m_,i_] := ModDegree[m+1, -1 + Act[{1,2},3][R[m,i]]**Phi[m,i]**
Act[2,3][RInverse[m,i]]**Act[1,3,2][PhiInverse[m,i]]**
Act[1,3][RInverse[m,i]]**Act[3,1,2][Phi[m,i]]]
In[10]:= psi[m_,i_]:=Expand[(psip[m,i]+psim[m,i])/2]
In[11]:= psidiff[m_,i_]:=Expand[(psip[m,i]-psim[m,i])/2]
Setting Rm,2 as in section 5.3, and computing R2,2 and Φ2,2: (the OX here means ⊗)
In[12]:= R[m_,2] := R[m,2]=ModDegree[m+1, R[m,1] - {APPower[t[1,2],m]}.
(psidiff[m,1]~InTermsOf~{(d[1]~OX~1)[APPower[t[1,2],m]]})]
In[13]:= Phi[m_,2] := Phi[m,1]
In[14]:= {R[2,2],Phi[2,2]}
Out[14]=
{1 + t12t12
8
+ t12
2 , 1}
As we are dealing with diagrams that have only horizontal chords, R is always
symmetric and step 3 is superﬂuous. Here we follow step 4 as in section 5.5 and
compute R2,4 and Φ2,4:
In[15]:= R[m_,3] := R[m,2]; Phi[m_,3] := Phi[m,2]
In[16]:= R[m_,4] := R[m,3]; Phi[m_,4] := Phi[m,4]=Phi[m,3]-Expand[psi[m,3]/3]
In[17]:= {R[2,4],Phi[2,4]}
Out[17]=
{1 + t12t12
8
+ t12
2 , 1 + t13t23
24
−t23t13
24 }
Deﬁning µ as in (10), Φm,5 as in section 5.6, and computing (R3, Φ3):
In[18]:= mu[m_,i_] := mu[m,i]=ModDegree[m+1, -1 + Phi[m,i]**
