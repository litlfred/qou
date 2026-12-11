# Choice (a): radial levels = one-strand framings (F9, 2026-12-01)

Pre-registered with the M_tower lead (bean qou-uptl). Owner directive: "try to resolve all over the open gaps".
Choice (a) splits into three sub-claims.

| sub-claim | verdict | evidence |
|---|---|---|
| (a-w) the weight of framing level m is K_m = q^{−(2m+1)} | **DERIVED** | In the def's per-strand normalisation a positive kink multiplies the Markov value by θ₊ = [2]·z_D = q² and a negative one by θ₋ = q⁻² (Lean `theta_plus`, `theta_minus`). The def's framing factor (1+q²)ⁿq^{−n−2w} cancels the kinks exactly: the m-kinked unknot σ₁⋯σ_m has normalised value [2] for every m (`kinked_unknot_normalised`; exact sympy for m ≤ 5). So the de-framing weight of framing m is q^{−1}·θ₊^{−m} = q^{−(2m+1)} (`level_weight_eq_deframing`). Here q^{−1} is the per-strand prefactor that stabilisation forces (`levels_forced_by_stabilisation`, #10543) |
| (a-c) the framings are m ≥ 0 (one chirality) | **DERIVED from finiteness at q > 1** | The negative framings carry weights q^{2m+1} ≥ q; for x > 0 their terms are ≥ ln(1 + x) > 0, so the series diverges (Lean `negative_framings_not_summable`). The m ≥ 0 side is summable (`slotF_summable`) |
| (a-0) the slot's radial structure IS the framed one-strand tower (a product over framings) | **CHOSEN** | The def is linear and log-free and assigns every framing of the unknot the same normalised value, so it carries no "sum over framings" of its own. Within this budget no def-internal mechanism, such as a partial trace over a framed strand, produces the product. Together with (S2), the exclusion statistic, this is the remaining named choice |

**Net:** of choice (a), the weights and the chirality are now derived. The residual choice is (a-0) plus (S2): the slot is an exclusion gas over the framing tower of one strand.
Under (a-0) and (S2), the slot functional, and with it P_f, follows from the def plus stabilisation, convention D, extensivity and finiteness.

Files: probe `framing_levels_probe.py` (+ `.out.txt`); Lean `QOU/MassTheory/MTower/FramingLevels.lean` (no sorry, standard axioms).
Card proposal: restate bean qou-uptl as "(a-0) + (S2)"; no paper change unless the owner wants the derived weight/chirality stated in conj:mtower-verma-origin's author note.
