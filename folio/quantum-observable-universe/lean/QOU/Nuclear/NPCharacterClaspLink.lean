import QOU.MassTheory.NucleonCharacterChannels

/-!
# The N26 neutron–proton Markov difference is the γγ clasp ratio (2026-12-25)

`QOU.MassTheory.NucleonCharacterChannels` (N26, characters) writes the single-wrap nucleons as
different elements of `H₃(q)` and shows that at convention D (`z = q³/(q²+1)`, the K-density
Markov trace) their traces differ only in the trivial channel. Combined with
`chi3_twoProton` this is

  `2q · tr(n − p) = −h · (q⁴+1)/(q²+1)`,  `h = q − q⁻¹`  (`markov_np_eq_clasp`),

and `(q⁴+1)/(q²+1)` is the γγ clasp ratio of the bound electron
(`QOU.Nuclear.NPBoundElectronVacuumRing.clasp_split`: `q·(δ²−2)/δ`, `δ = [2]`). So with K kept in
the density, the N26 normal forms already separate the two nucleons, and the separation is
`−h/(2q)` times the clasp factor. Stated division-free over a commutative ring with `q * qi = 1`
and `w * (q²+1) = 1`; doubled nucleons as in N26. No measured value.
-/

namespace QOU.Nuclear.NPCharacterClaspLink

open QOU.MassTheory.NucleonCharacterChannels

variable {R : Type*} [CommRing R]

theorem markov_np_eq_clasp (q qi w : R) (hq : q * qi = 1) (hw : w * (q ^ 2 + 1) = 1) :
    (q ^ 2 + 1) * (markovTr q qi (q ^ 3 * w) (twoNeutron q qi)
        - markovTr q qi (q ^ 3 * w) (twoProton q qi))
      = -((q - qi) * qi) * (q ^ 4 + 1) := by
  have h := markov_trace_neutron_sub_proton q qi w hq hw
  rw [chi3_twoProton q qi hq] at h
  linear_combination w * h
    - ((q ^ 2 + 1) * (markovTr q qi (q ^ 3 * w) (twoNeutron q qi)
        - markovTr q qi (q ^ 3 * w) (twoProton q qi)) + (q - qi) * qi * (q ^ 4 + 1)) * hw

end QOU.Nuclear.NPCharacterClaspLink
