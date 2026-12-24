# The classical count 4 in the covariant n–p cell (2026-12-07)

Owner card 20:15:50Z, *"Adopt H, then derive the count 4"*. Follows `2026-12-07-np-u1-unit-covariance.md` (PR #13117).
Scope (a): nothing wired, no scored row moves. Preregistration (pushed before the probe): `computations/probes/np_count_four/PREREGISTRATION.md`, commit `f9c1a70ea`.
Probe and output: `computations/probes/np_count_four/{probe.py,result.json}` (sympy exact; python-flint rationals for the antisymmetriser; `set_compute_dps()`).
Lean: `QOU/Nuclear/NPU1UnitCovariance.lean` (`perStateElectron_cell`, `perStateElectron_one`; ring-first; lean-direct exit 0; no sorry). CODATA values are comparison targets only.

## Literature and corpus first

* q-antisymmetrisers in the Hecke algebra, and the recursion that ends when `Λ^{N+1}(C^N) = 0`: Gyoja, Osaka J. Math. 23 (1986); Jimbo, Lett. Math. Phys. 11 (1986); Wenzl, Invent. Math. 92 (1988). The braid index is a link invariant (Morton, Math. Proc. Camb. 99 (1986); Franks–Williams, Trans. AMS 303 (1987)), and the Hopf link's braid index is 2.
* Corpus: the per-state ruling (2026-12-05, for particle masses), the quantum-dimension ruling (2026-12-07), premise H (20:15Z), and the attack-strategies review (Problem 3.1: the rank-4 antisymmetriser gives an exact classical ¼; `/mnt/project-files/attack-strategies-review-2026-12-07/review.md`, passed on by the coordinator).

## Results (all predictions held)

The covariant cell is `c · (t/3)q³/(q²+1) · tower`. Its value at `q = 1` is `c/2`, and its handedness is `+2` whenever `c` is bar-invariant.

| id | count `c` | value at q = 1 | handedness | m_n − m_p | vs target |
|---|---|---|---|---|---|
| K1 | `4 = dim V^{⊗2}` | 2 | +2 | 1.262297 MeV | −2.40 % |
| K2 | `[2]²` | 2 | +2 | 1.276089 MeV | −1.33 % |
| K3 | `8 = dim V^{⊗3}` (control) | 4 | +2 | 2.524594 MeV | +95.2 % |
| K4 | `[4]/q⁴` (inverse of the q-antisymmetriser coefficient) | 2 | −2 | 0.854381 MeV | −33.9 % |
| K4′ | `[4]q⁴` (mirror convention) | 2 | +6 | 1.968648 MeV | +52.2 % |
| P4 | `[4]` (control, not a candidate) | 2 | +2 | 1.296910 MeV | +0.28 % |

**K4, checked exactly.** At `q = 11/10`, with rational arithmetic on `(C^N)^{⊗(N+1)}` for N = 2, 3, 4: `A_N` is idempotent and `A_N T_N A_N = (q^N/[N]_q)·A_N`. That is the classical `1/N` of Problem 3.1 with a handed `q^N`. The check is at one rational point, not symbolic, and it is not formalised in Lean (1024 dimensions).

## What this says

1. **The 4 has a derivation inside the rulings.** The per-state ruling makes a particle's mass a per-state expectation. Applied to the electron as well as the nucleon sectors, it divides the electron's rewrite channel by the number of its states. Premise H needs that count to be a class invariant, so it is read on the minimal representative: the braid index `b = 2` of the Hopf link, giving `dim V^{⊗2} = 4` (K1), or `[2]² ` with quantum dimensions (K2). The control K3 shows why the minimal representative is needed: on the `B₃` word the count would be 8, and the classical value doubles.
2. **With it, the classical value is 2 and the handedness is +2.** This is the derived structure of part 1: classical `2m_e` and the right first-order sign. K2 lands at −1.33 % and K1 at −2.40 %. The two differ only at second order (`([2]/2)² = 1.0110`).
3. **K4 does not fit the n–p cell.** Problem 3.1's ¼ is an exact classical count, but its q-version carries `q^{±4}`, which flips or overshoots the handedness. No bridge from saturated cell pairs to the n–p cell is derived. It stays a strong-binding tool.
4. **Not done: precision.** −1.33 % is far from `σ_exp/100`. The rest of the gap is second order. Candidates for it are the tower series (open, `qou-y3bm`), the classical `3` in the nucleon per-state normaliser (its quantum version gives zero split), and the electromagnetic part of the split (negative in the literature). None is chosen here.

## Choice the owner has to make

Under the 2026-12-07 ruling "quantities carry quantum dimensions", K2 (`[2]²`) is the reading that follows the rules. K1 keeps the electron count classical, like the nucleon's `3`. Wiring either one changes the scored `m_n − m_p`, `Q_β` and `m_n` rows.

## Addendum: what the aether shunt says (owner, 20:48Z, *"n–p---> what does new shunt work say?"*)

Input: `QOU/FluidDynamics/AetherNetworkShunt.lean` (PR #13077, merged). On the `U_q(sl₂)` fusion graph the amplitudes are the quantum dimensions, the shunt is forced to be `m² = [2] − 2 = (q−1)²/q`, and `Σ walks·[n+1] = [2]^M`.
Preregistration: `computations/probes/np_shunt/PREREGISTRATION.md` (pushed in `9c24b0b95` before the probe). Probe: `computations/probes/np_shunt/{probe.py,result.json}`. Lean: `aether_count_two`.

| id | result |
|---|---|
| S1 | **Holds.** The length-2 walks from `V₀` end at `V₀` and `V₂`. Weighted by amplitude they count `[1] + [3] = [2]²`, against the classical `1 + 3 = 4`; checked for M = 1, 2, 3 (Lean `aether_count_two` for M = 2). |
| S2 | **0 hits within 0.1 %.** `1 + m²`: −0.26 %. `1 + 2m²`: +0.82 %. `1 + 3m²`: +1.89 %. `1/(1 + m²)`: −2.40 %. |
| S3 | `(F₂ − 1)/m² = 1.2400`, not an integer. |

**What it says.** (i) If the electron's states are counted on the aether network, which is the network the corpus attaches to the aether, the count is `[2]²`. So the shunt work **decides K2 over K1**, conditional on that reading. It agrees with the quantum-dimension ruling. (ii) The shunt does not supply the −1.33 % remainder. The remainder is second order, about 1.24 shunts, and no integer multiple of the shunt fits. It stays open, along with the tower series, the nucleon's classical `3`, and the electromagnetic part.
