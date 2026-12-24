# Strange-to-light breaking a/c = m_s/m̂: what the strands give (2026-12-05)

Bean `qou-mk34`, the one number left by #11799 §4. Pre-registered in
[`computations/probes/ms_over_mhat/PREREGISTRATION.md`](../../computations/probes/ms_over_mhat/PREREGISTRATION.md)
(commit `62eea2af3`, pushed before computing). Flavour triple per owner ruling B (#11796).

**Verdict: not derived. Scope (a) for the candidates, scope (b) for the corpus's own labelled
mass. Nothing is wired; the m_K/m_π row stays Selected.** All three predictions held.

## Literature (read first)

| source | statement | role here |
|---|---|---|
| Gell-Mann–Oakes–Renner 1968 | `m_K²/m_π² = (m_s + m̂)/(2m̂)` at LO, isospin limit | the map from `a/c` to the K/π row |
| Okubo 1962, Gell-Mann 1962 | first-order octet mass operator | the `a + bY + c(I(I+1) − Y²/4)` of #11799 |
| Weinberg 1977 | `m_s/m_d ≈ 20.1`, `m_u/m_d ≈ 0.56` | diagnostic |
| Leutwyler 1996 (hep-ph/9602366) | `m_s/m̂ = 24.4 ± 1.5` (ChPT, NLO) | diagnostic |
| FLAG 2024 (`flag2024`) | `m_s/m_ud ≈ 27` (lattice) | context only |
| Georgi–Jarlskog 1979 (PLB 86, 297) | SU(5) + 45 Higgs, Clebsch −3 in the 22 entry ⇒ `m_s/m_d = (1/9) m_μ/m_e` | the only literature route that ties the quark generation step to a lepton one |
| Antusch–Spinrath 2009 (arXiv:0902.4644) | GJ misses current data; other Clebsches proposed | caution on GJ |

## 1. The corpus's own labelled mass cannot see the strange quark (scope b)

`def:labelled-mass-trace` factorises, `m_lab(β) = F_colour(β)·m_weak(β)`. Three corpus facts
then fix the kaon-to-pion ratio at 1:

1. **Same word.** N26 gives the kaon and the pion the same Hopf word `σ₀^{±2}`
   (`kaon.md`, round 2 §1).
2. **Same label.** The strange and down strands both carry `W ⊠ V`; they differ "only in the
   generation index" (`strange-quark.md`), and generation is **not** a label in
   `C_colour ⊠ C_weak`.
3. **Factorisation.** `F_colour` depends on the word and the colour channel (N30); `m_weak` on
   the closure and its weak labels.

So `m_lab(K) = m_lab(π)`, hence `a/c` is not seen at all (`m_s/m̂ = 1` under GMOR). Invariant:
the label set of `def:labelled-mass-trace`. This is the module-level "ratio 1" of #11799 §4
seen from the mass functional. **Any derivation of `a/c` must add a generation-carrying
datum** (a label, a second word, or a generation-dependent colour coupling). That is a
named-choice question, not a computation.

## 2. Candidates (pre-registered), proton-pinned q₀, 70 dps

Output: [`ms_over_mhat_probe.out.txt`](../../computations/probes/ms_over_mhat/ms_over_mhat_probe.out.txt).

| id | formula | `r = m_s/m̂` | GMOR `m_K/m_π` | needs |
|---|---|---|---|---|
| P1 | `(Vol(4₁)/ℏ_q²)/9` (GJ, `9 = (rank W)²`) | 22.974 | 3.4622 | GJ Clebsch: a colour coupling that acts on generation 2 only |
| P2 | `(Vol(4₁)/ℏ_q²)/[3]_q²` | 22.319 | 3.4146 | same, quantum-dimension version |
| P3 | `2[3]_q[4]_q − 1` (the Selected row, restated) | 24.017 | 3.5368 | not independent |

Inputs: `Vol(4₁)/ℏ_q² = 206.768326…`, `[3]_q = 3.0437062…`, `[4]_q = 4.1096824…`.

- **P1 and P3 disagree by 4.34 %** (P2 by 7.07 %). So at GMOR leading order the Selected
  m_K/m_π row and a Georgi–Jarlskog reading cannot both hold. Either one is wrong or the
  difference is NLO chiral / EM (Leutwyler's NLO value sits between them).
- At `q = 1`, P3 is `2·12 − 1 = 23`; P1 does not change (its `9` is a classical count).
- Diagnostics (not inputs): against Leutwyler 24.4, P1 −5.8 %, P2 −8.5 %, P3 −1.6 %.

## 3. Why GJ is not a derivation here

GJ's factor 9 is the square of a Clebsch (−3) that a 45 Higgs puts in the second-generation
entry only. The corpus's colour factor (N30) is generation-blind (§1), so it cannot produce a
generation-dependent `1/9`; a generation-blind colour factor cancels in `m_s/m_d` and would
give the quark generation ratio equal to the lepton one, 207, which the 2026-05-29 update of
`2026-05-28-meson-mass-ratio-derived-vs-fitted.md` already excludes. Adopting P1 would be one
new named choice (a generation-2 colour coupling) and, by §2, would also contradict the
Selected row at LO.

## What is left

`a/c` stays open (`intro-eightfold-status`, "strange mass scale"). The concrete question for
the owner is whether the corpus wants a generation-carrying datum on quark strands, and if
so which: (i) the torus-tower word `σ₁^{2k+1}` per generation, used for leptons
(`lepton-meson-torus-knot-dictionary`), carried onto quark strands; (ii) a GJ-type colour ×
generation coupling. Neither is derived; both are choices.

## Files

- `computations/probes/ms_over_mhat/PREREGISTRATION.md`, `ms_over_mhat_probe.py`, `.out.txt`
  (mpmath 70 dps, no floats, no measured input in any candidate).
- No Lean in this PR: §1 is a direct reading of the factorised definition, and §2 is numeric.

## Addendum: the V_us Cayley weight as a second number (cross-thread, PR 11986)

Not pre-registered as a candidate; recorded as a comparison between two corpus numbers, nothing searched.

- `1/|V_us|²` from the Cayley weight (`conj:weak-axial-cabibbo-cayley`) is `24.1300446` at the proton q₀. Read through Gatto–Sartori–Tonin (`sin²θ = m_d/m_s`) it is `m_s/m_d`.
- P3 (`2[3]_q[4]_q − 1`) is `24.0173317`. The two differ by **0.469 %**. With `tan²θ = m_d/m_s` instead, the Cayley value is 23.130 (−3.69 % from P3).
- **No algebraic identity**: `1/|V_us|² = 1 + [2]²/(4h²)` and `2[3][4] − 1` are different functions of q (they would differ by a q-dependent amount; the 0.47 % is not zero at any identity-forced point).
- **Not independent evidence.** The K/π row `[3][4]` was scan-selected (red-team 2026-08-22), so agreement of a Selected number with a Cayley number is a coincidence check, not a derivation.
- **Different quantities.** P3 is `m_s/m̂` (isospin limit, GMOR); GST needs `m_s/m_d`. They coincide only if `m_u = m_d`, which the framework has not derived. In nature `m_s/m_d ≈ 20` and `m_s/m̂ ≈ 24–27`, so a framework in which both are 24.1 cannot match both measured values.

**Sharper target for `qou-mk34`:** any derived `m_s/m̂` must also say what `m_u/m_d` is, because V_us fixes `m_s/m_d` and K/π fixes `m_s/m̂`; the two differ by `m̂/m_d = (1 + m_u/m_d)/2`. P3 and the Cayley weight agree to 0.47 % only if that factor is 1.0047, i.e. `m_u/m_d ≈ 1.009`.
