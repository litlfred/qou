# ¹⁴C isospin term on the ruled chain: the most-bound state at fixed charge

Date: 2026-12-03. Issue #11061. Follows PR #10954 (weight-space twist, negative) and PR #10965
(edge isospin channels: T(T+1) only on the complete graph).

| | file |
|---|---|
| preregistration (committed first, `3b57d5067`) | `computations/probes/isobar_ground_state_chain/preregistration.md` |
| probe, output, witness | `isobar_ground_state_chain_probe.py`, `.out.txt`, `isobar-ground-state-chain.witness.json` |

mpmath 50 dps, exact integer Hamiltonian, float64 only as an eigenvector seed; every reported
eigenvalue is a Ritz value with an mpmath residual bound below 10⁻³⁰. 0 fitted parameters.
κ* = 1.2084 MeV (PR #10932, from AME) is a comparison only.

## 1. Why the term was "not on the graph"

On the algebra, i.e. when every pair of nucleons bonds equally (the complete graph), the bond sum is
the Casimir: Σ_{a<b} t_a·t_b = [T(T+1) − 3A/4]/2. That is an identity, so the edge channel logs give
a T(T+1) coefficient directly (PR #10965: κ = E₀(w₀ − w₁)/2).

The ruled atom word is a chain: for ¹⁴C, 13 bonds, not 91. The chain sum H₀ = Σ_i t_i·t_{i+1} still
commutes with T², but it is not a function of T: each T sector holds many eigenvalues. So "the
coefficient of T(T+1)" has no meaning until one says which state of each sector the nucleus is.
That is gap G5, and it is why #10954 and #10965 called the term unavailable.

## 2. The reading tested here

- **H-add.** The per-edge pair-isospin channel logs add as an operator:
  B = E₀ Σ_edges (w₀P₀ + w₁P₁) = E₀ Σ_edges [(w₀ + 3w₁)/4 + (w₁ − w₀) t_a·t_b].
  On the complete graph this is exactly PR #10965's κ.
- **H-var.** The nucleus is the most-bound state of this operator at its fixed charge T_z.

Under H-var the isospin of each isobar is forced, not chosen. Both are conditional hypotheses; no
row is wired and no content block changed.

## 3. Results (all preregistered expectations held)

**Chain spectrum, A = 14** (lowest H₀ eigenvalue in each T sector; S² checked on the vector):

| T | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|---|---|---|
| λ_min(T) | −6.02672 | −5.78049 | −5.02828 | −3.85502 | −2.35415 | −0.61662 | 1.27507 | 3.25 |
| (λ(T) − λ(0)) / (T(T+1)/2) | | 0.2462 | 0.3328 | 0.3620 | 0.3673 | 0.3607 | 0.3477 | 0.3313 |

λ_min increases strictly with T, and the lowest state of the T_z sector has T = |T_z| (X2, the
Lieb–Mattis ordering of a bipartite chain). The tower is close to a T(T+1) rotor but not exact
(X3): the ratio runs 0.25 to 0.37, against 1 on the complete graph. The gap that ¹⁴C uses,
λ_min(1) − λ_min(0) = 0.2462320573997588224, is a quarter of the complete-graph value.

**X1, the ruled letter (likely negative, held).** V(2)³ has w₁ > w₀ (the T = 1 channel binds more).
The most-bound state then maximises H₀, which is the ferromagnetic value 13/4 with T = 7 in every
T_z sector. So ¹⁴C and ¹⁴N are both T = 7, the strong ΔB is exactly 0, and the model's ¹⁴N ground
state would be T = 7 (the measured ¹⁴N ground state is T = 0; comparison only). Scope (b) under
H-add and H-var; the invariant is t_a·t_b ≤ 1/4 on each edge, with equality only on T = A/2. The same
holds for the option-D letter e.

**X2, letters with the physical sign (comparison only, none adopted).** T(¹⁴C) = 1, T(¹⁴N) = 0 is
forced, and κ_eff = E₀(w₀ − w₁)·0.24623/2 (E₀ = 4.22748 MeV):

| letter | status | κ_eff (MeV) | κ_eff / κ* |
|---|---|---|---|
| V(2)³ | ruled (option B) | 0 (T = 7 both) | 0 |
| e | option D | 0 (T = 7 both) | 0 |
| T = (σ₂+σ₂⁻¹)/2 | fails reading 3 | 0.2671 | 0.221 |
| σ₂ | not a γγ letter | 0.2152 | 0.178 |
| B10 | option A | 0.6641 | 0.550 |
| B10 reverse | option A | 0.4807 | 0.398 |

None reaches κ*, so even the largest unruled letter leaves ¹⁴C short by about half. Picking one
would be a fit; none is adopted.

**X4 (control).** A = 3: the lowest state of T_z = ±½ has T = ½ for the mirror pair; strong mirror
ΔB = 0, as in PR #10965.

## 4. What changes

- The graph half of the ¹⁴C problem is answered under H-var: on the ruled chain the isospin of each
  isobar is forced by Lieb–Mattis, and the T-dependence is a computed tower, not a choice.
- What is left is the bond letter: the ruled V(2)³ has the wrong sign, so under H-var it gives no
  isospin term at all. A ruled letter with w₀ > w₁ is required; even then the chain cuts the
  complete-graph coefficient by a factor 0.246 for ¹⁴C.
- Open: H-add and H-var are hypotheses (no Lean class yet; one is needed before any Conditional row);
  the energy unit E₀ for this channel; Coulomb for A ≥ 5.

## 5. Chain gap across A (second preregistration, `preregistration-gap-across-A.md`, `38066313a`)

g(A) = λ_min(T=1) − λ_min(T=0) on the open chain; all expectations G1–G3 held (5/5 PASS).

| A | 2 | 4 | 6 | 8 | 10 | 12 | 14 | 16 | 18 |
|---|---|---|---|---|---|---|---|---|---|
| pair | | | ⁶He/⁶Li | | ¹⁰Be/¹⁰B | | ¹⁴C/¹⁴N | | ¹⁸O/¹⁸F |
| g(A) | 1 | 0.65892 | 0.49158 | 0.39269 | 0.32736 | 0.28094 | 0.24623 | 0.21928 | 0.19773 |
| A·g(A) | 2 | 2.636 | 2.949 | 3.142 | 3.274 | 3.371 | 3.447 | 3.508 | 3.559 |

g falls close to 1/A: A·g stays within −15 % / +3 % of its A = 14 value for A ≥ 6, but drifts upward
(local exponent d ln g/d ln A = −0.78 at A = 6–8, −0.88 at A = 16–18, approaching −1). So on the ruled
chain the isobar term has close to the 1/A shape that the empirical symmetry term has; the A-shape
is not where the problem is. The magnitude still needs a ruled letter with w₀ > w₁. Diagnostic only;
no magnitude compared, nothing fitted.
