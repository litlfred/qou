# The slope integer along Kashaev's sequence (preregistered 2026-12-29, before any value below)

Owner, 2026-12-29 08:01Z: "continue sibling follow on work". Constraint: #20925 (`prop:log-mass-slope-not-volume`). For a fixed braid class, a log-mass slope V/ħ² forces V = 0. The slope can hold only along Kashaev's sequence, where the colour N grows and q = e^{2πi/N}.

## Definition (fixed here)
For a word w, let L(w) be the link the law reads, and ⟨L⟩_N its Kashaev invariant (the N-coloured Jones polynomial at q = e^{2πi/N}, normalised by the unknot). Put
  n(w) = lim_{N→∞} (2π/N)·log|⟨L(w)⟩_N| / Vol(4₁).
Where the volume conjecture holds, n(w) = Vol(S³ ∖ L(w))/Vol(4₁), the simplicial volume in units of Vol(4₁).

The only freedom is the choice of L(w). It is fixed here, once for all words, to the options the corpus already uses:
- K1: L(w) is the closure ŵ (the particle's own link);
- K2: L(w) is ŵ together with the braid axis, whose complement is the bundle of w over the three-punctured disk.

Objects: proton V³. Muon: its connector V (as in #19859's count rule) and, separately, its law word V². Both are reported, and neither is chosen by its value.

## Pass criterion
The definition fixes the slope integer only if, under K1 or K2, it gives exactly 1 for a muon object and exactly 2 for the proton, with no further choice. Otherwise the result is recorded as "the Kashaev definition does not fix the integer", and the work stops there.
