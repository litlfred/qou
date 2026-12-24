# Dictionary of nuclear operators: edge changes, foldings and transfer-matrix signatures

Date: 2026-12-03. Issue #10955. Preregistration:
`computations/probes/nuclear_operator_dictionary/PREREGISTRATION.md` (own commit `f8594d8ab`,
before the probe). Probe: `nuclear_operator_dictionary_probe.py` → witness
`nuclear-operator-dictionary.witness.json`, exact in `ℚ(q)` (sympy), 23/23 checks.
Lean: `QOU/Nuclear/TransferMatrixEdgeSignature.lean` (generic commutative ring, `q` a unit).
No measured value enters. Nothing is fitted. No content block, ACCURACY row or production
code is changed.

## 0. Reading of the request

The owner asked (1) for a dictionary from each standard nuclear operator to a QOU
counterpart, expected to be a folding or an edge change on the electrical network, and
(2) what a folding and its cousins do to a set of Tower observables, and whether that can be
read off the transfer matrices. Reading used (overrule if wrong):

* **Edge changes** act on one crossing of a word `w = a σ_i b`. A crossing is one edge of the
  checkerboard network (`def:electrical-network`, `prop:electrical-collision-rewrite-bridge`):
  C1 relabel `σ → σ⁻¹`; C2 half relabel `σ → (σ + σ⁻¹)/2`; C3 delete (smoothing) `σ → 1`;
  C4 parallel edge `σ → σ²`; C5 cup–cap `σ → e = q − σ`; C6 star–triangle (R3);
  C7 Kron reduction of the last strand.
* **Tower observables** at level `n = 3`: block characters `χ_[3], χ_[2,1], χ_[1³]` and the
  convention-D Markov trace `tr_M = Σ_λ y_λ χ_λ`.
* **Transfer matrices**: the 2×2 per-generator matrices `T(c,d)` of the appendix, and the block
  matrices of `H₃(q)`.

## 1. What the transfer matrices can see (all preregistered expectations held)

| # | result | evidence |
|---|---|---|
| E1 | `T(c,d) = c·T_pp + d·I`. The nuclear alphabet `T_pp, T_mix, T_nn` has `c = 1`, `d = 0, −h/2, −h`. All commute and share eigenvectors `(q,1)`, `(1,−q)`, eigenvalues `c·q + d`, `d − c q⁻¹`: pp `(q, −q⁻¹)`, mix `(±[2]_q/2)`, nn `(q⁻¹, −q)`. `T_nn = T_pp⁻¹` | Lean `T_eq_smul`, `T_comm`, `T_mulVec_plus/minus`, `T_nn_mul_T_pp`; probe E1 |
| E2 | A change of crossing type is `δd · I`. Its only signature is an equal shift of both eigenvalues. **No eigenvector ever moves.** The eigenvalues are the two one-dimensional `H₂` characters of `c σ + d` | Lean `typeChange_eq_smul_one`; probe E2 |
| E3 | The 2×2 data cannot represent anything on two adjacent generators. The photon vertex `σ₀σ₁⁻¹` is outside `span{1, σ_i}` for both `i`. Words with the same per-generator data but different interleaving, `(σ₀σ₁⁻¹)³` and `σ₀³σ₁⁻³`, differ **only in the `[2,1]` block** (by `(2q⁸ − q⁶ + q⁴ − q² + 2)/q⁴`) | probe E3 |
| E4 | `H₃` block signatures: C1 gives `Δχ_λ = ∓h·χ_λ(a b)` on every block (skein); C2 is exactly half of C1; C6 is zero on every block; the full twist `(σ₀σ₁)³` acts by `q⁶, 1, q⁻⁶` | probe E4 |
| E5 | Under convention D, `y = ((q⁴+1)/(q²+1)², q²/(q²+1)², 0)`, so `y_[1³] = 0`: a signature living only in `[1³]` is invisible to `tr_M`. C5 (`e = q − σ`) is `0` on `[3]`, `[2]_q` on `[1³]`; `tr_M(e) = 1/[2]_q` | probe E5 |
| E6 | C7 preserves `tr_M` on all six basis words (`y_λ` fixed from three) | probe E6 |

So the answer to "can we see these from the transfer matrices" is **partly**:

* Single-crossing edge changes (C1–C5) are seen exactly, but only as eigenvalue shifts of the
  2×2 matrix, never as eigenvector shifts. The 2×2 matrices are the regular representation of
  `H₂(q)`, which is commutative.
* Anything that depends on the order of crossings on different generators lives in the
  two-dimensional block `[2,1]` of `H₃(q)` (and its higher analogues). The 2×2 matrices are
  blind to it. It is exactly the block that convention D keeps (`y_[2,1] > 0`), so `tr_M` sees it.
* The fold candidate C5 is the one non-invertible single-crossing change: in 2×2 terms it is
  `T(−1, q)`, a rank-one projection onto the antisymmetric eigenvector `(1, −q)`.

Full symbolic signatures of C1–C5 on three corpus words (proton core `(σ₀σ₁⁻¹)³`, electron
`σ₀σ₁σ₀`, trefoil `σ₀³`) are in the witness.

## 2. A structural fact not in the preregistration: isospin operators are Tower-invisible

Checked in the probe (section E) at `n = 3`: with the Jimbo R-matrix (`A` in the probe, basis
`uu, ud, du, dd`), `Ř₀, Ř₁` commute with the coproduct operators `Δ²(E)`, `Δ²(F)`, `K` of
PR #10944, and `Ř` satisfies the Hecke relation. This is quantum Schur–Weyl duality
[jimbo1986], which holds at every `n`. Consequence: **every `U_q(sl₂)` isospin operator
(`T₊, T₋, T_z`, charge, the one-body d→u flip) acts inside the multiplicity space of each
Hecke block and changes no Tower observable.** A Tower observable sees isospin only through
the block label `λ = (m,k)`, that is through `T = (m−k)/2`.

This exposes two flavour models in the corpus that disagree:

* **(a) Jimbo model.** Flavour is the `U_q(sl₂)` weight, every crossing is `Ř`. Charge symmetric
  by construction: the mirror difference `T_z → −T_z` is invisible to every Tower observable.
  ΔB(mirror) must then come from Cartan-side operators only (Coulomb, and a CSB operator that
  is not yet defined).
* **(b) Transfer-matrix alphabet** (`tm-knot-pairs`): the crossing *type* depends on the labels
  (pp ↦ `σ`, nn ↦ `σ⁻¹`, mix ↦ `(σ+σ⁻¹)/2`). This breaks equivariance. A d→u flip is then a
  set of edge relabels C2, one per crossing of the flipped strand, each with Tower signature
  `−(h/2)·(that crossing smoothed)`. This model has charge-symmetry breaking of order `h` per
  crossing built in.

Which model governs nuclear binding is an owner decision. It decides whether the
binding-difference gap needs a new CSB operator (model a) or already has one, to be scored
(model b).

## 3. The dictionary

Status words: **derived** (proved or exact on record), **conjecture** (stated, open, or
conditional on a named class), **not defined** (no QOU counterpart on record). "Graph move"
names the edge change or folding; "Tower / TM signature" says what it does to the
observables above.

| standard operator | QOU counterpart | graph move | Tower / TM signature | status | Lean |
|---|---|---|---|---|---|
| number operators `Z, N` | count of `u`-type / `d`-type nucleon labels (Cartan weight) | vertex label count | invisible (Schur–Weyl), except via `n = 3A` | derived (definition) | — |
| charge `Q = Σ e_i`, `e_i = 1/6 + τ₃⁽ⁱ⁾/2` | Cartan element on strands | charge-weighted vertices / edges | invisible to Tower; enters only via Coulomb | derived (definition, #10951) | — |
| isospin raising / lowering `T±`; one-body d→u flip | `Δ²(E)`, `Δ²(F)` on `V^{⊗3}` (#10944) | relabel one vertex | (a) invisible; (b) one C2 per crossing of the strand, TM `δd = h/2`, Tower `−(h/2)·smoothed word` | derived (#10944 `M_F = 1`, open PR) | `LeptonVertexFermiOneBody` (#10944); this PR |
| `T_z` | `K` (Cartan) | vertex label | invisible (Schur–Weyl) | derived | — |
| isospin Casimir `T²` | full twist / Murphy product `Φ_n`, block scalar `q^{2c(λ)}`, coefficient 2 on `T(T+1)` | framing twist on every strand (no edge change) | block scalar: `q⁶, 1, q⁻⁶` at `n = 3`; 2×2: not representable (central in `H_n`, not local) | block scalar derived (#9660); that the nuclear word contains it (G5) conjecture | `IsospinCasimirTwist` |
| Fermi `τ±` (vector current) | `Δ²(E)` summed over strands | as `T±` | `M_F = 1` for every doublet, every `q` | derived (#10944) | #10944 |
| Gamow–Teller `στ` | factorised strands: no axial current (`λ ≡ 0`); `U_q(gl₄)` strands: `h·P_spin`, `λ_q = 1` | not defined as an edge change | — | quark level derived (`GamowTellerSpin`); nucleon `g_A` conjecture (q-CG state #10904, class `SharedSpinIsospinElement`, no instance) | `GamowTellerSpin`, `ChargedCurrentW` |
| magnetic moment `M = Σ e_i σ_z⁽ⁱ⁾` | constituent definition on the q-CG state (#10951) | not defined | — | definition on record; rank-1 q-tensor and shared `G` conjecture; joint fit with `g_A` negative (5.2 %) | #10951 |
| spin `S`, `S²` | `Δ(H)` on spin factor; crossings conserve total spin | — | exact eigenvalue `S = 1` on the nucleon state | derived | `GamowTellerSpin` Part A |
| pn exchange `P_τ` | the crossing `Ř` itself (eigenvalues `q`, `−q⁻¹`; `P_τ` at `q = 1`) | the edge itself; sign relabel = C1 | TM eigenvalues = local `H₂` characters | derived (Jimbo; checked `n = 3`) | — |
| Majorana (space) and Bartlett (spin) exchange | none | not defined | — | not defined | — |
| tensor `S₁₂` | none as an edge change. Proved: `S₁₂` acts as `0` on the spin singlet, so it cannot unbind pp/nn | would need a direction label `n̂` on edges | — | not defined (negative on record) | `TensorCouplingCannotUnbindSinglet` |
| spin–orbit `L·S` | shell-transition-knot reading (magic numbers) | not defined | — | conjecture (conditional on the Borromean quark hypothesis) | `shell-transition-knot.lean` |
| pairing `A†A` (seniority) | Racah quasispin algebra built explicitly | not defined as an edge change | — | derived (algebra) | `AlphaSeniorityPreformation` |
| Coulomb `Σ e_i e_j / r_ij` | charge-pair sum (word-independent); q-Hankel shape A ≤ 4; charge-weighted conductances | reweight edges by `e_i e_j` | Tower-invisible charges times a shape factor | shape derived A ≤ 4; radius `c = 1` selected; A ≥ 5 imported ball; `α` conditional on the Witten-κ Gram `sorry` (#10932) | partial |
| charge-symmetry breaking (strong) | none | — | — | **not defined** (`hcs` is a hypothesis; Type-B kernel negative, #10923) | — |
| kinetic term / quantum pressure | graph Laplacian; `Q_A = −(Δa)_A / a_A` | the network itself | additive on products; unchanged by star–mesh | derived (#10906, open PR) | `DiscreteQuantumPressure` (#10906) |
| effective interaction (integrate out a nucleon) | Kron / star–mesh reduction = conditional expectation `E_n`; one Kron rung = one Tower step | C7 | preserves `tr_M` (E6) and terminal response | derived (algebra); the nuclear reading is interpretive | `NonabelianKron`, `qp_starMesh` (#10906) |
| cluster formation (identify nucleons) | folding / pleat `π` | identify vertices | Rayleigh: `R_eff` decreases, `C_eff` increases; Hecke candidate C5 `e_i` (rank-one projection, kills `[3]`) | network side derived; `fold ↔ e_i` conjecture | `high-energy-impact-folding-rebound.lean` |
| β step `n → p` | Δ_β = `(h/2)·I` per crossing (model b) or `Δ²(E)` (model a) | C2 on each crossing of the strand | see §2 | derived in each model; which model is an owner decision | `beta-decay-transfer-matrix.lean`; this PR |

## 4. What the missing entries would unlock for the binding-difference gap

Ranked by the plan in #10932 (`docs/audits/2026-12-03-nuclear-qbeta-binding-pieces.md` §4):

1. **Flavour-model decision (a) vs (b)** (§2). Needs no new mathematics. Under (b) the
   mirror difference has a derived strong part, `−(h/2) Σ` (smoothed words over the crossings
   of the flipped strand). It can be computed on the canonical nuclear word and scored against
   ³H/³He. Under (a) the strong part is exactly zero, and the gap must close with Coulomb plus
   a new operator.
2. **CSB operator** (model a only). The ³H mirror split has no strong source. Any candidate
   must break `U_q(sl₂)` equivariance, because otherwise §2 makes it invisible.
3. **T² in the nuclear word (G5).** Turns the proved block scalar into the ¹⁴C isospin
   coefficient (×14.8 leverage on `Q` in #10932).
4. **Direction labels on edges.** Tensor and spin–orbit need a vector label per edge, which the
   network does not carry. The tensor route is already excluded for pp/nn by
   `TensorCouplingCannotUnbindSinglet`, so this is low priority for ΔB.
5. **Majorana / Bartlett exchange.** Needs spatial and spin strand factors in the Hecke action.
   No route on record.

## 5. Coordination

The per-edge braid-algebra binding computation is another thread's. This PR computes no
binding value. It only states which Tower observables each edge change can move. The model
(b) mirror formula in §4.1 is offered to that thread rather than evaluated here.

## 6. Scope

Scope (a): signatures computed at `n = 3` only. The Schur–Weyl statement is checked at `n = 3`
and cited for general `n`. The identification of the fold with `e_i` and every nuclear
reading in the dictionary are interpretations, not derivations, except where the status
column says derived.

## 7. Full enumeration of the blocks of $H_3(q)$ (added on request)

Sections 1–3 used all three blocks but reported only characters, and only for edge
changes. This section writes every block and every dictionary operator as an explicit
matrix or as zero. Probe:
[`h3_block_enumeration.py`](../../computations/probes/nuclear_operator_dictionary/h3_block_enumeration.py),
31/31 exact checks, witness `h3-block-enumeration.witness.json`. Lean:
[`QOU/Nuclear/H3TwoOneBlock.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/H3TwoOneBlock.lean),
lean-direct exit 0, no `sorry`.

### 7.1 The blocks and the two sides of Schur–Weyl

| block $\lambda$ | $\dim S_\lambda$ | $\sigma_0$ | $\sigma_1$ | $y_\lambda$ (conv. D) | $W_\lambda$ (isospin) |
|---|---|---|---|---|---|
| $[3]$ | 1 | $q$ | $q$ | $\frac{q^4+1}{(q^2+1)^2}=\frac{[4]}{[2]^3}$ | spin 3/2, dim 4 |
| $[2,1]$ | 2 | $\begin{pmatrix}q&0\\0&-q^{-1}\end{pmatrix}$ | $\begin{pmatrix}\frac{-1}{q(q^2+1)}&\frac{q^4+q^2+1}{(q^2+1)^2}\\1&\frac{q^3}{q^2+1}\end{pmatrix}$ | $\frac{q^2}{(q^2+1)^2}=\frac{[2]}{[2]^3}$ | spin 1/2, dim 2 |
| $[1^3]$ | 1 | $-q^{-1}$ | $-q^{-1}$ | $0$ | none, dim 0 |

Algebra count: $6 = 1 + 4 + 1$. The six words $T_w$ map onto the block algebra with
determinant $-(q^2+1)(q^4+q^2+1)^3/q^{7} \neq 0$, so
every operator of $H_3(q)$ is a unique combination of them. Space count on
$V^{\otimes 3}$: $8 = 1\cdot 4 + 2\cdot 2 + 1\cdot 0$.

New exact fact: $y_\lambda = \dim_q W_\lambda/[2]^3$ for all three blocks, and
$\mathrm{tr}_D(x) = \mathrm{Tr}(K^{-1}\rho(x))/[2]^3$ on $V^{\otimes 3}$ with the Jimbo
$R$-matrix. Convention D is the normalised quantum trace, and $y_{[1^3]}=0$ because
$W_{[1^3]}=0$. Also: $e_0e_1e_0-e_0$ is nonzero only on $[1^3]$, so D is the
Temperley–Lieb quotient.

**Two kinds of operator.** Hecke operators act on the $S_\lambda$ factor (dims 1, 2, 1).
Isospin operators act on the $W_\lambda$ factor (dims 4, 2, 0). They commute
(checked: $\Delta^3(E),\Delta^3(F),K^{\otimes 3}$ commute with $R_1, R_2$, coproduct
$E\otimes K + 1\otimes E$). The Tower observable $\mathrm{tr}_D$ is a trace over both
factors, so on an isospin operator it sees only the block label.

### 7.2 Hecke-side operators, block by block

| operator | $[3]$ | $[2,1]$ | $[1^3]$ | $\mathrm{tr}_D$ |
|---|---|---|---|---|
| $1$ | 1 | $I_2$ | 1 | 1 |
| $\sigma_0$ (q-exchange $P_{12}$) | $q$ | $\mathrm{diag}(q,-q^{-1})$ | $-q^{-1}$ | $z=\frac{q^3}{q^2+1}$ |
| $\sigma_1$ ($P_{23}$) | $q$ | table 7.1 | $-q^{-1}$ | $z$ |
| $\sigma_i^{-1}$ | $q^{-1}$ | $\sigma_i - h$ | $-q$ | $\frac{1}{q(q^2+1)}$ |
| $\sigma_0\sigma_1$, $\sigma_1\sigma_0$ | $q^2$ | order 3, eigenvalues $e^{\pm 2\pi i/3}$ | $q^{-2}$ | $z^2$ |
| $w_0=\sigma_0\sigma_1\sigma_0$ | $q^3$ | order 2, eigenvalues $\pm1$ | $-q^{-3}$ | $\frac{q^3(q^4+1)}{(q^2+1)^2}$ |
| $e_i=q-\sigma_i$ (cup–cap, fold) | 0 | rank 1 | $[2]$ | $1/[2]$ |
| JM $L_2=\sigma_0^2$ | $q^2$ | $\mathrm{diag}(q^2,q^{-2})$ | $q^{-2}$ | $\frac{q^4+1}{q^2+1}$ |
| JM $L_3=\sigma_1\sigma_0^2\sigma_1$ | $q^4$ | $\mathrm{diag}(q^{-2},q^{2})$ | $q^{-4}$ | $\frac{(q^4+1)^2}{(q^2+1)^2}$ |
| full twist $w_0^2$ | $q^6$ | $I_2$ | $q^{-6}$ | central |
| photon vertex $\sigma_0\sigma_1^{-1}$ | 1 | not scalar | 1 | $\frac{q^2}{(q^2+1)^2}$ |
| photon $1+\varphi_0\sigma_0+\varphi_1\sigma_1+\varphi_{01}\sigma_0\sigma_1^{-1}$ | $1+q(\varphi_0+\varphi_1)+\varphi_{01}$ | in witness | $1-(\varphi_0+\varphi_1)/q+\varphi_{01}$ | in witness |
| proton core $V^3$ | 1 | not scalar (in witness) | 1 | in witness |
| central idempotents $P_\lambda$ | explicit in $T_w$ (witness) | | | $y_\lambda\dim S_\lambda$ |
| isospin Casimir $T^2$ | $15/4$ | $3/4\,I_2$ | 0 (no $W$) | central: $\tfrac{15}{4}P_{[3]}+\tfrac34 P_{[2,1]}$ |

Lean (exact, any field with $q\neq0$, $q^2+1\neq0$): Hecke relations, braid relation,
$(\sigma_0\sigma_1)^3=1$ and $w_0^2=1$ on $[2,1]$, and $y_{[2,1]}=[2]/[2]^3$,
$y_{[3]}=[4]/[2]^3$.

### 7.3 Isospin-side operators, block by block

| operator | $[3]$, on $W_{3/2}$ (4×4) | $[2,1]$, on $W_{1/2}$ (2×2) | $[1^3]$ |
|---|---|---|---|
| $T_z$ | $\mathrm{diag}(\tfrac32,\tfrac12,-\tfrac12,-\tfrac32)$ | $\mathrm{diag}(\tfrac12,-\tfrac12)$ | 0 |
| $T_+$ (Fermi $+$) | $q$-raising, entries $[k][4-k]$ | $\begin{pmatrix}0&1\\0&0\end{pmatrix}$ | 0 |
| $T_-$ (Fermi $-$) | lowering | $\begin{pmatrix}0&0\\1&0\end{pmatrix}$ | 0 |
| charge $Q=\tfrac12+T_z$ | $\mathrm{diag}(2,1,0,-1)$ | $\mathrm{diag}(1,0)$: p, n | 0 |
| Coulomb pair sum $C=(Q^2-\sum e_i^2)/2$ | diagonal in $T_z$ | $\mathrm{diag}(0,-\tfrac13)$ | 0 |

Each acts as $1\otimes X$ on $S_\lambda\otimes W_\lambda$ and commutes with every Hecke
operator. Checked: $[E,F]=(K-K^{-1})/(q-q^{-1})$ on both $W$'s, and the nucleon values
$Q=1, C=0$ (p), $Q=0, C=-1/3$ (n), independent of the braid word.

### 7.4 No entry in this model

Gamow–Teller, magnetic moment, spin and $S^2$, tensor $S_{12}$, spin–orbit, Majorana and
Bartlett exchange: all need a spin or space factor, and $V^{\otimes 3}$ here is flavour
only. Pairing needs more strands or an orbital label. Charge-symmetry breaking is absent
in the Jimbo model and present at order $h$ per crossing in the transfer-matrix alphabet;
which model governs is the open owner choice in §2.

## 8. Both flavour models, computed side by side (owner choice 2026-12-03 14:00Z)

The owner chose "keep both, compute both". Preregistered as E7–E10 (addendum in
`PREREGISTRATION.md`, committed before the probe). Probe:
[`two_flavour_models.py`](../../computations/probes/nuclear_operator_dictionary/two_flavour_models.py),
13/13 exact, witness `two-flavour-models.witness.json`. All four expectations held. One
check first failed because of a bug in the checker: it compared an unsimplified string
to $h$. The value, $(q^2-1)/q = h$, was what E10 predicted. The fix is in the same commit.

| | (a) Jimbo | (b) label-dependent alphabet $\sigma + d(\text{labels})$ |
|---|---|---|
| Hecke relation | holds | pp only: the nn crossing acts as $T_{pp}^{-1}$ (eigenvalue $1/q$); pn/np eigenvalues are $\pm[2]/2$ |
| braid relation on $V^{\otimes 3}$ | holds | **fails**: not a representation of $B_3$, so word values depend on the spelling |
| Schur–Weyl blocks (§7) | apply | do not apply |
| commutes with isospin $\Delta(E)$ | yes | no |
| one crossing, $\chi_{pp}-\chi_{nn}$ (the hcs hypothesis) | $0$ exactly | $h = q - q^{-1}$ |
| 3 strands, ppn − pnn sector trace | $0$ for every word tested | nonzero for the photon vertex, proton core, electron and trefoil; zero for $\sigma_0\sigma_1$ |

Reading:
- Under (a), charge symmetry is exact. The $K^{-1}$-weighted quantum trace still shows a
  mirror difference. That difference is exactly the plain sector trace times
  $(q^{-1}-q)$ (weight $q^{-2T_z}$), so it comes from the trace normalisation, not from the
  dynamics.
- Under (b), charge-symmetry breaking is order $h$ per crossing. It is a genuine source of
  ΔB for mirror nuclei. But (b) is not a braid representation, so a number it gives
  depends on which word spells the braid. Before it can enter a binding row, a canonical
  spelling rule is needed, or a proof that the chosen observable does not depend on the
  spelling.

Both models stay in the dictionary. The CSB entry of §3/§7.4 is now: **(a) zero, exact;
(b) $h$ per crossing, spelling-dependent.** Exact values are in the witness.

## 9. Spelling invariance (owner request 2026-12-03 14:02Z)

Request: "Try for invariance of the spelling." Preregistration addendum E11–E14 (commit
aef233e13). Disclosed in it: one exploratory solve of the braid relation was run before the
addendum. Probe: [`spelling_invariance.py`](../../computations/probes/nuclear_operator_dictionary/spelling_invariance.py),
15/16 exact, witness `spelling-invariance.witness.json`.

**Ansatz.** A crossing keeps label sectors. pp and nn are scalars $a, d$. The pn/np block is
$\begin{pmatrix}e&b\\c&f\end{pmatrix}$, and $bc\neq0$ means the crossing exchanges p and n.

**One preregistered expectation failed.** E11 said the braid relation forces $ef=0$. The
solve also has solutions with $e=f\neq0$, but in all of them $b=c=0$: the crossing then
does not exchange p and n. The corrected statement, which passes, is: *if the crossing
exchanges p and n ($bc\neq0$), the braid relation forces $ef=0$.* Model (b) has
$e=-h/2$, $f=h/2$, $bc=1$. No diagonal change of basis $g\otimes g$ repairs it, so model
(b) as written can never be independent of spelling.

**Two spelling-invariant label-dependent crossings** keep pp $\mapsto q$ and nn $\mapsto 1/q$,
which are the $T_{pp}$, $T_{nn}=T_{pp}^{-1}$ values:

| | pn/np block | relation | mixed spectrum |
|---|---|---|---|
| (i) exchange | $\begin{pmatrix}0&[2]/2\\ [2]/2&0\end{pmatrix}$ | cubic | $\pm[2]/2$, **the same spectrum as model (b)** |
| (ii) quadratic | $\begin{pmatrix}0&1\\-1&[2]\end{pmatrix}$ | $(\sigma-q)(\sigma-q^{-1})=0$ | $q, q^{-1}$ |

So (i) has the same eigenvalues as model (b) in every sector. It rotates only the pn/np
eigenvectors onto $pn\pm np$, and that rotation alone makes it a braid representation.

**Results (E12–E14 held):**
- (i) and (ii) satisfy the braid relation. $\sigma_0\sigma_1\sigma_0$ and $\sigma_1\sigma_0\sigma_1$
  give equal sector traces. In model (b) they differ, by $-h^2(3q^2+1)/(4q)$ at $T_z=+1/2$.
- One crossing gives $\chi_{pp}-\chi_{nn}=h$ in both, as in (b), but now with no
  dependence on spelling.
- **Mirror = bar involution.** For every tested word, the pnn sector trace equals the ppn
  sector trace at $q\to1/q$. So charge-symmetry breaking in these models is exactly the
  bar-odd part of a word's sector trace.
- Not preregistered: the photon vertex and the proton core $(\sigma_0\sigma_1^{-1})^3$ have
  **zero** mirror difference in both (i) and (ii). The electron and trefoil do not. I
  observed this on these words only; I have not proved it.
- Neither (i) nor (ii) commutes with isospin $\Delta(E)$. Jimbo is the only one of the four
  that does, as it must be, since any label-dependent crossing breaks isospin.

**Open.**
- Which of (i), (ii) or another member of the $ef=0$ family is canonical. That needs a
  derivation, not a choice made against the binding data.
- Whether either admits a Markov trace, which would make closures invariant too.
- A Lean statement of the braid relation for (i) and (ii).
