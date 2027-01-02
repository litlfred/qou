# Two nine-strand neutron-decay choices (2027-01-02)

Lean: [`QOU/Audit/NineStrandChoices.lean`](../../folio/quantum-observable-universe/lean/QOU/Audit/NineStrandChoices.lean)
(commutative rings, no `sorry`). The choices are `def:nine-strand-electron-anchor` and
`def:nine-strand-saddle-factorises`, which reach main with PR 22468. No measured value enters a proof, and
no alternative is chosen by its miss.

## Literature

KMS states and the modular group: O. Bratteli and D. W. Robinson, *Operator Algebras and Quantum Statistical
Mechanics 2*, 2nd ed., Springer (1997), §5.3. Group-like elements act multiplicatively on tensor products:
C. Kassel, *Quantum Groups*, Springer GTM 155 (1995), §III.

## 1. Electron anchor: free

With any anchor X, m_X = −Λ L(Z_X), and release Q = 2Λ L(q), we get Q·L(Z_X) = −2 m_X L(q)
(`anchor_relation`). Two anchors give the same Q only if m_X L(Z_e) = m_e L(Z_X) (`anchors_agree`), that is,
only if both masses are KMS free energies at one temperature. No axiom makes any mass a KMS free energy.
The calibration unit m_e fixes the unit of mass, not the relation m_e = −Λ L(Z_e). So Λ is a free parameter,
and the choice reduces to one sentence: the electron's mass is its KMS free energy at the core temperature.

## 2. Charge grading: in conflict with one group-like K

If one group-like K weighs the whole saddle, as one KMS state with one modular operator does, the decay
morphism conserves total K-weight. With the core going from u = 1 to u = 2 of 3 strands, the lepton weight
after is q⁻² times the weight before (`lepton_weight_shift`). Both lepton weights equal to 1, as the charge
grading sets them, forces q² = 1 (`grading_needs_q_sq_one`). Under one K, the release is the lepton trace
ratio Λ·L(t_L/t_Ω) (prop:nine-strand-saddle-release, item 2). That ratio is already computed in
`computations/qbeta/qbeta_nine_strand_kms_amplitude_probe.py` (closed forms for t_L and t_Ω). Its value at
q = 1 is ln(3/2), so it does not vanish classically, unlike 2 ln q. Keeping the charge grading therefore means
a named premise: the lepton sector is weighted by charge, not by K (owner card 2027-01-02). Once PR 22468 is
on main, that sentence goes on the page of `def:nine-strand-saddle-factorises`.
