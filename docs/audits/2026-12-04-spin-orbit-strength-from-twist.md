# Spin-orbit strength C and orbit-orbit coefficient D from the ribbon twist (2026-12-04)

Bean `qou-jn4w` (shell follow-up "Next 1–2" of
[`2026-12-04-shell-and-coulomb-attribution.md`](2026-12-04-shell-and-coulomb-attribution.md),
PR #11271), related `qou-frso`. Campaign epic `qou-2tzh`. Probe:
`computations/probes/spin_orbit_from_twist/`, preregistered in its `PREREGISTRATION.md`
(commit `919a5ad20`, before the first run). Nothing is wired. AME2020 enters only through the
detrended residual, as a comparison boundary.

Convention (units of ħω): e = n + 3/2 + D l(l+1) + C (l·s).

## Literature (read first)

- Mayer, Phys. Rev. 75 (1949) 1969; Haxel, Jensen, Suess, Phys. Rev. 75 (1949) 1766: l·s is
  added to the oscillator by hand; its strength is fitted.
- Nilsson modified oscillator (MHO): V = ½ħωρ² − ħω k {μ(L² − ⟨L²⟩_N) + 2 L·S},
  ⟨L²⟩_N = N(N+3)/2. In our convention C = −2k, D = −kμ. Values for the ²⁰⁸Pb region quoted
  by Raychev et al.: k = 0.07, kμ = 0.024 (N ≥ 4), so C = −0.14, D = −0.024, C/D = 5.83.
- Raychev, Roussev, Lo Iudice, Terziev, J. Phys. G 24 (1998) 1931 (nucl-th/9709034): the
  u_q(3) ⊃ so_q(3) oscillator, E = ħω{[n]q^(n+1) − q(q−q⁻¹)/[2]·[l][l+1]}, expands as
  ħω{n + τ(n(n+1) − l(l+1)) + O(τ²)}, q = e^τ. The l² term comes from the deformation; the
  spin-orbit κ is a free constant. Their τ, fitted to the MHO: 0.021948.
- Relativistic mean field: the l·s strength comes from the Dirac scalar and vector potentials
  (e.g. Sulaksono, Mart, Bahri, nucl-th/0502014, which derives κ, μ from RMF potentials).
- Strutinsky (1967), Brack et al. (1972): smoothing as in the sibling probe.

None of these is in `library/`; the two arXiv papers were read online on 2026-12-04.

## The derivation attempted (Reading R-J)

Two corpus facts and one identification.

1. Ribbon twist on spin j: θ_j = q^(j(j+1)) (`def:strand-twist-datum`, JW scalar
   (−1)ⁿA^(n(n+2)), A = q^(1/4)).
2. Test A (sympy, passes): the q-oscillator rotational term −q(q−q⁻¹)/[2]·[l][l+1] has
   O(τ⁰) coefficient 0 and O(τ) coefficient −l(l+1). So at leading order it is −ln θ_l: the
   orbit-orbit term of the q-oscillator is the log ribbon twist of the orbital spin.
3. Reading R-J: the spin strand rides the same ribbon, so the rotational term sees the total
   J = L + S. Replace [l][l+1] by [j][j+1] − [½][3/2]. Since j(j+1) − 3/4 = l(l+1) + 2 l·s,
   test A also gives C = −2τ, D = −τ at O(τ), **ratio C/D = 2 exactly**, with τ = ln q₀ =
   0.104341 and no free number.

This is not the excluded route of the 2026-07-06 audit (l·s from a scalar oscillator): spin is
an added strand; only the coupling rule (twist on J) is new.

## Results

| scheme | 7 largest gaps (cum ≤ 184) | hits / FP | δE at 28, 50, 82, 126 (ħω) | heavy RMS 10.31 → |
|---|---|---|---|---|
| R-J exact q-forms, q = q₀ | 2, 14, 28, 70, 76, 106, 148 | 2 / 5 | −0.69, −0.54, +1.60, +2.42 | 19.08 |
| R-Jsub (Nilsson form, C = −2τ, D = −τ) | 2, 6, 8, 14, 28, 44, 56 | 3 / 4 | −2.00, −2.67, +3.82, +8.00 | 42.52 |
| MHO ²⁰⁸Pb literature (comparison only, fitted) | 2, 8, 20, 28, 50, 82, 126 | 7 / 0 | −0.09, −0.62, −1.11, −0.99 | 10.02 |

Preregistered predictions: A pass (held), B fail (held), C fail (held).

- **Scale.** C_RJ / C_MHO = 1.49, D_RJ / D_MHO = 4.35, ln q₀ / τ_Raychev = 4.75. The
  orbit-orbit term is far too strong at τ = ln q₀; it drops high-l levels across whole shells.
- **Ratio, the stronger result (diagnostic E).** With C/D locked at 2, no strength works: a
  scan of τ′ = 0.0001…0.15 reaches at most 5 of 7 (best at τ′ = 0.0198, closures
  2, 8, 20, 40, 70, 82, 126; 28 and 50 missing). In the MHO family, ≥ 6/7 with ≤ 1 false
  positive needs μ between 0.10 and 0.85; μ = 1 (which is C/D = 2) never works. So R-J fails at
  every scale, not only at ln q₀. Scope (a): this is under the crude gap criterion
  (`framing_spin_orbit_magic_probe.py`), not a proved exclusion.
- **Machinery check.** The fitted MHO point reproduces 7/7 and lowers the heavy RMS slightly
  (10.31 → 10.02), so the scoring can see a correct shell term. That point is a literature fit
  and is not proposed.

## What this means

The ribbon twist fixes the **shape** of both terms (2l+1 for l·s, l(l+1) for orbit-orbit) and,
under R-J, their **ratio**. The ratio comes out μ = 1; nuclei need μ ≈ 0.3–0.4 (MHO) and the gap
test needs μ ≤ 0.85. Equivalently, real nuclei have l·s about three times stronger, relative
to l², than one ribbon can give. In the literature that extra strength is relativistic: it comes
from the Dirac scalar-plus-vector potentials, not from the orbital deformation. So the open
derivation is now sharper:

1. **C needs a second source.** A spin-orbit strength independent of the orbit-orbit
   deformation, e.g. the categorical Dirac cross term (`framing_spin_orbit_dirac_scale_probe.py`
   lists candidate scales, none derived; its 7/7 point `D = −(q−1)/4` is a selection, not a
   derivation).
2. **D from τ is too large.** If D is the q-oscillator term at q = q₀ it is 4.35× the MHO value;
   if the oscillator's deformation is not q₀, what fixes it is open.
3. A bookkeeping slip, recorded: the first run reported test A as failed because the checker
   substituted j² symbolically and produced a spurious square root. The checker was fixed (it now
   compares the O(τ) coefficient with −(j(j+1) − 3/4) directly); the prediction was not edited.

## Next

- Look for a corpus source of l·s strength that is independent of the oscillator deformation
  (Dirac cross term, tensor letter of `g5-exchange-sign-tensor`), and test it against the μ
  window first; any candidate with μ outside 0.10–0.85 is excluded before scoring residuals.
- Do not adopt any τ′ or μ from the windows above; they are selection against the target.

## Part 2: the categorical Dirac operator on each edge word, and each braid relation

Owner request (2026-12-04, this thread): *"look at dirac operator on each edge type/braid word.
Also check each braid relation."* Preregistered in
`computations/probes/spin_orbit_from_twist/PREREGISTRATION-dirac.md` (commit `43bf85abd`) before
the first run. Probe `dirac_edge_words_probe.py`, witness `dirac-edge-words.witness.json`.

**What the corpus fixes and what it does not.** `def:categorical-dirac-operator` gives
D = q⁻¹∇ + (1 − q⁻¹) ι_ξ∇ (Lean `CategoricalDiracOperator`). It carries no Clifford action and
never says what ι_ξ does to a braid word. **Reading R-D** (stated, not derived): ∇ along an edge
with word w is ρ(w), and ι_ξ∇ = Θ·ρ(w) with Θ the log ribbon twist (ξ-abs: τC(j); ξ-rel: the
relative twist 2τ l·s, which on a Hecke block λ is 2τ·ct(λ)). Θ is central on each block, so the
Dirac letter is D(σ) = c·σ with c = q⁻¹ + (1 − q⁻¹)Θ.

### Braid relations (exact, sympy, seminormal blocks of H₃ and H₄)

The seminormal matrices are checked first: plain ρ satisfies the Hecke quadratic and the braid
relation on all 8 blocks. (A first draft used a non-symmetric off-diagonal and failed this
check; fixed before any D result was read.)

| block | dim | Θ/τ | c at q₀ | σσσ braid | σ₁σ₃ = σ₃σ₁ | Hecke σ² = hσ + 1 | σσ⁻¹ = 1 |
|---|---|---|---|---|---|---|---|
| H₃ (3) | 1 | 6 | 0.96295 | holds | — | **fails** | **fails** |
| H₃ (2,1) | 2 | 0 | 0.90092 | holds | — | **fails** | **fails** |
| H₃ (1³) | 1 | −6 | 0.83889 | holds | — | **fails** | **fails** |
| H₄ (4) | 1 | 12 | 1.02498 | holds | holds | **fails** | **fails** |
| H₄ (3,1) | 3 | 4 | 0.94227 | holds | holds | **fails** | **fails** |
| H₄ (2,2) | 2 | 0 | 0.90092 | holds | holds | **fails** | **fails** |
| H₄ (2,1,1) | 3 | −4 | 0.85957 | holds | holds | **fails** | **fails** |
| H₄ (1⁴) | 1 | −12 | 0.77686 | holds | holds | **fails** | **fails** |

The braid and far-commutation relations hold because both sides have the same length and c is
central. The Hecke quadratic fails by hc(c − 1)σ + (c² − 1) and the inverse by c² − 1, since
c ≠ ±1 on every block. So the Dirac letters define a representation of the **braid group** but
not of the **Hecke algebra**: D(σ) is a rescaled braid letter, not a new skein generator. All
three outcomes were predicted (B1 hold, B2 fail, B3 fail).

### Edge words between nucleon strands (A1)

Traces of D(w) on the three H₃ blocks for w = σ₁, σ₁⁻¹, σ₁², σ₁³, the photon core σ₁σ₂⁻¹ and
V³ = (σ₁σ₂⁻¹)³ are in the witness. They depend only on the Hecke block (the spin/flavour
channel). **No orbital label enters**, so these edges can give spin-spin or exchange terms but
not l·s, as predicted.

### The orbit–spin edge (A2)

Strands V_l and V_{1/2}, word σ^k. Odd k swaps two different objects and is not an
endomorphism, so only even k is an edge operator; it acts by the monodromy q^{k l·s} on
j = l ± ½. With E_j = −ln d_j (units of the edge energy), to O(τ²):

| reading | C (l·s) | D (l(l+1)) | Nilsson μ = D/(C/2) | μ at q₀, k = 2 | k = 4 |
|---|---|---|---|---|---|
| ξ-abs | −τ(k + 2τ) | −τ² | 2τ/(k + 2τ) | 0.09448 | 0.04958 |
| ξ-rel | −τ(k + 2τ) | 0 | 0 | 0 | 0 |

The Dirac cross term (1 − q⁻¹)Θ is what supplies D; the monodromy alone gives only l·s. This
is the first construction in this arc where C and D come from **different sources** (C from
the monodromy at O(τ), D from the Dirac Reeb term at O(τ²)), which is what part 1 said was
needed. Their ratio is now μ ≈ 0.094 rather than 1.

### Scale-free gap test at the derived μ (A3)

Nilsson form C = −2k_N, D = −k_N μ, k_N scanned 0.005…0.200 in steps of 0.001:

| μ | k_N with ≥ 6/7 and ≤ 1 false positive | best |
|---|---|---|
| 0.09448 (ξ-abs, k = 2) | 0.075 … 0.085 (11 of 196 points, 5.6 %) | 6/7: 2, 8, 20, 40, 50, 82, 126 (28 missing) |
| 0 (ξ-rel) | none | 3/7 |

ξ-rel is excluded at every scale (as predicted). ξ-abs reaches 6/7 in a narrow window. If the
edge energy is ħω, the derived strength is k_N = τ(1 + τ) = 0.1152, which lies **outside** that
window: there it gives 4/7 (2, 8, 28, 50; false positives 6, 32, 136). The window is reported
and **not adopted**; picking k_N inside it would be a fit.

### What part 2 means

1. The categorical Dirac operator, read as R-D, keeps the braid relations and breaks the Hecke
   quadratic and inverse on every block. It is a braid-group object, not a Hecke one.
2. Only the orbit–spin edge carries l·s. Nucleon-nucleon edge words do not.
3. With the absolute twist (ξ-abs), the Dirac term gives μ ≈ 0.09, which is just below the
   0.10–0.85 window from part 1 (that window was on a 0.05 grid), and the fine scan shows 6/7
   is reachable at this μ. So the ratio is now near what the shell test needs; the remaining
   gap is the overall strength: k_N = τ(1 + τ) = 0.115 is about 1.4× the top of the window and
   1.6× the ²⁰⁸Pb MHO value 0.07.
4. Scope (a) throughout: this is the crude gap criterion and one Reading. R-D itself (Θ as
   ι_ξ) is not derived from the corpus; a Lean statement of ι_ξ on braid words would be needed
   before any of this becomes Conditional.

### Next

- Derive the edge energy unit (what sets k_N in units of ħω) instead of assuming it is ħω.
- Test whether a Clifford/spin action on the Dirac operator (absent in the corpus definition)
  changes the ξ-abs/ξ-rel choice.
