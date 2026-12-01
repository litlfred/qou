# F14b(2): torsion / chirality versus the stretch rule — pre-registration (bean qou-5a9z)

Committed before any number is computed. Sibling F14 of the M_tower lead, 2026-12-01.
Owner claim under test (verbatim, relayed by the lead): *"Asymmetric knots and links are more tosion higher
energy resistance"*.

## Objects

Hecke words [(c, d, g)] with c = 1, letter s_g + d = α σ_g + β σ_g⁻¹, β = −d/h, α = 1 − β. Every letter in
scope has d ∈ {0, −h/2, −h} (σ, the self-mirror midpoint, σ⁻¹).

Words (all from existing probes, unchanged):
- nucleons p = W_p, n = W_n (3 strands, `M.atom_braid_word_3A`);
- bound words for the pairs pp, pn, nn and the nuclei ²H = pn, ³H = pnn, ³He = ppn, ⁴He = pnpn, with
  couplers
  - T1 (Δ²_n · Π Δ⁻²_block) and T2 (R33² between adjacent cables), as in `f10j_unframed_rerun_probe.coupled`;
  - R33 single, chain and complete presentations, as fixed in `f10j_c_block_register.md` Amendment 1;
  - Brunnian bond: V(s)³ = (σ_s σ_{s+1}⁻¹)³ between adjacent nucleons, at s = 3j − 1
    (`f2c_gg_bond_links_probe.nucleus_word`, cell P).

## Measures

- Mirror W̄: each letter s + d ↦ s + (−h − d), i.e. α σ + β σ⁻¹ ↦ β σ + α σ⁻¹. With d/h ∈ {0, −½, −1}
  this is the bar involution (q ↦ q⁻¹, σ ↦ σ⁻¹ on the coefficients written in h), so τ̄(W)(q) = τ(W̄)(q).
- Chirality T_k(W) = J_k(W) − J_k(W̄) (unframed coloured trace, definition's per-letter unframing) and the
  relative chirality t_k(W) = T_k/(|J_k(W)| + |J_k(W̄)|) ∈ [−1, 1]. Zero for an amphichiral word.
- Resistance chirality c_k(W) = ln(R̂_k(W)/R̂_k(W̄)).
- Hecke writhe wr(W) = Σ_letters (α − β) (exact; ±1 on σ^{±1}, 0 on the midpoint), equal to the writhe on
  pure-braid words. Signature: computed only for pure-braid couplers, NOT for words with midpoint letters,
  where it is undefined; reported as such.
- Extra resistance ρ_k(W) = R̂_k(W)/Π R̂_k(pieces) = 1/κ_k (stretch-rule binding iff ρ > 1).
- Excess torsion Δt_k(W) = |t_k(W)| − mean over pieces |t_k(Y)|; likewise Δwr = |wr(W)| − Σ|wr(Y)|.

Colour: k = 1 for all words (TL route, `U.unframe` + `C.tau_tl`, and `U.rhatU`); k = 2, 3 for the 6-strand
words (pp, pn, nn) with F7's engine. Exact or mpmath/arb arithmetic only.

## Tests (decision rules fixed now)

H1 (owner claim, primary). Over the bound words at k = 1 (6 nucleon sets pp, pn, nn, pnn, ppn, pnpn × 5 couplers
T1, T2, chain, complete, Brunnian; chain = complete for pairs, so identical words are counted once: 27 words),
Spearman rank correlation between |t_1(W)| and ln ρ_1(W). **Supported iff ρ_S > 0 and the one-sided
permutation p-value (10⁵ permutations, fixed seed 20261201) is < 0.05; refuted iff ρ_S < 0 with p < 0.05
for the opposite sign; otherwise undecided.** The same test is reported for Δt_1, |c_1| and |wr| (diagnostics).
H2 (flavour split). Does |t| (or Δt) order pp, pn, nn as single-R33 binding does (pp most bound, nn least)?
Reported per coupler; "matches" iff the order is identical.
H3 (isospin mirror). Do ³H and ³He differ in t_1, c_1, wr? Reported with the differences.

No fitting, no choice of measure by result: every measure above is reported for every word.

## Amendment 1 (2026-12-01, during the run; before H1/H2/H3 were computed)

Seen before this amendment: the k = 1 rows for pp, pn, nn (all couplers) and for ³H with T1, T2, chain and
complete; the run then stopped on a spherogram error, a signature of a split diagram. No rank statistic was computed.

1. Brunnian couplers (lead, 2026-12-01): use F9's Lean-checked cabled couplers from PR #10576 (F9c,
   `f9c_brunnian_probe.py`, `cable()` of each cable word):
   - A = 3: B3-Bor, the cabled (X₀X₁⁻¹)³;
   - A = 4: B4-Com = [[A₀,A₁],A₂] and B4-sub = the Borromean on cables 0–2.
   - B3-Com = [A₀,A₁] is the same braid element as B3-Bor (F9c check), reported as a row but not counted twice.
   - Pairs have no Brunnian coupler.
   - The F2c bond V(3j−1)³ is kept as an extra coupler, "f2c-bond", because it differs from the F9c couplers.
2. Equal braid elements are counted once in H1. For pairs, T1 = Δ²₆Δ₃⁻²Δ₃⁻² equals R33² as an element; the k = 1 values
   coincide, as seen. The first-listed coupler is kept: T1 before T2, B3-Bor before B3-Com. Rows are still printed.
3. Signature of a split braid closure is computed additively over its split components (runs of connected
   generators).

## Amendment 2 (2026-12-01): formalise first (owner, owner-rulings #10604)

`computations/probes/mtower/f14b2_torsion.lean` defines the measures and proves their basic properties. It is sorry-free and depends only on
propext, Classical.choice and Quot.sound.
- `mirror` is an involution and commutes with concatenation and shift; it fixes the midpoint letter.
- `wr` is additive and mirror-odd.
- `T` and `tRel` are mirror-odd and vanish on amphichiral words; `|tRel| ≤ 1`.
- `T` is bilinear, not additive, under a multiplicative split union (`T_split`).
- The log-chirality is additive under split union (`logChi_split`); `c_k` is this log-chirality with J = R̂.
No measure, test or decision rule changes. No fitted or selected quantity is added.
