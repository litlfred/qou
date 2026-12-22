# Results: ³H → ³He Q-value on the corpus cup–cap nucleus

Preregistration: `PREREGISTRATION.md` (commit e2a991e25, Amendment 1 cc45f17bb), both before the
run. Probe `qvalue_cupcap_a3_probe.py`, output `qvalue_cupcap_a3.out.json` / `.out.txt`.
arb 200 bits for the traces, mpmath 60 digits for the assembly. **Adopts nothing.**

Inputs: m_n − m_p − m_e = 0.765090 MeV (`canonical_mass`, scored D1, Conditional on C1–C3; the
CODATA value 0.782333 is comparison only). Measured Q = 0.018591 MeV (AME2020).

| transport, arm | B_s(³H) | B_s(³He) | ΔB_s | Q strong only | Q, site-sum E_C | Q, production E_C |
|---|---|---|---|---|---|---|
| over, primary | 8.89090 | 8.91550 | +0.02459 | 0.78968 | 0.19520 | **0.02010** |
| over, uniform | 8.89031 | 8.91231 | +0.02200 | 0.78709 | 0.19261 | 0.01751 |
| under, primary | 8.94025 | 8.95550 | +0.01525 | 0.78034 | 0.18585 | 0.01075 |
| under, uniform | 8.93821 | 8.95215 | +0.01394 | 0.77903 | 0.18454 | 0.00944 |

E_C(³He): site sum 0.59448 MeV, production q₀² 0.76958 MeV. All values MeV.

| prediction | outcome |
|---|---|
| P1 per-order ΔB_s spread < 0.1 MeV | over **fails** narrowly (0.113), under holds (0.097). The reported Q uses only the relabelling average, so no order enters it |
| P2 Q strong only ≈ 0.79–0.80 | over holds (0.787–0.790); under just below (0.779–0.780) |
| P3 arm < 0.01, transport < 0.02 | holds (≤ 0.0026; 0.0093) |
| P4 neither Coulomb basis within ≈ 0.07 of measured | site sum holds (off by 0.18); **production fails the forecast in the favourable direction**: 0.0201 against 0.0186 (+8 %), over / primary |

## Reading

1. The readout is order-free: the relabelling average removes the choice, and the order
   dependence it averages over is ≤ 0.11 MeV in ΔB_s, against ×1.2 to ×20 in Q for the comb word.
2. The Q value is set almost entirely by Δm − E_C(³He); the strong part contributes +0.014 to
   +0.025 MeV.
3. The near-match with the production Coulomb is fragile and is not evidence for it:
   - the model Δm is 17 keV below CODATA (the scored D1 cell), and that offset is about the size
     of the measured Q. With the CODATA Δm the same row gives 0.0373 MeV;
   - the production E_C (0.770) exceeds the literature Coulomb part of the mirror split
     (≈ 0.65, with ≈ 0.07 nuclear charge-symmetry breaking), so it absorbs a term it does not
     derive;
   - over vs under (the open orientation bit) moves Q by 0.009 MeV, half the measured value.
4. The site-sum Coulomb (smaller, 0.594) leaves Q 0.18 MeV high. A = 3 is far from the ball
   regime where the site sum was built.

Nothing is wired; no basis, transport or arm is chosen by these numbers.
