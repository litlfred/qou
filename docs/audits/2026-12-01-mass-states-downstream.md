# Mass states, downstream: every scored observable as "state applied to object"

2026-12-01. Owner, verbatim: *"push this viewpoint as far as poisisble (up and downstream ...
catefgridcal),... Scalar masses become states on that ring: "which trace" turns into "which state",
each forced by a named structural axiom: lean prove all assertions"*. Under owner rule #10604
(*"formalize first.... only reduce fittings from here on out.. do not add"*).

Scope: downstream. Upstream (deriving the states from the categorical axioms) is F12's. This audit
starts from F12k (`docs/audits/2026-12-01-mtower-f12k-k0-states.md`, #10616). It takes every row of
`ACCURACY.md` and names the object the row evaluates, the state it applies, and the axiom that
forces that state (or "none: a choice"). **No value changes, no new choice.** One reduction
opportunity is raised, as a card (§4).

Lean: [`QOU/MassTheory/MTower/MassStatesDownstream.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/MTower/MassStatesDownstream.lean),
built in the private overlay (`scripts/lean-overlay-env.sh`, since it imports the new corpus module `SuqStates`, #10635): exit 0, sorry-free, standard axioms only. It reuses `qi`, `multiplicative_state_forced`, `qdim_bridge`, `classical_dim` from `QOU.MTower.SuqStates`. In the tables below it is
written **MSD**.

## 1. The states (from F12k) and their forcing axioms

| state | lives on | forcing axiom | value | Lean |
|---|---|---|---|---|
| quantum dimension `qdim` | K₀ (ring state) | respects Clebsch–Gordan, and pivotal δ = [2] | [V_k] ↦ [k+1] | F12k S1–S2; MSD `multiplicative_state_forced`, `qdim_bridge` |
| classical dimension `dim` | K₀ (ring state) | respects Clebsch–Gordan, and δ = 2 (q = 1) | [V_k] ↦ k+1 | MSD `classical_dim` |
| normalised Markov `tr_M` (z_D) | TL_n / H_n, for each n | Markov property and the TL fibre dimension (convention D) | P_k ↦ [k+1]/[2]^k | `MarkovTraceTLUniqueness`, `FibreDimensionForcesTL`; MSD `colour_weight_is_qdim_ratio` |
| Frobenius τ₀ (= Molien) | each H_n (not K₀) | symmetrising form τ(T_w) = δ_{w,1} | e₊ ↦ 1/P_{S_n}(q²) | F12h `trz_e_eq_iff`, F12i |
| writhe character | B_n (not K₀) | group homomorphism to ℤ; the generators are conjugate | σᵢ ↦ 1 | MSD `braid_character_eq_writhe` |
| half curl q = θ^{1/2} | framing | none. θ = [2]z_D = q² is an identity; an integer framing cannot give q | q | `HalfCrossing.prefactor_sq_eq_curl`, `framing_ne_q` |

## 2. Audit table: observable → object → state → forcing axiom → status → Lean

"Status" is the row's ACCURACY.md status, then the verdict of this audit on the state.

| observable (ACCURACY.md) | object evaluated | state applied | forcing axiom | status / verdict | Lean |
|---|---|---|---|---|---|
| m_e, m_p/m_e, m_π± | — | — | — | Calibration CAL-1/2/3. No state | — |
| **m_p/m_e** identity (fixes q₀): 2(Vol(4₁)/ℏ_q²)F_Bor − 12, F_Bor = \|tr_M(V³)\|·[3]!/q³ | V³ = (σ₀σ₁⁻¹)³ ∈ B₃; the three-strand symmetriser | tr_M on V³; **[3]!/q³ = P_{S₃}(q⁻²) = 1/τ̄₀(e₊)**, the bar-conjugate Frobenius value | tr_M: convention D (derived). τ̄₀: symmetrising axiom, bar-conjugated. **No axiom forces the product of the two states** | Calibration, with "2" and "12" as structural readings (#8967, #8809). **Two states in one formula.** The τ̄₀ reading is an identity, not a derivation of F_Bor | MSD `bor_factor_poincare`, `bor_factor_inv_bar_frobenius`; F12i `molien_onerow_three` |
| **m_μ** = m_e·Vol(4₁)/ℏ_q² | the figure-eight knot 4₁ | none at real q. Vol(4₁) is the growth rate of the coloured Jones (Kashaev) values at q = e^{2πi/N}, N → ∞ (the volume conjecture), not a state at the model's real q | none | Conditional; the relation is ruled a calibration (#9952). **Not a state.** Premise: the volume-conjecture limit, which is not a finite assertion | — (not finite) |
| **m_τ/m_e** (Koide) | End(V₁^{⊗3}): the projectors Π_sym, Π_mixed | the **untwisted** weight X = 1 (ordinary trace on the open strands), which gives Q = 2/3 | only the unproved premise "the generation weight is tracial on all open-strand operators". U_q covariance forces the **pivotal** weight X = K instead, which gives Q(q) = [2]²/(3[2]_{q²}) ≠ 2/3 | Conditional. **MISMATCH:** the scored state is not the one the covariance axiom forces; the two agree only at q = 1 | `KoideQVersion.koide_untwisted`, `koide_pivotal`, `uq_covariant_weight_is_pivotal`; `OpenStrandTraceUniqueness.tracial_weight_balance` |
| **m_K/m_π** = √([3][4] + (α/π)(1 + ln(1 + ℏ_q))) | V₂ ⊗ V₃ = V₁ ⊕ V₃ ⊕ V₅ | qdim | pivotal + Clebsch–Gordan (forced once the object is fixed) | Selected. The state is forced; the **object** (the pair (3,4)) is scan-selected and the EM addend is chosen. Neither the state view nor any other forced state removes the selection: dim gives √12 | MSD `kaon_core_cg` |
| m_K± | as m_K/m_π | — | — | dependent row | — |
| **Δm_np, m_n, Q_β(n)** (C1–C3) | V³ on the two weight spaces W_p, W_n (T³ = ±½) | the weight-graded pivotal trace τ_c = q^{2T³(c)}⟨c\|V³\|c⟩/[2]³ | the total over all c is tr_M (forced). The **split by weight** is conjecture C1: no axiom. It is not a trace (not conjugation invariant) and K₀ cannot see it | Conditional; CAL-2 cross-check (owner B′, #10612). The normaliser [2]³ = qdim(V₁^{⊗3}) = qdim(V₃ ⊕ 2V₁) is the Markov normalisation at n = 3, consistent with convention D | MSD `three_strand_qdim`; `BorromeanRingColouredTrace.tauP_not_conj_invariant`; `QBetaErrorBudget` |
| **α_EM⁻¹ Form B** = q[9][10] + 2/(3π) + αH(1 − h²α), H = [2]/(8π) | tree: V₈ ⊗ V₉ = ⊕_{j<9} V_{2j+1}; loop: V₁ | tree: q·qdim. Loop: qdim(V₁)/(8π). Vertex: h² (bar-odd) | qdim: pivotal (forced). Prefactor q: **none** (half a curl, F8l). 2/(3π): none (a zero-mode count). h²: the 2026-11-28 bar-odd ruling | Conditional. The state on the tree is forced; the prefactor q and the zero-mode rule are choices | MSD `em_tree_cg`; `HalfCrossing` |
| α_EM⁻¹ Form C | Form B plus the two-loop Bloch B₃ term | Form B states; the B₃ term is a regulator value (Bloch group), not a trace | none for the regulator term | Conditional | — |
| α_EM⁻¹ Seifert, legacy CS | Seifert / CS Gram matrices | determinant ratio κ, not a state | none | Conditional / Unclassified | — |
| R_∞hc (Forms B, C) | ½ m_e α² | inherits Form B or C | — | dependent row | — |
| **v_weak**: 1/α_v = T_EW − α_v H(1 − ℏ_q²α_v), T_EW = q([2]/2)[4][6][8] + 1/π | V₁ ⊗ V₃ ⊗ V₅ ⊗ V₇ | q · qdim(V₁V₃V₅V₇) / **dim(V₁)** | qdim: pivotal (forced). The **/2 is the classical dimension of V₁**: forced only at q = 1. q: half a curl, none (F8l) | Conditional. **MISMATCH (two states):** the tree divides a quantum-dimension value by a classical-dimension value. The Markov normalisation, qdim(V₁) = [2], would give [4][6][8] and change the value, so it is not a reduction. The corpus already lists q[2]/2 among the four underived choices | MSD `ew_pair_cg`, `ew_half_is_state_ratio`, `ew_half_ne_markov`; `HalfCrossing.prefactor_sq_eq_curl` |
| **Charge** Q(p), Q(n) = +1, 0; Q = ½ writhe(H) | the hadron word H ∈ B₃ | the writhe character | **forced up to scale**: every homomorphism B₃ → ℤ is c·writhe, because σ₁ and σ₂ are conjugate. The scale ½ is the unit Q(p) = 1, not a fit | Derived; the state is forced. Caveat: at quark level the charge does not factor through the writhe (`QuarkBraidChargeObstruction`), so the state applies to hadron words only | MSD `braid_character_generators_eq`, `braid_character_eq_writhe` |
| Binding, ruled trace pipeline (K_A γγ V³ bonds, tower E₀) | V³ bonds on K_A | tr_M (z_D) | convention D (derived) | Conditional. The state is forced; the γγ bond word, E₀ and the log binding law are the choices | `MarkovTraceTLUniqueness` |
| **Binding, colour-fidelity tower** M = Σ_k w_k(f(x_k) − f(1)) | colour-k towers, P_k | (i) w_k = τ(P_k) = [k+1]/[2]^k: tr_M on P_k. (ii) ω̂_k = J_k/[k+1]^n: the colour-k Markov state. (iii) inside the slot f: τ₀ = Molien | (i) convention D, evaluated at the first appearance of V_k (the ruled one-row choice); (ii) pivotal, normalised by qdim(V_k)^n; (iii) symmetrising axiom (ruled Molien, extended to the slot 2026-12-01) | Conditional (provisional). States consistent with the rulings: **no mismatch.** The def lists w_k as a separate "named choice", but it is the derived tr_M at the ruled first-appearance level. **Reduction opportunity (§4, card)** | MSD `colour_weight_is_qdim_ratio`, `markov_level_independent`, `SuqStates.markovState_eq_qdim`, `markov_isotypic_level`, `colour_weight_sum`, `colour_weight_partial_sum`; `ColourFidelity.colourWeight_hasSum`; F12c, F12i |
| Binding, K_A plaquette / Hoefsmit / Jacobi (M3a, M5a, η) | K_A graphs | oscillator and variational charts, not trace states | none | Selected (grid cells and charts) | — |
| Nuclear rest masses A ≥ 2; Q-CLT binding; Q_β table; derived Q_α | the 1D Hecke chain | tr_M second moment | convention D | Unclassified (proxy) | `QCltMarkovSecondMoment` |
| Coulomb, VSEPR, L_vap, WKB α-decay | — | q-weights (q bond against q³ lone pair) or none | none | Selected / Unclassified; outside the K₀ mass view | — |

## 3. Findings

**Consistency.** Every row that uses tr_M, qdim or τ₀ uses it where its ruling puts it: tr_M for
closed words and binding, τ₀ inside the slot, qdim on the tree objects. No row uses tr_M where a
ruling says τ₀, or the reverse.

**Mismatches (a state no axiom forces):**

1. **Koide (m_τ).** The scored state is the untwisted open-strand trace. The forcing axiom present
   in the corpus, U_q covariance, gives the pivotal state and Q(q) ≠ 2/3 (−1.07 % at q₀). Already
   recorded as the traciality premise (#10617, #10623). Nothing new to adopt.
2. **v_weak tree.** [2]/2 = qdim V₁ / dim V₁ divides a quantum-dimension value by a
   classical-dimension one. No axiom forces this combination. The forced alternative (Markov /[2])
   changes the value, so it is a content question, not a reduction. Already among the four listed
   choices.
3. **Proton identity.** F_Bor multiplies a tr_M value by [3]!/q³, which equals 1/τ̄₀(e₊), the
   bar-conjugate Frobenius value of the three-strand symmetriser (MSD `bor_factor_poincare`, `bor_factor_inv_bar_frobenius`). This
   is a new reading of an existing factor. It is not a choice added and not a value changed. No axiom
   forces the product of the two states.
4. **Δm_np (C1).** The weight split is not a state on K₀ and not a trace. Its normaliser [2]³ is the
   forced Markov one.
5. **m_μ.** Vol(4₁) is not a state at real q. The premise is the volume-conjecture limit, as the row
   says.

**Forced, with a theorem:** the charge state (unique up to scale), qdim on every tree object (once the
object is fixed), tr_M on closed words, τ₀ in the slot.

**Shared choices the state view exposes but does not remove:** the half-curl prefactor q, shared by
the EM and EW trees; the scan-selected kaon pair; the zero-mode counts 2/(3π) and 1/π.

## 4. Reduction opportunity (card)

**R1. The colour weights w_k are not a separate choice.** `def:mass-tower-colour-fidelity`, item 3,
lists the colour weights w_k = [k+1]/[2]^k as "a named choice, adopted as a provisional principle",
and separately names "weighting level k by the one-row sector" as the ruled choice. In the state
view, w_k is the convention-D Markov state (derived: `MarkovTraceTLUniqueness`) evaluated on the
Jones–Wenzl projector P_k, i.e. at the first appearance of V_k (MSD `colour_weight_is_qdim_ratio`).
The value is the same for P_k ⊗ 1 at every higher level (`markov_level_independent`). The only
freedom left is the realisation level, which changes w_k by δ^{−2j} (`markov_isotypic_level`), and
that level is exactly the ruled one-row choice. So "w_k" can be relabelled from a provisional choice
to "derived, given the ruled one-row sector". No value changes. This removes one named choice from
the colour-fidelity row; it adds none.

The sum Σ_k w_k = [2]² was already proved in the corpus as `ColourFidelity.colourWeight_hasSum`
(this audit first missed it). MSD `colour_weight_sum` states it in the state form, through
`SuqStates.markovState_eq_qdim`.

**Owner answer (relayed by the lead, ~09:56Z): "Relabel + Lean the sum".** Applied in PR #10656:
item 3 of `def:mass-tower-colour-fidelity` now reads "derived, given the ruled one-row sector", with
links to `prop:mass-states-classification` and `rem:mtower-assumed-principles` (item 1). Value
unchanged.

## 5. Not formalised

The volume-conjecture limit behind m_μ; the Bloch-regulator term of Form C; the general-n Frobenius = Molien identity (F12i, checked n ≤ 7). Each is named in the
table above.

## 6. Research: is [2]/2 a single state? (owner card answer "Relabel + research (Rec.)")

The relabel is #10668. This section is the research half. Lean:
[`QOU/MassTheory/MTower/HalfRatioState.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/MTower/HalfRatioState.lean)
(overlay build exit 0, sorry-free, standard axioms only).

| claim | Lean |
|---|---|
| [2]/2 = cosh(ln q), q > 0 | `half_ratio_cosh` |
| [k+1]_δ = U_k(δ/2): the multiplicative state is the second-kind Chebyshev polynomial in x = δ/2; at δ = [2], x = [2]/2 | `qi_eq_chebyshevU` |
| (q^k + q^{−k})/2 = T_k([2]/2): the first-kind values at x are the normalised traces of K^k on V₁ | `normalised_power_trace_chebyshevT` |
| on End(V₁) = M₂ a tracial functional with f(1) = 1 is trace/2 (forced) | `tracial_normalised_eq_half_trace` (via `OpenStrandTraceUniqueness.tracial_eq_smul_trace`) |
| that forced state on the pivotal element K = diag(q, q⁻¹) is [2]/2 | `half_ratio_is_normalised_trace_of_K` |
| tree: ([2]/2)[4][6][8] = c·qdim W, W = V₁⊗V₃⊗V₅⊗V₇, c = 1/2; dim V₁ = 2, dim W = 384 | `ew_tree_trace_scale`, `ew_tree_dims` |

**Verdict.**

1. **The factor alone: yes.** [2]/2 = cosh(ln q) = T₁(x) is one state on one object: the unique
   normalised trace of End(V₁), forced by traciality and f(1) = 1, evaluated on the pivotal element K.
   It is also the Chebyshev variable of the multiplicative state. "qdim V₁ / dim V₁" and "normalised
   trace of K on V₁" are the same number, and the second reading needs only one forced state.
2. **The tree as a whole: one trace, at a chosen scale.** Every trace on the full matrix algebra
   End(W) is c·Tr (same uniqueness theorem). So q([2]/2)[4][6][8] is q times one trace on End(W)
   evaluated on K^{⊗4}, at the scale c = 1/dim V₁ = 1/2. The forced alternatives are c = 1, which
   gives the pivotal qdim W (Markov-unnormalised), and c = 1/dim W = 1/384, the normalised state.
   Traciality does not fix c.
3. **No reduction.** The two-state mix is traded for one choice of normalisation constant. The
   count of choices is unchanged, and no value changes. It is a sharper statement of the same
   choice, so it comes back as a card (relabel wording only), not as an adoption.
