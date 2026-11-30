# F10j(b) pre-registration: the 3-cable exchange coupler (no numbers)

Owner card, 2026-11-30: "Run cable probe" (relayed by the lead). Epic `qou-mfx2`, bean `qou-splp` (B).
Committed BEFORE any computation. Nothing is chosen by binding; AME is a diagnostic only.

## Objects

- Nucleon words x ∈ H₃ (p, n from `mass_at_3A_proper.atom_braid_word_3A`; the γγ word G = (σ₀σ₁⁻¹)³ as a
  control). Hecke convention s² = h s + 1, h = q − q⁻¹; Markov trace τ at convention D, z = q³/(q²+1);
  q = q₀ (proton pin); mpmath at COMPUTE_DPS, no float64.
- Cable coupler (b1): R33 = (σ₂σ₁σ₀)(σ₃σ₂σ₁)(σ₄σ₃σ₂) on strands 0..5 (cable A = {0,1,2} passes cable
  B = {3,4,5}; permutation [3,4,5,0,1,2]; 9 positive crossings).
- Cable coupler (b2): R33², the full twist of the two cables (18 crossings; a 2-component closure).
- Element: (x ⊗ y)·C, with y shifted to strands 3..5 and C ∈ {R33, R33²}; free reference: x ⊗ y.
- Mass functional: the definition's framing-corrected form (1+q²)ⁿ q^{−n−2w} τ (def:mass-identity). Free
  and coupled elements have the same n; the coupler adds writhe w(C).

## ³He/³H and ⁴He topologies (both registered and reported; never chosen by AME)

- T1, complete exchange: the pure cable full twist of all k nucleon cables,
  Δ²_{3k} · ∏ᵢ Δ²₃(i)⁻¹ (each pair of cables crosses twice; 9 k(k−1) crossings). It is central on the
  cabled subalgebra, so it acts on each total-spin channel S (with cable spins sᵢ) by the scalar
  q^{2c(S)} / ∏ᵢ q^{2c(sᵢ)}, where c(λ) = Σ_boxes content (Hecke full-twist eigenvalue).
- T2, linear chain: the product of full twists of ADJACENT cables, R²₁₂ R²₂₃ (… R²₃₄ for ⁴He): k − 1 bonds,
  not central; computed in the TL link-state modules if feasible, else the cost is reported.
- For k = 2 both T1 and T2 are R33² = (b2).

## Checks before any binding number

1. The trace factors through TL (two rows): τ on the H₃ q-antisymmetriser is 0, and the per-character weights
   w_[n−j,j] = [n−2j+1]/[2]ⁿ satisfy the Markov restriction w_μ(n−1) = Σ_{λ = μ + box} w_λ(n) (the q-integer
   identity [2][k] = [k+1] + [k−1]), checked symbolically up to n = 12, and against the H_n engine for n ≤ 6.
   The [6,6] weight is checked to equal [1]/[2]¹² = [2]^{−12} (not assumed).
2. TL dimensions: V[4,2] = 9, V[3,3] = 5, V[6,6] = 132.
3. The trap: is the closure of (x ⊗ y)·R33 the closure of x·y·Δ²₃ in B₃ (one component through both cables),
   up to the framing factor? If yes, (b1) is a product word, not a new coupling; say so plainly.

## Observables (in this order)

1. Chart-free ratios first: B ∝ −ln ρ with ρ = (framing-corrected coupled) / (free) trace, so any prefactor c
   in M = c ln Z cancels. Ratios ⁴He/²H (AME 12.72) and ³He/²H (AME 3.47), ³H/²H (AME 3.81). Reported for T1
   and T2, and for raw (uncorrected) traces as a diagnostic.
2. Only if a coupler passes the ratio test (within a factor 2 on ⁴He/²H): the R̂_k chart with τ(P_k)
   weights, never a chart dividing by [k+1].
3. Conjecture-level only: is the [4,2] channel more bound than [3,3] (per-channel ρ_S)? Reading [4,2] as the
   J = 1 deuteron and [3,3] as J = 0 is an identification, not a derivation.

## Decision rule

If both couplers fail the ratio test, record (a) (F10j selectors) and (b) as derived negatives in
`docs/audits/2026-11-30-mtower-open-questions.md` and stop; binding is then paused. Lean: the q-integer
restriction identity, the content sums / full-twist eigenvalues used, and the TL dimensions.
