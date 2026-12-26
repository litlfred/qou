# Results: the added helium-4 pairing term and the like bonds (issue #18788)

Preregistration: [`PREREGISTRATION.md`](PREREGISTRATION.md) (commit 6b837f931b), pushed before the first run.
Probe [`he4_pairing_double_count_probe.py`](he4_pairing_double_count_probe.py) runs the production producer three
times from its own source (30 s each); raw output [`he4-pairing-double-count.raw.json`](he4-pairing-double-count.raw.json).
The baseline reproduces the committed production witness (arm 4: Q_α median 17.9307775853 %, Pb N = 108..122
signed median −1.8274325886 MeV, the same digits). No production value changes.

## P1 (algebra): holds

On a level with one pair slot (Ω = 1), Racah's seniority energy of the paired state is
`pairingEnergy G 1 0 1 = −G·1·(1 − 0 − 1 + 1) = −G`. This is the case Ω = 1, v = 0, k = 1 of
`QOU.Nuclear.QuasiSpinSeniorityStaggering.pairing_eigen`: `−G S₊S₋` acts on the pair state `S₊φ₀` as the
scalar −G. That scalar is exactly the pair's own matrix element; there is no correlation energy beyond it.
The one-slot three-point gap is `G·1/2` (`pairing_staggering` at Ω = 1).

## P2 (numbers at q₀, the producer's own quantities)

| quantity | MeV |
|---|---|
| added pairing on ⁴He, `kramers_scale/2 = (3/4) w_tet` | 2.5447941782 |
| `w_tet` | 3.3930589042 |
| `b_like` (one like edge) | 1.7955067801 |
| like-edge energy inside the tetrahedron `b_k4_tfcg` (pp + nn, share 1 each, port cap) | 3.5910135602 = 2·b_like |
| `b_k4_tfcg` | 27.2185879957 |

So the tetrahedron already holds 3.591 MeV in its two like edges, one per Ω = 1 pair. The added term is
0.709 of that. If the like edge is the pair's interaction, the added term counts 71 % of it a second time.

## P3 (effect): the exact shifts hold; the scores get much worse

Removing the added term lowers B(⁴He) by exactly 2.5447941782 MeV and B(⁸Be) by exactly twice that. Every
one of the 1051 predicted Q_α falls by exactly 2.5447941782 MeV (no exceptions; ⁸Be is not among the emitters).

| production arm 4 | with the term (production) | without it |
|---|---|---|
| B(⁴He), MeV | 29.103 | 26.558 |
| Q_α median error, 1051 emitters | 17.93 % | 68.03 % |
| Pb N = 108..122, signed Q_α median, MeV | −1.83 | −4.37 |

The expectation stated in advance held: the Q_α median gets worse, because production's Q_α are already low
on average. Here it gets much worse, and B(⁴He) moves from 0.8 MeV over to 1.7 MeV under the AME value.

## Reading

- The double count is real as arithmetic, given the premise that the like edge is the Ω = 1 pair's
  interaction: the one-slot pairing energy has nothing beyond the pair's own matrix element (P1), and the
  tetrahedron already contains that edge.
- Taking it out wrecks the α energies. So in production the added term is doing other work: it stands in
  for binding that the tetrahedron does not supply. That is the open strong-binding gap, not pairing.
- Nothing is chosen here. Issue #18788 box 3 (whether production switches) belongs to the pull request that
  switches production to the derived terms, on the owner's card. A score is not a reason to keep or remove a term.
