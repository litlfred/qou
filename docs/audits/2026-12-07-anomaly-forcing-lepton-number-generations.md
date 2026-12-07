# Anomaly forcing: hypercharge, lepton number and generation count (audit rows 5 and 6)

Date 2026-12-07. Beans `qou-kl39`, `qou-x4qm`, `qou-hlx7`. Source audit:
`docs/coordination/2026-12-07-open-questions-literature-leads.md` rows 5 and 6 (PR #12636).
Lean: `QOU/StandardModel/AnomalyInvertibleClassLeptonNumber.lean`. Probe and preregistration:
`computations/probes/z16_lepton_number/` (preregistration committed first, in its own commit).
No measured value enters any statement or proof.

## 1. Corpus first (what already exists)

| Already proved | File |
|---|---|
| Four perturbative conditions on one generation force `y_Q(1, −4, 2, −3, 6)`; a neutral lepton fixes `Y_Q = ±1/6` | `AnomalyFreeHyperchargeUniqueness.lean` |
| Both halves of `Λ K⁵` are anomaly-free for any traceless charge | `OddExteriorAnomalyFreedom.lean` |
| `ℤ/16` count: 16 with the singlet, 15 without; `N` generations without it cancel iff `16 ∣ N`; sign-blind | `HyperchargeZ16Count.lean` |
| `ℤ/6` glue is a Witt-class isotropy; it fixes `Y_Q = ±1/6` and is sign-blind | `HyperchargeWittClass.lean` |
| No ℤ-grading on the skein module can carry `L` | `LeptonNumberGradingObstruction.lean` |
| Three generations, Conditional on null-homologous lepton components (N5 ladder T(2,2g)) | `prop:three-generations-even-ladder`, `EvenLadderEssentialCurves.lean` |

Gaps before this audit: no statement of anomaly freedom as one class the axioms could imply; the
`B − L` column of `HyperchargeZ16Count` was a named choice; no state → `L` map; the generation row
of `sm-open-problems` still describes the retired odd-winding route (N39).

## 2. Literature

| Source | What it gives | Held? |
|---|---|---|
| Geng–Marshak, PRD 39 (1989) 693; Minahan–Ramond–Warner, PRD 41 (1990) 715 | One generation's hypercharges from anomaly freedom (already proved in the corpus) | no |
| Lohitsiri–Tong, SciPost Phys. 8 (2020) 009, arXiv:1907.00514 | Hypercharge quantisation as a Diophantine problem | no |
| Freed–Hopkins, Geom. Topol. 25 (2021) 1165, arXiv:1604.06527 | Anomaly = class of a reflection-positive invertible theory; additive under stacking | no |
| García-Etxebarria–Montero, JHEP 08 (2019) 003, arXiv:1808.00009 | `Ω₅^{Spin-ℤ/4} = ℤ/16`; `X = 5(B − L) − 4Y` | cited in corpus |
| J. Wang, arXiv:2006.16996, eqs. (4.31)–(4.36) | `N_gen · (1 − n_νR) + hidden ≡ 0 (mod 16)` | no |
| Davighi–Gripaios–Lohitsiri, JHEP 07 (2020) 232, arXiv:1910.11277 | Global anomalies of the SM gauge-group variants (ℤ_q quotients) and extensions; anomaly interplay | no |
| Dobrescu–Poppitz, PRL 87 (2001) 031801 (journal data unchecked), hep-ph/0102010 | In 6D, global `SU(2)` anomaly forces `N_gen ≡ 0 (mod 3)` | no |
| J. Wang, arXiv:2312.14928 (preprint) | `c₋ = 8 N_f`; framing anomaly `c₋ ≡ 0 (mod 24)` gives `N_f ∈ 3ℤ`. Author flags internal inconsistencies | no |
| J. Wang, arXiv:2502.21319; Wan–Wang–Yau, arXiv:2605.26202 (2026) | `ℤ_{2N_f, B+L}` anomaly in `Ω₅^{Spin×ℤ₃} = ℤ/9`; SM index `3 ∈ ℤ/9`; `N_c = N_f = 3` unique minimal under stated assumptions; mod-3 Pontryagin identity | no |
| Kobayashi–Maskawa, PTP 49 (1973) 652 | `(N − 1)(N − 2)/2` physical phases | no |
| Feruglio arXiv:1706.08749; Novichkov–Penedo–Petcov–Titov arXiv:1812.02158 | Modular `Γ₅ ≅ A₅` flavour triplets | no |
| Bilson-Thompson hep-ph/0503213; Furey arXiv:1806.00612 | Twist-as-charge; hypercharge from Cl(6) | held |

Reading of the literature for this framework: anomaly freedom alone never fixes `N_gen` in 4D; it
fixes the neutral-singlet count modulo 16 relative to `N_gen`. The routes that give 3 need an
extra input: 6D (Dobrescu–Poppitz), a framing/modular condition (Wang 2312.14928), or a
discrete `B + L` symmetry with a minimality assumption (Wang 2502.21319, Wan–Wang–Yau). The framing
route is the closest to a knot framework, since framing is native here
(`HopfFramingAndHirzebruchDefect.lean`); it is a lead, not adopted.

## 3. Results (all proved in Lean, no `sorry`, axioms propext / choice / Quot.sound)

1. **Anomaly as one class.** `AnomalyTheory` assigns each state a class in an abelian group; the
   class of a content is additive (`anomaly_add`, `anomaly_nsmul`). The conjecture class
   `FrameworkContentAnomalyFree T content` (no instance) says the content the axioms produce has
   class 0. Conditional, not wired.
2. **Singlets vs generations.** Under the class for the `ℤ/16` theory, `N` generations with `k`
   neutral singlets need `k ≡ N (mod 16)` (`singlets_eq_generations`). Anomaly freedom does not fix N.
3. **State → `L` map (preregistered probe, P1–P7 pass at `Y_Q = +1/6`).** On `Λ^even(V ⊕ W*)`:
   the degree grading's shift is forced to `5/2` by the gravitational anomaly, giving `X = 5 − 2k`;
   quark blindness (`L = 0` on `Q, u^c, d^c`) **forces** `B − L = (X + 4Y)/5` among all
   `B − (αX + βY)` (`quark_blind_iff`); the result is integral, `0` on quarks, `±1` on leptons, odd
   under conjugation (complement), and recovers the `B − L` column that `HyperchargeZ16Count` had
   as a named choice. Status: **Conditional** on matter = `Λ^even(V ⊕ W*)` (N35) and on the open
   bridge from braid words to module basis states. It lives on the module, not the skein module,
   so the grading obstruction does not apply.
4. **Sign of Y (P8).** At `Y_Q = −1/6` the formula is not integral; with `β ↦ −β` it is again.
   The sign moves with the convention, so it stays open (same lesson as `qou-hlx7` §9).
5. **Kobayashi–Maskawa count.** `(N−1)(N−2)/2 > 0 ⟺ N ≥ 3` for `N ≥ 1` (arithmetic only). This
   is a lower bound if the framework has a CP-odd invariant; it has none on record.

The step "quark blindness forces α, β" was found after the probe ran; it is an algebraic
theorem, not a scored test, and is labelled so.

## 4. Owner questions (cards)

* Refresh the stale generation row of `sm-open-problems` (still the retired odd-winding route).
* Which label tells the lepton from the boson in T(2,4)/T(2,6): annular class / strand count (N31),
  colour / strand slot (N30), or restrict the boson triplet's scope.

## 5. Owner answer and edits (2026-12-07)

Owner, verbatim (01:43Z): *"Fix issues and resolving anomalies"*, read as options A and C of the card (`/mnt/project-files/anomaly-forcing-2026-12-07/card.json`). A: the generation row of `sm-open-problems` is rewritten to the even-ladder Conditional plus the mod-16 result. C: remark on the strand-count label. D (colour probe) runs as a backup.

### Replaced generation row, verbatim (kept here: a row is not a file, so it cannot go to fsh-guts on its own)

| Three-generation structure (why three copies of each fermion?) | **open**, with an adjacent proved divisibility lemma. The genus bound $g(T_{2,n}) = (n-1)/2 \leq 4$ admits odd windings $n \in \{3,5,7,9\}$, and the continuant divisibility $b_a \mid b_n \iff a \mid n$ singles out $9 = 3\cdot3$ as the unique harmonic ($b_9 = b_3\,(h^6+6h^4+9h^2+1)$), leaving $\{3,5,7\}$. **This does not derive the number three.** Within $\{3,5,7,9\}$ the divisibility criterion selects exactly the composite, and compositeness carries no generation content — any criterion removing one of four candidates leaves three. The framework's other filter gives a different count: $S_5$-equivariance admits only $\{3,5\}$, since $S_5$ has no element of order $7$ or $9$, and it classes the tau together with the $n = 9$ ghost as symmetry-broken ([symmetry-preserving leptons](#rem:symmetry-preserving-leptons), [$S_5$-equivariant torus knots](#prop:s5-equivariant-torus-knots)). Nothing but harmonicity separates the observed tau from the unobserved ghost. Also open (scope-(a)): the physical bridge "normal-form-independent winding $\Rightarrow$ generation" and the $\mathrm{net}\to$ mass map | [neutrino-sector section](#prose:sm-params-neutrino); [generation exclusion](../knots-particles-confinement/lepton-meson-torus-knot-dictionary.md) |

### Backup D (colour-labelled mass), preregistered then run

Negative for colour, as predicted: under N30 the colour factor is 1 on all four words
(`colour_factor_one_lepton_boson`). The lepton/boson separation in `def:labelled-mass-trace`
rests on the weak 2-cable label, so both N30 and N31 separate them through strand count.
`computations/probes/lepton_boson_colour_label/`.

## 6. Generations through the tanh/arctan formal group laws, on the tower (owner 2026-12-07 01:59–02:03Z)

Preregistered (`computations/probes/fgl_generation_tower/PREREGISTRATION.md`, own commits), exact.
Corpus: `TanhChartGroupLaw.lean` already has both laws as one formula; audit
`2026-12-06-quantum-hyperbolic-functions-and-formal-group-laws.md`. **No quantum function ring on
Bring's surface is defined in the corpus** (the only `O_q` object is `O_q(S²)` in `PhotonWave.lean`;
Bring is a degree-3 cover of `S²` branched at the 12 icosahedral vertices, so a candidate is a
degree-3 branched extension of the Podleś sphere; not constructed, no literature source found yet
beyond Klimek–Lesniewski's quantum disc, CMP 146 (1992)).

What it shows (RESULT.md): (i) across arctan, `[p]` reduces to Frobenius times the q-involution
exactly at `p ≡ 3 (mod 4)`, first at 3; (ii) the ladder filter gives three on `S₅` only, because μ,
τ need its odd permutations; through the `SU(2)` lift it gives `{1, 2, 3, 5}`; (iii) the Hecke/TL
tower at the icosahedral level `q = e^{iπ/5}` saturates at exactly three strands (principal graph
`A₄`, depth 3), the one saturating three-level filtration found; (iv) none of these puts one
generation on each level. Reading only; nothing wired.

## 7. A function ring that respects the arctan (Cayley) chart (owner 02:09–02:12Z)

Preregistered (`computations/probes/quantum_cayley_tower/`). Lean
`QOU/QuantumGroup/FormalProjectiveCayleyTower.lean` (built on the corpus's `OqSU2`): in formal
projective coordinates the arctan law is polynomial, the projective Cayley map makes it
multiplicative and turns the q-involution into the swap of homogeneous coordinates. On
`O_q(SU(2))` the Cayley coordinates are `u = α`, `v = δ`; the law lifts exactly on the diagonal
torus and fails at stage 2 of the `⟨β, γ⟩`-adic tower by `[2] βγ` (norm) and `h βγ` (commutator).
`βγ` lies in the Podleś sphere, so the obstruction is a function on `S²_q`. Literature: Podleś,
Lett. Math. Phys. 14 (1987) 193; Dąbrowski–Sitarz, Banach Center Publ. 61 (2003) 49,
math-ph/0209048 (Dirac operator on the standard Podleś sphere); Brzeziński–Fairfax, quantum
teardrops, arXiv:1107.1417 (`U(1)`-quotients with conical points); Shklyarov–Sinel'shchikov–
Vaksman, quantum disc and Cayley transform, math/9808047. Not done: branch cuts, the Bring-side
extension, whether any open derivation closes.
