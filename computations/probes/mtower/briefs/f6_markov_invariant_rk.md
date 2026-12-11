Front F6. Read computations/probes/mtower/briefs/f1_qbase_jensen_vacuum.md for the shared rules block (everything above "Your front") and briefs/INTERACTION_CONTRACT.md. Both apply unchanged.

Owner rulings, 2026-11-30 (docs/coordination/owner-rulings.md):
(i) the M_tower slot sum is Σ_k f(R_k), f = −Li₂^q(−·), with R_k the telescoping conditional-expectation ratios;
(ii) observables must be invariant under the Markov moves wσₙ^±1, while w⊗1 is not a symmetry;
(iii) "Research invariant form (Recommended)": find a Markov-invariant form of (i).
Evidence: F5 (f5_stabilization_audit_probe.out.txt:56-60) gives Σf(R_k) +1.9439 under S+ and +2.9684 under S−. F3b (f3b_slot_sum_variants_probe.*) gives the R-list factorisation over pieces; R_k = τ(y†y)/τ(e y† e y) with e = q − σ in the TL quotient; and the x↔1/x dual f(x)+f(1/x) = 2f(1) + (h/4 ln q)ln²x + O(e^{−π²/ln q}).
Tasks:
1. Exactly what does wσₙ^±1 do to the R-list? Does it append one R_{n+1}, and does it also change earlier R_k? Give closed forms in q where possible.
2. Test candidate invariant forms; pre-register the list before computing and post it to the owner:
   (a) drop or subtract the stabilising strand's term (is it a universal constant, independent of w?);
   (b) normalise R_k by its Markov-move value, or use the TL/Jones–Wenzl renormalised trace;
   (c) the dual-symmetrised f(R)+f(1/R) using the (b) dual;
   (d) the ring-mass normalisation [2]ⁿq^{−2w}τ (already Markov-invariant in Lean: framing_pos_stab/neg_stab) applied inside R_k.
   For each: invariance under S+ and S− (exact), whether it is still a function of the element (F3's test), and values per nucleon for p, n, ²H, ⁴He, ¹²C.
3. Owner card for adoption. No paper content changes.
Lean, only if a candidate is exactly invariant by a short algebraic argument: state it in the MarkovTraceContext style.
Branch: claude/mtower-f6_markov_invariant_rk.
