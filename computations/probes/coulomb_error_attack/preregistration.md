# Preregistration: attack the ³H Coulomb error (issue #10973)

Written 2026-12-03, before the probe in this directory was run. Committed on its own.

## Question

Owner: "How can we attack the Coulomb error? Is the error electromagnetic / Cartan?" and "It's
something that's stored in the electrical graph — are we making use of at least the classical,
if not the quantum, version of calculating charge in a graph? Graph circuit."

## What is already known (so it cannot count as a prediction)

* Main: ΔE_C(³He−³H) = 0.94817 MeV (`coulomb_energy.mirror_displacement_mev(2, 1, 3)`),
  AME split 0.76376 MeV (comparison only), ratio 1.2414. #10932 noted that c = 1.2415 ≈ q₀^{2.07}
  would close it. So the factor 0.8055 is known, and **q₀⁻² = 0.8116 is known in advance**.
  #10871 (merged, Conditional) uses exactly q₀⁻² as a postulated "annular holonomy blob" factor.
  Any candidate below that lands on q₀⁻² is post-hoc and is not evidence.
* The p-shell shape factors f(Z) of `coulomb_pshell_shape_probe.py` were printed (by running that
  existing probe) before this file was written: f(6) = 0.509709, f(7) = 0.509190 (n_p = 0).
  So the p-shell row of E5 is not blind.
* #10965: every H₆(q) element commutes with U_q(sl₂); the strong mirror shift is exactly 0.

## Expectations (each will be reported as held or failed)

**E1 — decomposition.** On main, ΔE_C(³He−³H) = C_Q · (α·m_π) · f / (√(3/5) · 3^{1/3} · c) with
C_Q = Δ[Z(Z−1)] = 2, which is α·ħc·⟨1/r_pp⟩ for the single pp pair. Status: C_Q exact; α derived
(conditional on the Witten-κ Gram `sorry`); m_π = CAL-3; f derived (A ≤ 4); A^{1/3} conditional;
c selected. Exchange: exactly 0 at A ≤ 4 (two 0s protons have opposite spins). Correlation and
centre-of-mass corrections: not in the model (unfixed). The EM unit here is α·m_π = 1.0185 MeV,
not the α·m_N = 6.85 MeV of #10923 (that one belongs to the n−p self-energy). Expect: the
+24.1 % is carried entirely by f/c, the archimedean pair kernel.

**E2 — Cartan vs Hecke (exact identity, Lean).** For any symmetric pair kernel W and charges
Q = s·𝟙 + μ, E(Q) = Qᵀ W Q satisfies E(s𝟙 + μ) − E(s𝟙 − μ) = 4s · 𝟙ᵀWμ. Mirror nuclei are μ ↦ −μ.
So the mirror split is linear in the U(1) shift s = B/2, linear in the Cartan weight μ, and the
Hecke/braid sector enters only through W. Expect it to be proved sorry-free over a generic
commutative ring. Consequence expected: with W isospin-blind (#10965) the Cartan coefficient is
exact, and the error is in the size of W, not in the Cartan sector.

**E2q — quantum charge candidates (fixed list).** At A = 3 the factor relative to the classical
coefficient, for: C1 classical Q = ½ + μ (1); C2 q-number pair count [Z]_q[Z−1]_q / (Z(Z−1));
C3 q-number Cartan [2μ]_q-type linear weight (the q^{±2μ} pair of #10967 turned into a q-number);
C4 R-matrix Cartan phase q^{2μ_iμ_j} (quadratic in μ). Predict: C1–C3 within [1, 1.006] of
classical; C4 gives zero mirror split (even in μ). Needed: 0.8055. None closes it.

**E3 — finite graph circuit.** Charges on the nodes of a finite nuclear graph, unit conductances,
energy ½ qᵀ L⁺ q. Predict: the total energy is identical for q and 𝟙 − q on **every** graph
(L⁺𝟙 = 0, a special case of E2), so mirror split = 0 for ³H/³He and for ¹⁴C/¹⁴O. Pair-only
(self terms removed): mirror split negative on K₃ (wrong sign). Grounded circuit (L + εI)⁻¹:
non-zero split, but it depends on ε, a capacitance to ground, which is a length. So the finite
circuit does not remove c. Graphs: K₃ and the path P₃ (the production A = 3 word is a chain),
K₁₄ for ¹⁴C/¹⁴N; FCC-cluster placement as in #10871.

**E4 — infinite lattice circuit (on main, #10871).** The FCC lattice Green's function is the
classical circuit with ground at infinity. Predict: at the nearest neighbour it differs from 1/r
by about 2 %, and it still needs the spacing d (selected) — so it moves c into d, it does not
remove it.

**E5 — c-free shape test.** Under R = c·λ̄_π·A^{1/3} with one c for all A, the ratio
ρ = ΔE_C(¹⁴C→¹⁴N) / ΔE_C(³H→³He) does not depend on c. Comparison value: Coulomb displacement
of the ¹⁴C/¹⁴N(2.313 MeV, T = 1 analog) pair, 2.9387 MeV, over 0.76376 → ρ_cmp ≈ 3.848
(comparison only; it contains whatever non-Coulomb isospin breaking nature has). Predictions:
main (q-Hankel at 3, ball at 14) 3.209; all-ball 3.588; p-shell wired ≈ 3.52; FCC lattice circuit
(#10871 placement) between 3.3 and 4.0. Expect: none within 5 % of ρ_cmp; p-shell wiring moves ρ
toward it. A clean c-free miss is a shape (or A^{1/3}) defect, not a c defect.

**E6 — derive c.** A circuit Green's function is a pure number; MeV needs α·ħc/ℓ. So c = ℓ/λ̄_π must
be a pure number fixed by the framework. Candidates on record, listed now and not extended later:
c = 1 (main); c³ = 3/2 (#10962 arm); d_Bor-based c (#10871, d_Bor = 8 G_q ħc/m_p); the
resistance-distance length (needs a ruled graph and a ruled unit conductance length).
Predict: none is forced by a derivation; c stays a selection.

## Rules

No fitting. AME/ENSDF values are comparisons only and enter no formula. mpmath throughout.
Negatives are results. Nothing is wired; no content block changes.

## Addendum E7 (2026-12-03, written before E7 was computed)

Extension chosen while the owner's card was open (recommended option): the c-free test on every
mirror pair of #10871 (A = 7, 11, 13, 15, 23, 27, 39), ρ(A) = ΔE_C(A) / ΔE_C(³H→³He), against
ρ_cmp(A) = (AME mirror binding split at A) / (split at 3), comparison only.

Not blind: #10871's witness already publishes its lattice mirror chain in absolute MeV at one
d, so the lattice ratios follow from numbers on main. The shape-factor ratios (main, all-ball,
p-shell for A ≤ 15) have not been computed for these pairs.

Predictions: (P1) the lattice circuit has a smaller median |ρ/ρ_cmp − 1| than main's shape
factor; (P2) main's ratios are all below comparison (main is high at A = 3 because of the q-Hankel
f, which does not apply above A = 4); (P3) the p-shell rows sit between main and the lattice.

## Addendum E8 (2026-12-03, written before E8 was computed): a pressure-defined radius

Owner: "we need a notion of a radius that is not necessarily tied to a metric or volume … look at
the new quantum pressure and can we state c in terms of that?" Source: `prop:discrete-quantum-pressure`
(#10906, merged): Q_A = −(Δa)_A / a_A, which its own text reads as "the conductance to ground that
makes a satisfy Kirchhoff's law at A". That is the ground conductance E3 found missing.

Graph: the A-site FCC cluster of #10871 (shell ordering), unit conductance on lattice bonds, the
missing lattice neighbours grounded (Dirichlet). Only adjacency is used: no metric, no volume.

* **V1 spectral radius.** Ground amplitude a₀ of the Dirichlet Laplacian L_D. By Bohm balance
  (`qp_eq_of_stationary`, U = 0) its pressure is constant, Q = λ₀(A). Define R_Q(A) = 1/√λ₀(A)
  (bond units) and use it in place of A^{1/3}: ρ_V1 = [Δ(Z(Z−1)f)(A) / Δ(Z(Z−1)f)(3)] ·
  R_Q(3)/R_Q(A), with f as on main and, separately, the ball at every A.
* **V2 pressure-grounded circuit.** Coulomb kernel G = L_D⁻¹ (the cluster grounded where the
  pressure puts its ground conductance), Thomson placement as in #10871, ρ_V2 = ratio of
  mirror pair energies.

Predictions: (Q1) neither yields c: λ₀ is in units of 1/(bond length)², so c reappears as the bond
length; only c-free ratios come out. (Q2) V1: on these small clusters R_Q grows more slowly than
A^{1/3}, so ρ_V1 overshoots the comparison. (Q3) V2: surface grounding screens the kernel, so ρ_V2
undershoots the comparison. Both are reported against the same AME comparisons as E5/E7
(¹⁴C/³H and the 7 mirror pairs). No candidate absolute c is adopted.

## Addendum E9 (2026-12-03, written before E9 was computed): can the lattice spacing d be derived, and is Thomson placement forced?

Owner picked "Try to derive the lattice spacing d" and "both" (the all-pairs test E7 was already done).

**T1, placement.** The strong sector is isospin-blind (#10965). For a nucleus in an isospin
eigenstate with a site-symmetric spatial part, the pair-charge expectation is the same for every
site pair, ⟨Q_iQ_j⟩ = Z(Z−1)/(A(A−1)). So the isospin-symmetric reading of the lattice circuit is
the **uniform average** E_unif = Z(Z−1)/(A(A−1)) · Σ_{i<j} K_ij, not the Thomson minimum. Thomson
is forced only if the charge configuration is classical (a definite placement). Compute ρ(A) under
the uniform average with the Watson kernel, against the same comparisons as E7 (7 mirror pairs) and
¹⁴C/³H. Prediction: (T1a) Thomson is not forced by anything on record; (T1b) the uniform average
falls with A like the ball (its median |ρ/ρ_cmp − 1| is closer to the ball's 11.6 % than to the
Thomson 4.4 %).

**T2, spacing.** The c-free ratios need no d; d only sets the absolute MeV. Report the d each
lattice row needs to land ³H (a comparison-only number, not adopted) and compare it with a fixed
list of framework lengths: λ̄_π = ħc/m_π; d_Bor = 8 G_q ħc/m_p (#10871); √2·d_Bor (#10871's
Cook–Dallacasa sublattice); d_Bor·q₀² (#10871 with its postulated factor, already known post hoc).
Also check the provenance of d_Bor: whether the factor 8 G_q and the choice of m_p are derived or
selected. Prediction: (T2) none is forced; d stays a selection.

**T3, pressure.** E8 gives the radius in bond units, so it cannot supply d (Q1). No new number.

## Addendum E10 (2026-12-03, written before E10 was computed): pressure radius with the p-shell shape and c = q₀²

Coordinator request: re-run E8 with the shape now wired in PR #11007 (q-Hankel for A ≤ 4, p-shell
f(Z) for 5 ≤ A ≤ 16 and Z ≤ 8, ball otherwise) and with c = q₀², the Conditional row of #11007.
Already known, so not predictions: with A^{1/3} and c = q₀² the absolute error runs from about
+0.8 % at ³H to about −24 % at ³⁹K (light-nuclei thread).

Absolute ΔE_C needs a length. With R_Q in bond units, the radius in place of λ̄_π·A^{1/3} needs an
anchor, and the anchor is a choice. Two, fixed now:

* **N3** (anchor at A = 3): r(A) = c·λ̄_π·3^{1/3}·R_Q(A)/R_Q(3). Equal to #11007 at ³H by construction.
* **N1** (anchor at one site): r(A) = c·λ̄_π·R_Q(A)/R_Q(1), R_Q(1) = 1/√12. Equal to A^{1/3} at A = 1,
  as the volume law is.

Comparison: AME mirror binding split for the 7 mirror pairs and ³H; ¹⁴C/¹⁴N(T=1) Coulomb
displacement. Predictions:
(R1) N3: ³H unchanged; every heavier pair within ±12 % and no monotone trend with A (the drift of
#11007 is removed).
(R2) N1: every pair overshoots, ³H by more than +25 %, because R_Q(3)/R_Q(1) = 1.095 is well below
3^{1/3} = 1.442. So c = q₀² does not survive the one-site anchor.
(R3) Neither anchor is derived; c stays a selection (q₀² was itself post hoc, #10932).

**NL** (added before computing, at the light-nuclei thread's request): r(A) = ℓ·R_Q(A) in place of
c·λ̄_π·A^{1/3}, with ℓ = q₀²·λ̄_π (its CellFibreSteps reading) and R_Q in bond units. That thread's
own expectations, recorded as sent: ³H within 15 %; flat A-trend; possibly an overall constant of
order 1 (lowest-mode radius against rms radius). Mine, from the E8 numbers (R_Q(3) = 0.316 bond):
(R4) NL overshoots ³H by a factor of about 4.6, since ℓ·R_Q(3) ≈ 0.55 fm against λ̄_π·q₀²·3^{1/3}
≈ 2.51 fm; the trend is the same as N3 because N3 and NL differ by one constant.

## Addendum E11 (2026-12-03, written before E11 was computed): electric graph + representation block

Owner: "how derive? go back to electric graph + braid algebra operator / repn blocks viewpoint".
Aim: remove the three non-graph inputs of E10 (the anchor, the shape f, the A^{1/3}/R_Q radius law),
leaving only the bond length d.

**H1, the anchor from the graph Laplacian.** The FCC graph Laplacian is −2d²∇² in the continuum
(Σ over the 12 neighbours of (e·∇)², e = nearest-neighbour vector of length d). A Dirichlet ball
of radius R has λ₀ = 2d²π²/R², so R(A) = π√2·d·R_Q(A). This fixes the order-one constant that E10
left open (NL missed by ≈ 4.6), and it is not a fit: it is the Weyl/continuum limit of the same
operator. **Not blind**: E10's NL column already gives ³H/(π√2) ≈ +3.4 % at d = q₀²λ̄_π. Score
H1 with #11007's shapes at d = λ̄_π and d = q₀²λ̄_π.

**H2, Hartree on the graph (no ball, no f, no A^{1/3}).** The charge sits on the cluster with
density ρ_i = a₀(i)²/Σa₀², the ground mode of the grounded Laplacian L_D (the constant-pressure
mode). The pair kernel is the lattice circuit grounded at infinity, K = 2π·I_FCC (Watson, #10871),
in physical units αħc·√2/d·K. The representation block fixes the charge correlator: for an
isospin eigenstate in the site-symmetric orbital (E9, #10965), the expected pair charge on sites
(i, j), i ≠ j, is Z(Z−1)·ρ_iρ_j. So E_C(Z, A) = αħc·(√2/d)·(Z(Z−1)/2)·Σ_{i≠j} ρ_iρ_j K_ij.
Self-site terms are dropped (one nucleon per site), and exchange is not included.
Predictions: (H2a) c-free ratios ρ(A)/ρ_cmp have no monotone A trend and a median within 12 % over
the 7 mirror pairs; (H2b) the ³H absolute at d = q₀²λ̄_π is within 20 %; (H2c) d is not derived.

## Addendum E12 (2026-12-03, written before E12 was computed): Pauli filling of the graph modes

E11's H2 put all Z protons in the ground mode a₀ and failed (c-free ratios 1.57 → 1.95). The
cause is that this ignores Pauli. E12 instead fills the modes a_k of the same L_D (same cluster,
same grounding) from the bottom, two spins per mode. A degenerate level that is only partly
filled is filled evenly across the level, the graph analogue of a closed-shell average. Mode
amplitudes are real.

Charge: per-site occupation n(i) = Σ_k n_k a_k(i)². The pair density of the Slater determinant,
with exchange, is P(i,j) = n(i)n(j) − Σ_σ (Σ_{k∈σ} a_k(i)a_k(j))², taken for i ≠ j. With fractional
filling the exchange term uses n_k^σ weights. E_C = αħc·(√2/d)·½·Σ_{i≠j} P(i,j)·K_ij, K the Watson
lattice kernel. A direct-only variant (no exchange) is also reported.

Not blind: ³He has Z = 2 in the ground mode with opposite spins, the same as H2, so the ³H rows
equal E11 H2 (−26 % at d = q₀²λ̄_π, −9 % at d = λ̄_π). Predictions: (P12a) c-free ratios over the
7 mirror pairs have a smaller median deviation than H2's 72 %, and the rise with A is weaker;
(P12b) the median is still above 10 %, because ³H is low against the others; (P12c) d not derived.

## Addendum E13 (2026-12-03, before computing): capacitance kernel on the cluster

Owner prompt: the radius is not A^(1/3) because not every bond is at full stiffness; maybe the
cluster's resistance / capacitance sets it. Parameter-free version tested here:

* Density: E12's Pauli-filled modes of the grounded cluster Laplacian L_D (HF and direct), unchanged.
* Kernel: replace the infinite-lattice Watson kernel by the cluster's own grounded Green function,
  K_C(i,j) = 8π·(L_D⁻¹)_ij. The 8π is fixed by the infinite-lattice limit, kern = 2π·I_FCC = 8π·G∞
  with G∞ = (12 − Adj)⁻¹ (checked numerically at v = 0 below). This is the capacitance matrix of the
  cluster against a grounded surround: every missing neighbour is a bond to ground, so surface bonds
  are "slack" (they leak charge to ground) and interior bonds carry the full field. No new number.
* The "added energy changes the radius" reading is E12 itself (higher modes filled spread the charge).

Predictions (c-free ratios against ³H, same 7 pairs as E12):
* P13a: grounding screens ³H (all surface) most, so every c-free ratio is higher than in E12.
* P13b: direct-variant median below E12's 17 %.
* P13c: HF median above E12's 55 %.
* P13d: absolute ³H error at d = q₀²λ̄_π more negative than E12's −26 %.

## Addendum E14 (2026-12-03, before computing): braid-eigenvalue bond stiffness (discrete step)

Owner prompt: "see what braid operators on graph do ... should be able to see discrete step".
Each bond carries the braid generator σ, with eigenvalues q (symmetric channel) and −q⁻¹
(antisymmetric channel). Reading tested (an assumption, stated up front): the bond's stiffness is
|eigenvalue|², so q₀² in the isospin-symmetric (T = 1) pair channel and q₀⁻² in T = 0. That is a
discrete two-level step, with no continuous parameter.

* Channel weights come from isospin counting only: for A nucleons in total isospin T, the mean
  T = 1 projector over pairs is p₁ = [3·C(A,2) + 2T(T+1) − 3A/2] / (4·C(A,2)), with T = |N − Z|/2
  (ground-state isospin). Mirror partners share A and T, so p₁ is the same for both.
* Mean stiffness w̄(A) = q₀²·p₁ + q₀⁻²·(1 − p₁). A uniform bond stiffness w scales L_D by w,
  so λ₀ ∝ w and, through the H1 anchor, R ∝ 1/√w. The Coulomb energy is then multiplied by √w̄(A)
  on top of E12 (HF and direct).
* Predictions:
  - P14a: p₁ rises from 1/2 at A = 2 toward 3/4 at large A, so √w̄ rises with A. That makes the
    E12 HF ratios (already > 1) worse, and moves the direct ratios (0.80–0.90) up toward 1.
  - P14b: the direct median falls below E12's 17 %.
  - P14c: no absolute length follows; d is still not derived.

## Addendum E15 (2026-12-03, before computing): work the BallMatching conjecture (#11013)

Owner: "work BallMatching". As stated in #11013 the class is a definition, not a conjecture:
its fields d, λ₀, R_b are free reals tied only by λ₀ = 2d²(π/R_b)², so an instance exists for
every λ₀ > 0 (take R_b := π√2·d/√λ₀). The content a real conjecture must add is that R_b is a
geometric radius of the site set. Test here, on the FCC shell-ordered clusters A = 2..120:

* R_b(A) := π√2·d·R_Q(A) from the lowest mode of L_D (as in E11), in units of d.
* R_V(A) := volume-equivalent radius of A FCC cells, R_V³ = 3A·(d³/√2)/(4π) (cell volume d³/√2).
* Predictions:
  - BM1: R_b/R_V → 1 as A grows (Weyl/continuum limit), from above.
  - BM2: R_b − R_V tends to a constant δ of order one bond (the grounding sits one bond
    outside the last site: Dirichlet extrapolation length). If both hold, the conjecture becomes
    "R_b = R_V + δ·d + o(1)", i.e. the A^{1/3} law plus a derived surface shift.
  - BM3: at A ≤ 16 the ratio is far from 1, which is where E11 lost to main on the p-shell.
No measured value enters.
