# Preregistration: does the colour-labelled mass (N30) separate muon/W and tau/Z? (backup D)

Owner card 2026-12-07, option D, run as a backup after A and C (author-decision-card step 6).
Committed before the Lean check is written.

Question: under `ColourSingletChannelRule` (N30), is the colour factor `F_colour` different on
the muon `σ₁⁴σ₂⁻¹` (labels lepton³) and on the `W` word `σ₁⁴` (labels boson²), and likewise
tau/Z?

Prediction fixed in advance: all four words are colourless (no strand carries colour), so the rule
gives `F_colour = 1` on each, and the colour factor does **not** separate them (Negative for the
colour reading). Any separation under N30 then comes from the weak label only (the boson strand
read as its 2-cable), which is a strand-count statement like option C.

Pass/fail: a Lean proof that `F = 1` on all four under the class = Negative confirmed; a proof of
`F ≠ 1` on any = the colour reading separates. No measured value enters.
