# Results: ⁶He → ⁶Li Q-value on the corpus cup–cap nucleus

Preregistration: `PREREGISTRATION.md` (commit 4d409860d, before the run). Probe
`qvalue_cupcap_a6_probe.py`, output `qvalue_cupcap_a6.out.json`. Spin-½ network, mpmath 60
digits. **Adopts nothing.** Measured Q = 3.5051 MeV (comparison only).

Inputs: m_n − m_p − m_e = 0.765090 MeV (scored D1, Conditional). Coulomb at A = 6:
site sum E_C = 0.5483 (Z = 2), 1.6450 (Z = 3), ΔE_C = 1.0967; production q₀² 0.6108, 1.8118,
ΔE_C = 1.2009 (MeV).

## Prism (primary arm; uniform within 0.003 MeV)

| lift | transport | B_s(⁶He) | B_s(⁶Li) | ΔB_s | Q, site sum | Q, production |
|---|---|---|---|---|---|---|
| none | over / under | — | — | — | — | — (all 35 order ratios negative) |
| positive | over | 30.4396 | 30.1070 | −0.3326 | −0.6641 | −0.7684 |
| positive | under | 27.6307 | 27.5530 | −0.0777 | −0.4092 | −0.5135 |
| negative | over | 30.3667 | 30.0541 | −0.3126 | −0.6442 | −0.7485 |
| negative | under | 27.5244 | 27.4644 | −0.0600 | −0.3915 | −0.4958 |

Per-order B_s spread (prism, positive, over): ⁶He 30.33–30.58, ⁶Li 29.99–30.30 MeV.

## K₃,₃

Not computed. The bare cells ran (R1 holds), but no averaged row finished: one run on 4 cores
went 35 minutes without completing the first row (positive lift, over transport) before the
container was recycled, and the probe does not resume a partly done row. The non-planar network
costs about 100× the prism per trace (about 2.6e8 flops after a RandomGreedy(1024) path search).
The *none* lift was skipped on K₃,₃ because the prism already settles R2.

The prism rows are the reported result. K₃,₃ ties the prism on bond count, so it is a second
geometry, not a different reading; it needs a longer-lived machine to finish.

## Predictions

| prediction | outcome |
|---|---|
| R1 bare cells read 9 ln[2]_q | holds, prism and K₃,₃, both transports |
| R2 *none* lift negative for at least one nuclide | holds: negative for every order of both nuclides (prism) |
| R3 per-order spread reported | above; the reported Q uses only the averages |
| R4 \|ΔB_s\| < 1 MeV and Q short of 3.505 by > 1.5 MeV | holds (prism; K₃,₃ not computed): ΔB_s −0.06 to −0.33, Q −0.39 to −0.77 |

## Reading

1. The readout is order-free, as at A = 3.
2. Q comes out **negative**: the model says ⁶He would not β-decay. The strong network binds ⁶He
   slightly *more* than ⁶Li (ΔB_s < 0), and the Coulomb difference (1.1–1.2 MeV) then outweighs
   Δm. The measured Q needs B(⁶Li) − B(⁶He) ≈ 2.72 MeV.
3. The missing ≈ 4 MeV is the T = 1 vs T = 0 difference. ⁶He has |N − Z| = 2, ⁶Li has 0, so a
   symmetry term does not cancel here as it did for the A = 3 mirror pair. The bond network does
   not carry it, which agrees with PR 15710 (strong readout missing most of the symmetry energy).
   This is a scope-(a) statement about this readout.
4. Over vs under moves B_s by about 2.8 MeV per nuclide but ΔB_s by only 0.25 MeV.
