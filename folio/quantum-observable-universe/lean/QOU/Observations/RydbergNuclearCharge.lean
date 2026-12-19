import Mathlib.Tactic

/-!
# QOU.Observations.RydbergNuclearCharge — the `Z²` of hydrogen-like ions from charge additivity

`prop:rydberg-scale-balance` gives the level energy `E_n = −κ²/(4τn²)` for one unit of nuclear
charge. Under its hypothesis "both degrees from one Laplacian", a source `J` couples linearly to
a field and two sources interact through the inverse kernel `G` (`RydbergPressureGreen`). This
file shows that a point nucleus of `Z` protons and `N` neutrons then has Coulomb coefficient
`Z · κ`, so the minimum is `Z²` times the one-proton minimum.

1. *Strand charges, cleared of the 3* (`threeCharge`, `threeCharge_block`): with `3Q(u) = 2`
   and `3Q(d) = −1`, a three-strand block with `a` up strands has `3Q = 3(a − 1)`: proton `3`,
   neutron `0` (`coulomb-charge`). No fraction is used.
2. *Charge adds* (`nucleus_threeCharge`): a nucleus of `Z` protons and `N` neutrons has
   `3Q = 3Z`.
3. *The cross term is linear in the nuclear source* (`cross_smul`, `kappa_nucleus`): for a point
   nucleus every proton has the same source vector `J_p`, so `J_N = Z • J_p` and the
   electron–nucleus term is `Z` times the one-proton term.
4. *The minimum scales as `Z²`* (`min_scale`): division-free, if `m · (4τn²) = −κ²` then
   `(Z² m) · (4τn²) = −(Zκ)²`.

Inputs, as in `prop:rydberg-scale-balance`: the Green-function hypothesis and the strand charge
assignment of `coulomb-charge` (whose Coulomb pair term needs the mixing angle and the removal of
the `Z`-boson term, not derived). The point nucleus is the approximation whose correction, like
the reduced mass, is omitted. No measured value enters.
-/

namespace QOU.Observations.RydbergNuclearCharge

/-- Quark strands. -/
inductive Strand
  | up
  | down
  deriving DecidableEq

/-- Three times the strand charge `Q = T₃ + B/2`: `u ↦ 2`, `d ↦ −1`. -/
def threeCharge : Strand → ℤ
  | .up => 2
  | .down => -1

/-- **Block charge.** A three-strand block with `a` up strands (and `3 − a` down) has
`3Q = 3(a − 1)`. -/
theorem threeCharge_block (a : ℕ) (ha : a ≤ 3) :
    (a : ℤ) * threeCharge .up + ((3 - a : ℕ) : ℤ) * threeCharge .down = 3 * ((a : ℤ) - 1) := by
  simp only [threeCharge]
  push_cast [ha]
  ring

/-- Proton (`uud`) has `3Q = 3`, neutron (`udd`) has `3Q = 0`. -/
theorem proton_neutron :
    ([Strand.up, .up, .down].map threeCharge).sum = 3 ∧
    ([Strand.up, .down, .down].map threeCharge).sum = 0 := by
  decide

/-- **Charge adds.** `Z` protons and `N` neutrons carry `3Q = 3Z`. -/
theorem nucleus_threeCharge (Z N : ℕ) :
    (Z : ℤ) * ([Strand.up, .up, .down].map threeCharge).sum
      + (N : ℤ) * ([Strand.up, .down, .down].map threeCharge).sum = 3 * Z := by
  rw [proton_neutron.1, proton_neutron.2]
  ring

section Cross

variable {K : Type*} [CommRing K] {n : Type*} [Fintype n]

/-- Kernel action `(G J)_i = ∑_j G_ij J_j` and pairing `⟨u, v⟩ = ∑_i u_i v_i`
(the same shapes as `RydbergPressureGreen.apply`, `.pair`). -/
def apply (G : n → n → K) (J : n → K) (i : n) : K := ∑ j, G i j * J j

def pair (u v : n → K) : K := ∑ i, u i * v i

/-- The pairing is linear in its second argument. -/
theorem cross_smul (u J : n → K) (c : K) : pair u (c • J) = c * pair u J := by
  simp only [pair, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  ring

/-- Sources add: the cross term of a sum of proton sources is the sum of the cross terms. -/
theorem cross_add (u J J' : n → K) : pair u (J + J') = pair u J + pair u J' := by
  simp only [pair, Pi.add_apply, mul_add, Finset.sum_add_distrib]

/-- **Point nucleus.** If all `Z` protons sit at one site, with the same source `J_p`, and the
neutrons carry no charge, the nuclear source is `∑_{k<Z} J_p + ∑_{k<N} 0`, and its cross term
with the electron field `G J_e` is `Z` times the one-proton cross term. -/
theorem kappa_nucleus (G : n → n → K) (Je Jp : n → K) (Z N : ℕ) :
    pair (apply G Je) ((∑ _k : Fin Z, Jp) + ∑ _k : Fin N, (0 : n → K))
      = (Z : K) * pair (apply G Je) Jp := by
  rw [Finset.sum_const_zero, add_zero, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    ← Nat.cast_smul_eq_nsmul K, cross_smul]

end Cross

/-- **The minimum scales as `Z²`.** Division-free form of `E = −κ²/(4τn²)`: if `m` is the
one-proton minimum, `m · (4τn²) = −κ²`, then `Z² m` is the minimum for coefficient `Zκ`. -/
theorem min_scale {K : Type*} [CommRing K] (τ κ m nn Z : K) (hm : m * (4 * τ * nn) = -κ ^ 2) :
    (Z ^ 2 * m) * (4 * τ * nn) = -(Z * κ) ^ 2 := by
  linear_combination Z ^ 2 * hm

end QOU.Observations.RydbergNuclearCharge
