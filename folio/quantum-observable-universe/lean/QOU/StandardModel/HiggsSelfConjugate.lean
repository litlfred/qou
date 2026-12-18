import QOU.StandardModel.GoldstoneChargeGrading
import QOU.StandardModel.HiggsCupCapChannel

/-!
# The Higgs is its own antiparticle (braided monoidal reading)

Candidate reading (owner's choice, card 2026-12-13: "the Higgs is its own antiparticle").

In `V ⊗ V*` the Higgs is the singlet: the image of the coevaluation (cup) `𝟏 → V ⊗ V*`,
read back by the evaluation (cap). Its antiparticle is the same channel of `V* ⊗ V** ≅ V* ⊗ V`,
which is again the unit `𝟏`, since `𝟏* ≅ 𝟏`. So self-conjugacy of the Higgs is the statement
that the unit object is self-dual, and the channel projector `e = q - σ` is what the
pivotal rotation and the mirror both fix.

What is proved here (ring level):

* `cupcap_self_conjugate`: the cup–cap is fixed by the mirror
  (re-export of `HiggsCupCapChannel.cupcap_mirror_fixed`).
* `conj_fixed_iff`: charge conjugation `c ↦ -c` fixes exactly the charge-`0` channel.
* `mirror_fixed_iff`: for generic `q` (`q² ≠ qi²`), the mirror fixes a piece of the adjoint
  channel exactly when its charge is `0`. So in the adjoint triple only the neutral piece is
  self-conjugate; the two charged pieces are each other's antiparticle.
* `higgs_qdim_mirror`: the Higgs channel's eigenvalue `[2] = q + qi` (from `e² = [2] e`) is
  mirror-invariant.

What this does NOT separate: the neutral adjoint piece (read as the longitudinal `Z`) is also
self-conjugate. The Higgs differs from it by being the unit summand (the singlet, no weight),
not by self-conjugacy alone. The matching of channels to particles remains an identification.

Ring-first, no division, no `sorry`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.HiggsSelfConjugate

open QOU.StandardModel.GoldstoneChargeGrading

/-- The cup–cap channel is mirror-fixed. -/
theorem cupcap_self_conjugate {A : Type*} [Ring A] (σ σi q qi : A)
    (hinv : σi = σ - (q - qi)) : qi - σi = q - σ :=
  QOU.StandardModel.HiggsCupCapChannel.cupcap_mirror_fixed σ σi q qi hinv

/-- Charge conjugation `c ↦ -c` fixes a charge exactly when it is `0`. -/
theorem conj_fixed_iff (c : ℤ) : -c = c ↔ c = 0 := by omega

/-- For generic `q` (`q² ≠ qi²`), the mirror fixes the charge-`c` piece of the adjoint channel
    exactly when `c = 0`. -/
theorem mirror_fixed_iff {R : Type*} [CommRing R] (q qi : R) (hgen : q ^ 2 ≠ qi ^ 2)
    (c : ℤ) (hc : c ∈ charges) : piece qi q c = piece q qi c ↔ c = 0 := by
  simp only [charges, Finset.mem_insert, Finset.mem_singleton] at hc
  rcases hc with rfl | rfl | rfl
  · exact ⟨fun h => absurd h.symm hgen, fun h => absurd h (by decide)⟩
  · exact ⟨fun _ => rfl, fun _ => rfl⟩
  · exact ⟨fun h => absurd h hgen, fun h => absurd h (by decide)⟩

/-- The Higgs channel eigenvalue `[2] = q + qi` is mirror-invariant. -/
theorem higgs_qdim_mirror {R : Type*} [CommRing R] (q qi : R) : qi + q = q + qi :=
  add_comm qi q

/-! ### Boson `T(2,8)` versus field `4₁`

The dictionary assigns the Higgs boson the braid `σ⁸ ∈ B₂` (closure `T(2,8)`) and the Higgs
field the figure-eight knot `4₁`. The two behave differently under the mirror. -/

/-- The Jones polynomial of `4₁`, `q⁴ - q² + 1 - q⁻² + q⁻⁴` (written with `qi = q⁻¹`), is
    mirror-invariant: the Higgs field is amphichiral, so it is its own mirror image. -/
theorem fig8_jones_mirror {R : Type*} [CommRing R] (q qi : R) :
    qi ^ 4 - qi ^ 2 + 1 - q ^ 2 + q ^ 4 = q ^ 4 - q ^ 2 + 1 - qi ^ 2 + qi ^ 4 := by ring

/-- The boson word `σ⁸` is chiral for generic `q`: on the symmetric channel it acts by `q⁸`
    and its mirror `σ⁻⁸` by `qi⁸`; these agree only if `q¹⁶ = 1`. -/
theorem boson_chiral {R : Type*} [CommRing R] (q qi : R) (hq : q * qi = 1)
    (hgen : q ^ 16 ≠ 1) : q ^ 8 ≠ qi ^ 8 := by
  intro h
  apply hgen
  have : q ^ 16 = (q * qi) ^ 8 := by
    rw [mul_pow, ← h]; ring
  rw [this, hq, one_pow]

/-- Its mirror-even part `q⁸ + qi⁸` is mirror-invariant: the self-conjugate content of the
    boson word is its bar-even (`A₊`) part. -/
theorem boson_even_part_mirror {R : Type*} [CommRing R] (q qi : R) :
    qi ^ 8 + q ^ 8 = q ^ 8 + qi ^ 8 := add_comm _ _

end QOU.StandardModel.HiggsSelfConjugate
