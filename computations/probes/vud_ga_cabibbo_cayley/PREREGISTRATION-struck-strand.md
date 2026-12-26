# Preregistration addendum 3: where does the Markov premise of g_A live?

Written 2026-12-26, before any Lean for this question. Thread "Derive generations, chirality and
mixing". No measured value is used, and no option is chosen by closeness to data.

## Question
After the restatement (PR #19842), g_A^(0) = (5/3)·τ̂(f₂). The one premise left is that the depletion
is read in the Markov state on TL₃ rather than in, for example, the nucleon (2,1) block state.
Is that premise forced? If not, what is the smallest statement it is equivalent to?

## Claims fixed now
- S1 (struck-strand closure). Let Ê: TL₃ → TL₂ be the normalised categorical partial trace on the
  third (struck) strand: Ê(1) = 1, Ê(U₁) = U₁, Ê(U₂) = δ⁻¹, Ê(U₁U₂) = Ê(U₂U₁) = δ⁻¹U₁. For any
  normalised functional t₂ on TL₂, the functional t = t₂∘Ê on TL₃ is a trace if and only if
  t₂(U₁) = δ⁻¹, and then t is the Jones (Markov) trace. Expected: TRUE. Cyclicity carries the δ⁻¹
  of the closed struck strand onto the spectator pair.
- S2 (converse). Every Markov trace on TL₃ has the form t₂∘Ê. Expected: TRUE.
- S3 (the nucleon block is not of this form). The normalised nucleon block state χ₍₂,₁₎/2 is not
  t₂∘Ê for any t₂ when δ² ≠ 2. Expected: TRUE. This follows from S1 and the Markov criterion
  already on main.
- S4 (stability does not force it; literature). Positive extremal normalised traces on TL_∞ at
  generic δ form a one-parameter family (Wassermann 1981; Moore, J. Algebra 2024, Cor. 3.10).
  So consistency across strand counts with positivity does not pick the Markov trace. Cited, not
  formalised.

## Reading rule
- If S1–S3 hold, the premise is restated exactly as "the struck quark's strand is closed by the
  bare categorical trace". That is a statement local to one strand. The nucleon block reading
  violates it. Record it as a named premise; it is not forced.
- If S1 fails, report that.
