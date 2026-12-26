/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesAsymptotics.TendstoOsc

/-!
# The asymptotics of the symbols of isosceles tetrahedra

With `n₀₁ = 2 j`, where `(2 j + 1) h` tends to a positive length, the normalised symbol is close to the oscillating
function (`IsoSeq.tendsto_osc`). The proof starts at a fixed `j = M`, where the limit is a Legendre polynomial,
uses the Laplace–Heine asymptotics for large `M`, and the transport from `M` to `j`.
-/
