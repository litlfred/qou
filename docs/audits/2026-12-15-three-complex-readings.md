# The three complex readings of tr_M: one object or three? (bean qou-t1n8)

Date: 2026-12-15. This audit was chosen by the owner's card tap at 16:14:05Z, "Reconcile the complex readings".

It changes no content. Any change to a paper block comes back on its own card.

## 1. The question

The owner asked on 2026-11-22: *"Is the mass the real part of something? And the EM the imaginary part? And the braid words intertwine these things?"*

The paper carries three complex readings of the Markov trace, and none of them is reconciled with the others:

| # | block | form | real part | imaginary part |
|---|---|---|---|---|
| R1 | `rem:mass-modulus-em-phase-color-grading` | polar: tr_M = \|tr_M\| e^{i arg tr_M} | mass = \|tr_M\| | EM = arg tr_M |
| R2 | `conj:binding-qbeta-complex-volume` | additive: V = E₀ (tr_M(Π_free M) − tr_M(M)) | binding = Re V | Q_β = Im V |
| R3 | `conj:complex-mass-constituent-functional` | additive: Vol_ℂ = Vol + i CS | mass = Re | width ~ Im |

## 2. Literature first

- **Neumann–Zagier 1985; Neumann, "Extended Bloch group and the Cheeger–Chern–Simons class" (2004).** The complex volume Vol + i CS of a hyperbolic 3-manifold is computed from a sum of Rogers dilogarithms of the shape parameters. It is defined only modulo a lattice (CS is taken mod π²), which is the signature of a logarithm.
- **Murakami, Murakami, Okamoto, Takata and Yokota, "Kashaev's conjecture and the Chern–Simons invariants of knots and links", arXiv:math/0203119 (Exp. Math. 11 (2002)), Conjecture 1.2.** For a hyperbolic link, J_N(L) ∼ exp((N/2π)(vol(L) + √−1 CS(L))) as N → ∞. So (2π/N) log J_N → Vol + i CS. **Vol + i CS is the normalised logarithm of a quantum trace at a root of unity, not the trace itself.** This is cited and not proved here.
- **Witten 1989; Reshetikhin–Turaev 1991.** A change of framing multiplies the invariant by a root-of-unity phase q^{w·c(λ)}. The phase is the imaginary part of the log, and it is additive under framing.
- **Complex logarithm (Mathlib `Complex.log`).** Log z = log\|z\| + i arg z by definition. `Complex.log_conj` gives log(z̄) = conj(log z) whenever arg z ≠ π.

## 3. What is proved now

**Lemma (new, Lean, `QOU/MassTheory/BarIsStarOnUnitary.lean`, no sorry, standard axioms).** The setting:
- `invert` is the bar involution q ↦ q⁻¹ on R[q, q⁻¹].
- S is a commutative star ring, and f : R → S takes self-adjoint values.
- u ∈ Sˣ is a unit with star u = u⁻¹.

The lemma states:

  eval_u(invert p) = star(eval_u p),

with two corollaries:
- the bar-even part p + invert p evaluates to a self-adjoint element;
- the bar-odd part p − invert p evaluates to a skew-adjoint element.

The proof is ring-first: there is no ℂ and no field.

In words: **at a point on the unit circle, the bar-parity split is exactly the Re/Im split.** This is the sentence of R2's "Forcing of Re/Im" section, now a theorem.

At a real point such as q₀, the bar image is evaluation at q₀⁻¹, which is a different point. There the lemma says nothing about Re/Im. That is the fibre-level caveat of `sec:complex-volume-intro`, made precise.

## 4. Reconciliation

| | object | complex structure |
|---|---|---|
| R1 | **Log** tr_M: Re = log\|tr_M\|, Im = arg tr_M | definitional |
| R3 | **(2π/N) Log** J_N at e^{2πi/N}, in the limit | MMOTY Conj. 1.2 (cited) |
| R2 | tr_M(Π_free M) − tr_M(M), **a difference, not a log** | bar parity = Re/Im at a unitary point (Lemma §3) |

**Finding 1.** R1 and R3 have the same shape: the real and imaginary parts of the logarithm of a trace. The mass reading of R1 is the modulus \|tr_M\| = exp(Re Log tr_M), so mass is the exponential of the real part of the log.

**Finding 2.** R2 is the odd one out. It is Re/Im of a *difference* of traces, and it is not of the form Re/Im of a logarithm. For two traces a and b on the unit circle, the logarithm of the ratio has

  Re Log(a/b) = log\|a\| − log\|b\| and Im Log(a/b) = arg a − arg b (mod 2π),

while a − b has neither of these as its real and imaginary parts.

**Finding 3, provenance only and not a proof input.** The live binding producer already uses the log form: `computations/binding_log_free_energy.py` computes B = E₀ log(\|tr_free\| / \|tr_atom\|). Its docstring gives an empirical reason for preferring it over the difference. That reason is not used here.

The log form is also the one that matches R1 and R3, and that structural reason is the one used here. Read through Finding 1, the live law is B = E₀ Re(Log tr_free − Log tr_atom). Its imaginary partner is E₀ (arg tr_free − arg tr_atom), which is the R1 phase difference, not Im of R2's V.

**Finding 4.** The bar-parity lemma holds for the log form too. Take p with self-adjoint coefficients, ζ on the unit circle, and arg p(ζ) ≠ π. Then Log p(ζ̄) = conj Log p(ζ), by the Lemma together with `Complex.log_conj`. So the bar-even/bar-odd reading of R2 carries over unchanged to the log-ratio form.

## 5. Answer to the owner's question, as far as it is proved

- **"Is the mass the real part of something?"** It is exp of the real part of Log tr_M (R1), and the same shape as Vol = Re of the normalised log of J_N (R3, cited). Binding is the real part of a log-ratio.
- **"And EM the imaginary part?"** In R1, yes: arg tr_M is Im Log tr_M. It is nonzero only at a non-real evaluation point (Lemma §3). At real q₀ the trace is real and the phase is 0 or π.
- **One object or three?** Two of the three (R1, R3) are one shape, Re/Im of a log of a trace. R2 is stated on the difference, and it becomes the same shape only if it is restated as a log-ratio.
- **Not established:**
  - whether R1's evaluation point, R3's roots of unity and R2's fibre-level complexification are the same point;
  - any physical identification of Im with EM or with Q_β, which stays conjectural;
  - the Volume Conjecture itself.

## 6. Proposed next step (needs a card)

Restate `conj:binding-qbeta-complex-volume` on the log-ratio:

  𝔙 = E₀ (Log tr_M(Π_free M) − Log tr_M(M)),

so that R1, R2 and R3 are all Re/Im of the logarithm of a trace. This is a content change, so it goes to the owner first.
