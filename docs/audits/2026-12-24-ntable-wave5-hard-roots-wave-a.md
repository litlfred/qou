# Wave-5 Hard Structural Roots (Wave A) Audit: `N32`, `N63 → N64`, `N5 → N26+N32+N34`, and `N70 → N18+N64`

**Date:** 2026-12-24  
**Scope:** Pure Stage-T2 `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` hard-root reduction theorems + 85-dps `python-flint` (`arb`) ball certification following PR #18922, PR #18934, PR #18942, and PR #18945.  
**Companion artifacts:**
- Lean 4 module: `folio/quantum-observable-universe/lean/QOU/StandardModel/NTableWave5HardRootsWaveA.lean` (imported in `QOU.lean`; `0 sorry`, `0` custom axioms, `0 ℝ`/`ℂ`/`ℚ`, `0 [Field]`, `0 Matrix`, `0 Classical`, `0` transcendental-boundary tokens)
- 85-dps producer: `computations/standard_model/ntable_wave5_hard_roots_wave_a_probe.py` (`probe-float64-guard --strict` CLEAN, zero `import math`)
- 85-dps witness: `computations/standard_model/ntable-wave5-hard-roots-wave-a.witness.json` (`q0Anchor = "proton"`, `WORK_DPS = 95`, `OUT_DPS = 85`, `FLINT_DPS = 110`, `fitted_parameters = 0`, `selected = "none"`)

> **Register edit separation:** Per swarm coordination, this PR does not touch `folio/quantum-observable-universe/introduction/intro-named-choices.md`; all register updates are held for Closure Batch #3 / #4.

---

## 1. Exact Mathematical Closures & Honest Scope Boundaries

| Row | Wave-A Result | Proved Lean Theorems | Honest Scope Boundary |
|---|---|---|---|
| **`N32`** | **Deck-CPT Invariance of Observable Subring $\mathbb{Z}[\delta]$** | `n32_chebyshev_qint_and_companion_deck_even`, `n32_deck_automorphism_fixes_observable_subring` | Every element of the bar-even observable subring $\mathbb{Z}[\delta]$ ($\delta = q + q^{-1}$, $\lvert Q\rvert$, $h^2$, all $[n]_q$, $T_n = q^n + q^{-n}$, $W_{\mathrm{FG}}(n)^2$, $h W_{\mathrm{FG}}(n)$, Borromean core $t(q, q^{-1})$, custodial $\dim_q(\Phi)$, $c_{10} = [3]_q^2$) is **strictly invariant** under any ring involution $\sigma$ swapping $q \leftrightarrow q^{-1}$, while Hecke generators mirror via $T^{-1} = T - h$. Thus choosing $q$ vs $q^{-1}$ is a pure root-naming convention for the entire bar-even observable sector; per the 2026-12-22 owner ruling (*"Keep N32 as a choice — CPT mass equality is not adopted as an axiom"*), identifying the antiparticle's chiral readout root with $q^{-1}$ rather than $q$ (electron ratio $q^6$) requires an owner decision to downgrade `N32` to a convention. |
| **`N63 → N64`** | **Wilsonian $a^{D-4}$ Long-Wavelength Survival Closure** | `n63_wilsonian_exponent_dichotomy`, `n63_wilsonian_ordered_suppression_strict`, `n63_wilsonian_closes_into_n64_lattice` | On Bring's 4D $A_4^*$ lattice (`N64`, $d = 4$, matching `Vac ⊗ Vac̄` $\mathrm{GKdim} = 4$ and Koszul dual $(1+t)^4$), every local operator of dimension $D$ carries lattice-spacing exponent $e(D) = D - 4$: leading-order $O(a^0)$ survival holds **iff $D \le 4$**; for $0 < r = a/\xi < 1$, every $D \ge 5$ obeys $0 < r^{D-4} \le r < 1$ with strict monotonic suppression ($r^2 = (a/\xi)^2$ at $D = 6$, matching `N64`'s admitted error order); and in a $\mathbb{Z}$-graded lattice coupling ring, any single non-invertible IR mass scale forces $w \le 8$ ($D \le 4$), zero negative-degree couplings, and finite coupled operator degrees. **Ready to retire `N63 → N64` (leading-order Wilsonian survival on `N64`'s 4D lattice)!** |
| **`N5 → N26+N32+N34`** | **Complete 2-Strand Colour-Singlet Spectrum Uniqueness** | `n5_two_strand_pure_triple_unique`, `n5_two_strand_nonpure_genus_zero_unique`, `n5_fg_ladder_strict_order_and_deck_flip` | From `N26` + `N32` + `N34` ($\Sigma_4$ genus $4$, $-\chi(\Sigma_4) = 6$), $(1, 2, 3)$ is the **unique** strictly increasing positive triple below $4$ (summing to $6$), Chebyshev–Adams prime length $L(g) = 2g + 1 \in \{3, 5, 7\}$ uniquely excludes composite $L(4) = 9 = 3 \cdot 3$, $m^2 = 1 \iff m = \pm 1$ uniquely fixes the non-pure genus-$0$ closure $\{\sigma_0, \sigma_0^{-1}\}$, and $0 = W_{\mathrm{FG}}(0) < W_{\mathrm{FG}}(1) < W_{\mathrm{FG}}(2) < W_{\mathrm{FG}}(3) < W_{\mathrm{FG}}(4)$ strictly orders the ladder. Thus the 2-strand braid family $\{\sigma_0;\; \sigma_0^2, \sigma_0^4, \sigma_0^6\}$ is **100% uniquely fixed** up to `N32`; only the physical assignment to $(\nu, e, \mu, \tau)$ and the $\mu/\tau$ mass-reading rule remain as a physical Reading. |
| **`N70 → N18+N64`** | **Three-Way Reeb Transfer-Matrix Resolvent Uniqueness** | `n70_reeb_transfer_denom_unique_three_way`, `n70_transfer_resolvent_unique_and_certified` | Over any commutative ring with $q q_i = 1$, ANY sequence $D : \mathbb{N} \to R$ with chiral-gap base $D(0) = 1 - h_q$ obeying ANY of (i) affine Reeb shift $D(n+1) - q D(n) = 1 - q$, (ii) `N64` bulk-gap step $D(n) - D(n+1) = \lvert Q\rvert(q+1)q^n$, or (iii) 2nd-order homogeneous Reeb recurrence $D(n+2) - (q+1)D(n+1) + q D(n) = 0$ ($D(1) = 1 - q h_q$) is **identically** $D(n) = 1 - h_q q^n$, with unique inverse $F_n(q) = 1/(1 - h_q q^n)$ certified nonzero for all $n \le 10$ across $1 < q \le 113/100$. **Honest open residue:** constructing the analytic Schwarz contour integral on Bring's genus-4 surface $\Sigma_4$ and proving its residue at the torus-knot pole $T(p,k)$ equals $F_{\alpha_{\mathrm{shift}}(p,k)}(q)$ remains honestly open. |

---

## 2. Certified 85-dps Numerical Verification (`python-flint` + `mpmath` + `SymPy`)

Verified across 5 patches $q \in \{101/100, 105/100, q_0, 113/100, 6/5\}$ (`q0Anchor = "proton"`, `WORK_DPS = 95`, `OUT_DPS = 85`, `FLINT_DPS = 110`, `fitted_parameters = 0`, `selected = "none"`):
- All 6/6 assertions PASS (`SymPy` exact zero residuals, `flint.arb` certified balls, algebraic residuals $< 10^{-85}$).
- At the proton-pinned ambient benchmark $q_0 = 1.10997858275138080759\dots$:
  - `N32`: $\delta(q_0) = q_0 + q_0^{-1} = 2.01089686670712229975\dots$, zero deck-flip residual across all $[n]_q, T_n, W_{\mathrm{FG}}(n)^2$ for $n = 0..8$.
  - `N63 → N64`: exact `N64` correlation-length ratio $r = a/\xi = \ln q_0 = 0.10434072031951951231\dots \in (0, 1)$, giving $D = 6$ Wilsonian suppression $r^2 = (a/\xi)^2 = 0.01088698591679619204\dots \ll 1$ and strict decay across $D = 4..8$.
  - `N5`: unique sub-saturating triple `[1, 2, 3]` (sum `6`), prime lengths `{3, 5, 7}` (excluding `9`), non-pure unknot powers `{-1, 1}`, and strictly ordered $W_{\mathrm{FG}}(1) = 0.20906029879563\dots < \dots < W_{\mathrm{FG}}(3) = 0.63631812940195\dots$.
  - `N70`: Reeb-shift reconstruction matches direct $1 - h_q q^n$ to $< 4.5 \times 10^{-95}$ for all $n = 0..10$, giving $F_{10}(q_0) = 2.45999841888754838419\dots$ with certified $D_n > 0$ on $1 < q \le 113/100$.
  - Maximum algebraic identity residual across all 5 patches: $4.49 \times 10^{-95}$; maximum `flint.arb` 110-dps certified ball radius: $1.99 \times 10^{-110}$.

---

## 3. Literature

1. **E. S. Bring (1786); F. Klein (1884).** Bring's genus-4 $S_5$-invariant algebraic curve $\Sigma_4$ ($-\chi(\Sigma_4) = 6$).
2. **J. A. Cima, A. L. Matheson, and W. T. Ross (2006).** *The Cauchy Transform*, AMS Math. Surveys Monogr. **125**.
3. **C. Frohman and R. Gelca (2000).** "Skein modules and the noncommutative torus." *Trans. Amer. Math. Soc.* **352**(10), 4877–4888.
4. **V. F. R. Jones (1987); N. Yu. Reshetikhin and V. G. Turaev (1990).** Hecke / Temperley–Lieb algebra and ribbon trace invariants.
5. **K. G. Wilson and J. Kogut (1974).** "The renormalization group and the $\epsilon$ expansion." *Physics Reports* **12**(2), 75–199. (Wilsonian $a^{D - d}$ irrelevant-operator suppression on a $d$-dimensional lattice.)
6. **J. J. Zhang (1998); C. Walton and X. Wang (2016).** Artin–Schelter regular quadratic algebras of global dimension two and finite Gelfand–Kirillov dimension.
