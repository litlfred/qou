import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.BaseLoopOffLoop
import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.Defs

/-!
# The comparison of two links is even: `exists_pair_data`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Parity`.

Archimedean step: T2 `exists_pair_data`

-- Ref: [dgkmsv2009] Theorem A.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

variable {D : (E3 → ℍ[ℝ]) → ℤ}

/-- The data of a pair of knots: the comparison with a second pair. -/
lemma exists_pair_data (hD : IsDegree D) {X Y X' Y' : ℝ → S3} (h : KnotPair X Y) (h' : KnotPair X' Y') {r : ℤ} (hr : IsLink X Y r) (hr' : IsLink X' Y' r)
    (b : Off X Y) (b' : Off X' Y') : ∃ (P Q : PathHom (Off X Y) ℤ) (ζ : (ℝ → S3) → ℤ) (P' Q' : PathHom (Off X' Y') ℤ) (ζ' : (ℝ → S3) → ℤ),
      IsLoopInv X Y r D b P Q ζ ∧ IsLoopInv X' Y' r D b' P' Q' ζ' ∧ ∃ (cx cy cx' cy' : ℝ → S3) (i j : ℤ), OffLoop X Y r cx 0 1 ∧ OffLoop X Y r cy 1 0 ∧
        OffLoop X' Y' r cx' 0 1 ∧ OffLoop X' Y' r cy' 1 0 ∧ IsConjTwist D (charQ X Y cx) (charQ X' Y' cx') i ∧ IsConjTwist D (charQ X Y cy) (charQ X' Y' cy') j ∧
        ∀ {c c' : ℝ → S3} {p q : ℤ}, BaseLoop X Y b c → BaseLoop X' Y' b' c' → LoopDegs X Y r c p q → LoopDegs X' Y' r c' p q →
          IsConjTwist D (charQ X Y c) (charQ X' Y' c') (ζ c - ζ' c' + (q * i + p * j)) := by
  haveI := pathConnected_off h
  haveI := pathConnected_off h'
  obtain ⟨P, Q, lk⟩ := exists_isLk h.curves hr
  obtain ⟨P', Q', lk'⟩ := exists_isLk h'.curves hr'
  obtain ⟨⟨m, m1, m2⟩, n, n1, n2⟩ := exists_meridians h hr lk b
  obtain ⟨⟨m', m1', m2'⟩, n', n1', n2'⟩ := exists_meridians h' hr' lk' b'
  have dm := lk.degs m
  have dn := lk.degs n
  have dm' := lk'.degs m'
  have dn' := lk'.degs n'
  rw [m1, m2] at dm
  rw [n1, n2] at dn
  rw [m1', m2'] at dm'
  rw [n1', n2'] at dn'
  have bm := baseLoop_pLoop m
  have bn := baseLoop_pLoop n
  have bm' := baseLoop_pLoop m'
  have bn' := baseLoop_pLoop n'
  obtain ⟨ζ, ζ', ⟨hζ, z1, z2⟩, ⟨hζ', z1', z2'⟩, i, j, ti, tj, law⟩ := exists_compare hD h.curves h'.curves hr hr' bm dm bn dn bm' dm' bn' dn'
  exact ⟨P, Q, ζ, P', Q', ζ', .of_zeta h hr lk hζ m1 m2 n1 n2 z1 z2, .of_zeta h' hr' lk' hζ' m1' m2' n1' n2' z1' z2', _, _, _, _, i, j,
    bm.offLoop dm, bn.offLoop dn, bm'.offLoop dm', bn'.offLoop dn', ti, tj, law⟩

end QOU.TripleLinking
