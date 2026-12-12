# Preregistration: odd-L channel strengths from the H₂ antisymmetric sector (bean qou-w1dk, route 1, step 2)

Committed BEFORE any run. Owner go: coordinator relay 2026-12-12 01:25Z ("derive w00/w11, literature first, preregistered, no data inputs"). `selected = "none"`; nothing wired.

## Literature first
Corpus grep (`docs/`, `computations/nuclear`, `QOU/Nuclear`, `nuclear-interactions`, library nucl-th titles): no derivation of odd-L pair strengths; the edge weights `w_pn`, `w_like` are contact (even-L) only (`SpinIsospinEdgeChannelSplit.lean`). Standard physics: odd-L pairs have spatially antisymmetric relative wave function (P-wave, node at contact); a short-range force acts on them only through derivative or range terms (Brueckner–Bethe–Goldstone; Brack RMP 44). So an odd-L strength is not available from contact data.

## The derivable piece (no data)
At the two-site level the spatial exchange of a pair is the braid generator σ ∈ H₂(q) with eigenvalue q on the symmetric (even-L) sector and −q⁻¹ on the antisymmetric (odd-L) sector. The Markov trace at the ruled convention D, z_D = q³/(q²+1), assigns the sectors the weights (exact, from tr 1 = 1, tr σ = z_D):

    y_sym = (q⁴+q²+1)/(q²+1)²,   y_anti = q²/(q²+1)²,   r(q) = y_anti / y_sym = q²/(q⁴+q²+1).

Step 0 (exact, symbolic): confirm these with sympy, and that y_sym + y_anti = 1.

## The reading that is NOT derived
Which even channel an odd channel inherits its strength from. Two readings, both stated, neither chosen:
- R1 (same isospin): V₀₀ = r·V₁₀, V₁₁ = r·V₀₁.
- R2 (same spin): V₀₀ = r·V₀₁, V₁₁ = r·V₁₀.
Both assume strength ∝ sector weight. That proportionality is itself a reading (a contact strength times a sector fraction), which says an antisymmetric pair feels the same force with weight r; real P-wave suppression is a range effect and is not captured. Reported as such.

## Computation (fixed now)
1. Edge inputs from production at the proton-pinned q₀: `compute_k2_slot1_invariants` gives `b1_k2_markov`, `w_like_over_pn`; w_pn = m_e·q_m1_lin·b1_k2_markov, w_like = w_pn·w_like_over_pn. Channel strengths from `channel_split`: V₀₁ = w_like, V₁₀ = (16 w_pn − 4 w_like)/12. These are corpus-derived values, no AME input.
2. For each reading, the total coefficients on S², T², G² (table of RESULTS_w1dk_route1_odd_L_claim_s.md: even (1,0) = (+1/2,−3/2,−1/2), (0,1) = (−3/2,+1/2,−1/2), odd (0,0) = (−1/2,−1/2,+1/2), (1,1) = (+3/2,+3/2,+1/2)), weighted by the strengths. Report c_T and c_G, and c_T/c_G, for even-only, R1, R2.
3. Evaluate the kink shape on the lowest supermultiplet at T = D/2 for the three cases only as the exact combination c_T·T(T+1)-type + c_G·C₄ (no AME, no scoring).

## Decision rule
- Report the three (c_T, c_G) pairs and whether the odd-L extension moves the T(T+1) : T(T+4) mix by more than 10 % relative to even-only. Outcome either way is scope (a) for this reading.
- No choice between R1 and R2 is made; if they differ by more than 10 % in c_T/c_G, that is a named decision for the owner, with both results shown.

## Stop rule
If any step needs data (AME, a fitted range), stop and ask the owner.

Step 3 (lowest-supermultiplet shape test) was preregistered in commit e4a7efb605, before its run, originally appended here; split on review into `PREREGISTRATION_w1dk_route1_lowest_supermultiplet.md` (text unchanged).
