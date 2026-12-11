# Preregistration (part 2): the Dirac operator on each edge word, and each braid relation

Written 2026-12-04 before any run of `dirac_edge_words_probe.py`. Owner request in thread
"Derive spin-orbit strength from framing twist": *"look at dirac operator on each edge type/braid
word. Also check each braid relation."* Bean `qou-frso`. Nothing is wired.

## What the corpus fixes, and the Reading

`def:categorical-dirac-operator`: D = q⁻¹ ∇ + (1 − q⁻¹) ι_ξ∇ (Lean `CategoricalDiracOperator`,
`dirac_formula`). The corpus leaves ∇ and ι_ξ∇ abstract; it never says what ι_ξ does to a
braid word. Reading R-D (stated, not derived):
- ∇ along an edge with braid word w is the transport ρ(w).
- ι_ξ∇ = Θ ∘ ρ(w), where Θ is the log ribbon twist of the target (the Reeb circle read as the
  framing circle). Two versions: ξ-abs, Θ_j = τ C(j) on V_j, C(j) = j(j+1); ξ-rel, the
  relative twist Θ_j = τ (C(j) − C(l) − C(s)) = 2τ l·s. On a Hecke block λ (strands V_{1/2}),
  ξ-rel is Θ_λ = 2τ ct(λ) (content sum, Jucys–Murphy).
- So on each block the Dirac letter is D(σ) = c σ with c = q⁻¹ + (1 − q⁻¹) Θ (Θ central).

## Tests

B1 (braid relation σ1σ2σ1 = σ2σ1σ2, exact on H3 seminormal blocks (3), (2,1), (1,1,1), and far
commutation σ1σ3 = σ3σ1 on H4 blocks): prediction **holds** for the Dirac letters, because c is
a central scalar per block and both relations are length-homogeneous.

B2 (Hecke quadratic σ² = hσ + 1): prediction **fails** for Dirac letters unless c = 1; defect
D(σ)² − hD(σ) − 1 = hc(c−1)σ + (c² − 1). Report c per block at q₀.

B3 (group relation σσ⁻¹ = 1 with D(σ⁻¹) of Dirac form c σ⁻¹): prediction **fails**, D(σ)D(σ⁻¹) =
c² ≠ 1 unless c = ±1.

A1 (edge words between nucleon strands: σ, σ⁻¹, σ², σ³, σ1σ2⁻¹, (σ1σ2⁻¹)³): their Dirac
eigenvalues depend only on the Hecke block (spin/flavour channel). Prediction: **no l·s** — the
orbital label l does not appear, so these edges give spin-spin or exchange terms only.

A2 (orbit–spin edge, strands V_l and V_{1/2}, word σ^k): odd k swaps distinct objects and is not
an endomorphism (excluded). Even k acts by the monodromy q^{k l·s} on j = l ± ½. With the energy
reading E_j = −ln d_j (units of the edge energy), expand in τ to O(τ²) and read C (l·s) and
D (l(l+1)), μ = D/(C/2). Prediction: ξ-rel gives D = 0 exactly, μ = 0; ξ-abs gives
μ = 2τ/(k + 2τ) at leading order, 0.0945 for k = 2 and smaller for k ≥ 4.

A3 (scale-free gap test): with μ fixed by A2 (k = 2, ξ-abs; and μ = 0), scan the overall
strength k_N in the Nilsson form (C = −2k_N, D = −k_N μ) over 0.005..0.200 step 0.001.
Report whether any strength gives ≥ 6/7 magic gaps with ≤ 1 false positive, and the window
width. Prediction: μ = 0 never reaches 6/7 (from part 1: needs μ ≥ 0.10); μ = 0.0945 is at the
edge, outcome not predicted. Any window found is reported and **not adopted**.

Pass/fail reported as measured.
