# Result: large-order test on the exact 4₁ coefficients (2026-12-07)

The tests were preregistered in `PREREGISTRATION.md` and run by `probe.py`; the output is in `probe.out.txt`.

| Test | Outcome |
|---|---|
| P1: the gap with no fit | **Pass.** Order-2 polynomial-in-1/k extrapolation (solved exactly over ℚ) of `D_{k+1}/(k D_k)` gives `0.42663868`, against `√3/(2 Vol(4₁)) = 0.42663804`. The relative error is `1.5e-6`. |
| P2: conjugate series `(−1)^m D_m` with `β = 0` | **Fail.** `K_k` oscillates between even and odd `k`, and `|K_8 − K_9|/K_9 = 0.119`. |
| P2′: control with `+D_m` | `K_k` is monotone, and `|K_8 − K_9|/K_9 = 0.024`. Since the control converges better, the preregistered sign is not supported. |
| P3: observation only | `2π K_9 = 2.85` (conjugate signs). The exploratory extrapolation of the control, in `explore_control_limit.py` and not preregistered, gives `2π K_∞ ≈ 2.85–3.09`, which is unstable. I made no literature comparison because arXiv was unreachable from this session. |

**What is established.** The coefficients satisfy the large-order law

    D_{k+1} / D_k  =  k · √3 / (2 Vol(4₁))  +  O(1)

That is, the Borel transform of `Z(x)` has its nearest singularity at `x = 2 Vol(4₁)/√3`, which is `ħ = 2 Vol(4₁)`. This is a relation between the rational coefficients and the volume: the volume can be recovered from the `D_k` alone, to six digits from `k ≤ 9`.

**What is not established.** The subleading structure, meaning which series sits at the singularity and its Stokes constant, is open. The next step is a preregistered test that uses the full singularity pattern of Garoufalidis–Gu–Mariño (arXiv:2007.10190): the integer-shifted "peacock" towers and the trivial-connection sector. That pattern should be read from the paper before any test is written.
