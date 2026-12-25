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

## Amendment (owner directive, 2026-11-30 ~22:49Z, relayed verbatim: "Start the multi-strand fusion work (qou-splp) and skip the |∏V̂_i| diagnostic"). Committed before computing; no numbers.

Both couplers, reported side by side, in the R̂ chart only (no chart dividing by [k+1]):

- **(1) Projector gluing.** W = W_p ⊗ W_n (²H), W_p ⊗ W_n ⊗ W_n (³H), W_p ⊗ W_p ⊗ W_n (³He), and
  W_p ⊗ W_n ⊗ W_p ⊗ W_n (⁴He, the directive's order), projected onto a TL block λ by the central idempotent P_λ.
  ²H: λ = [4,2] (dim 9) and [3,3] (dim 5). ⁴He: λ = [6,6] (dim 132). ³H/³He: the lowest-spin block [5,4] (S = 1/2),
  registered by analogy. Since P_λ is a central self-adjoint idempotent and τ = Σ w_λ χ_λ,
  R̂(P_λ W) = τ((P_λW)†(P_λW))/τ(P_λW)² = χ_λ(W†W)/(w_λ χ_λ(W)²).
  **This is NOT the object F10j(a) (#10537) computed.** F10j(a) computed the channel probability
  p_λ = τ(P_λW)/τ(W) in the h ln Z chart. Here the chart is the per-colour fidelity, so it is computed afresh.
- **(2) 3-cable exchange,** R33 and R33² (T1, T2 as registered above), now also in the R̂ chart.

Chart and binding: R̂ = τ(W†W)/τ(W)² is framing-invariant (W†W and W² have equal writhe). M = h ln Z with
Z = 1/R̂ (the CS-forced orientation; ln 1 = 0 at the vacuum, so no vacuum-subtraction choice), and
B = h ln[R̂(bound)/R̂(free)], with R̂(free) = Π R̂(x_i) (multiplicative). Chart-free ratios ⁴He/²H and ³He/²H come
first. Colour level: K = 1 (the fundamental) is primary. Colour k ≥ 2 on 12 strands needs (k+1)^12-dimensional
modules, which is infeasible here and reported as a cost. With a single K the τ(P_k) weight is one overall factor
and cancels in every ratio. MeV only after the ratios: × Q_β(n) (scored, owner ruling), and × E₀ and × m_e shown
unscored. AME diagnostic only.

Qualitative ²H check (conjecture-level; the spin reading is an identification): is [4,2] bound (B > 0) and
[3,3] unbound (B ≤ 0)?

Checks repeated, not assumed: TL factorisation, the [6,6] weight [2]^{−12}, dims 9/5/132. The |∏V̂_i|
diagnostic is skipped.

## F10j(c): nonlinear whole-word check (owner card "Run nonlinear check", ~23:05Z). Committed before computing; no numbers.

Rationale (lead): −ln ρ is linear in the quadratic Casimir, hence pair-additive (the cap near 6). The provisional
formula is nonlinear in the coupler, so it need not be.

- **Formula (provisional, def:mass-tower-colour-fidelity):** M(W) = Σ_{k=0}^{K} w_k f(x_k(W)) with
  w_k = τ(P_k) = [k+1]/[2]^k, x_k = 1/R̂_k, R̂_k = ω̂_k(W†W)/ω̂_k(W)², ω̂_k = J_k/[k+1]ⁿ, and f = −Li₂^q(−·)
  UNSUBTRACTED. B = M(free) − M(bound), where M(free) = Σ_i M(x_i) over the separate nucleon words.
- **(i) Whole-word evaluation:** M on the full coupled nucleus word in H_{3A} (all nucleon words side by side
  plus the coupler), with T1 (complete cable full twist) and T2 (adjacent cable full twists), framing-corrected as in
  F10j(b). R̂_k is framing-invariant, so the correction drops out of R̂_k; this is stated, not assumed, and checked.
- **(ii) Piece-local control:** the same couplers evaluated as a sum of per-bond pieces. For two cables joined
  by R33², B_bond = M(x_a) + M(x_b) − M((x_a ⊗ x_b)R33²); B_A is the sum over the coupler's cable pairs (T2: adjacent pairs;
  T1: all pairs). This shows the difference from (i).
- **K:** as large as affordable per strand count. Colour k = 0 contributes w₀ f(1) to both sides (R̂₀ = 1) and
  cancels in B. Where K is truncated, the error is F8's tail bound (ColourTailBound, #10534) if it applies.
  Otherwise the rigorous remainder |Σ_{k>K} w_k (f(x_k) − f(x'_k))| ≤ Σ_{k>K} w_k = [2]² − Σ_{k≤K} w_k (since
  0 ≤ f(x) ≤ x ≤ 1 on x ∈ (0,1]) is used. That is stated per nucleus.
- **Reporting:** B(²H), B(³H), B(³He), B(⁴He) separately in tower units, then the ratios ³H/²H, ³He/²H, ⁴He/²H
  (AME 3.81, 3.47, 12.72). The pair-additivity diagnostic compares ⁴He/²H with 6 × (per-pair) for T1, i.e. with
  6 if each pair binds like ²H. MeV: × Q_β(n) scored, × E₀ and × m_e unscored. AME diagnostic only.
- **Coulomb:** the corpus's derived Coulomb structure is def:coulomb-charge (producer
  computations/charge_coulomb_tn3he_derived.py, EXPLORATORY: Coulomb/strong = tanh(ln q₀) applied to a per-pair
  pp strong bond B_pp, covering ~5.9% of the split on the ruled core; ~31% was the superseded grouped word). The whole-word evaluation defines no per-pair B_pp, so
  transferring it would mean building a new term. It is cited and OMITTED, and nothing is fitted.
- **Threshold:** factor 2 on ⁴He/²H. On FAIL, the negative is recorded in Q1 and binding stays paused. On PASS, a card
  goes to the lead, and the scorecard is not changed.
