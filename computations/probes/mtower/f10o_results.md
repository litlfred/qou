# F10o results: the free neutron in the ruled tower mass D

Register: `briefs/f10o_free_neutron_register.md` (committed first, 057456b2c). Probe: `f10o_probe.py` (K ≤ 3, plus the
q → 1 rows) → `f10o_probe.out.txt`; `f10o_highk_probe.py` (K to 30, a precision increase decided after K ≤ 3; it
only shrinks the remainder and selects nothing) → `f10o_highk_probe.out.txt`. Lean: `f10o_free_neutron.lean`
(6 theorems, sorry-free, axioms propext / Classical.choice / Quot.sound; checked with lean-direct).

Process note: the K ≤ 3 probe ran before the owner's 2026-12-01 "formalize first" rule (#10604) arrived. The q = 1
statement below was formalised before any further q → 1 numerics.

| Hypothesis | Verdict | Evidence |
|---|---|---|
| H1 sign | **holds on every k tested** (neutron heavier) | R̂_k(n) > R̂_k(p) at q₀ for k = 1…12 and k = 15, 20, 25, 30 (not proved for all k); D(n) > D(p) termwise (Lean `termwise_sign`, given that inequality; the inequality itself is numeric) |
| H2 unit-free ρ_np = Δ_D/D(e) | **refuted-(a)** for the electron-unit reading | ρ_np = 0.0853250 (K = 30, rigorous ±1e-7) vs 2.531 (m_n−m_p)/m_e or 1.531 Q_β/m_e. Already at K = 3 the rigorous range [−0.26, 0.59] excludes both (Lean `diff_tail_bound`, `ratio_upper`). Cause: D(e) ≈ D(p), so D is not a whole-particle mass |
| H3 MeV (unscored units) | diagnostic only | Δ_D = 0.1617005 ± 1e-7. × E₀ = 0.6769 MeV (−13.5 % vs Q_β, −47.7 % vs m_n − m_p); × m_e = 0.0826 MeV. Which observable Δ_D·E₀ is (Q_β or m_n − m_p) is the open ruling; E₀ is unscored |
| H4 q → 1 | **Δ_D → 0 at q = 1** | Lean: at q = 1 all three words are transpositions of S₃ (`q1_images_transpositions`); under the named premise P_q1 (q = 1 trace = (k+1)^cycles) R̂_k = (k+1)^{2(n−c)} (`rhat_q1`), equal for p, n, e. Numerics: Δ_D/h ≈ 0.28–0.33 for q ∈ {1.001, …, q₀}, so Δ_D = O(h) and E₀·Δ_D stays finite as q → 1 |
| H5 bound scope | **does not apply** | `qbetaOverMe_le_three_quarters` bounds the linear T³ split \|ε(V³)\|·E₀; D is a different (nonlinear, colour-summed) functional. A 3/4-type bound for D is not proved |

**Nothing is adopted and no ACCURACY row moves.** The only number near a target is Δ_D·E₀ = 0.677 MeV against Q_β = 0.782 MeV. It
rests on two choices: the E₀ unit, and reading Δ_D as Q_β rather than m_n − m_p. Under the owner rule "only reduce fittings … do not add"
(#10604) neither choice may be made here. They are recorded as choices.
