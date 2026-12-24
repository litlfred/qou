# Coulomb A-law: one lattice length for shape and radius fails; n–p strong unit against the literature

**Date:** 2026-12-04 · **Thread:** "Close Coulomb shape and n–p unit gaps" · **Beans:** `qou-usft`, `qou-fiiz`, `qou-mbfv`
**Preregistration:** [`computations/probes/coulomb_same_lattice_radius/preregistration.md`](../../computations/probes/coulomb_same_lattice_radius/preregistration.md), committed alone first (`f43354525`).
**Probe:** [`coulomb_same_lattice_radius_probe.py`](../../computations/probes/coulomb_same_lattice_radius/coulomb_same_lattice_radius_probe.py) → `.out.txt`, `coulomb-same-lattice-radius.result.json`. mpmath 60 dps, proton pin.
No measured value enters any computed quantity. AME splits and the literature values below are comparison columns only. Nothing is wired, no Lean class is added, no ACCURACY.md number moves.

## 0. Literature first

**Charge radius and the A-law.** Light nuclei are not at saturation density. In the harmonic-oscillator
shell model, electron-scattering fits give an oscillator length b that is nearly constant across the
p-shell (about 1.6 fm for ¹²C, 1.76 fm for ¹⁶O) and grows slowly into the sd-shell (Hofstadter-era
scattering of ¹²C and ¹⁶O, OSTI 4259536; the no-core shell-model wavefunction studies use one b per
nucleus, arXiv:0908.0959). Then the charge radius grows through shell filling, ⟨r²⟩ = b²·Σ(2n+l+3/2)/Z,
so the 0p orbital sits outside the 0s one (⟨r²⟩_0p/⟨r²⟩_0s = 5/3). The rms radius grows more slowly
than A^{1/3} for A ≤ 16, which is why a single r₀ fails across the light nuclei.

**Coulomb displacement energies.** Mirror Coulomb displacement energies are dominated by the direct
energy of the valence proton with the core, with exchange and the Nolen–Schiffer shortfall of a few
percent on top (Duflo & Zuker, arXiv:nucl-th/0201081; Brown, Richter & Lindsay, arXiv:nucl-th/0104048;
the systematics fit uses Z̄/A^{1/3} plus a constant). No one in this literature derives the A-law from a
length that is the same for the shape and the radius except through the oscillator, where it comes from
the shell occupancy.

**n − p split.** Lattice QCD+QED (Borsanyi et al., Science 347 (2015), arXiv:1406.4088): strong part
2.52(17)(24) MeV, electromagnetic −1.00(07)(14) MeV. The dispersive Cottingham evaluation (Gasser,
Leutwyler & Rusetsky, arXiv:2003.13612): electromagnetic p − n = 0.58(16) MeV, so the strong part is
1.87(16) MeV given the measured total. In QCD the strong part is (m_d − m_u)·g_S^{u−d} with the isovector
scalar charge g_S^{u−d} ≈ 1.0 (lattice, PNDME). The literature has no two-body counting factor.

## 1. Law S: one lattice length for shape and radius (Coulomb, p-shell)

The derived shapes put the 0s and 0p q-Hankel orbitals on one Jackson lattice (step 1/q₀, index n = 0,
PR coulomb_pshell_shape). Law S reads the charge radius off that lattice, r_rms(Z) = L·ρ_Z, with one L
anchored at A = 3 to the production radius at c = q₀² (not blind; the same anchor as N3 in the routes
audit §6). Splits are comparisons with AME2020.

| pair | volume law, c = q₀² | law S, n_p = 0 (primary) | law S, n_p = +1 | law S, n_p = −1 |
|---|---:|---:|---:|---:|
| ³H/³He (anchor) | +0.76 % | +0.76 % | +0.76 % | +0.76 % |
| ⁷Li/⁷Be | +3.72 % | +41.8 % | +32.1 % | +51.9 % |
| ¹¹B/¹¹C | −11.8 % | +41.2 % | +29.8 % | +53.4 % |
| ¹³C/¹³N | −7.9 % | +56.1 % | +43.0 % | +70.2 % |
| ¹⁵N/¹⁵O | −13.0 % | +54.7 % | +41.4 % | +69.2 % |
| drift slope d ln(pred/AME)/d ln A | −0.095 | +0.263 | +0.207 | +0.319 |

Charge rms radius in fm: volume law 1.95 → 3.33 from A = 3 to 15; law S 1.95 → **1.88** (n_p = 0).

**The surprise (P1 missed): on the shared lattice the 0p orbital is smaller than the 0s one,**
ρ_p/ρ_s = 0.954 at n_p = 0 (1.059 at n_p = +1, 0.860 at n_p = −1). In the oscillator the ratio is
√(5/3) = 1.29. So the q-Hankel orbitals at a common dilation index do not behave like shells in size:
the charge radius *shrinks* slightly from ³He to ¹⁵O and every p-shell split is over-predicted by 30 to 70 %.

Preregistered checks: P1 missed (sign of the orbital ratio), P2 missed (overshoot is +41 to +56 %, above
the +10 to +40 % I predicted), P2b held (volume law under-predicts A = 11, 13, 15), P3 held (the two laws
drift in opposite directions), P4 missed (n_p = ±1 moves ρ_p by about 11 %, not by q₀^{±1} on the full
radius). Anchor check passed.

**Reading.** Scope (a): law S, as constructed, is a negative. It shows what the open statement is. The
shape factor f is dilation-invariant (Lean `CoulombShellShapeFactor`), so it was never going to carry a
radius; and the lattice index n of each orbital, which the shape barely notices (≤ 0.5 %), is exactly
what a radius law would need. A shell radius law needs the 0p orbital *outside* the 0s one by about
√(5/3), and nothing in the q-Hankel construction places it there; a placement rule chosen to make it so
would be selection. The bracket stands: the volume law over-grows the radius, law S does not grow it at
all, and the literature (oscillator b nearly constant within a shell, growth by occupancy) sits between.

**Classical recovery remark.** Law S with the oscillator ratio √(5/3) in place of the q-Hankel ratio is
the textbook fixed-b oscillator radius law; this note does not adopt it.

**Post-hoc observation, not preregistered, not a result.** The anchored lattice unit is
L = 1.41142 fm = 0.99831·λ̄_π. So law S with L = λ̄_π and no anchor would put the ³H split at +0.59 %.
This mixes the volume law's 3^{1/3} at A = 3 into the anchor, so it may be a coincidence; it is
recorded only so that a later, preregistered check can test it.

## 2. The n − p strong unit against the literature

The forced flavour cell is 2E₀ ln q₀ = 0.882 MeV per flipped strand; the two-body reading gives ×2
(audit 2026-12-03-four-binding-questions §3). Comparison of the *strong part alone* with the literature:

| strong part | MeV | multiple of the cell | ×2 = 1.764 MeV against it |
|---|---:|---:|---:|
| Cottingham (GLR 2020): 1.2933 + 0.58(16) | 1.87(16) | 2.12 | −5.9 %, −0.7σ |
| Lattice (BMW 2015) | 2.52(29) | 2.86 | −30 %, −2.6σ |

- The two literature schools disagree by more than the gap being closed, so **the target multiple is
  not fixed by data**: 2.12 to 2.86. The model's own EM (−0.37 to −0.72 MeV) needs 1.89 to 2.28.
- ×2 sits within 1σ of the Cottingham strong part and 2.6σ from the lattice one. It is still a reading
  proposed after the band was known, so it stays a Reading.
- The literature mechanism is one-body: (m_d − m_u)·g_S^{u−d}, g_S ≈ 1. A two-body isovector term has
  no analogue there. So the literature does **not** support the ×2 counting; if anything it says the
  multiple belongs in the unit (the model's analogue of a quark-mass difference), not in a pair count.
- Consequence for the gap: the n−p strong unit cannot be closed separately from the EM term. Until the
  model's EM is derived (beans `qou-mbfv`, `qou-bn8e`), any multiple chosen is chosen against the total.

## 3. Status of the two gaps after this note

- Coulomb A-law: still open. New fact: the q-Hankel lattice index does not supply a shell radius law
  (0p is not outside 0s). The open statement is now sharp: "a rule placing the 0p orbital outside the 0s
  orbital on the shared lattice" (equivalently a lattice-index rule per shell). Nothing is adopted.
- n−p strong unit: still open, stays ×2 Reading. New fact: the literature splits disagree (2.12 vs 2.86
  cells) and give a one-body, not two-body, mechanism.

## 4. Reproduce

    PYTHONPATH=computations:tools/qou-substrate/python \
      python3 -u computations/probes/coulomb_same_lattice_radius/coulomb_same_lattice_radius_probe.py

## 5. Lean (added 2026-12-04, owner card "Both, counting identity first")

[`QOU/Nuclear/TwoBodyIsovectorCount.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/TwoBodyIsovectorCount.lean),
generic `[CommRing R]`, lean-direct `-DautoImplicit=false -s 65536` exit 0, `#print axioms`: propext,
Classical.choice, Quot.sound (no `sorryAx`):
- `sum_pairs_lt`: `Σ_{a<b} (t a + t b) = (n − 1)·Σ_a t a` for any `n`.
- `sum_pairs_lt_three`: at three strands the pair sum is exactly `2·Σ_a t a`.

This proves the counting behind ×2, nothing more. That the n − p strong part *is* a two-body term
stays a Reading; no class and no row are added.

## 6. The 0p orbital sits inside the 0s one at every q > 1 (closed form, Lean)

**Literature first.** The Hahn–Exton q-Bessel orbital `J_ν(p^k; p²)` on the Jackson lattice
`x_k = p^k` (`p = 1/q`) is orthonormal with weight `p^{2k}` (Koornwinder–Swarttouw 1992,
`koornwinderswarttouw1992`). It also satisfies the three-term q-difference equation

`x_k² J(k) = (1 + p^{2ν}) J(k) − p^ν (J(k−1) + J(k+1))`

(Hahn–Exton; the lattice form was checked here, residual below 1e-36 at four q values).

**Result.** Multiply the recurrence by `p^{2k} J(k)` and sum. The cross terms vanish by
orthogonality, so the mean square radius is the diagonal coefficient:

`⟨x²⟩_ν = 1 + p^{2ν}`.

So `ρ_p/ρ_s = √((1 + p³)/(1 + p))`, which is below 1 for every `0 < p < 1`. At q₀ it is
0.954325, matching the law-S probe (§1) to its printed digits. An index shift `n` multiplies
the ratio by exactly `q^n`, so only `n_p ≥ 1` can place the 0p orbital outside the 0s one.

**Status.**
- Lean, sorry-free: `QOU/Nuclear/LatticeOrbitalMoment.lean`. It contains:
  - `second_moment`, the general lemma: normalisation, orthogonality to both neighbours and the recurrence together give `⟨x²⟩ = a`;
  - `rms_ratio_p_over_s_lt_one`;
  - `p_orbital_inside_s`.

  The inputs are carried as hypotheses in the structure `LatticeOrbital`: the literature orthogonality and the q-difference equation. They are not proved in Lean. Axioms: propext, Classical.choice, Quot.sound.
- Numerical check: `lattice_orbital_moment_check.py` (PASS at q₀, 1.5, 2, 3).
- Scope (b) for law S with `n_p = 0`. The invariant is the moment identity, so the "0p outside 0s" rule that §3 leaves open cannot come from the shared lattice without a shift. It is not a matter of tuning.
- **Preregistration P1** (ρ_p/ρ_s > 1) is now a theorem-level miss.
- **Preregistration P4** held exactly in substance: a shift moves the radius by `q₀^{±1}`, measured 1.10998. The probe's check line printed MISSED because it multiplied the ratio by q₀ instead of comparing to it. That is a defect in the check, not in the prediction. The result file is left as recorded.
- No ACCURACY.md row changes.
