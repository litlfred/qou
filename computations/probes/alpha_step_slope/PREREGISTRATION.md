# Preregistration: the binding slope across the α step

Thread "Derive the binding slope across the α step", 2026-12-14. Written and pushed before any
stage below runs. Producer: `computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py`
on main at `2da3d7240`, arm `arm_4_combined_ln_shared_hf_pauli_y1` (production). Diagnostic only:
nothing is fitted, nothing is wired, no arm is selected, no paper block or Lean file changes, and no
measured value enters any proof.

## Question

Production Q_α has a median error of 18.44 % on 1,051 emitters while the binding median is 0.556 %.
Q_α = B(Z−2,N−2) + B(⁴He) − B(Z,N) + ΔB_e (TFSD electrons) is a small difference of two large
bindings. Which term's α-step difference, ΔT = T(Z,N) − T(Z−2,N−2), is wrong, in particular
across N = 126 and Z = 82? And can the α-step difference be written as one object (the difference
taken before the trace) rather than as the difference of two separately evaluated bindings?

## Method

All stages run the producer's own source through `exec` with read-only hooks (the pattern of
`shell_well_depth_gap2/bulk_arms_terms.py`, PR 14440). The producer's witness is never written.

### Stage D: term-by-term decomposition (diagnostic)

Hook arm_4's bulk sum to record, per (Z,N), the nine terms: volume `A a_vol`, surface
`−a_surf A^{2/3}`, symmetry `e_sym`, shell `sh_d`, deformation `db_def`, octupole `b_oct`,
pairing `dpair`, Pauli blocking `−pauli_blk`, Coulomb `−E_C`; and, for nuclei outside the bulk
phase, the single light-map value (bucket `light`). For every emitter, with
r = Q_pred − Q_AME and c_t = T_t(Z−2,N−2) + T_t(⁴He) − T_t(Z,N) (⁴He is light, so it enters only
the `light` bucket), report:

- D1. Identity: Σ_t c_t + ΔB_e = Q_pred to |diff| < 10⁻²⁰ MeV, else the stage is void.
- D2. The constant offset δB_α = B_pred(⁴He) − B_AME(⁴He), which shifts every Q_α equally.
- D3. Medians of r, Q_AME, Q_pred and every c_t in mass bands A < 150, 150 ≤ A ≤ 209, A ≥ 210.
- D4. Closure jumps. N126: parents N ∈ {127,…,130} ("above") against N ∈ {121,…,126}
  ("below"), restricted to 80 ≤ Z ≤ 92. Z82: parents Z ∈ {83,…,86} against Z ∈ {77,…,82},
  restricted to 100 ≤ N ≤ 140. For each set report median r, Q_AME, Q_pred and c_t, and the jump
  J = median(above) − median(below) of each. The term share of the model jump is J(c_t)/J(Q_pred).
- D5. One-at-a-time removal: the 1,051 median |r|/Q_AME with c_t set to 0 for one term t at a
  time (shell, deformation, octupole, pairing, Pauli), all others held. Diagnostic of where the
  slope sits; no arm is chosen from it.

Expectation written now: the shell term carries most of the N126 model jump; the deformation term
moves Q_α in the direction PR 14423 reported (compensating); δB_α is a few MeV at most.

### Stage T: the difference before the trace

T0 (statement, no run). For a Markov trace on the tower H_{A−4} ⊂ H_A with trace-preserving
conditional expectation E_{A−4}, tr_A = tr_{A−4} ∘ E_{A−4}, so for operators X_A, X_{A−4} whose
traces are the bindings,
ΔB = tr_{A−4}(E_{A−4}(X_A) − X_{A−4}).
The α step is then one trace of one operator, the α-insertion operator, and not the difference of
two traces. For a binding written as a sum of local simplex weights on the FCC complex (the
producer's incident-star polynomial model) the insertion operator is the sum, over simplices σ, of
w_A(σ) − w_{A−4}(σ): the simplices incident to the four added sites plus the re-dressing of
existing simplices whose caps or shares change.

T1 (bulk step, run). The producer's heavy bulk is `A a_vol − a_surf A^{2/3}` with (a_vol, a_surf)
from a two-parameter least-squares line through Y(A)/A at the eight closed FCC shells
(68, …, 312), Y = structural trace at Z = A/2. Its α step is
S_reg(A) = 4 a_vol − a_surf (A^{2/3} − (A−4)^{2/3}).
The direct step is S_dir(A) = Y(A) − Y(A−4), Y evaluated by the producer's own functions
(`build_tfcg_oct_complex`, `precompute_incident_star_polynomials`, `eval_poly_continuous` at A/2,
plus `w_oct · oct_caps_sum`) on the same FCC filling order, for every A ≡ 0 mod 4 with
148 ≤ A ≤ 268, at 30 dps (checked against 85 dps at A = 180 and 216). Report S_dir − S_reg per A,
its mean, spread, and where it peaks against the FCC geometric shells. This is the structural
trace's own α slope; S_reg is the smooth slope arm_4 actually uses.

T2 (shared-midpoint α difference, run). The producer already computes Q_β with a shared-core
Hellmann–Feynman difference (`eval_q_beta_neutral`: shape-dependent terms at the midpoint shape);
its unified Q_β median 9.67 % beats the two-mass subtraction 11.99 % on the same 1,013
transitions. Port that construction to the α step, with no new constant: for each shape-dependent
term written T = (y/2) c β² (quadrupole and hexadecapole Bohr–Wheeler terms, arm_4's gain sign),
use the exact identity
T_f − T_i = (y/2)[(c_f − c_i)(β̄² + δβ²/4) + (c_f + c_i) β̄ δβ]
and drop the last bracket (dE/dβ = 0 at the equilibrium shape); evaluate the shell damping
exp(−θ²) once at the midpoint θ̄² for both nuclei; keep every other term's exact difference. Report
the 1,051 median, the three band medians, and the N126 and Z82 jumps of D4. Secondary row, also
reported: the same with the Bohr–Wheeler cost sign (the open sign question of PR 14423).

### Stage S (conditional, written now, run only after D and T are reported to the owner)

A derived correction to whichever term D4 names as carrying the wrong slope, from QOU structure
only, will get its own addendum here before it runs.

## Scoring and reporting

Scores against AME2020 (`computations/data/ame2020.json`) are reported, never fed back. Every
number in RESULTS.md is printed by a script in this folder. Deviations from this text are listed
in RESULTS.md beside the frozen method.

## Addendum 1 (2026-12-14, after D, T1, T2 ran; before A1 runs)

D4 names the shell term as the carrier of the closure jumps, but the largest median error sits in
150 ≤ A ≤ 209, where the shell step is small. To locate the slope error there, without adopting
anything:

- A1a. Binding residuals δB = B_pred − B_AME of parent and daughter; per band the medians of δB_p,
  δB_d and δB_p − δB_d (the binding residual's own α slope).
- A1b. Per band and per term t ∈ {surf, sym, coul, shell, defo}: the Spearman correlation of r with
  c_t, and the single scale s_t ∈ [0, 2] (grid 0.01) minimising Σ |Q_AME − Q_pred − (s_t − 1) c_t|.
  A diagnostic of which term's step is out of scale; no s_t is adopted or wired, and none enters a
  proof.

Deviation already incurred: T1 ran at the producer's 85 dps instead of 30 dps (no 30/85 check was
needed). D1's identity is evaluated in mpf; an earlier float evaluation gave 3.7 × 10⁻¹³ MeV, which
is float rounding, not a failure of the identity.

## Addendum 2: stage S1, the shell step as one trace (2026-12-14, owner card "Derive the shell step"; before S1 runs)

**Literature.** In the Strutinsky shell-correction method (Strutinsky, Nucl. Phys. A95 (1967) 420;
Brack et al., Rev. Mod. Phys. 44 (1972) 320; Bohr–Mottelson vol. II §6A) the shell energy is
δE(M) = Σ_{k ≤ M} e_k − Ẽ(M), with Ẽ the energy of the smoothed level density g̃ filled to the
smooth Fermi level λ̃(M). Since dẼ/dM = λ̃, the two-nucleon difference is
δE(M) − δE(M−2) = (e_{M−1} + e_M) − ∫_{M−2}^{M} λ̃(m) dm: the energies of the removed orbitals minus
the smooth chemical potential, the shell part of a two-nucleon separation energy. This is the
difference taken before the trace: one trace over the removed orbitals, not two full sums.

**Construction (no new constant).** Spectrum: the producer's spherical Nilsson centroids
`unit_doublets_98` (e0_unit at (1, C_K(q₀), D_N = 11/500), chamber order, Kramers doublets),
scaled by ħω = `hw_bm_pref` · Ā^{−1/3} at the shared midpoint Ā = A − 2 of parent and daughter.
The same spectrum for protons and neutrons, as in the producer. Smoothing: the producer's own
Gaussian, width γ = ħω, order 0 (as in its Strutinsky LN table). λ̃ by bisection on the monotone
smooth number equation (certified bracket). Per species τ, the α step's shell part is
Δ_τ = Σ_{removed} e_k − ∫ λ̃ (identity checked against δE(M) − δE(M−2) to 10⁻³⁰ MeV), and
c_shell^S1 = Δ_p + Δ_n replaces arm_4's shell-table step c_shell.

**Weights (owner question 2026-12-14, "are you doing proper q-weighting?").** Occupation counts are
Pauli counts and stay integer, so λ̃ always comes from the unweighted number equation.
- Row S1-o (primary): ordinary trace, each state weight 1.
- Row S1-q: quantum-trace reading. Each state of a level with 2j+1 = d states is weighted by
  [d]_{q₀}/d, the multiplet average of the quantum trace (Σ_m q^{2m} = [2j+1]_q), in both the
  removed sum and the smoothed energy moment. q₀ is the producer's pin `q_at`.
  If the owner's card picks "ordinary only", S1-q is not run; if it picks "q-weighted as primary",
  S1-q is read as primary and S1-o as comparison. Rows are frozen here either way.

**Rows reported.** For S1-o and S1-q: (i) shell step replaced, every other arm_4 term held;
(ii) shell step replaced and arm_4's deformation step also removed (it compensated the old shell
step). Each: 1,051 median, the three band medians, the N126 and Z82 jumps of D4 (model and AME), and
in 150–209 the Spearman correlation and ℓ1-best scale of the new shell step (diagnostic, not adopted).

**Expectation written now.** The closure jumps come out the right size from the 126 and 82 gaps;
150–209 (deformed rare earths) does not improve much, because a spherical spectrum misplaces the
deformed levels there. If so, the next step is the deformed Nilsson spectrum at arm_4's β₂.

## Addendum 3: stage S2, plateau Strutinsky shell step (2026-12-14; after S1's negative result, before S2 runs)

S1 failed because the inherited smoothing (Gaussian, order 0, γ = ħω) leaves a smooth drift in δE.
S2 keeps S1's construction and replaces only the smoothing by the standard one (Brack et al.,
Rev. Mod. Phys. 44 (1972) 320, §III; Bohr–Mottelson II, §6A): smoothing function
f(u) = π^{−1/2} e^{−u²} Σ_{n=0}^{p} c_n H_{2n}(u), c_n = (−1)^n / (2^{2n} n!), the curvature
correction of order 2p, with **p = 3** (primary) and p = 2 (secondary row). Closed forms for the
smooth number and energy moments use ∫_{−∞}^{x} e^{−u²} H_{2n} = −e^{−x²} H_{2n−1} (n ≥ 1) and
u H_{2n} = H_{2n+1}/2 + 2n H_{2n−1}; checked against numerical quadrature at one level.

**Width by the plateau condition, from the spectrum only.** One global γ* (units of ħω) is the grid
point of γ ∈ {0.8, 0.9, …, 2.0} that minimises Σ_{M ∈ {8, 12, …, 148}} |δE(M; γ + 0.05) − δE(M; γ − 0.05)|
(ordinary weights). The same γ* serves both species and parent and daughter (one operator). No data
enter. M is capped at 148 for the plateau sum because the spectrum stops at 196 states; emitters
with Z or N > 150 are reported separately as truncation-affected.

**Weights.** As addendum 2: S2-o ordinary (primary), S2-q with [d]_{q₀}/d (secondary, owner card
2026-12-14). λ̃ from the unweighted number equation.

**Rows and metrics.** As addendum 2 (shell step replaced; and also with the deformation step
removed), plus δE/ħω at 28, 50, 82, 126 (expected negative), γ*, and the median and bands restricted
to emitters with Z, N ≤ 150.

**Expectation.** δE negative at the closures, a few ħω·10⁻¹ in size; the N126 and Z82 jumps within
a factor two of AME; the median below S1's 45 %. Whether it beats arm_4's 18.44 % is open.
Precision: mpmath at 20 dps (diagnostic; well above the MeV-level differences reported).

## Addendum 4: stage S3, shell plus pairing in the removed-orbital trace (2026-12-15, owner card "Add pairing to the trace"; before S3 runs)

**Literature.** Strutinsky with pairing (Brack et al. 1972, §III.C; Nilsson et al., Nucl. Phys.
A131 (1969) 1): the microscopic correction is δE + δP, δP = E_pair − P̃, with E_pair the BCS
(here Lipkin–Nogami) energy minus the sharp-occupation energy in the pairing window, and
P̃ = −½ g̃(λ̃) Δ̃² the smooth pairing energy. Lipkin (1960), Nogami (1964) for λ₂.

**Construction.** Spectrum, smoothing and width as S2 primary (order 6, γ* = 1.0 ħω, ordinary
trace). Pairing, all in units of ħω at the shared Ā = A − 2:
- Average gap Δ̃ = (3/2)·w_tet·... exactly the producer's `delta_bar` form 3 w_tet/√Ā (a labelled
  reading, not derived: owner card 2026-12-11).
- Window: 10 Kramers doublets below and 10 above the Fermi level, as the producer.
- G from the producer's smooth-gap rule: 1/G = Σ_{m=1}^{10} 1/√(((m − ½) d̃)² + Δ̃²), d̃ = 1/g̃(λ̃)
  per doublet, g̃ the S2 smoothed density (per state, divided by 2 for doublets).
- BCS on the actual levels of the window (gap and number equations, damped fixed point plus
  bisection, as the producer), then the Lipkin–Nogami λ₂ = (G/4)(S₁S₃ − S₄)/(S₂² − S₄), clipped to
  [0, G/4] as the producer, and E_LN = E_BCS − 4 λ₂ S₂ (no ε-shift loop; a stated simplification).
- δP(M) = [E_LN − E_sharp]_window − P̃. Odd M: the mean of δP(M − 1) and δP(M + 1) (the producer's
  odd-M rule for its LN table).
- The α step per species: (δE + δP)(M) − (δE + δP)(M − 2), times ħω; it replaces arm_4's shell
  step. Rows: LN (primary) and BCS only (λ₂ = 0, secondary); each with and without arm_4's
  deformation step. arm_4's own pairing term `dpair` is kept: its α step is zero at the median (D3).

**Metrics.** As addendum 3. **Expectation.** The Z82 and N126 jumps shrink toward AME (pairing
smears the occupations across the gap); the median improves on S2's 35 %. Whether it beats 18.44 %
is open. The q-weighted row is not run again (it failed at both S1 and S2, every order).

## Addendum 5: stage K, the α step as an exact q-weighted K₄ insertion (2026-12-15, owner card "Switch to K4 insertion"; owner: "some kind of exact algebraic or combinatorial formula"; before K runs)

**Object.** C = the first A − 4 sites of the producer's FCC filling order (`build_fcc_shell_ordering`,
radial, as `fcc_pts`). A placement T is a K₄ (four mutually nearest FCC sites, the α tetrahedron)
disjoint from C with at least one edge to C. Its insertion energy is ε(T) = Y(C ∪ T) − Y(C), with Y the
producer's simplex functional (TFCG edges with shares 1 or z q^{−k/2}, faces, tetrahedra, hinges,
octahedral caps, caps 3/(Π eff)^{1/k}, eff = max(3, deg)) evaluated at isospin occupation p = ½ on
every site (the α is two protons and two neutrons; ½ is its site average). Coefficients at p = ½:
edge b_like + ½(b_pair − b_like), face ¾ w_face, tetrahedron ⅜ w_tet, hinge (10/64) w_hinge, octahedron w_oct.

**Exact formula.** ε(T) = Σ_κ n_κ(T) u_κ, where κ runs over simplex classes (kind, sorted eff tuple,
and for edges the share index), n_κ(T) ∈ ℤ is the change in the number of class-κ simplices, and
u_κ is the class weight (an algebraic number times a producer weight). The q-weighted α step is

ΔB_K(A; q) = Σ_κ N_κ(A; q) u_κ / Z_A(q),  Z_A(q) = Σ_T q^{k(T)},  N_κ(A; q) = Σ_T n_κ(T) q^{k(T)},

with N_κ, Z_A ∈ ℤ[q] computed exactly in integers and k(T) the number of edges from T to C. Only at
the end is it evaluated at q₀ with the producer's weights.

**Weights and why.** Each nearest-neighbour slot of T that is not filled is one unpaired crossing;
T has 36 external slots, so cost(T) = 36 − k(T), and the partition-function weight q^{−cost}
(owner ruling 2026-12-04, Z(q₀) = Σ q₀^{−cost}; unsigned-holonomy ruling 2026-12-03, one step of q per
crossing) is q^{k − 36}, i.e. q^{k} after normalisation. The trace word of the α itself is the
same for every placement and cancels in the ratio. Under the 2026-12-04 ruling the ground state is
the pick and the average is a labelled probe, so rows are:
- K-gs: max_T ε(T) (ground-state placement);
- K-q: ΔB_K(A; q₀) (q-weighted average, labelled probe);
- K-1: q = 1 (uniform average, comparison);
- K-fix: Y(C_A) − Y(C_{A−4}) on the same p = ½ functional (fixed filling order; control for the
  p = ½ reading against the producer's star polynomial).

**Scoring.** For emitters whose parent and daughter are both bulk, Q' = Q_pred + S_reg(A) − ΔB_row(A)
(replace arm_4's smooth bulk step S_reg = 4 a_vol − a_surf(A^{2/3} − (A−4)^{2/3}) by the row's step).
Report per row: the 1,051 median, band medians, the N126/Z82 jumps, and mean and sd of
ΔB_row − S_reg over A. The exact Z_A and N_κ are written to `stage-k-exact.json`.

**Expectation.** K-fix reproduces T1's ±13 MeV jitter. K-q and K-1 are smooth in A, and their mean
sits below S_reg (a surface placement binds less than the average site). Whether the Q_α median
improves is open.

## Addendum 6: stage G, the core rearrangement as γγ vertex moves (2026-12-15, owner card "Count γγ vertex moves"; before G runs)

**Owner:** "keep track of foldings in γγ for rearrangement". Stage K showed that a K₄ glued onto
a frozen A − 4 core misses the core's rearrangement in E(X_A) − X_{A−4}. Stage G counts that
rearrangement exactly, in the corpus's own move, and assigns it no energy.

**Move.** The γγ vertex letter V = σᵢσᵢ₊₁⁻¹ (photon term φ₀₁, owner ruling 2026-11-20) has two
letters and unsigned holonomy q² (owner ruling 2026-12-03, `CoulombCellGammaGammaVertex`:
`vertex_length`, `absHolonomy_vertex`). One nearest-neighbour hop of one nucleon is read as one
vertex V. The FCC hop distance between sites differing by d (Σd even) is
max(max|dᵢ|, (|d₁| + |d₂| + |d₃|)/2).

**Count.** For a placement T, let D⁻ = (C_{A−4} ∪ T) \ C_A (sites to vacate) and
D⁺ = C_A \ (C_{A−4} ∪ T) (sites to fill), |D⁻| = |D⁺| ≤ 4, with C_A the producer's A-site cluster.
R(T) = the minimum over bijections D⁻ → D⁺ of the summed hop distances (exhaustive, at most 24
bijections). This is an upper bound on the minimal γγ word length, exact as an integer.

**Outputs (all exact integers).** Per parent A: R(T*) for the best placement T* of stage K; the
generating polynomial P_A(q, t) = Σ_T q^{k(T)} t^{R(T)} ∈ ℤ[q, t]; and the q₀-weighted mean of
q₀^{2R} (the holonomy factor). Diagnostic only: the Spearman correlation across A between R(T*) and
the stage-K deficit K-fix − K-gs, and across placements at a few A between R(T) and ε_fix − ε(T).
No energy per vertex is fitted or assumed (`GammaGammaPairReduction`: none is derived in the
corpus).

**Expectation.** R(T*) is small (0–4) and zero exactly where the filling order adds a K₄; the
deficit correlates positively with R.

## Addendum 7: stage L, relaxed clusters at A and A − 4 (2026-12-15, owner card "Ground-state clusters"; before L runs)

Stage G showed that the producer's radial cluster C_A is not a ground state of the simplex
functional Y (p = ½). An exact ground-state search over FCC clusters is infeasible at A ≈ 200, so
stage L uses a **certified local optimum**, not a ground state: start from C_A (the producer's
radial cluster), and repeatedly apply the best single-site move (an occupied site with a vacant
nearest neighbour of the cluster relocated to any vacant site adjacent to the cluster) that
raises Y, until no single-site move raises Y. Y is evaluated exactly through the class counts of
stage K (local region difference). The result C*_A is a lower bound on the ground state, and the
moves are recorded.

**Rows**, for A ∈ {148, 152, …, 268} (and A − 4 from the same list):
- the relaxed step S*(A) = Y(C*_A) − Y(C*_{A−4}); the fixed step K-fix(A) = Y(C_A) − Y(C_{A−4});
  arm_4's S_reg(A). Mean and sd of each step and of S* − S_reg and S* − K-fix.
- γγ count between relaxed clusters: R*(A) = minimal summed hop count from C*_{A−4} ∪ (4 sites) onto
  C*_A, i.e. the minimum over 4-subsets U of C*_A \ C*_{A−4} … taken as the min-cost bijection from
  C*_{A−4} \ C*_A to (C*_A \ C*_{A−4}) minus its 4 farthest-from-C*_{A−4} sites (the inserted α),
  exhaustive up to 7 displaced sites and greedy above (stated per A). Also the number of relaxation
  moves per A.
- Scoring, two labelled variants for emitters with both nuclei bulk (A of the parent rounded down to
  the list): (a) Q' = Q_pred + S_reg − S* (relaxed p = ½ step replaces arm_4's bulk step; carries the
  p = ½ offset of stage K); (b) Q' = Q_pred + K-fix − S* (only the relaxation effect, on top of
  production).

**Expectation.** Relaxation raises Y by a few MeV per cluster and smooths S* relative to K-fix (sd
below 5.6 MeV); R* is small (≤ 8). Neither variant is expected to beat 18.44 %; variant (b) tells how
much of the α step's jitter is the filling order.

## Addendum 8: stage W, the window step exactly, and with a proton–neutron pattern (2026-12-15, owner "Keep exploring"; before W runs)

Stage L found windows (A = 156–176, 232–240, step 4) where the producer's radial clusters are local
optima at both A and A − 4 and the α step is constant (45.2–45.5, 46.4–46.8 MeV at p = ½).

**W1 (exact formula).** For every A ≡ 0 mod 4 in 148…268, the integer class-count change
n_κ(A) = counts(C_A) − counts(C_{A−4}) (stage K's classes). Report whether n_κ is the same integer
vector across each window; if so the window step is S_win = Σ_κ n_κ u_κ exactly, with u_κ the class
weights (algebraic numbers times the producer's b, w), and the four added sites are described
geometrically (shell radius, contacts).

**W2 (proton–neutron pattern).** Replace p = ½ by the complex's own fixed sublattice assignment
(`p_pref`: sites with (x, y, z) mod 2 ∈ {(0,0,0), (1,1,0)} are protons, the rest neutrons). Simplex
weights are then evaluated at 0/1 occupations with the producer's formulas (edge b_like or b_pair;
face weight 1 unless all three alike; tetrahedron weight 1 iff exactly two protons; hinge by the
producer's three-term product). Report the W2 step per A, its constancy in the windows, and its
offset from S_reg. Scoring (diagnostic): for emitters whose parent A lies in [156, 176] ∪ [232, 240]
and both nuclei bulk, Q' = Q_pred + S_reg − S_win (W1 at p = ½, and W2), against arm_4's median on
the same emitters.

**Expectation.** W1: identical integer vectors inside each window. W2: raises the step toward S_reg
(the stage-K control put p = ½ 9.7 MeV low), and may or may not stay constant.
