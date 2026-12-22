---
# qou-apwi
$schema: bean/1.0.0
title: Formalise Schur–Weyl commutant on (K^3)^{⊗3} (instance of SchurWeylCommutant)
status: completed
type: task
priority: normal
created_at: 2026-12-13T22:09:34Z
updated_at: 2026-12-22T11:50:18Z
parent: qou-59vq
---

Prove an instance of QOU.StandardModel.JimboColour.SchurWeylCommutant K for a char-0 field K: every T on (K^3)^{⊗3} commuting with lie3End x for all traceless x lies in Algebra.adjoin {rc1End 1 1, rc2End 1 1}. Cited: Fulton–Harris 1991 Lecture 6 §6.1 (classical Schur–Weyl); Jimbo 1986 for generic q. Block prop:sm-colour-schur-weyl-commutant (case c). Parent context: qou-z4wf. Owner card 2026-12-13 'Keep open, cite Jimbo bridge'.



2026-12-22 (milestone drain, verified on main): landed. QOU.lean imports QOU.StandardModel.SchurWeylCommutantQ, ...Jimbo and ...Ring. ColourBridge.lean:1069-1071 says the SchurWeylCommutant instance is 'proved in QOU/StandardModel/SchurWeylCommutantQ.lean (every commutative ring in which 2 and ...'. The three-strand commutant came in with PR 14240.
