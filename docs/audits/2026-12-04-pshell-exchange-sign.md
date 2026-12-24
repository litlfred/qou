# The bond-letter exchange sign in a spatial p-shell

**Date:** 2026-12-04 · **Issue:** #11181 · **Bean:** `qou-1n5o` (option B of the 2026-12-03 spin-reading card).
**Pre-registration:** [`preregistration.md`](../../computations/probes/pshell_exchange_sign/preregistration.md), committed alone first (`d510fe85c`).
**Probe:** [`pshell_exchange_sign_probe.py`](../../computations/probes/pshell_exchange_sign/pshell_exchange_sign_probe.py) → `.out.txt`, `pshell-exchange-sign.result.json`. mpmath 40 dps exact diagonalisation, 4 s.

A **reading**. The p-shell is not a ruled object of the model, and nothing is wired. Literature spins and
isospins and the ¹⁴N T = 1 level (2.313 MeV) are comparison columns only.

## 1. Literature check (done before the probe)

- **Wigner supermultiplets** (Wigner 1937, Phys. Rev. 51, 106). With a central force the ground state maximises
  spatial symmetry, and antisymmetry then fixes the spin-isospin pattern. In the 0p shell, A = 8 is spatial [4],
  which forces S = T = 0: an aligned-spin ⁸Be is impossible in a shell, whatever the spin-isospin weights.
- **LS-limit p-shell** (Inglis 1953; Cohen & Kurath 1965, Nucl. Phys. 73, 1). With central forces, ⁶Li is ³S₁ T = 0
  because the triplet-even force is stronger than the singlet-even one; ¹⁴N (two holes) is ³S₁ T = 0, ¹⁴C ¹S₀ T = 1.
  J beyond that needs spin-orbit (¹⁰B 3⁺ and ⁸Li 2⁺ are the textbook cases).
- **¹⁴C decay** (Jancovici & Talmi 1954; Holt et al., PRL 100, 062501 (2008);
  [nucl-th/9908009](https://arxiv.org/pdf/nucl-th/9908009)). The near-zero ¹⁴C → ¹⁴N Gamow–Teller element needs
  ³S₁–³D₁ mixing in ¹⁴N, which a central contact force cannot give.
- **Pair counting** ([nucl-th/0601064](https://arxiv.org/pdf/nucl-th/0601064)): T = 0 (S = 1) pairs dominate
  p-shell N = Z binding.
- **Corpus.** No earlier spatial-shell computation of the V(2)³ channel weights (docs/audits, computations/probes,
  library/INDEX.md). The SU(4) supermultiplet audit (2026-08-02) is about the α-cluster volume term.

So the outcome was predicted by the literature. The probe checks that the corpus letter's two weights, put in
that standard frame, give it, and measures the size.

## 2. Model

Inert 0s core; 0p valence space of 12 orbitals. For every pair,
V = −δ̂ [w₁₀ Π(S=1,T=0) + w₀₁ Π(S=0,T=1)], with δ̂ the contact force (pair L = 0, 1, 2 weights 1, 0, 2/5).
Arm S (spin reading): w₁₀ = 0.0079585, w₀₁ = 0.0034676. Arm F (flavour reading, control): swapped.
Arm X: arm S with the spatial-exchange projector (L weights 1, 0, 1). No spin-orbit, so J is not fixed.

A remark that the probe makes concrete: once the pair is in a spatially symmetric (s-wave) state, the Pauli
principle ties (S, T) = (1, 0) or (0, 1). The "spin" and "flavour" readings are then the **same Hamiltonian with
the two weights swapped**. The whole question is which s-wave channel the letter weights more.

## 3. Results (7/7 preregistered checks pass)

Arm S, ground (L, S, T) of the lowest-T_z sector, with literature J^π, T as comparison:

| A | ground (L, S, T) | allowed J | literature (comparison) |
|---|---|---|---|
| 5 | (1, ½, ½) | ½⁻, 3/2⁻ | ⁵He/⁵Li 3/2⁻ ✓ |
| 6 | (0, 1, 0) | 1⁺ | ⁶Li 1⁺ 0 ✓ |
| 7 | (1, ½, ½) | ½⁻, 3/2⁻ | ⁷Li 3/2⁻ ✓ |
| 8 | (0, 0, 0) | 0⁺ | ⁸Be 0⁺ 0 ✓ |
| 9 | (1, ½, ½) | ½⁻, 3/2⁻ | ⁹Be 3/2⁻ ✓ |
| 10 | (0, 1, 0) | 1⁺ | ¹⁰B 3⁺ 0 (T right, J needs spin-orbit) |
| 11 | (1, ½, ½) | ½⁻, 3/2⁻ | ¹¹B 3/2⁻ ✓ |
| 12 | (0, 0, 0) | 0⁺ | ¹²C 0⁺ 0 ✓ |
| 13 | (1, ½, ½) | ½⁻, 3/2⁻ | ¹³C ½⁻ ✓ |
| 14, T_z = 0 | (0, 1, 0) | 1⁺ | ¹⁴N 1⁺ 0 ✓ |
| 14, T_z = 1 | (0, 0, 1) | 0⁺ | ¹⁴C 0⁺ 1 ✓ |
| 15 | (1, ½, ½) | ½⁻, 3/2⁻ | ¹⁵N ½⁻ ✓ |
| 16 | (0, 0, 0) | 0⁺ | ¹⁶O 0⁺ 0 ✓ |

- **Q1–Q3.** ⁶Li (0, 1, 0), ⁸Be (0, 0, 0), ¹⁴N (0, 1, 0), ¹⁴C (0, 0, 1), as predicted.
- **Q5.** For A = 5 to 16, every T_z sector's ground has T = |T_z| and S ≤ 1. One sector is degenerate:
  A = 10, T_z = 2 (gap 4e-43, an S = 0 and S = 1 state at L = 1), where the computed S is a mixture (0.19). T = 2
  there regardless. The A = 8, T_z = 1 ground is (1, 0, 1), J = 1⁺ against ⁸Li 2⁺ (comparison; spin-orbit).
- **Q4, size.** ¹⁴N E(T=1) − E(T=0) = E₀ (w₁₀ − w₀₁) = **0.018985 MeV**, exactly the two-hole pair difference.
  Observed 2.313 MeV: **122 times short**. The shell fixes signs, not size; the difference is still order h³.
- **Q6, control.** The flavour reading in the same shell gives ⁶Li-sector ground (0, 0, 1) and ¹⁴N-sector
  ground T = 1, and the A = 8 T_z = 1 sector has a T = 2 ground: the wrong isospin sign, as in the site model.
  ⁸Be stays (0, 0, 0) under both readings, because spatial [4] decides it.
- **Q7, robustness.** The spatial-exchange force (arm X) gives the same ground (S, T) at A = 6, 8, 14; its L
  levels are degenerate, as expected for a force that does not distinguish L = 0 from L = 2.

## 4. What this means

1. **The A ≥ 6 spin failure of the spin reading was a site-model artefact.** In a shell with full
   antisymmetry, spatial symmetry blocks the alignment, and the spin reading gives the right spin and isospin
   pattern for every p-shell nucleus at the level an LS-limit central force can (J needs spin-orbit).
2. **Exchange sign.** The sign is right when the letter's larger weight sits on the (S = 1, T = 0) s-wave pair,
   which is the deuteron channel. The V(2)³ weights do that under the spin reading and not under the flavour
   reading. This is a statement about which label the letter deforms, not about the letter itself.
3. **G5 isospin state.** Under the spin reading in a p-shell, the ground isospin of every isobar is T = |T_z|.
   This is forced by the dynamics (conditional on the reading and the shell), not chosen; it agrees with the
   chain result under H-var (PR #11063) and needs no flavour label on the word.
4. **Gap A is untouched.** The size is 122 times short in ¹⁴N (220 times on the T3 graph). A bond letter whose
   two channel weights differ at order h⁰ is still needed; no label assignment can fix that.

So the reason recorded on 2026-12-03 for the negative ("breaks spin beyond the s-shell") does not survive a
spatial shell. The other reason ("220 times short") does. Whether that changes the ruling is the owner's call;
until then the spin reading stays a negative reading with this amendment, and nothing is wired.

## 5. Not done

- No Lean class. A Conditional row would need one (owner standing rule); nothing here is wired.
- No spin-orbit, so J and the ¹⁴C Gamow–Teller cancellation are out of reach by construction (literature §1).
- The precision-gate family (`scripts/precision-gates.sh --changed`) did not finish within 7 minutes in this
  container; the probe has no float, numpy or `math` use (checked by grep), and all arithmetic is mpmath.
