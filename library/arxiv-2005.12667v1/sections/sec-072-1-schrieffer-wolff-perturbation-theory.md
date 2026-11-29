---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-072-1-schrieffer-wolff-perturbation-theory
section_title: "Schrieffer-Wolff perturbation theory"
section_number: 1
pages: 64-64
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
We often seek unitary transformation that diagonalize
the Hamiltonian of an interacting system. Exact diag-
onalization can, however, be impractical, and we must
resort to ﬁnding an eﬀective Hamiltonian which describes
the physics at low energies using perturbation theory. A
general approach to perturbation theory which we follow
here is known as a SchrieﬀerWolﬀtransformation (Bravyi
et al., 2011; Schrieﬀer and Wolﬀ, 1966). The starting
point is a generic Hamiltonian of the form
ˆH = ˆH0 + ˆV ,
(B3)
with typically ˆH0 some free Hamiltonian and ˆV a pertur-
bation. We divide the total Hilbert space of our system
into diﬀerent subspaces such that ˆH0 does not couple
states in diﬀerent subspaces while ˆV does. The goal of
the Schrieﬀer-Wolﬀtransformation is to arrive at an ef-
fective Hamiltonian for which the diﬀerent subspaces are
completely decoupled.
The diﬀerent subspaces, which we label by an index
µ, can conveniently be deﬁned by a set of projection
operators (Cohen-Tannoudji et al., 1998; Zhu et al., 2013)
ˆPµ =
X
n
|µ, n⟩⟨µ, n|,
(B4)
where |µ, n⟩, n = 0, 1, . . . , is an orthonormal basis
for the subspace labeled µ.
For the Schrieﬀer-Wolﬀ
transformation to be valid, we must assume that ˆV
is a small perturbation. Formally, the operator norm
|| ˆV || = max|ψ⟩|| ˆO|ψ⟩|| should be smaller than half the
energy gap between the subspaces we intend to decouple;
see Eq. (3.1) of Bravyi et al. (2011). While ˆV is often
formally unbounded in circuit QED applications, the op-
erator is always bounded when restricting the problem to
physically relevant states.
The Schrieﬀer-Wolﬀtransformation is based on ﬁnding
a unitary transformation ˆU = e−ˆS which approximately
decouples the diﬀerent subspaces µ by truncating the
Baker-Campbell-Hausdorﬀformula Eq. (B2) at a desired
order. We ﬁrst expand both ˆH and ˆS in formal power
series
ˆH = ˆH(0) + ε ˆH(1) + ε2 ˆH(2) + . . . ,
(B5a)
ˆS = ε ˆS(1) + ε2 ˆS(2) + . . . ,
(B5b)
where ε is a ﬁducial parameter introduced to simplify
order counting and which we can ultimately set to ε →1.
The Schrieﬀer-Wolﬀtransformation is found by insert-
ing Eq. (B5) back into Eq. (B2), and collecting terms at
each order εk. We can then iteratively solve for S(k) and
ˆH(k) by requiring that the resulting Hamiltonian ˆHU is
block-diagonal (i.e. it does not couple diﬀerent subspaces
µ) at each order, and the additional requirement that ˆS
is itself block oﬀ-diagonal (Bravyi et al., 2011).
For the reader’s convenience, the explicit results up to
k = 2 are for the generator (with ε = 1)
⟨µ, n| ˆS(1)|ν, l⟩= ⟨µ, n| ˆV |ν, l⟩
Eµ,n −Eν,l
,
(B6a)
⟨µ, n| ˆS(2)|ν, l⟩=
X
k
 
⟨µ, n| ˆV |ν, k⟩
Eµ,n −Eν,l
⟨ν, k| ˆV |ν, l⟩
Eµ,n −Eν,k
−⟨µ, n| ˆV |µ, k⟩
Eµ,n −Eν,l
⟨µ, k| ˆV |ν, l⟩
Eµ,k −Eν,l
! ,
(B6b)
for ν̸ = µ, while block-diagonal matrix element where
µ = ν are zero, and
ˆH(0) = ˆH0,
(B7a)
ˆH(1) =
X
µ
ˆPµ ˆV ˆPµ,
(B7b)
⟨µ, n| ˆH(2)|µ, m⟩=
X
ν̸=µ,l
⟨µ, n| ˆV |ν, l⟩⟨ν, l| ˆV |µ, m⟩
×1
2

1
Eµ,n −Eν,l
+
1
Eµ,m −Eν,l

,
(B7c)
for the transformed Hamiltonian (block oﬀ-diagonal ma-
trix element are zero, i.e., ⟨µ, n| ˆH(2)|ν, m⟩= 0 for µ̸ = ν).
In these expressions, Eµ,n refers to the bare energy of
|µ, n⟩under the unperturbed Hamiltonian ˆH0. An explicit
formulae for ˆH(k) up k = 4 can be found, e.g. in Winkler
(2003).
