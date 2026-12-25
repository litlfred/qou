# N66: root-weighted hopping is a domain wall (2026-12-19)

Owner card tap 01:33Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQM8gjkJwuQykunNZZS72PWE4, option "PR: Lean + reword N66".

N66 stated that one chiral species per fermion needs a premise breaking a Nielsen–Ninomiya hypothesis (Ginsparg–Wilson or domain wall), and that the choice of hypothesis was not derived. The row already used root-weighted hopping S(q, z) = qz − q⁻¹z⁻¹ with S(q⁻¹, z) = −S(q, z⁻¹) and dispersion S(q,z)S(q,z⁻¹) = |Q|(|Q|+4) − (z − z⁻¹)² (Lean `DeckInvolution`).

New Lean, `MathlibExt/DomainWallZeroMode.lean`, over any commutative ring with q a unit (axioms propext, Quot.sound):

- `S_factor`: z·S(q, z) = q(z − q⁻¹)(z + q⁻¹). `S_factor_deck`: at q⁻¹ the zeros are ±q.
- `zeroMode_iff`: the one-sublattice zero-mode equation q φ(m+1) = q⁻¹ φ(m) holds iff φ(m) = φ(0)·(q⁻¹)^{2m}.
- `zeroMode_level`: q⁻¹·(q⁻¹)^{2m} = q^{−(2m+1)}, the slot level K_m.

Reading (not in Lean): for real q > 1 both zeros lie inside the unit circle, so S winds once (argument principle; −1 at q⁻¹). On z = e^{ik} the bulk gap is h² + 4 sin² k ≥ h² > 0. A gapped chiral chain with winding ±1 has one boundary zero mode (bulk–boundary correspondence), which is Kaplan's domain-wall fermion; the decaying profile is the one above, and the root picks which sublattice (chirality) carries it.

Row change: N66 keeps only that the hopping runs along an extra direction with a boundary. Named-choice count unchanged (14).
