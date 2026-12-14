# The Breit–Wheeler coefficient of the positron's word, 2026-12-07

Under the owner rulings of 2026-12-07 the positron is the CP image of the electron: the mirror word `σ₀⁻¹σ₁⁻¹σ₀⁻¹` with the dual weights, closing to the negative Hopf link. The lepton channel of the Breit–Wheeler product `γ(φ)·γ(ψ)` in `H₃(q)` was computed for the electron's word `σ₀σ₁σ₀` only, and `def:breit-wheeler-pair-production` says the positron's coefficient "is open". This note computes it in exact arithmetic and compares it with the electron's.

**Nothing in any block, producer, witness, the register or `q₀` is changed here.** The Breit–Wheeler blocks keep their current text until the owner decides. No measured value enters any step.

## Short answer

Read in the normal form built on the positron's word (the mirror basis, defined below), the coefficient of the positron's word in `γ(φ)·γ(ψ)` is

$$A_{e^+}(\varphi,\psi) \;=\; \varphi_{01}\psi_0 + \varphi_1\psi_{01} \;=\; A_{e^-}(\varphi,\psi).$$

It is the electron's coefficient, exactly. It is also the bar image of the electron's coefficient, but only trivially: `A_{e⁻}` contains no `q`, so `q ↦ q⁻¹` fixes it.

The equality is not special to the photon. For **every** element `x ∈ H₃(q)`, the coordinate of `x` on the positron's word in the mirror basis equals its coordinate on the electron's word in the standard basis. The reason is that the mirror basis is unitriangular over the standard basis, and `σ₀σ₁σ₀` is the top element. So `H₃(q)` cannot tell the lepton channel from the antilepton channel. What separates `e⁻` from `e⁺` in pair production is the weight data (`λ` against `−λ`), which the Hecke product does not carry, and, for the mass, the readout N32.

Writhe: the pair `e⁻ ⊔ e⁺` has writhe `3 + (−3) = 0`. The `H₃` coefficient neither confirms nor contradicts this, because the Hecke relation `σᵢ² = hσᵢ + 1` is not homogeneous in writhe. Both unreduced words that feed `A` have writhe `+1`.

## Literature first

- **Breit–Wheeler process.** G. Breit and J. A. Wheeler, *Collision of two light quanta*, Phys. Rev. 46 (1934) 1087–1091. In QED the process `γγ → e⁻e⁺` is CP-symmetric at tree level, and the electron and positron enter one amplitude together. Nothing there fixes how a Hecke-algebra coefficient should be split between the two.
- **Standard basis and the bar involution.** For a Coxeter group `W` with Iwahori–Hecke algebra `H` and standard basis `{T_w}`, the bar involution `q ↦ q⁻¹`, `T_w ↦ T_{w⁻¹}⁻¹` is a ring involution, and
  $$\overline{T_w} = T_{w^{-1}}^{-1} = \sum_{y \le w} \overline{r_{y,w}}\, T_y,\qquad r_{w,w} = 1,$$
  where `≤` is the Bruhat order. Sources: D. Kazhdan and G. Lusztig, *Representations of Coxeter groups and Hecke algebras*, Invent. Math. 53 (1979) 165–184, §2; G. Lusztig, *Hecke Algebras with Unequal Parameters*, CRM Monograph Series 18, AMS (2003), Ch. 4; J. E. Humphreys, *Reflection Groups and Coxeter Groups*, CUP (1990), Ch. 7. The unitriangularity `r_{w,w} = 1` is the whole content of the result below.
- **Symmetrising trace.** The standard trace `τ(T_w) = δ_{w,1}` satisfies `τ(T_x T_y) = δ_{x,y⁻¹}`, so the coordinate on `T_{w₀}` is `x ↦ τ(x T_{w₀})` (`w₀ = w₀⁻¹`). M. Geck and G. Pfeiffer, *Characters of Finite Coxeter Groups and Iwahori–Hecke Algebras*, LMS Monographs 21, OUP (2000), Ch. 8.
- **Mirror image.** The mirror `σᵢ ↦ σᵢ⁻¹` together with `q ↦ q⁻¹` carries the Ocneanu trace to the Ocneanu trace of the mirror link (V. F. R. Jones, *Hecke algebra representations of braid groups and link polynomials*, Ann. Math. 126 (1987) 335–388, §6). In-corpus: `HeckeTemperleyLieb/MarkovTraceSymmetries.lean` (`mirror_law`, `qcpt_law`) and `QOU.StandardModel.AntiparticleCPImageMass.massCP_eq_bar`.
- **Braid models of antiparticles.** In the helon model the antiparticle of a framed three-braid is its mirror image with every twist reversed (S. Bilson-Thompson, *A topological model of composite preons*, arXiv:hep-ph/0503213 (2005)). That is the same CP-image shape as the 2026-12-07 ruling: reverse the crossings, dualise the charges.

## Method

**The electron's coefficient (existing).** `computations/probes/gamma_gamma_pair_nf_h3_probe.py` multiplies
$$\gamma(\varphi) = \mathbf 1 + \varphi_0\sigma_0 + \varphi_1\sigma_1 + \varphi_{01}\,\sigma_0\sigma_1^{-1}$$
by `γ(ψ)` in `H₃(q)`, with `h = q − q⁻¹` symbolic and `σᵢ⁻¹ = σᵢ − h`, and reads the six coordinates in the standard basis `{1, σ₀, σ₁, σ₀σ₁, σ₁σ₀, σ₀σ₁σ₀}`. The same six polynomials are proved in Lean (`QOU.QuarkState.pairNFChiral_eq`, `QOU.Interactions.GammaGamma.channels_eq_pairNFChiral`), and they are Table 5 (`brings-surface/trivial-knot-photon-interpretation-table5-data.md`). The electron's coordinate is `chE = φ₀₁ψ₀ + φ₁ψ₀₁`.

**The positron's coefficient (here).** The positron's word `σ₀⁻¹σ₁⁻¹σ₀⁻¹` is not a standard basis element. "The same way" means: read the product in the normal form whose basis contains the positron's word in the place the electron's word occupies. That is the **mirror basis**, the crossing reversal of every standard basis word,
$$T'_w := \sigma_{i_1}^{-1}\cdots\sigma_{i_k}^{-1}\quad (w = s_{i_1}\cdots s_{i_k}\ \text{reduced}),\qquad T'_w = \overline{T_w} = T_{w^{-1}}^{-1},$$
namely `{1, σ₀⁻¹, σ₁⁻¹, σ₀⁻¹σ₁⁻¹, σ₁⁻¹σ₀⁻¹, σ₀⁻¹σ₁⁻¹σ₀⁻¹}`. The computation solves `γ(φ)γ(ψ) = Σ_w b_w T'_w` exactly over `ℚ(h)[φ, ψ]`. Since `h = q − q⁻¹`, this is exact over `ℚ(q)`.

Two further checks, in the same script:

1. The CP-image process: both photons replaced by their crossing reversals, `γ̄(φ) = 1 + φ₀σ₀⁻¹ + φ₁σ₁⁻¹ + φ₀₁σ₀⁻¹σ₁`, with the colour weights `φ` left as they are. By the bar law, the mirror-basis coordinates of `γ̄(φ)γ̄(ψ)` are the standard coordinates of `γ(φ)γ(ψ)` with `h ↦ −h`, for all six channels. This is asserted.
2. A general element `x = Σ a_w T_w`, to see whether the equality of the top coordinates is a property of the photon or of `H₃`.

## Results (exact, sympy 1.14.0)

**The positron's word in the standard basis.**
$$\sigma_0^{-1}\sigma_1^{-1}\sigma_0^{-1} = \sigma_0\sigma_1\sigma_0 - h\,(\sigma_0\sigma_1 + \sigma_1\sigma_0) + h^2(\sigma_0 + \sigma_1) - h(1 + h^2)\,\mathbf 1 .$$
Its top coefficient is `1`, which is the unitriangularity `r_{w₀,w₀} = 1`.

**The six mirror-basis coordinates of `γ(φ)γ(ψ)`.**

| Mirror basis word | Coordinate |
|---|---|
| `1` | `1 + φ₀ψ₀ + φ₁ψ₁ + h(φ₀ + φ₁ + ψ₀ + ψ₁ + φ₀₁ψ₁ + φ₁ψ₀₁) + h²(φ₀ψ₀ + φ₀ψ₁ + φ₁ψ₀ + φ₁ψ₁ + φ₀₁ψ₀₁)` |
| `σ₀⁻¹` | `φ₀ + ψ₀ + φ₀₁ψ₁ + h(φ₀ψ₀ + φ₀ψ₁ + φ₁ψ₀ + φ₀₁ψ₀₁)` |
| `σ₁⁻¹` | `φ₁ + ψ₁ + φ₀ψ₀₁ + h(φ₀₁ + ψ₀₁ + φ₀ψ₁ + φ₁ψ₀ + φ₁ψ₁) + h²(φ₀ψ₀₁ + φ₀₁ψ₀) − h³φ₀₁ψ₀₁` |
| `σ₀⁻¹σ₁⁻¹` | `φ₀₁ + ψ₀₁ + φ₀ψ₁ + h(φ₀ψ₀₁ + φ₀₁ψ₀ + φ₁ψ₀₁) − h²φ₀₁ψ₀₁` |
| `σ₁⁻¹σ₀⁻¹` | `φ₁ψ₀ + φ₀₁ψ₀₁ + hφ₀₁ψ₀` |
| **`σ₀⁻¹σ₁⁻¹σ₀⁻¹` (positron's word)** | **`φ₀₁ψ₀ + φ₁ψ₀₁`** |

**Comparison with the electron.**

| | Electron `σ₀σ₁σ₀` (standard basis) | Positron's word `σ₀⁻¹σ₁⁻¹σ₀⁻¹` (mirror basis) |
|---|---|---|
| coefficient in `γ(φ)γ(ψ)` | `φ₀₁ψ₀ + φ₁ψ₀₁` | `φ₀₁ψ₀ + φ₁ψ₀₁` |
| coefficient in `γ̄(φ)γ̄(ψ)` (mirror photons) | `φ₀₁ψ₀ + φ₁ψ₀₁` | `φ₀₁ψ₀ + φ₁ψ₀₁` |
| under `q ↦ q⁻¹` (`h ↦ −h`) | unchanged | unchanged |
| for a general `x = Σ a_w T_w` | `a_{w₀}` | `a_{w₀}` |

So:

- **Is the positron's coefficient the bar image of the electron's?** Yes, and it is also equal to it, because the electron's coefficient has no `q`. The bar does not act on this channel. The mass is different: there `q ↦ q⁻¹` gives the ratio `q⁶` (`electron_cp_ratio`), and equality needs N32. The production coefficient needs no such rule.
- **Why the two coincide.** The mirror basis is the bar image of the standard basis, and `T'_w = T_w + (terms T_y with y < w)`. So the coordinate on the top element `w₀ = s₀s₁s₀` is the same linear functional in both bases (checked on a general element). The coincidence is a property of `H₃(q)`, not of the photon.
- **What it means for the lepton channel.** The two channels the owner asked about, `γγ → e⁻` read on `σ₀σ₁σ₀` and `γγ → e⁺` read on `σ₀⁻¹σ₁⁻¹σ₀⁻¹`, have one and the same amplitude, `φ₀₁ψ₀ + φ₁ψ₀₁`. The Hecke product therefore produces lepton and antilepton words symmetrically. Which of the pair carries `λ` and which `−λ` is weight data, as `def:breit-wheeler-pair-production` already says.

**Writhe.** The two words of the unreduced product that feed `A` are `σ₀σ₁⁻¹σ₀` (from `φ₀₁ψ₀`) and `σ₁σ₀σ₁⁻¹` (from `φ₁ψ₀₁`). Both have writhe `+1`, and each has coordinate `1` on the electron's word and on the positron's word:

| Word (writhe) | Standard basis | Mirror basis |
|---|---|---|
| `σ₀σ₁⁻¹σ₀` (`+1`) | `σ₀σ₁σ₀ − h² σ₀ − h·1` | `σ₀⁻¹σ₁⁻¹σ₀⁻¹ + h(σ₀⁻¹σ₁⁻¹ + σ₁⁻¹σ₀⁻¹) + h² σ₁⁻¹` |
| `σ₁σ₀σ₁⁻¹` (`+1`) | `σ₀σ₁σ₀ − h σ₁σ₀` | `σ₀⁻¹σ₁⁻¹σ₀⁻¹ + h σ₀⁻¹σ₁⁻¹ + h·1` |

So a writhe-`+1` word reaches writhe `+3` and writhe `−3` with the same coefficient. Writhe is a grading of the group algebra `ℤ[B₃]`, but not of `H₃(q)`: `σᵢ² = hσᵢ + 1` relates writhes `2`, `1` and `0`. The statement "the pair `e⁻ ⊔ e⁺` has writhe `0`, the writhe of the source" (`nuclear-interactions/two-photon-pair-production`) is a statement about words. The `H₃` coefficient is consistent with it, because it gives both members the same weight, but it does not prove it. A proof would need a writhe-graded setting, for instance the pair as an element of `H₃ ⊗ H₃ ⊂ H₆` with each factor kept unreduced, and that is not computed here.

## Questions for the owner (no block edited)

1. **Restate the open sentence.** In `def:breit-wheeler-pair-production`, "the positron's word … is not a normal-form basis element of `H₃(q)`, and its amplitude in the product is open" could become: "In the mirror normal form, whose basis contains the positron's word, its coefficient is `φ₀₁ψ₀ + φ₁ψ₀₁`, the electron's coefficient. The two coordinates are one linear functional on `H₃(q)`, because the mirror basis is unitriangular over the standard basis (Kazhdan–Lusztig 1979)." **Recommended:** it closes the open item with a proved identity and adds no premise.
2. **`rem:breit-wheeler-vertex`.** "The Hecke computation must supply both `σ₀σ₁σ₀` and its mirror" can then cite the identity: the product supplies both, with equal coefficients.
3. **Lean.** The identity is small enough to formalise beside `channels_eq_pairNFChiral`: in the mirror basis, the coordinate of `γ(φ)γ(ψ)` on `σ₀⁻¹σ₁⁻¹σ₀⁻¹` equals `chE`. Not done here.

If nothing is decided, the blocks keep "open", which is now known to have a closed answer.

## Reproduction

Exact sympy (1.14.0), rationals only. The Hecke multiplication is the one in `computations/probes/gamma_gamma_pair_nf_h3_probe.py`, copied so that file is not touched.

```python
import sympy as sp
h = sp.Symbol("h")
f0, f1, f01, p0, p1, p01 = sp.symbols("phi0 phi1 phi01 psi0 psi1 psi01")
W = [(), (0,), (1,), (0, 1), (1, 0), (0, 1, 0)]
canon = lambda w: (0, 1, 0) if w == (1, 0, 1) else w
def gen_times(s, w):
    w = canon(w)
    if len(w) == 3: return {w: h, (1 - s, s): 1}
    if w and w[0] == s: return {w: h, w[1:]: 1}
    return {canon((s,) + w): 1}
def mul(a, b):
    out = {}
    for wa, ca in a.items():
        for wb, cb in b.items():
            cur = {wb: cb * ca}
            for s in reversed(wa):
                nxt = {}
                for w, c in cur.items():
                    for w2, c2 in gen_times(s, w).items():
                        nxt[w2] = nxt.get(w2, 0) + c * c2
                cur = nxt
            for w, c in cur.items(): out[w] = sp.expand(out.get(w, 0) + c)
    return out
def add(*xs):
    out = {}
    for x in xs:
        for w, c in x.items(): out[w] = sp.expand(out.get(w, 0) + c)
    return out
sc = lambda c, x: {w: c * v for w, v in x.items()}
ONE, S0, S1 = {(): 1}, {(0,): 1}, {(1,): 1}
S0I, S1I = {(0,): 1, (): -h}, {(1,): 1, (): -h}            # s_i^{-1} = s_i - h
gamma = lambda a0, a1, a01: add(ONE, sc(a0, S0), sc(a1, S1), sc(a01, mul(S0, S1I)))
gbar  = lambda a0, a1, a01: add(ONE, sc(a0, S0I), sc(a1, S1I), sc(a01, mul(S0I, S1)))
INV = {0: S0I, 1: S1I}
def mirror_word(letters):
    x = ONE
    for i in letters: x = mul(x, INV[i])
    return x
Mb = {w: mirror_word(w) for w in W}                      # mirror basis T'_w
b = sp.symbols("b0:6")
def mirror_coords(x):
    tot = add(*[sc(b[i], Mb[w]) for i, w in enumerate(W)])
    s = sp.solve([sp.Eq(tot.get(w, 0), x.get(w, 0)) for w in W], b, dict=True)[0]
    return {w: sp.expand(s[b[i]]) for i, w in enumerate(W)}
prod = mul(gamma(f0, f1, f01), gamma(p0, p1, p01))
A = prod[(0, 1, 0)]
assert sp.expand(A - (f01 * p0 + f1 * p01)) == 0         # electron (Table 5, chE)
assert sp.expand(mirror_coords(prod)[(0, 1, 0)] - A) == 0  # positron's word: same
assert sp.expand(A.subs(h, -h) - A) == 0                  # bar-invariant
mb = mirror_coords(mul(gbar(f0, f1, f01), gbar(p0, p1, p01)))
assert all(sp.expand(mb[w] - prod.get(w, 0).subs(h, -h)) == 0 for w in W)  # bar law, all six
a = sp.symbols("a0:6")
assert sp.expand(mirror_coords({w: a[i] for i, w in enumerate(W)})[(0, 1, 0)] - a[5]) == 0
print("PASS")
```

The run prints `PASS`. The full mirror-basis table above is printed by the same functions (`mirror_coords(prod)`).
