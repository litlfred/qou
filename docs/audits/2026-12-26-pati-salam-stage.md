# A Pati-Salam SU(4) stage: the four periods still fail, the unified coupling no longer decides
Date 2026-12-26. Follow-up to `2026-12-26-unification-period-lower-bound.md` (bean qou-mr0u). Nothing is wired or selected.

- Lean: `ps_colour_slope_reduction`, `ps_colour_slope`, `patiSalam_scale_fixed` in `QOU/StandardModel/ThresholdPeriodBound.lean` (0 `sorry`).
- The numbers come from a scratch solver outside the repository; they are recorded here and used nowhere. Contents, predictions and
  pass rules were written before the first run. One method change was made after it: the direct four-unknown solve gave complex two-loop
  logs, so the same question is answered by following the solution from "no left-right stage" to "no Pati-Salam stage".
- Set-up: three generations, `D` parity, continuous matching, all couplings meet at M_U, no Yukawa couplings in the two-loop running. Scalars: complex (1,2,2), a breaking pair chi (4,2,1) or
  Delta (10,3,1), optionally a complex (15,2,2); N_H = 1 or 2. Eight contents. Input box: 1/alpha_EM from 127.85666 to 128.80543 (main's extreme arms), alpha_s from 0.114996 to 0.116730, s2 = 0.2312497 +- 0.000143
  (Conditional on conj:wz-carrier-fibre-surface-mass).

## 1. Not a gauge stage: M_4C^2 = M_Z M_R
SU(4)_C contains U(1)_BL, so a gauge stage needs M_4C >= M_R. The geometric mean puts M_4C below M_R. Main already proves the
contradiction for 0 < M_Z < M_R (`qou_qk25_gauge_patisalam_geometric_mean_contradiction` in `QouQk25KR14F19ReconciliationBridge`). So the pair k_4C = 7, k_R = 14 cannot name this stage.

## 2. The four periods still fail (one loop)
C = 44 + 2N_Phi + 4N_Delta - 2N_Sigma - 4N_A (N_A counts real (15,1,1)); chi pairs drop out. All contents here have C <= 50 < 68, so the
bound ln(M_U/M_Z)/2pi >= 4.618 is unchanged. Scope: these contents; a large enough scalar sector could raise C above 68.

## 3. Direct breaking, SM to Pati-Salam: the scale is an output
44 ln(M_4C/M_Z)/2pi = 5/alpha_1 - 3/alpha_2 - 2/alpha_3, for every Pati-Salam content and every N_H (one loop, Lean).
M_4C = 4.6-6.1e13 GeV at one loop, 4.0-5.3e13 at two. The unified coupling is then an output too (no (15,1,1) here):

| breaking | (15,2,2) | N_H | 1/alpha_U, 1 loop | 1/alpha_U, 2 loop |
|---|---|---|---|---|
| chi | no | 1 | 44.48-44.93 | 43.90-44.33 |
| chi | no | 2 | 43.55-43.98 | 42.96-43.38 |
| chi | yes | 1 | 41.52-41.84 | 40.99-41.31 |
| chi | yes | 2 | 41.07-41.38 | 40.59-40.92 |
| Delta | no | 1 | 41.18-41.50 | 40.61-40.95 |
| Delta | no | 2 | 40.78-41.10 | 40.29-40.62 |
| Delta | yes | 1 | 38.24-38.62 | 37.67-38.07 |
| Delta | yes | 2 | 38.30-38.68 | 37.89-38.29 |

- 42.276 (Kashaev): no content contains it at either order. All eight fail.
- 41.765 (T_ew): one content (chi, with (15,2,2), N_H = 1) contains it at one loop and misses by 0.45 at two. The preregistered rule counts
  one order as a pass, so it is formally a pass. It is one hit in sixteen content-and-arm pairs and does not survive the next order.

## 4. With a left-right stage in between: compatible, but not a test
SM, left-right, Pati-Salam, M_U. The Pati-Salam stage also holds one real (15,1,1), which breaks SU(4)_C. The left-right stage holds
only the bidoublet and the breaking pair, with no fragments of (15,2,2). There are four unknowns, so 1/alpha_U must be an input and nothing is left to check
except the order of the scales.
- Six of the eight contents reach both 42.276 and 41.765 with the scales in order, on the whole input box, at one and two loops.
- The two with chi and no (15,2,2) fail at both orders: they need at least 43.05.
- Over the six: M_R = 1e11 to 5e13, M_4C = 6e13 to 2e15, M_U = 8e14 to 6e15 GeV.
So the earlier failure of all six left-right contents is removed by adding one free scale. That is weak evidence for the stage: six
contents fit equally well and give different scales. A further independent relation, or a derived content, would be needed to test it.

## Not checked
Heavy-state matching constants, three loops, and contents without D parity. Proton decay: `2026-12-26-proton-decay-unification-scales.md`.

## Independent review (2026-12-26, another session, own code written from this note)
- Confirmed: the three Lean statements; every slope coefficient, rederived from the multiplets; the tables and conclusions of sections 2 and 3
  (range ends within 0.04); six of eight in section 4 at both orders.
- Scale ranges in section 4 agree within rounding, except that two solutions at the M_R = M_4C boundary were not resolved numerically.
- The reviewer held s2 fixed, without the +- 0.000143.
- Found and fixed: the paper remark contradicted its own premise and omitted the matching at M_4C, the meeting of the Pati-Salam couplings at M_U
  and D parity; "complex" was missing for (15,2,2); the input box and the absence of Yukawa couplings were not stated.
- Second read of the corrected wording and of the section 1 citation, same reviewer, after the merge of #20135: no errors. Its two suggestions, naming all the premises
  in a Lean docstring and citing the theorem by name, are applied.
