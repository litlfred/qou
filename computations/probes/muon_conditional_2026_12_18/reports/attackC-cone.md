# Attack C: is ℕ² the right cone for the muon cone sum? (2026-12-18)

Verdict: **negative for every preregistered candidate.** None gives a correction of the size
−2.112e-7 relative to Vol/ħ_q². Every well-defined candidate either changes the leading term or
corrects it at O(ħ) or O(ħ²). That is 10⁻¹ to 10⁻³, against 10⁻⁷. Candidate (ii) diverges.
Preregistration: `attackC-prereg.md` (written before any evaluation at q₀).
Script and output: `attackC/cone_candidates.py`, `attackC/cone_candidates.out`.
Lean draft (sorry-free; standard axioms only): `attackC/GoldenConeCount.lean`, also at
`/home/claude/scratch-cone/GoldenConeCount.lean`. `scripts/lean-verify.sh`: exit 0, sorry-free.

## Problem
#14627/#14384 weight the muon by C(p) = Σ_{γ∈ℕ²} p^{|γ|₁} = 1/ħ², with p = q⁻¹ and ħ = 1 − p. The connector acts through
RL = [[2,1],[1,1]]. Does a cone adapted to RL give C·(1 + δ) with δ(q₀) ≈ −2.112e-7?
δ := ħ²G(p) − 1. Vol multiplies both sums, so it cancels.

**Correction to the brief.** The quadratic form invariant under RL (column action, `ConnectorVol41Chain.coe_RL`) is
**Q = x² − xy − y²**, because Q(2x+y, x+y) = Q(x,y). The form x² + xy − y² is the invariant form of LR = [[1,1],[1,2]]
and equals −Q(y,x). (ii) was evaluated with Q.

## Results (q₀ = 1.1099785827513808076, p₀ = 0.900918…, ħ = 0.0990817…, t = log q₀ = 0.104341…)

| candidate | exact generating function | behaviour as p → 1 | δ(q₀) vs C | pass |
|---|---|---|---|---|
| (i-a) golden cone K = {x>0, Q>0}∪{0}, graded by \|γ\|₁ | **(1 − p + p²)/(1 − p)²** (exactly n points at level n ≥ 1) | (1 − ħ + ħ²)/ħ²; **δ = −pħ exactly** | −8.93e-2 | no |
| (i-b+) K mod ⟨RL⟩, domain ⟨A₀,A₁⟩, \|γ\|₁ | p/((1−p)(1−p³)) | 1/(3ħ²)·(1 − ħ²/(3−3ħ+ħ²)) | −0.668 (own leading term: −3.6e-3) | no |
| (i-b−) K mod ⟨RL⟩, domain ⟨A₋₁,A₀⟩, \|γ\|₁ | p²/((1−p)(1−p²)) | 1/(2ħ²)·(1 + (−3ħ+2ħ²)/(2−ħ)) | −0.573 (own: −0.146) | no |
| (i-c) K mod ⟨RL⟩, graded by Q | Σ a(n)pⁿ = Σ_d χ₅(d)p^d/(1−p^d), with a(n) = Σ_{d∣n}χ₅(d) (the Dedekind zeta of ℚ(√5)) | L(1,χ₅)/t − t/30 − t³/360 − 67t⁵/75600 − … (asymptotic; ζ_K(−1)=1/30, ζ_K(−3)=1/60, ζ_K(−5)=67/630; no constant term because L(0,χ₅)=0). **Leading term is 1/t, not 1/ħ².** | −0.960 (own: −8.4e-4) | no |
| (ii) ℕ² graded by Q | diverges for every p: Q(F_{k+1},F_k) = (−1)^k gives infinitely many terms p^{±1}. Its convergent repair is (i-c). | — | — | no (ill-posed) |
| (iii-a) Markov words (Adler–Weiss, transition RL) | (2 − p)/(1 − 3p + p²), radius of convergence φ⁻² < p₀ | finite at p=1 (= −1): no 1/ħ² | −1.01 | no |
| (iii-b) Artin–Mazur zeta of RL | (1 − p)²/(1 − 3p + p²) | double zero at p=1 | −1.0001 | no |

The (i-c) asymptotics were checked numerically. The direct sum at p₀ minus the three-term expansion is −1.104e-8, and
the next term predicted, −(67/630)t⁵/120, is −1.096e-8.

## Exact structure (worth keeping, independent of the miss)
1. **The golden cone has exactly n lattice points at ℓ¹ level n ≥ 1** (ℕ² has n+1). On that level,
   Q(n−y, y) = f(y) := n² − 3ny + y² and Q(s, s−n) = −f(s). So the two half-planes count the signs of f on 0 ≤ y < n.
   f never vanishes, because 4f = (2y−3n)² − 5n² and 5n² is not a square.
   Equivalently, ⌊n/φ⌋ + ⌊n/φ²⌋ = n − 1 (Beatty complementarity, 1/φ + 1/φ² = 1). Hence G_K = Φ₆(p)/(1−p)² = C − pħC.
   The numerator Φ₆ = 1 − p + p² is generic for any count of n points per level. Its root ζ₆, which is also the Bloch-class ζ,
   is a coincidence; it is not evidence.
   Lean: `goldenLevel_eq`, `one_sub_X_sq_mul_goldenSeries`, `goldenSeries_eq_cone_sub`, `coeff_goldenSeries_succ`.
2. **No RL-invariant positive grading exists on ℕ²**, because RL is hyperbolic: every invariant form is indefinite. So
   (ii) can only converge modulo RL, which is (i-c). There the leading order drops to 1/ħ, with residue
   L(1,χ₅) = 2log φ/√5 = (entropy of RL)/√5.
3. **Linear gradings are not RL-invariant.** So the mod-RL count depends on the choice of fundamental domain: (i-b+)
   and (i-b−) differ already at leading order (1/3 against 1/2).
4. **C is the trivial-cohomology factor of the Lefschetz zeta of RL on T²:**
   exp Σ L(RLⁿ)pⁿ/n = det(1 − p·RL)·C(p), where det(1 − p·RL) = 1 − 3p + p².
   The factor 1/(1−p)² comes from H⁰ and H² of the torus. This is a structural reading of the ħ⁻² that needs no
   cone choice. It may matter for Attack A, the torsion route, because torsion is the H¹ factor det(1 − p·RL).

## Why a cone choice cannot give 10⁻⁷ (structural)
A rational cone gives a rational function of p, so its corrections are powers of ħ. The golden cone, either
directly or modulo RL with a linear grading, also gives rational functions; that its full count is rational is a
Beatty accident. The only RL-invariant grading gives the Hecke/Shintani partial zeta, whose expansion runs in odd
powers of t. Exponentially small corrections like e^{−c/ħ} would need a modular (positive-definite theta) object,
and a hyperbolic RL has none on ℤ². The 10⁻⁷ scale (about ħ^6.7) therefore has to come from somewhere other than
the cone, for example the exponentially small torsion-growth corrections of attack A, or a readout correction
(attack B). Attack C is closed negative.

## Prior art (to add / cite)
- Hirzebruch, *Hilbert modular surfaces*, Enseign. Math. 19 (1973): cusp resolution by the minus continued fraction; for ℚ(√5) it is [[3̄]].
- Zagier, *Nombres de classes et fractions continues*, Astérisque 24–25 (1975); Zagier, *A Kronecker limit formula for real quadratic fields*, Math. Ann. 213 (1975).
- Shintani, *On evaluation of zeta functions of totally real algebraic number fields at non-positive integers*, J. Fac. Sci. Tokyo 23 (1976): cone decompositions modulo units, the source of (i-c).
- Hecke, indefinite theta series (1925/26); Siegel (1969), values ζ_K(1−2k).
- Klein sails / geometry of continued fractions: Arnold, *Continued fractions* (2002); Karpenkov, *Geometry of Continued Fractions* (Springer 2013).
- Stanley, *Enumerative Combinatorics I* §4.6, and Barvinok, *Integer points in polyhedra* (2008): rational generating functions for rational cones.
- Beatty / Rayleigh complementarity; Fraenkel, Can. J. Math. 21 (1969).
- Adler–Weiss, *Entropy, a complete metric invariant for automorphisms of the torus*, PNAS 57 (1967); Adler, *Symbolic dynamics and Markov partitions*, BAMS 35 (1998).
- Artin–Mazur, *On periodic points*, Ann. Math. 81 (1965); Smale, *Differentiable dynamical systems*, BAMS 73 (1967): Lefschetz zeta of hyperbolic toral automorphisms.

## Open / handoff
- Attack C is closed: none of the seven candidates passes.
- If wanted, the Lean draft can be offered as a math PR, a small block about the RL-invariant golden cone (owner tap required).
- Corpus fix: the brief's "x² + xy − y²" should read x² − xy − y² for RL = [[2,1],[1,1]].
- The Lefschetz-zeta reading of C (point 4) goes to attack A.
