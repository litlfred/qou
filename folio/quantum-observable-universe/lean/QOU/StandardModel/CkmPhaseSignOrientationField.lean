/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.CkmCyclicSelectionRuleTexture

/-!
# The sign of the CKM phase is the orientation field of the coupling premise

`conj:ckm-hodge-dual-coupling` is stated as `VacuumMirrorCouplingPremise`
(`CkmCyclicSelectionRuleTexture` §14). Under it the down→up coupling is `X = r J` and the Jarlskog
plaquette is odd in `r` (`plaquette_odd_under_orientation_flip`). This file asks which datum of the
premise, of the vacuum algebra or of Bring's surface fixes the sign of `r`, following the
preregistration `computations/probes/ckm_cp_sign_fixer/PREREGISTRATION.md` (candidates F1–F7).

Results (all standard, over a commutative ring unless the premise class carries an order):

* F2, F4: `scalar_comm_multJ`, `hodgeJ_comm_multJ`: `S₅` (scalars on the multiplicity plane) and
  conjugation by the Hodge star `J` fix `r J`; they cannot tell `r` from `-r`.
* F1, F3: `pullback_multJ_eq`: `(r J)ᵀ E_s (r J) = -r² E_sᵀ`. The mirror condition, the deck
  `q ↦ q⁻¹` and the deformation parameter `s` see `r` only through `r²`.
* F5: `reflection_conj_multJ`: conjugation by the real structure `σ` (the orientation reversal of
  Bring) sends `r J` to `-r J`. It is the swap itself.
* `reversed_coupling_data` (the main statement): if the premise holds for `X`, then the
  orientation-reversed coupling `X' = σ X σ = -r J`, with the up hops conjugated, satisfies every
  field of the premise except one: the orientation field `0 < r c^u₁₂` becomes `r' c^u₁₂ < 0`. The
  Jarlskog plaquette changes sign. So `oriented_nonzero` (F7) is not implied by the other fields;
  it is where the sign of CP violation enters.
* F6: `hodge_image_coefficient_is_orientation`: if `J v = λ w` then `λ det(v, w) = |v|²`. Reading
  `r` against an eigenbasis `(v₊, v₋)` of `σ` (the copies `[2,1,1,1]^±`) gives the sign of `r`
  relative to the orientation of that basis, i.e. relative to the orientation of Bring. So the
  hypercharge orientation fixes only the relative sign `sign(J_CKM)·sign(Y)`, as the block says.
* `plaquette_witness_int`: at the consistency point of `vacuumMirrorCouplingPremise_consistent_int`
  the plaquette is `-96768`, and `96768` for the reversed data.

No field, order or limit is used beyond the ordered ring the premise class itself carries.

-- Ref: [dine-leigh-macintire1992]
-- Ref: [choi-kaplan-nelson1993]
-- Ref: [novichkov-penedo-petcov-titov2019-gcp]
-/

set_option autoImplicit false

namespace QOU.StandardModel.CkmPhaseSignOrientationField

open QOU.StandardModel.ComplexSkewCayleyJarlskog
open QOU.StandardModel.CkmCyclicSelectionRuleTexture
open QOU.StandardModel.CkmCyclicSelectionRuleTexture.PlaneEndo

section Ring

variable {R : Type*} [CommRing R]

/-- **F2: scalars commute with `r J`.** The `S₅` action on the multiplicity plane is by scalars. -/
theorem scalar_comm_multJ (c r : R) : comp (scalar c) (multJ r) = comp (multJ r) (scalar c) := by
  ext <;> simp [comp, scalar, multJ, mul_comm]

/-- **F4: the Hodge star commutes with `r J`.** -/
theorem hodgeJ_comm_multJ (r : R) : comp hodgeJ (multJ r) = comp (multJ r) hodgeJ := by
  ext <;> simp [comp, hodgeJ, multJ]

/-- **F1, F3: the mirror condition sees `r` only through `r²`.**
`(r J)ᵀ E_s (r J) = -r² E_sᵀ`. -/
theorem pullback_multJ_eq (s r : R) :
    pullback (multJ r) (vacuumE s) = smul (-(r * r)) (transpose (vacuumE s)) := by
  ext <;> simp [pullback, transpose, comp, multJ, vacuumE, smul]
  ring

/-- `r J` and `-r J` have the same pull-back of `E_s`. -/
theorem pullback_multJ_neg (s r : R) :
    pullback (multJ (-r)) (vacuumE s) = pullback (multJ r) (vacuumE s) := by
  rw [pullback_multJ_eq, pullback_multJ_eq]
  congr 1
  ring

/-- **F5: the real structure reverses `r J`.** `σ (r J) σ = (-r) J`. -/
theorem reflection_conj_multJ (a b r : R) (hab : a * a + b * b = 1) :
    comp (reflection a b) (comp (multJ r) (reflection a b)) = multJ (-r) := by
  rw [multJ_orientation_odd a b r hab]
  ext <;> simp [neg, multJ]

/-- **F6: the coefficient of the Hodge image is the orientation of the basis.** If `J v = λ w`
then `λ (v₁ w₂ - v₂ w₁) = v₁² + v₂²`. -/
theorem hodge_image_coefficient_is_orientation (v1 v2 w1 w2 l : R)
    (h1 : -v2 = l * w1) (h2 : v1 = l * w2) :
    l * (v1 * w2 - v2 * w1) = v1 * v1 + v2 * v2 := by
  linear_combination (-v1) * h2 + v2 * h1

end Ring

/-- **The orientation-reversed coupling satisfies every field but the orientation field.**
Under `VacuumMirrorCouplingPremise` with `r = X.e21`, the reversed coupling `X' = (-r) J`, which is
`σ X σ`, with up hops `w̄₁₂, w̄₂₃`:

1. `X' = σ X σ`, and `X'` is holomorphic and carries `E_s` to a multiple of `E_sᵀ`;
2. the up hops are the images of the same Clebsches under `X'`;
3. the orientation field fails strictly: `X'.e21 · c^u₁₂ < 0`;
4. the Jarlskog plaquette is negated.

All other fields (`deformed`, `real_structure`, `phid_pos`, `yd_pos`, `down_hops`) do not mention
`X` or the up hops, so they hold unchanged. -/
theorem reversed_coupling_data {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (s a b : R) (X : PlaneEndo R) (cu12 cu23 yd12 yd23 phid : R)
    (w12 w23 z12 z23 : CkmGauss R)
    [h : VacuumMirrorCouplingPremise s a b X cu12 cu23 yd12 yd23 phid w12 w23 z12 z23] :
    let X' := multJ (-X.e21)
    X' = comp (reflection a b) (comp X (reflection a b)) ∧
    comp X' hodgeJ = comp hodgeJ X' ∧
    (∃ μ : R, pullback X' (vacuumE s) = smul μ (transpose (vacuumE s))) ∧
    CkmGauss.conj w12 = CkmGauss.mul ⟨X'.e11, X'.e21⟩ ⟨cu12 * phid, 0⟩ ∧
    CkmGauss.conj w23 = CkmGauss.mul ⟨X'.e11, X'.e21⟩ ⟨cu23 * phid, 0⟩ ∧
    X'.e21 * cu12 < 0 ∧
    jarlskogPlaquette1122 (ckmTwoSectorNumer (CkmGauss.conj w12) (CkmGauss.conj w23) z12 z23) =
      - jarlskogPlaquette1122 (ckmTwoSectorNumer w12 w23 z12 z23) := by
  obtain ⟨hX, hw12, -, hw23, hz12, -, hz23, -⟩ :=
    vacuum_mirror_coupling_gives_phase_shape s a b X cu12 cu23 yd12 yd23 phid w12 w23 z12 z23
  have hor := h.oriented_nonzero
  refine ⟨?_, ?_, ⟨-(X.e21 * X.e21), ?_⟩, ?_, ?_, ?_, ?_⟩
  · conv_rhs => rw [hX]
    exact (reflection_conj_multJ a b X.e21 h.real_structure).symm
  · exact hodgeJ_comm_multJ (-X.e21) |>.symm
  · rw [pullback_multJ_eq]
    congr 1
    ring
  · rw [hw12]
    ext <;> simp [CkmGauss.conj, CkmGauss.mul, multJ, mul_assoc]
  · rw [hw23]
    ext <;> simp [CkmGauss.conj, CkmGauss.mul, multJ, mul_assoc]
  · show -X.e21 * cu12 < 0
    linarith
  · rw [hw12, hw23, hz12, hz23]
    have hflip := plaquette_odd_under_orientation_flip (X.e21 * cu12 * phid)
      (X.e21 * cu23 * phid) (yd12 * phid) (yd23 * phid)
    simpa [CkmGauss.conj] using hflip

/-- **The two orientations at the integer consistency point.** With `w = (i, i)` and `z = (2, 3)`
(the data of `vacuumMirrorCouplingPremise_consistent_int`) the plaquette is `-96768`; for the
reversed data `w̄ = (-i, -i)` it is `96768`. -/
theorem plaquette_witness_int :
    jarlskogPlaquette1122 (ckmTwoSectorNumer (R := ℤ) ⟨0, 1⟩ ⟨0, 1⟩ ⟨2, 0⟩ ⟨3, 0⟩) = -96768 ∧
    jarlskogPlaquette1122 (ckmTwoSectorNumer (R := ℤ) ⟨0, -1⟩ ⟨0, -1⟩ ⟨2, 0⟩ ⟨3, 0⟩) = 96768 := by
  constructor <;> rfl

/-! ## κ reduction: the plaquette at the premise hops (addendum, preregistered)

At the premise's hops (`X = r J`, so `w = (i r c^u_12 φ, i r c^u_23 φ)` and `z = (y^d_12 φ, y^d_23 φ)`)
the Jarlskog plaquette is `8 D_u D_d φ⁴ · r · G`, with `D_u, D_d > 0` and `G` even in `r`.
The leading part of `G` is `A · B`, `A = c^u_12 y^d_23 - c^u_23 y^d_12`,
`B = y^d_12 y^d_23 - r² c^u_12 c^u_23`; the rest carries a factor `φ²`. So the sign of `J_CKM` is
`sign r` (the orientation field) times `sign G`, and `sign G` is orientation-even: at small `φ` it is
`sign (A B)`, a sign of the Clebsch data alone. -/

/-- The orientation-even factor of the plaquette at the premise hops. -/
def kappaEvenFactor {R : Type*} [CommRing R] (r c12 c23 y12 y23 ph : R) : R :=
  (c12 * y23 - c23 * y12) * (y12 * y23 - r ^ 2 * c12 * c23) - ph ^ 2 * (-c12^4*c23*r^4*y23
     - c12^3*c23^2*r^4*y12 + c12^2*c23^3*r^4*y23 - 8*c12^2*c23*r^2*y12^2*y23
     + c12*c23^4*r^4*y12 + 8*c12*c23^2*r^2*y12*y23^2 - c12*y12^3*y23^2 + c12*y12*y23^4
     - c23*y12^4*y23 + c23*y12^2*y23^3 + ph^4*(c12^5*r^4*y12^3*y23^2 - c12^5*r^4*y12*y23^4
     + 2*c12^4*c23*r^4*y12^4*y23 - 7*c12^4*c23*r^4*y12^2*y23^3 + c12^4*c23*r^4*y23^5
     + c12^3*c23^2*r^4*y12^5 - 12*c12^3*c23^2*r^4*y12^3*y23^2 + 7*c12^3*c23^2*r^4*y12*y23^4
     - 7*c12^2*c23^3*r^4*y12^4*y23 + 12*c12^2*c23^3*r^4*y12^2*y23^3 - c12^2*c23^3*r^4*y23^5
     - c12*c23^4*r^4*y12^5 + 7*c12*c23^4*r^4*y12^3*y23^2 - 2*c12*c23^4*r^4*y12*y23^4
     + c23^5*r^4*y12^4*y23 - c23^5*r^4*y12^2*y23^3) + ph^2*(c12^5*r^4*y12*y23^2
     + 3*c12^4*c23*r^4*y12^2*y23 - 2*c12^3*c23^2*r^4*y12*y23^2 + 2*c12^2*c23^3*r^4*y12^2*y23
     + 3*c12^2*c23*r^2*y12^4*y23 + 2*c12^2*c23*r^2*y12^2*y23^3 - c12^2*c23*r^2*y23^5
     - 3*c12*c23^4*r^4*y12*y23^2 + c12*c23^2*r^2*y12^5 - 2*c12*c23^2*r^2*y12^3*y23^2
     - 3*c12*c23^2*r^2*y12*y23^4 - c23^5*r^4*y12^2*y23))

/-- **The plaquette at the premise hops factors as `r · G`.** Exact, over any commutative ring. -/
theorem plaquette_at_premise_hops {R : Type*} [CommRing R] (r c12 c23 y12 y23 ph : R) :
    jarlskogPlaquette1122 (ckmTwoSectorNumer ⟨0, r * c12 * ph⟩ ⟨0, r * c23 * ph⟩
      ⟨y12 * ph, 0⟩ ⟨y23 * ph, 0⟩) =
      8 * (1 + (r * c12 * ph) ^ 2 + (r * c23 * ph) ^ 2) * (1 + (y12 * ph) ^ 2 + (y23 * ph) ^ 2) *
        ph ^ 4 * r * kappaEvenFactor r c12 c23 y12 y23 ph := by
  dsimp [kappaEvenFactor, jarlskogPlaquette1122, ckmTwoSectorNumer, cayleySectorNumer,
    CkmMat3.mul, CkmMat3.sum3, CkmMat3.conjTranspose, CkmGauss.mul, CkmGauss.conj, CkmGauss.add,
    CkmGauss.ofReal, CkmGauss.scaleReal, CkmGauss.normSq]
  ring

/-- **`G` is orientation-even**: reversing `r` leaves it unchanged. -/
theorem kappaEvenFactor_even {R : Type*} [CommRing R] (r c12 c23 y12 y23 ph : R) :
    kappaEvenFactor (-r) c12 c23 y12 y23 ph = kappaEvenFactor r c12 c23 y12 y23 ph := by
  unfold kappaEvenFactor
  ring

/-- **At `φ = 0` order, `G` is `A · B`.** -/
theorem kappaEvenFactor_leading {R : Type*} [CommRing R] (r c12 c23 y12 y23 : R) :
    kappaEvenFactor r c12 c23 y12 y23 0 =
      (c12 * y23 - c23 * y12) * (y12 * y23 - r ^ 2 * c12 * c23) := by
  unfold kappaEvenFactor
  ring

/-- Integer check: `r = 1, c = (1, 1), y = (2, 3), φ = 1` is the witness point above. -/
theorem kappaEvenFactor_witness_int :
    kappaEvenFactor (R := ℤ) 1 1 1 2 3 1 = -288 := by
  unfold kappaEvenFactor
  norm_num

/-! ## The signs of `A` and `B` on Bring's Clebsches (addendum 2, preregistered)

Reading (a choice, stated in the preregistration): a hop is `⟨e_i, C(e_d) e_j⟩` for an
`A₅`-equivariant `C : W → End W`, in a unitary `C₅` eigenbasis, the same `C` in both sectors.

1. Character arithmetic (`a5_four_in_four_tensor_four`, `s5_W_not_in_W_tensor_W`): with the
   standard character tables, `4` occurs once in `4 ⊗ 4` for `A₅`, so `C` is unique up to a scalar,
   and `W = [2,1,1,1]` does not occur in `W ⊗ W` for `S₅`.
2. `C` is Bring's cubic `Σ x_k³`. In the `C₅` Fourier basis `e_q(k) = ω^{qk}` the componentwise
   product is `e_a ∘ e_b = e_{a+b}` (`fourier_mul`), so every allowed hop has one coefficient: the up
   and down Clebsches are proportional, `c^u = λ y^d`, and `y^d₁₂ = y^d₂₃` once both are positive.
3. Then `A = 0` (`kappa_A_zero_of_proportional`) and the plaquette carries `y₁₂² − y₂₃²`
   (`plaquette_at_proportional_clebsches`), so it vanishes (`plaquette_zero_on_bring_clebsches`).
   On Bring's Clebsches the premises give `J_CKM = 0` for every `r` and `φ`. -/

/-- `A₅` class sums of `χ₄³` (classes of sizes `1, 15, 20, 12, 12`, `χ₄ = 4, 0, 1, -1, -1`):
the multiplicity of `4` in `4 ⊗ 4` is `60 / 60 = 1`. -/
theorem a5_four_in_four_tensor_four :
    (1 * 4 ^ 3 + 15 * 0 ^ 3 + 20 * 1 ^ 3 + 12 * (-1) ^ 3 + 12 * (-1) ^ 3 : ℤ) = 1 * 60 := by
  norm_num

/-- `S₅` class sums of `χ_W³` for `W = [2,1,1,1] = [4,1] ⊗ sgn` (classes `e, (12), (12)(34),
(123), (123)(45), (1234), (12345)` of sizes `1, 10, 15, 20, 20, 30, 24`; `χ_W = 4, -2, 0, 1, 1, 0,
-1`): the multiplicity of `W` in `W ⊗ W` is `0`. -/
theorem s5_W_not_in_W_tensor_W :
    (1 * 4 ^ 3 + 10 * (-2) ^ 3 + 15 * 0 ^ 3 + 20 * 1 ^ 3 + 20 * 1 ^ 3 + 30 * 0 ^ 3 +
      24 * (-1) ^ 3 : ℤ) = 0 := by
  norm_num

/-- The `C₅` Fourier vectors `e_q(k) = ω^{qk}` multiply componentwise by adding charges. -/
theorem fourier_mul {R : Type*} [CommMonoid R] (ω : R) (a b k : ℕ) :
    ω ^ (a * k) * ω ^ (b * k) = ω ^ ((a + b) * k) := by
  rw [← pow_add, add_mul]

/-- With proportional Clebsches and equal hops, `A` vanishes. -/
theorem kappa_A_zero_of_proportional {R : Type*} [CommRing R] (lam y12 y23 : R) :
    (lam * y12) * y23 - (lam * y23) * y12 = 0 := by
  ring

/-- **The plaquette at proportional Clebsches** `c^u = λ y^d` carries `y₁₂² − y₂₃²`. -/
theorem plaquette_at_proportional_clebsches {R : Type*} [CommRing R] (r lam y12 y23 ph : R) :
    jarlskogPlaquette1122 (ckmTwoSectorNumer ⟨0, r * (lam * y12) * ph⟩ ⟨0, r * (lam * y23) * ph⟩
      ⟨y12 * ph, 0⟩ ⟨y23 * ph, 0⟩) =
      -16 * lam * ph ^ 6 * r * y12 ^ 2 * y23 ^ 2 * (y12 ^ 2 - y23 ^ 2) *
        (1 + ph ^ 2 * (y12 ^ 2 + y23 ^ 2)) *
        (1 + lam ^ 2 * ph ^ 2 * r ^ 2 * (y12 ^ 2 + y23 ^ 2)) *
        (2 * (lam * r) ^ 4 * ph ^ 4 * (y12 ^ 4 - 6 * y12 ^ 2 * y23 ^ 2 + y23 ^ 4) +
          2 * (lam * r) ^ 4 * ph ^ 2 * (y12 ^ 2 + y23 ^ 2) - (lam * r) ^ 4 +
          2 * (lam * r) ^ 2 * ph ^ 2 * (y12 ^ 2 + y23 ^ 2) - 4 * (lam * r) ^ 2 - 1) := by
  dsimp [jarlskogPlaquette1122, ckmTwoSectorNumer, cayleySectorNumer,
    CkmMat3.mul, CkmMat3.sum3, CkmMat3.conjTranspose, CkmGauss.mul, CkmGauss.conj, CkmGauss.add,
    CkmGauss.ofReal, CkmGauss.scaleReal, CkmGauss.normSq]
  ring

/-- **On Bring's Clebsches the Jarlskog plaquette vanishes**: equal hops `y₁₂ = y₂₃ = y` in the
down sector and `c^u = λ y^d` in the up sector give `J = 0` for every `r` and `φ`. -/
theorem plaquette_zero_on_bring_clebsches {R : Type*} [CommRing R] (r lam y ph : R) :
    jarlskogPlaquette1122 (ckmTwoSectorNumer ⟨0, r * (lam * y) * ph⟩ ⟨0, r * (lam * y) * ph⟩
      ⟨y * ph, 0⟩ ⟨y * ph, 0⟩) = 0 := by
  rw [plaquette_at_proportional_clebsches]
  ring

/-! ## What breaks the equal hops (addendum 3, preregistered)

The charge-`d` part of `W ⊗ W` is three-dimensional. In the `C₅` basis, with tensors
`s₁ = f_{3d} ⊗ f_{3d}` (hop `1 → 2`) and `s₂ = f_{4d} ⊗ f_{2d} + f_{2d} ⊗ f_{4d}` (hop `2 → 3`),
the `4` (Bring's cubic) is `s₁ + s₂`, the `5` is the vector of `Sym² W` orthogonal to it,
`2 s₁ − s₂` (`five_orthogonal_to_four`: norms `|s₁|² = 1`, `|s₂|² = 2`), and the `3` or `3'` is
antisymmetric and has no `1 → 2` hop. So the hop pairs are `4 : (1, 1)`, `5 : (2, −1)`,
`3, 3' : (0, 1)`, and a coupling `4 + t·5` has hops `(1 + 2t, 1 − t)`.

Sector scalars (hypercharge, the weak-doublet weight `q^{±1}`, a conjugate Higgs) multiply both hops
of a sector by one number, so they keep `c^u ∝ y^d` and `J = 0`
(`plaquette_zero_on_bring_clebsches`). What breaks the equal hops is a difference in `5`-content:
`A` is `3 λ μ (t_u − t_d)` (`kappa_A_of_five_content`). -/

/-- The `5` hop vector `(2, −1)` is orthogonal to the `4` hop vector `(1, 1)` for the norms
`|s₁|² = 1`, `|s₂|² = 2`. -/
theorem five_orthogonal_to_four : (2 : ℤ) * 1 * 1 + (-1) * 1 * 2 = 0 := by
  norm_num

/-- **`A` measures the difference in `5`-content.** Up hops `λ (1 + 2t_u, 1 − t_u)`, down hops
`μ (1 + 2t_d, 1 − t_d)`. -/
theorem kappa_A_of_five_content {R : Type*} [CommRing R] (lam mu tu td : R) :
    (lam * (1 + 2 * tu)) * (mu * (1 - td)) - (lam * (1 - tu)) * (mu * (1 + 2 * td)) =
      3 * lam * mu * (tu - td) := by
  ring

/-- **Integer witnesses: up in `5`, down in `4` gives a non-zero plaquette.** Up Clebsches
`λ (2, −1)`, down hops `μ (1, 1)`, `r = φ = 1`: at `(λ, μ) = (2, 1)` the plaquette is `172368`,
at `(2, 2)` it is `−15458688`. Away from small hops the sign also depends on the magnitudes. -/
theorem plaquette_five_vs_four_int :
    jarlskogPlaquette1122 (ckmTwoSectorNumer (R := ℤ) ⟨0, 4⟩ ⟨0, -2⟩ ⟨1, 0⟩ ⟨1, 0⟩) = 172368 ∧
    jarlskogPlaquette1122 (ckmTwoSectorNumer (R := ℤ) ⟨0, 4⟩ ⟨0, -2⟩ ⟨2, 0⟩ ⟨2, 0⟩) =
      -15458688 := by
  constructor <;> rfl

/-! ## Modular forms on Bring carry `5`s (addendum 4, preregistered; scope a)

Bring's surface is the compactification of `H / H₄(5)` (Hecke group `H₄ = (2, 4, ∞)`, 24 cusps).
The holomorphic Lefschetz formula, run exactly in
`computations/probes/ckm_cp_sign_fixer/bring_modular_forms_a5_content.py`, gives the traces of the
`A₅` classes `e, (12)(34), (123), 5A, 5B` (sizes `1, 15, 20, 12, 12`):
`S₂ = H⁰(K)` : `4, 0, 1, −1, −1`; `M₂ = H⁰(K(D))` : `27, −1, 0, 2, 2`;
`S₄ = H⁰(K²(D))` : `33, 1, 0, −2, −2`. The lemmas below are the class sums against
`χ₅ = 5, 1, −1, 0, 0` and `χ₄ = 4, 0, 1, −1, −1`: `S₂` has no `5` and one `4`; `M₂` has two `5`s;
`S₄` has three `5`s and three `4`s. So the modular structure on Bring permits a `5` in a coupling
(from weight 2 Eisenstein series or weight 4 cusp forms), but its size `t` is a ratio of form values
at the modulus, which no symmetry fixes, and the corpus assigns no weights to quark fields. -/

/-- `S₂ = H^{1,0}` has no `5`: `60 ⟨χ_{S₂}, χ₅⟩ = 0`. -/
theorem s2_five_content : (1 * 4 * 5 + 15 * 0 * 1 + 20 * 1 * (-1) + 12 * (-1) * 0 +
    12 * (-1) * 0 : ℤ) = 0 * 60 := by
  norm_num

/-- `S₂` has one `4`. -/
theorem s2_four_content : (1 * 4 * 4 + 15 * 0 * 0 + 20 * 1 * 1 + 12 * (-1) * (-1) +
    12 * (-1) * (-1) : ℤ) = 1 * 60 := by
  norm_num

/-- `M₂` has two `5`s. -/
theorem m2_five_content : (1 * 27 * 5 + 15 * (-1) * 1 + 20 * 0 * (-1) + 12 * 2 * 0 +
    12 * 2 * 0 : ℤ) = 2 * 60 := by
  norm_num

/-- `S₄` has three `5`s. -/
theorem s4_five_content : (1 * 33 * 5 + 15 * 1 * 1 + 20 * 0 * (-1) + 12 * (-2) * 0 +
    12 * (-2) * 0 : ℤ) = 3 * 60 := by
  norm_num

/-- `S₄` has three `4`s. -/
theorem s4_four_content : (1 * 33 * 4 + 15 * 1 * 0 + 20 * 0 * 1 + 12 * (-2) * (-1) +
    12 * (-2) * (-1) : ℤ) = 3 * 60 := by
  norm_num

/-- The golden-ratio parts cancel in the `3`-multiplicity of `S₄`: with `χ₃ = 3, −1, 0, φ, 1 − φ`,
`60 ⟨χ_{S₄}, χ₃⟩ = 60` for every `φ`. -/
theorem s4_three_content {R : Type*} [CommRing R] (φ : R) :
    1 * 33 * 3 + 15 * 1 * (-1) + 20 * 0 * 0 + 12 * (-2) * φ + 12 * (-2) * (1 - φ) = (1 * 60 : R) := by
  ring

end QOU.StandardModel.CkmPhaseSignOrientationField
