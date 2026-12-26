`StrangeDownRatioAnyWord` reads the value $2^c$ off `CategoricalMassAtOne.mass_at_one`, then proves
$23 \nmid 2^a 3^b$ (`twentythree_not_dvd`), so $2^a 3^b \ne 23 \cdot 2^c 3^d$ (`colour_counts_ne_target`)
and no word-mass ratio equals the target (`word_mass_ratio_ne_target`). The jet weights are handled by
`jet_up_ne_target` and `jet_down_ne_target`.

For the generation-word reading, `StrangeDownRatioFromGenerationWords.ringNum_eval_one` gives
$3 + (-1)^n$ at $q = 1$, `target_eval_one` gives $23$, and `no_ring_ratio_eq_target`, together with its two
jet variants, excludes every ratio of ring numbers.
