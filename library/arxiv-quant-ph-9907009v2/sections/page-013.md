---
doc_id: arxiv-quant-ph-9907009v2
doc_title: "arXiv:quant-ph/9907009v2 10 Nov 1999"
section_id: page-013
section_title: "Page 13"
section_number: null
pages: 13-13
source_pdf: 9907009v2.pdf
source_sha256: e3f207a1170ff3ed
toc_source: undetermined
doc_brief: "arXiv:quant-ph/9907009v2 10 Nov 1999 — 15 sections: Page 1; Page 2; Page 3"
---
f(x1, x′
1, t) ≈
eiφ(x1,x′
1,t)
Z
ρ2(x2, x′
2, t0)e−it(x′
1−x1)tMx2/¯hd3x2 =
eiφ(x1,x′
1,t)bp2[M(x′
1 −x1)t/¯h].
(A5)
Here the phase factor
eiφ(x,x′,t) ≡e
i
¯h[F·(x′−x)+ 1
2 x′tMx′−1
2 xtMx]
(A6)
is of no importance for decoherence, since it does not
suppress the magnitude |ρ1(x1, x′
1, t)| of the oﬀ-diagonal
elements – it merely causes momentum transfer related
to ﬂuctuation and dissipation.
It is the other term
that causes decoherence. bp2 is the Fourier transform of
p2(x) ≡ρ2(x, x, t0), the probability distribution for the
location of the environment particle.
2. Properties of the eﬀect
Let us brieﬂy discuss some qualitative features of equa-
tion (A5).
Since bp2(0) =
R
p2(x2)d3x2 = tr ρ2 = 1,
ρ1(x, x′) remains unchanged on the diagonal x = x′.
This is because Hint is not changing the position of our
our object particle, merely its momentum.
Since the
mean position ⟨x2⟩=
R
p2x2d3x2 = tr [x2ρ2] = 0 van-
ishes (using equation (A2)), we have ∇bp2(0) = 0.
In
fact, |f| takes a maximum on the diagonal, and the
Riemann-Lebesgue Lemma shows that |f| = |bp2| ≤1
whenever x̸ = x′, with equality only for the unphys-
ical case where p2 is a delta function, i.e., where the
location of the environment particle is perfectly known.
∂i∂j|f(0)| = −M⟨x2xt
2⟩Mt2/2¯h2, so so the larger ⟨x2xt
2⟩
is (i.e., the more spread out the environment particle is),
the closer to the diagonal decoherence will suppress our
density matrix.
Since M is the shear matrix of the force ﬁeld −∇V , we
see that it is tidal forces that are causing the decoherence
— the average force F simply contributes to the phase
factor eiφ. Speciﬁcally, the rate at which our object de-
grees of freedom r1 decohere grows with the tidal force
that it exerts on the environment: if the environment
particle is spread out with ⟨x2xt
2⟩large, experiencing a
wide range of forces from the object, object decoherence
is rapid. In the opposite situation, where the object is
spread out and the environment is not, the object will
experience strong classical tidal forces but no decoher-
ence.
3. Relation between long-range and short-range
decoherence
Above we derived the eﬀect of decoherence from long-
range tidal forces. Another interesting case that has been
solved analytically [45] is that of short-range interactions
that can be modeled as scattering events. If the scatter-
ing takes place during short enough a time interval that
we can neglect the internal dynamics of the object, then
its reduced density matrix changes as [46]
ρ1(r, r′) 7→ρ1(r, r′)bp
r′ −r
¯h

,
(A7)
where p(q) is the probability distribution for the momen-
tum transfer q in the collision. This equation generalizes
the scattering result of [45] by including the eﬀect of re-
coil. The larger the uncertainty in momentum transfer,
the stronger the decoherence eﬀect becomes, since widen-
ing p narrows its Fourier transform bp. Changing the mean
momentum transfer ⟨q⟩does not aﬀect the decoherence,
merely contributes a phase factor just as F did above.
Typically, the last factor in equation (A7) destroys coher-
ence down to scales of order the de Broigle wavelength
of the scatterer, with directional modulations from the
angular dependence of the scattering cross section. Gen-
eralization to a steady ﬂux of scattering particles [46]
gives equation (6).
Equation (A7) has striking similarities with the tidal
force result of equation (A5): in both cases, the density
matrix gets multiplied by the Fourier transform of a prob-
ability distribution.
If fact, up to uninteresting phase
factors, we can rewrite our equation (A5) in exactly the
form of equation (A7) by redeﬁning p to be the probabil-
ity distribution for momentum transfer q = M(x2 −x1)t
due to tidal forces for a ﬁxed x1, i.e.,
p(q) ≡p2(x2)d3x2
d3q = p2(x1 + M−1q/t)
t3 det M
.
(A8)
Fourier transforming this expression and substituting the
result into equation (A7), we recover equation (A5) up
to a phase factor.
Perhaps the simplest way to understand all these re-
sults is in terms of Wigner functions [79]. If W(x1, p1) is
the Wigner phase space distribution for the object parti-
cle, then any of the momentum-transferring interactions
that we have considered will take the form
W(x1, p1) 7→
Z
W(x1, p1 −q)p(q, x1)d3q
(A9)
for some probability distribution p that may or may not
depend on x1. Since the density matrix
ρ1(x1, x′
1) =
Z
W
x1 + x′
1
2
, p

e−i(x−x′)·pd3p
(A10)
is just the Wigner function Fourier transformed in the
momentum direction (and rotated by 45◦), the convolu-
tion with p in equation (A9) reduces to a simple multi-
plication with bp in equation (A7).
13
