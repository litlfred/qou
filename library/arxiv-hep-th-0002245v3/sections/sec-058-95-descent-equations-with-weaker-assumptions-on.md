---
doc_id: arxiv-hep-th-0002245v3
doc_title: "arXiv:hep-th/0002245v3 13 Nov 2000"
section_id: sec-058-95-descent-equations-with-weaker-assumptions-on
section_title: "Descent equations with weaker assumptions on H(d)"
section_number: 9.5
pages: 76-78
source_pdf: 0002245v3.pdf
source_sha256: 5ee9e6cfdd557a06
toc_source: inferred
---
So far we have assumed that (9.1) holds. We shall now brieﬂy di scuss the modiﬁca-
tions when (9.1) is replaced by an appropriate weaker prereq uisite. Applications of
these modiﬁcations are described below.
Let {αp
ip} be a set of p-forms representing H p(d) (hence, the superscript of the
α’s indicates the form-degree, the subscript ip labels the inequivalent α’s for ﬁxed
p). That is, any d-closed p-form is a linear combination of the αp
ip with constant
coeﬃcients λip, modulo a d-exact form,
dωp = 0 ⇔ ωp =λipαp
ip +dηp−1 , dα p
ip = 0, (9.13)
and no nonvanishing linear combination of the αp
ip is d-exact.
Now, in order to derive the descent equations, it is quite cru cial that the equality
d(sωp) = 0 implies sωp +dωp−1 = 0. However, if H p(d) is non trivial, we must allow
for a combination of the αp
ip on the right hand side, and this spoils the descent. This
phenomenon cannot occur if no αp
ip iss-exact modulo d. Thus, in order to be able to
use the tools provided by the descent equations, we shall ass ume that the forms non
trivial in H p(d) remain non trivial in H(s|d) for p<n . More precisely, it is assumed
that the αp
ip with p < nhave the property that no nonvanishing linear combination
of them is trivial in H(s|d),
p<n : λipαp
ip =sηp +dηp−1 ⇒ λip = 0 ∀ip . (9.14)
This clearly implies the central property of the descent,
p<n : d(sωp) = 0 ⇔ ∃ ωp−1 : sωp +dωp−1 = 0. (9.15)
Indeed, by (9.13), d(sωp) = 0 implies sωp +dωp−1 = λipαp
ip for some ωp−1 and λip.
(9.14) implies now λip = 0 whenever p<n .
When (9.14) holds, the discussion of the descent equations p roceeds as before.
The only new feature is the fact that the αp
ip yield additional nontrivial classes of
H(s|d) and H(s). Indeed, dαp
ip = 0 implies d(sαp
ip) = 0 and thus, due to (9.15),
sαp
ip +dαp−1
ip = 0 for some αp−1
ip (which may vanish). Hence, the αp
ip are cocycles of
H(s|d) and they are nontrivial by (9.14). In particular, some of th e αp
ip may have a
nontrivial descent. Theorems (9.1) and (9.2) get modiﬁed be cause the αp
ip and their
nontrivial descendants (if any) represent classes of H(s|d) in addition to the [ hq
ir ] and
[ep
αs] (q = 0,...,r , p = 0,...,s ), while H(s) receives additional classes represented
by nontrivial bottom forms corresponding to the αp
ip.
Applications. 1. The above discussion is important to cover the space of loc al
forms which are not allowed to depend explicitly on the xµ. Indeed, in that space
H p(d) is represented for p < nby the constant forms cµ1...µpdxµ1...dx µp (theorem
4.3). Now, the equations of motion may be such that some of the constant forms
become trivial in H(s|d). We know that this cannot happen in form-degree zero, but
nothing prevents it from happening in higher form-degrees. For instance, for a single
abelian gauge ﬁeld with Lagrangian L = (−1/4)F µνFµν +kµAµ with constant kµ, the
equations of motion read ∂νF νµ +kµ = 0 and imply that the constant ( n − 1)-form
⋆k = 1
(n−1)!dxµ1...dx µn−1ǫµ1...µnkµn is trivial in H(s|d),s⋆A ∗ +d⋆F + (−)n⋆k = 0.
Hence, for this Lagrangian (9.14) is not fulﬁlled. Of course , the example is academic
and the Lagrangian is not Lorentz-invariant. The trivialit y of ⋆k in H(s|d) is a
consequence of the linear term in the Lagrangian.
(9.14) is fulﬁlled in the space of x-independent local forms for Lagrangians having
no linear part in the ﬁelds, for which the equations of motion reduce identically to
0 = 0 when the ﬁelds are set to zero. It is also fulﬁlled if one re stricts one’s attention
to the space of Poincar´ e invariant local forms. [And it is al so trivially fulﬁlled in
the space of all local forms with a possible explicit x-dependence, as we have seen].
For this reason, (9.14) does not appear to be a drastic restri ction in the space of
x-independent local forms.
Note that the classiﬁcation of the elements (and the number o f these elements)
in a basis of H(s) having the properties of theorem 9.1 depends on the context .
For instance, for a single abelian gauge ﬁeld with ghost C,dxµC is non trivial in the
algebra of local forms with no explicit x-dependence, and so can be taken as a h0
i1; but
it becomes trivial if one allows for an explicit x-dependence,dxµC =d(xµC)+s(xµA),
and so can be regarded in that case as a ˆhi0.
2. Another instance where the descent equations with the abo ve assumption on
H(d) play a rˆ ole is the cohomology H(δ|d, Iχ), where Iχ is the space of G-invariant
local forms depending only on the variables χu
∆ deﬁned in section 8.1 and on the xµ
anddxµ. H p(d, Iχ) is represented for p<n by the “characteristic classes”, i.e., by G-
invariant polynomialsP (F ) in the curvature 2-forms F I [62, 101] (these polynomials
ared-exact in the space of all local forms, but they are not d-exact in Iχ). Using this
result on H p(d, Iχ), one proves straightforwardly by means of the descent equa tions
that H(δ|d, Iχ) is isomorphic to the characteristic cohomology in the spac e of gauge
invariant local forms (“equivariant characteristic cohom ology”) which will play an
important rˆ ole in the analysis of the consistency conditio n performed in section 11.
3. Finally we mention that the above discussion was used with in the computation
of the local BRST cohomology in Einstein-Yang-Mills theory [25]. In that case H p(d)
is nontrivial in certain form-degrees p<n due to the nontrivial De Rham cohomology
of the manifold in which the vielbein ﬁelds take their values . The corresponding αp
ip
fulﬁll (9.14) and have a nontrivial descent (in contrast, th e constant forms and the
characteristic classes met in the two instances discussed b efore do not descend).
