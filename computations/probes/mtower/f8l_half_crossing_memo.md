# F8l memo: half-crossing reading of the tree prefactor q. Not derived.

Pre-registration: `f8l_preregistration.md` (committed first). Lean:
`folio/quantum-observable-universe/lean/QOU/MassTheory/MTower/HalfCrossing.lean`. It is sorry-free
and uses only standard axioms.

**Verdict (pre-registered rule): REPORT FAILURE.** No mechanism tested produces the bar-odd
prefactor q in both trees, EW q([2]/2)[4][6][8] and EM q[9][10].

What holds (identities):
- The convention-D curl on a fundamental strand is θ = [2]·z_D = q², with bar image q⁻²
  (`curl_D`, `curl_D_bar`). So the prefactor is exactly half a curl: q² = θ
  (`prefactor_sq_eq_curl`). The half-crossing reading is true as an identity.

Why it is not a derivation:
1. **Integer framings give even powers only** (`framing_ne_q`). For q > 1, θ^m = q^{2m} ≠ q for
   every m ∈ ℤ. A closed framed link carries integer framings.
2. **No sector count equals 1 in both sectors** (`no_count_is_one`). The tested counts, as
   (EW, EM):
   - carriers (3, 2)
   - carrier pairs (3, 1)
   - link components (6, 2)
   - crossings / writhe (18, 19)
   - Seifert genus (6, 8)
   "One half-twist per carrier pair" gives q³ in the EW sector (`pairs_ew`).
3. The only rule that gives 1 in both sectors is "one per sector". That would be a new selection.
   Under the owner rule (#10604, "only reduce fittings … do not add") it is reported here, not
   adopted.

Status: the tree prefactor q stays one of the four underived choices of the v_weak fixed point,
and it is shared with the EM tree. No residual was used. v_weak and α_EM are untouched.

Not applied (needs an owner ruling): F8h option 3, replacing the loop ħ_q² by the bar-even h²
(a +0.15 ppb shift). That is a content change.

Not covered: coloured strands. The corpus has no convention-D ribbon twist θ_λ for higher
colours, so a colour whose twist has an odd q-exponent is not excluded here.
