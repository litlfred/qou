# Can the recent Higgs results derive the proton 12? (2026-12-13)

Thread "Attack proton 12 with Higgs results". Preregistration:
`computations/probes/proton_twelve_higgs/PREREGISTRATION.md` (commit 5f17fd705, before any
computation). Probe: `computations/probes/proton_twelve_higgs/probe.py` → `probe.out.json` (exact sympy
ℚ(q), convention-D Markov trace, no float, no measured value). Lean:
`QOU/MassTheory/ProtonTwelveYukawaTraceless.lean` (generic ring, sorry-free, axioms `propext` only).

## Verdict

**Negative. None of the Higgs results derives the 12, and none moves the n–p gap.** Every
preregistered prediction held. Scope (b) for the Yukawa route (two invariants: cyclicity with
orthogonality, and the h-order); scope (a) for the Higgs prefactor and the electroweak tree. The 12
stays a fit (ruling 2026-11-18, PR #12491). Nothing wired, no row changes.

## Literature first

- Fermion masses in the Standard Model come from the Yukawa term ψ̄_L Φ ψ_R + h.c., which flips
  chirality. A chirality-flip bilinear is off-diagonal between the two chiral projectors, so its trace
  vanishes (tr(P_L X P_R) = tr(X P_R P_L) = 0); masses appear only at second order (m², the product of
  the term and its conjugate). Standard: Peskin–Schroeder ch. 20; Weinberg vol. II §21.
- In QCD the Higgs-generated quark masses give only the σ-term share of the nucleon mass (Ji, PRL 74
  (1995) 1071; held in the library: `arxiv-0908.3425v1` §"Nucleon mass and sigma term at O(q⁴)").
  So the literature puts the Higgs contribution to m_p in a quark-mass (second-order) term, not in a
  q-independent integer multiple of the electron mass. This is context only; no measured value is used.
- In-corpus prior work, not repeated: #12451, #12453, #12455, #12470, #12472, #12481, #12519; route Y
  (#8694: Yukawa split ∝ differences of squared strengths, strengths not derived).

## Results

| test | input | result | scope |
|---|---|---|---|
| T1 | Yukawa word Y3 = Π_L(σ₀)σ₁⁸Π_R(σ₀) (#14082, #14109), and W σ₁⁴, Z σ₁⁶, a generic middle word | Markov trace **0 identically, for every z** (all four). Π_R·Π_L = 0 exactly. Lean `yukawa_sandwich_traceless`: every cyclic map kills (σ + q⁻¹)·X·(σ − q) for every X. | (b): cyclicity + Hecke orthogonality |
| T2 | M = Y·Ȳ (mass-squared pairing), k = 4, 6, 8, Ȳ with σ₁^{±k} | F(M) = tr_D(M)·[3]!/q³ is exactly (q−1)²·(…): **0 at q = 1**. F(M)/h² at q = 1 is ±72, ±162, ±288 (= 9k²/2), with (q−1) coefficient −3× that: never q-independent. | (b): h-order 2 |
| T3 | Higgs prefactor 6·m_H = [3]_q·v (#14095) | its 6 = 3 (channel mean on V₁, a premise) × 2 (classical half, a premise), multiplying the electroweak scale; no corpus map takes v or m_H to m_e (CAL-1 input; #11298 negative) | (a): one more reading at most |
| T4 | EW tree q·([2]/2)·[4][6][8] | not tested by factor matching (preregistered: picking factors of a known product to reach a known target is selection) | — |
| T5 | n–p gap | in production m_n = m_p + Q_β + m_e, so the 12 cancels exactly in m_n − m_p. By T1 a single Yukawa insertion contributes nothing to any trace readout; #14109 gives one word to all four rows, so the word alone gives split 0 (consistent with #8694) | (b) for the single insertion; (a) otherwise |

Selection guard (T2): 0 of the 6 cells hit 6 or 12 at q = 1. Note honestly: 288 = 2·12², but it is
the k = 8 case of the general 9k²/2, not a 12-specific value, and it is O(h²) before the
(underived) division by h², so it is not counted and not a reading.

## What this says about the 12

The prior requirement stands (`2026-11-21-proton-minus-twelve-origin.md`): a derivation must produce
m_e·N with N a q-independent integer equal to 12 by construction. The Yukawa route cannot: its first
order is traceless and its second order vanishes classically. The Higgs prefactor's 6 lives at the
electroweak scale and rests on two premises of its own. No Higgs result connects to the electron
scale, which is the scale of the 12.

## What would change this

A derived map from the electroweak scale to m_e (an electron Yukawa strength), or a Higgs-sector
object whose trace is a nonzero q-independent integer on the proton word. Neither exists in the
corpus today (bean `qou-2k68`, electron mass origin, stays open).

## Follow-up (owner "try"): the 12 as a Yukawa self-energy ratio

Preregistered in `computations/probes/proton_twelve_higgs/PREREGISTRATION-2.md` (commit d9dedecf2,
before computing). The ratio R = E(β_Bor)/E(e) of Yukawa self-energies (the pairing Y_i·Ȳ_i inserted
on each crossing, convention-D trace) cancels both the m_e scale and the underived h², so it is the
one normalisation-free way an electron Yukawa could produce the 12. Probe `probe2.py` →
`probe2.out.json`.

Result, exact:

R(q) = (q²+1)(q⁴−q²+1)(q⁸−2q⁶−2q²+1) / (2q⁷) = −2 + 0·(q−1) − (q−1)² + …

- **Rule 1 fails:** R(1) = −2, not 6 or 12.
- **Rule 2 fails:** the (q−1)² coefficient is −1, i.e. order 1, not ≲ 0.01.
- **The Higgs word drops out.** R is the same for σ⁴, σ⁶, σ⁸ and for σ⁻ᵏ in Ȳ: the middle word only
  contributes a common scalar that cancels between proton and electron. So whatever the ratio is, it
  is not about the Higgs; it is a property of the chirality projectors on the two words.
- Selection guard: 0 of 6 cells hit.

Verdict unchanged: negative, scope (a) for this definition (another definition of the self-energy
could differ; this one was fixed before looking, and the Higgs-independence says changing the Higgs
word cannot help).
