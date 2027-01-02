---
# qou-hu24
$schema: bean/1.0.0
title: 'Formalise in Lean the master pentagon of the Ding-Iohara-Miki algebra (prop:dim-master-pentagon, provedIn Hu)'
status: completed
type: task
priority: normal
parent: qou-pcit
tags:
    - result-completeness
    - lean-formalisation
created_at: 2027-01-02T10:45:00Z
updated_at: 2027-01-02T15:06:49Z
---

prop:dim-master-pentagon is provedIn Hu, arXiv 2401.10817v2, Thm 2.12 and Rem. 2.13. What must grow first is a type for the quantum toroidal algebra of gl_1 (or the positive part of the elliptic Hall algebra) with its standard generators. Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed with the 20 verdicts on the mass-archimedean-realisation chapter (owner card tap 2027-01-02 10:11:57Z, "Yes, apply all the verdicts").

## Done when

Lean proves T_(0,1)(v) T_(1,0)(u) = T_(1,0)(u) T_(1,1)(uv) T_(0,1)(v) as formal power series in that algebra.

## 2027-01-02T12:25Z
Branch claude/lean-for-cited-mass-props-2027-01-02, no pull request yet (the owner is asked on a card). EllipticHallPentagon.pentagon proves the identity from the relations of Burban and Schiffmann (HallRelations.relations), with one hypothesis: in positive vertical degree only 0 commutes with e_(1,0). plane_pentagon is the quantum-plane case, with nothing cited. Left: that hypothesis for the algebra itself, from the triangular decomposition and the embedding in the shuffle algebra (Schiffmann-Vasserot). Thread "Settle the Archimedean mass conjectures".

## 2027-01-02T13:15Z
Branch claude/pentagon-and-bridge-gaps-2027-01-02 (on top of claude/lean-for-cited-mass-props-2027-01-02), no pull request yet: each needs the owner's tap. The hypothesis is proved for the spherical double affine Hecke algebra of GL_n: PolynomialShift.pentagon holds for every n with nothing cited. The passage to the elliptic Hall algebra is one cited theorem, Schiffmann and Vasserot 2011, Theorem 4.6, a hypothesis of EllipticHallFromSpherical.pentagon. Close this bean when the branch is on main. Thread "Settle the Archimedean mass conjectures".

## 2027-01-02T15:06Z
litlfred/qou#22900 merged 2027-01-02 15:05Z (owner card tap 2027-01-02 14:29:12Z, "Yes, open one with everything"). EllipticHallFromSpherical.pentagon is on main. Thread "Settle the Archimedean mass conjectures".
