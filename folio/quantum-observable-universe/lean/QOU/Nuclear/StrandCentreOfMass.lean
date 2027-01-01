/-
Copyright (c) 2026 Carl Leitner. All rights reserved.
Released under CC BY 4.0.

# The centre-of-mass harmonic of the strand network

For the strand-network form `E(x) = m² · Σᵢ xᵢ² + Σ_{bonds} (x_a - x_b)²`
(`QOU.Nuclear.StrandHarmonic.energy`), the uniform displacement `x = c · 1` moves every site
together, so every bond difference vanishes and only the on-site mass term is left:

  `E(c · 1) = m² · (n · c²)`.

So the uniform (centre-of-mass) harmonic has squared frequency exactly `m²`, on every contact
graph and for every number of sites `n`. Its zero-point energy is therefore the same at every A.
That is the network's own recoil term. Its size in MeV needs an energy unit, which is not fixed
here (bean `qou-rrjd`; `docs/audits/2026-12-29-strand-recoil-and-site-spread.md`).

Ring-first: any commutative ring.
-/
import QOU.Nuclear.StrandHarmonicNetwork

namespace QOU.Nuclear.StrandHarmonic

open Finset

/-- The uniform displacement carries no bond energy: only the on-site mass term remains. -/
theorem energy_uniform {K : Type*} [CommRing K] {n : ℕ} (bonds : List (Fin n × Fin n))
    (m2 c : K) : energy bonds m2 (fun _ => c) = m2 * ((n : K) * c ^ 2) := by
  have hb : (bonds.map fun e : Fin n × Fin n => ((fun _ : Fin n => c) e.1 - (fun _ : Fin n => c) e.2) ^ 2).sum = 0 := by
    simp
  unfold energy
  rw [hb, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, add_zero]

/-- The uniform mode's Rayleigh quotient is exactly `m²`: `E(c·1) = m² · ‖c·1‖²`, independent of the
graph and of the number of sites. -/
theorem energy_uniform_eq_massSq_norm {K : Type*} [CommRing K] {n : ℕ}
    (bonds : List (Fin n × Fin n)) (m2 c : K) :
    energy bonds m2 (fun _ => c) = m2 * ∑ _i : Fin n, c ^ 2 := by
  rw [energy_uniform, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]

end QOU.Nuclear.StrandHarmonic
