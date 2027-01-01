# Card B: the log-of-coloured-traces binding cost (2026-12-31)

**Owner card tap (relayed by swarm manager #2).** The card offered: pursue the log-of-coloured-traces class λ Σ_k w_k log|Ĵ_k| as the derived extensive functional. It is a binding cost, not the mass.

**Tasks set with it.**
- Settle convergence at a real q.
- Settle whether Ĵ_k ≠ 0, or give the exact failure set.
- Cover links as well as knots.
- List the free choices.
- Formalise the Aczél step.
- Use no measured number to choose a chart.

No content block changes. The companion audits are `2026-12-31-mass-tower-extensivity-stage-b.md` and `2026-12-31-mass-tower-routes-log-koszul-complex.md`.

## Literature and corpus

- `docs/audits/2026-12-04-mass-tower-unknowns-ledger.md`, section "Search for a multiplicative chart" (5 December), item 2, already established that the normalised coloured traces Jt_j = J_j/[j+1] are invariant under Markov moves and conjugation, multiplicative under connected sum, and 1 on the unknot. Probes: `m5_multiplicative_chart_probe.py` and `m5_monomial_search.py`. It also found that no Laurent monomial in them keeps the fidelity bound x ≤ 1. The same ledger records that on links the colour–fidelity mass is not a function of the multiplicative chart (`no_additive_slot_law`).
- So the chart is not new. What this audit adds is the readout (the logarithm, now proved to be forced), its convergence and zeros, and the normalisation needed for links.
- External sources:
  - Habiro (2008) and Masbaum (2003) for the cyclotomic formulas used below.
  - Garoufalidis (2011) for the quadratic growth of the degree of coloured Jones polynomials.
  - Aczél (1966), *Lectures on Functional Equations*, ch. 2.

## 1. The Aczél step (Lean, no `sorry`)

`QOU/MassTheory/MultiplicativeToAdditive.lean`, `eq_mul_log`: let f be continuous on (0, ∞) with f(xy) = f(x) + f(y) for all x, y > 0. Then f(x) = f(e)·log x.

Checked with lean-direct: Lean 4.35.0, `LEAN_NUM_THREADS=1`, `-DautoImplicit=false -s 65536`, against the restored mathlib-v4-35-0 cache. Exit 0. `#print axioms` gives propext, Classical.choice and Quot.sound only.

**Hypotheses, as stated.** The function is continuous, and extensivity is required on all of (0, ∞). If additivity is required only on the values a given invariant takes, the weaker statement `const_of_bounded_of_extensive` (in `ExtensiveSlotFunctional`, on main) is what holds. So the readout of a multiplicative chart that adds over connected sums is λ·log|·|. The sign of the invariant is a separate multiplicative character with values ±1, invisible to log|·|.

## 2. Links: normalise by the c-component unlink

The ledger's normalisation divides by [j+1] once. That is multiplicative under connected sum, because a connected sum of a c₁- and a c₂-component link has c₁ + c₂ − 1 components, and unnormalised J(L₁ # L₂) = J(L₁)J(L₂)/[j+1]. It is not multiplicative under split union, where J(L₁ ⊔ L₂) = J(L₁)J(L₂) unnormalised. The normalisation that makes both rules hold is division by the value on the c-component unlink:

  Ĵ_j(L) := J_j(L) / [j+1]^{c(L)}.

- Split union: Ĵ_j(L₁ ⊔ L₂) = Ĵ_j(L₁)Ĵ_j(L₂), since c adds.
- Connected sum: Ĵ_j(L₁ # L₂) = Ĵ_j(L₁)Ĵ_j(L₂), since c drops by one and J gains a factor 1/[j+1].

This is the colour-j analogue of the [2]^{c(β̂)} division in `def:mass-identity`, the j = 1 case. Then λ Σ_j w_j log|Ĵ_j| adds over both split components and prime pieces, as `rem:mtower-assumed-principles` items 3 and 4 require. On knots (c = 1) the two normalisations agree.

## 3. Zeros: the claim "Ĵ_k ≠ 0 for every k and q > 1" is false

**Trefoil (exact).** Computed in exact arithmetic with sympy real-root isolation, probe `trefoil_coloured_jones_real_zeros_probe.py`, output beside it. The trefoil's J_N (colour k = N − 1), checked against the swarm manager's N = 2 and N = 3 values, has, for N ≤ 14:
- exactly one real root above 1 for every even N;
- none for odd N.

| N | real root of J_N above 1 |
|---|---|
| 2 | 1.46557123188 (the real root of q³ − q² − 1) |
| 4 | 1.24328741644 |
| 6 | 1.16504154067 |
| 8 | 1.12500691365 |
| 10 | 1.10065754515 |
| 12 | 1.08427411476 |
| 14 | 1.07249197001 |

The roots decrease towards 1. That they continue to do so for all even N is measured up to N = 14 only, not proved.

So the failure set for the trefoil is the set of these roots: a countable set, finite above any q > 1, accumulating, as far as measured, only at 1. At q₀ = 1.1099785827513808 no J_N with N ≤ 80 vanishes. But for even N ≥ 10, J_N(q₀) < 0, because q₀ lies above their roots. So the sign character is non-trivial at q₀, and the modulus |·| is needed.

**Figure-eight (proved).** Habiro's formula J_N(4₁) = Σ_{n<N} Π_{j≤n} (Q^{N+j} − Q^{−N−j})(Q^{N−j} − Q^{−(N−j)}), with Q = q^{1/2}, has every term ≥ 0 for real q > 1, and its n = 0 term is 1. So J_N(4₁) ≥ 1 for every N and every q > 1, and log J_N(4₁) ≥ 0.

So non-vanishing is knot-dependent. For a general link the failure set at real q is the countable union of the real roots of its Ĵ_k. Outside that set the readout is defined. In the h-adic ring (q = e^h) it is always defined, since Ĵ_k = 1 + O(h) (companion routes audit, route A).

## 4. Convergence at real q

**Proved part.** The weights w_k = [k+1]_q/[2]_q^k decay geometrically, with ratio q²/(q² + 1) < 1. For the trefoil and the figure-eight the cyclotomic formulas give |Ĵ_k(q)| ≤ exp(C k²) at a given real q > 1, so the positive part of log|Ĵ_k| is O(k²). Hence:
- **Figure-eight:** 0 ≤ log J_N ≤ C N², so Σ w_k log Ĵ_k converges absolutely at every real q > 1. This is proved by the bound above.
- **Trefoil, and a general link:** absolute convergence also needs the lower bound log|Ĵ_k(q)| ≥ −o(((q²+1)/q²)^k). Near a root of some Ĵ_k this can fail term by term, and at a root the readout is undefined. A general lower bound is not proved here.

**Measured at q₀** (mpmath, 400 digits, N ≤ 80; probe `log_coloured_trace_colour_sum_probe.py`, output beside it):

| knot | Σ_{k<80} w_k log|Ĵ_k(q₀)| | last term | log|Ĵ_N|/N² at N = 80 |
|---|---|---|---|
| 3₁ | −0.17493621716862888796 | 2.1·10⁻¹⁷ | 0.1537 |
| 4₁ | +0.79856588114074488920 | 1.4·10⁻¹⁷ | 0.1009 |

The ratio log|Ĵ_N|/N² approaches a constant for each knot, as quadratic growth predicts. The partial sums are stable to about 17 digits.

**Two features, recorded and not used to choose anything:**
- The sign of the sum differs between the two knots, so with λ of either sign the class does not have one sign on knots. M2 had a sign (≤ 0); by companion §1(b), any extensive functional gives that up.
- At real q the trefoil value depends on the chirality convention (q ↔ q⁻¹). That convention is a free choice to state, not a correction.

## 5. Status against the four requirements

| requirement | status |
|---|---|
| (R1) Markov and conjugation invariance | yes, since Ĵ_k are link invariants |
| (R2) extensive on prime pieces and split components | yes, with the c-component normalisation of §2 |
| (R3) unknot 0 | yes |
| (R4) derived readout | log is forced by R2 and continuity (§1, Lean) |

The domain is h-adic everywhere, or real q off a countable set of roots. Convergence at real q is proved for 4₁, measured for 3₁ at q₀, and open in general. It is a binding cost, not the mass: under the 27–28 December rulings the mass is the trace, with no logarithm or absolute value (`def:mass-identity`).

## 6. Free choices (for the owner's card; none picked)

1. **Charts:** the normalised coloured traces Ĵ_k, the default here, or a Laurent monomial in them. The ledger found all such monomials invariant and multiplicative.
2. **Weights:** the derived w_k = [k+1]/[2]^k (two-row Markov state of P_k), or a single colour.
3. **Scale and sign λ:** one real number; its sign is a single bit.
4. **Domain:** h-adic, always defined, or real q₀, defined off the roots, with a sign character.
5. **Chirality convention:** which of a mirror pair has J(q) and which J(q⁻¹), at real q.

Default if the owner says nothing: nothing in the paper changes, and this stands as a record.
