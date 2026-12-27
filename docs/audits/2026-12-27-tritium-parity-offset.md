# The parity offset of the tritium decay energy

Bean `qou-ue9e`. The paper sets `Q = (Σ + δ_A) m_e` for a beta decay. `Σ = a^Z b^(N−1) (a − b)` is the sum over channels, and `δ_A` is a number that depends on `A`: 1 for `A = 1` and for even `A`, 0 for odd `A ≥ 3`. The question was whether `δ₃ = 0` can be derived.

**Answer: no.** No offset that depends on `A` only can be right. Also, the tritium formula uses a wrong value of `a`. With the paper's own value, the agreement with experiment is lost.

Lean: `folio/quantum-observable-universe/lean/QOU/Nuclear/ParityOffset.lean`, over a commutative ring. The last theorem needs an order.

## 1. No offset works

A nucleon that is far away from a decaying neutron does not change the energy of the decay. Take one free neutron, and add a far proton or a far neutron:

| system | Z | N | A | `Σ` |
|---|---|---|---|---|
| neutron alone | 0 | 1 | 1 | `a − b` |
| with a far proton | 1 | 1 | 2 | `a (a − b)` |
| with a far neutron | 0 | 2 | 2 | `b (a − b)` |

The last two have the same `A`, so they have the same offset. They must then have the same `Σ`, which gives `(a − b)² = 0` (`no_offset`). For `q > 1` the two sums differ, so this is a contradiction (`no_offset_of_pos`). The argument holds for every choice of the numbers `δ_A`.

The cause is that `Σ` is a product over the nucleons. Energies of separate parts add; they do not multiply.

This uses one physical assumption: that `Q`, as given by the formula, is meant to hold for nucleons that are far apart. If the formula is meant for bound nuclei only, it needs another term that says how the nucleons are bound, and then the offset is not a function of `A`.

## 2. The electron does not give the offset either

The offset 1 was read as the mass of the electron. Every beta decay makes one electron, whatever `A` is. So that bookkeeping gives the same offset for all nuclei. It cannot give 1 for the neutron and 0 for tritium.

## 3. The channel sum of the proton

`def:spectator-normalization` defines `a` and `b` as regular traces, and gives `a = −h³/4` with `h = q − q⁻¹`. This is right: `proton_sum` and `neutron_sum` prove `4a = −h³` and `4b = −3h(h² + 4)`.

`prop:tritium-qvalue-symbolic` cites that definition but uses `a = −h/2`. The two values are not equal. With the right one, tritium gives

    32 Σ = 3 h⁵ (h² + 4)(h² + 6)        (`tritium_sum`)

The numbers below are a comparison and enter no proof. They use `q = 1.109978`.

| decay | formula | with `a = −h/2` | with `a = −h³/4` | measured |
|---|---|---|---|---|
| tritium | `a b (a − b) m_e` | 0.0179 MeV | 0.00047 MeV | 0.0186 MeV |
| neutron | `(a − b + 1) m_e` | 0.7816 MeV | 0.8338 MeV | 0.7823 MeV |

So the agreement of −3.64 % that `rem:tritium-qvalue-evaluation` reports comes from the wrong value of `a`. With the right value the tritium result is about 40 times too small.

The Lean of the proposition is correct as algebra, because it takes `a = −h/2` as a hypothesis.

## 4. What can replace it

The energy of a beta decay follows from conservation of energy:

    Q = (m_n − m_p − m_e) − (B(Z, N) − B(Z + 1, N − 1))

This is `def:q-value`. The electron mass enters once, for every `A`, and there is no offset. A far nucleon adds the same binding to both sides, so section 1 is satisfied. For tritium, what is needed is the difference in binding between ³H and ³He.

That difference is not fully derived. The scorecard row `q_beta_tritium_15_strand` still takes it from measurement (0.76375 MeV). The derived Coulomb part is a separate row and is conditional. So the replacement makes the structure right, but it does not give a derived tritium energy yet.

## 5. Choice for the owner

Nothing in the paper was changed. The choices are to retire the proposition, its evaluation and the offset remark; to correct `a` and keep them as an assumption that fails; or to leave them.

## 6. Literature

The one-electron bookkeeping is textbook material: with atomic masses the electron mass cancels in β⁻ decay, and with nuclear masses it is subtracted once, for every `A` (Krane, *Introductory Nuclear Physics*, chapter 9). In many-body theory the demand of section 1 is called separability or size consistency. Both are cited from memory; a web search on 27 December confirmed only that the formula is standard lecture material, and no source was opened.
