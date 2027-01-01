# Gravity vertex operator: rotation content of the rank-3 residual (scope-(a), 2026-12-29)

Bean qou-sof5, follow-up to `2026-12-19-gravity-vertex-operator-expectation.md`. Owner datum (card, 2026-12-29, option A): the custodial diagonal SU(2) of the bidoublet V⊗V* is read as spatial rotations.

## Answer
Under that reading the bidoublet is V0 + V1, the traceless symmetric square of the rank-3 residual V1 is the five-dimensional V2, and Sym² of the whole bidoublet is 2 V0 + V1 + V2. The Lorentz traceless symmetric tensor (1,1) restricts to V0 + V1 + V2, so the spin-two channel occurs in it exactly once. All exact (characters, `computations/eightfold/gravity_lorentz_rotation_probe.py`, 4 claims true); dimension sums in `QOU/EightfoldWay/GravityLorentzRotationContent.lean` (lean-direct, no sorry).

## Limits
- Rotation content only. It does not give a homomorphism to a Lorentz group, a boost, or a reason the channel plays the metric role.
- The q-deformed involutive 1⊕Ad split exists only at q²=1 (`T2N12BidoubletConjugation.lean`), so the match is classical-limit content.
- The object differs from the Higgs object A^(H) of the first audit.
- Scope (a). Nothing wired, no Derived claim.

## Literature
Furey–Hughes custodial (2,2)=1⊕Ad; standard SU(2) Clebsch–Gordan and the SO(3,1)→SO(3) branching of (1,1).

## Next
The remaining open step is a boost generator and a metric role. That is a stronger datum (option B on the card) and needs the owner again.
