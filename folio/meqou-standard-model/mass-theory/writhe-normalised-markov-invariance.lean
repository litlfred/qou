import MassEndomorphism.MarkovTraceHeckeFunctional
import QOU.BraidsAndKnots.WritheNormalised

/-!
# The writhe-normalised Markov trace is unchanged by the Markov moves

Block: [`prop:writhe-normalised-markov-invariance`](writhe-normalised-markov-invariance.md).

On the Hecke tower (`σ_m² = h σ_m + 1`) with its Markov trace `towerTr z h`
(`prop:markov-trace-hecke-functional`), fix units `a, b` of `R` with

  `a b = z`  and  `b⁻¹ a = z − h`,

so that `a² = z (z − h)` and `b² = z / (z − h)`: no square root is taken, `a` and `b` are
supplied. For an element `X` read on `m + 1` strands with exponent sum `e`, the
writhe-normalised trace is

  `normTr m e X = a^{-m} b^{-e} · tr X`.

Proved here, over any commutative ring:

* `normTr_conj` — conjugation by any unit of the tower leaves it unchanged;
* `normTr_stab_pos` — `X ↦ X σ_m` for `X ∈ H_m` (one more strand, exponent sum `+1`);
* `normTr_stab_neg` — `X ↦ X σ_m⁻¹` for `X ∈ H_m` (one more strand, exponent sum `−1`),
  using `tr(X σ_m⁻¹) = (z − h) tr X` (`towerTr_mul_twGenInv`).

`writhe_normalised_markov_invariance` states all of this, and that the value depends only on the link
type of the closure (`QOU/BraidsAndKnots/WritheNormalised.lean`).

These are the three Markov moves; Markov's theorem (two braids have isotopic closures exactly
when a finite sequence of these moves joins them) is proved for polygonal links in space in
`QOU.MathlibExt.PL.GeomBraid.markovTheorem_linkTypes` (`prop:markov-theorem`).

-- Ref: [jones1987] Jones, "Hecke algebra representations of braid groups and link polynomials", Ann. of Math. 126 (1987)
-- Ref: [leitner2026] prop:writhe-normalised-markov-invariance
-/

namespace QOU.BraidKnot.HeckeFunctional.WritheNormalised

open QOU.MathlibExt.HeckeTowerWitness

variable {R : Type*} [CommRing R] (z h : R) (a b : Rˣ)

/-- **The writhe-normalised trace** `a^{-m} b^{-e} tr X` of `X` on `m + 1` strands with
exponent sum `e`. -/
noncomputable def normTr (m : ℕ) (e : ℤ) (X : HeckeTower R h) : R :=
  ((a ^ (-(m : ℤ)) * b ^ (-e) : Rˣ) : R) * towerTr z h X

/-- The negative stabilisation rule of the trace: `tr(X σ_m⁻¹) = (z − h) tr X` for `X ∈ H_m`. -/
theorem towerTr_mul_twGenInv (m : ℕ) {X : HeckeTower R h} (hX : X ∈ twH h m) :
    towerTr z h (X * twGenInv h m) = (z - h) * towerTr z h X := by
  rw [twGenInv, mul_sub, mul_smul_comm, mul_one, map_sub, map_smul, towerTr_markov z h m hX,
    smul_eq_mul]
  ring

/-- **Conjugation**: `normTr` is unchanged by `X ↦ u X u⁻¹` for a unit `u`. -/
theorem normTr_conj (m : ℕ) (e : ℤ) (u : (HeckeTower R h)ˣ) (X : HeckeTower R h) :
    normTr z h a b m e (u * X * ↑u⁻¹) = normTr z h a b m e X := by
  unfold normTr
  rw [towerTr_mul_comm, ← mul_assoc, Units.inv_mul, one_mul]

/-- Unit arithmetic of the positive stabilisation. -/
theorem unit_step_pos (m : ℕ) (e : ℤ) :
    a ^ (-((m + 1 : ℕ) : ℤ)) * b ^ (-(e + 1)) * (a * b) = a ^ (-(m : ℤ)) * b ^ (-e) := by
  have h1 : -((m + 1 : ℕ) : ℤ) = -(m : ℤ) - 1 := by push_cast; ring
  have h2 : -(e + 1) = -e - 1 := by ring
  rw [h1, h2, zpow_sub_one, zpow_sub_one]
  calc a ^ (-(m : ℤ)) * a⁻¹ * (b ^ (-e) * b⁻¹) * (a * b)
      = a ^ (-(m : ℤ)) * b ^ (-e) * (a⁻¹ * a) * (b⁻¹ * b) := by
        simp only [mul_comm, mul_left_comm, mul_assoc]
    _ = a ^ (-(m : ℤ)) * b ^ (-e) := by simp

/-- Unit arithmetic of the negative stabilisation. -/
theorem unit_step_neg (m : ℕ) (e : ℤ) :
    a ^ (-((m + 1 : ℕ) : ℤ)) * b ^ (-(e - 1)) * (b⁻¹ * a) = a ^ (-(m : ℤ)) * b ^ (-e) := by
  have h1 : -((m + 1 : ℕ) : ℤ) = -(m : ℤ) - 1 := by push_cast; ring
  have h2 : -(e - 1) = -e + 1 := by ring
  rw [h1, h2, zpow_sub_one, zpow_add_one]
  calc a ^ (-(m : ℤ)) * a⁻¹ * (b ^ (-e) * b) * (b⁻¹ * a)
      = a ^ (-(m : ℤ)) * b ^ (-e) * (a⁻¹ * a) * (b * b⁻¹) := by
        simp only [mul_comm, mul_left_comm, mul_assoc]
    _ = a ^ (-(m : ℤ)) * b ^ (-e) := by simp

/-- **Positive stabilisation**: `normTr (m+1) (e+1) (X σ_m) = normTr m e X` for `X ∈ H_m`. -/
theorem normTr_stab_pos (hz : ((a * b : Rˣ) : R) = z) (m : ℕ) (e : ℤ) {X : HeckeTower R h}
    (hX : X ∈ twH h m) :
    normTr z h a b (m + 1) (e + 1) (X * twGen h m) = normTr z h a b m e X := by
  unfold normTr
  rw [towerTr_markov z h m hX, ← hz, ← mul_assoc, ← Units.val_mul, unit_step_pos]

/-- **Negative stabilisation**: `normTr (m+1) (e−1) (X σ_m⁻¹) = normTr m e X` for `X ∈ H_m`. -/
theorem normTr_stab_neg (hz : ((b⁻¹ * a : Rˣ) : R) = z - h) (m : ℕ) (e : ℤ)
    {X : HeckeTower R h} (hX : X ∈ twH h m) :
    normTr z h a b (m + 1) (e - 1) (X * twGenInv h m) = normTr z h a b m e X := by
  unfold normTr
  rw [towerTr_mul_twGenInv z h m hX, ← hz, ← mul_assoc, ← Units.val_mul, unit_step_neg]

open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.HeckeSandwichReduces QOU.MathlibExt.Braid
open QOU.MathlibExt.MarkovMoveInvariance QOU.LinkCarrier QOU.LinkCarrier.KashaevJones
open QOU.MathlibExt.PL.GeomBraid

/-- The trace `towerTr z h` with its tower, for every `z`. -/
noncomputable def towerMarkov : MarkovTrace R (HeckeTower R h) where
  H := twH h
  H_mono := twH_mono h
  g := twGen h
  g_mem := twGen_mem h
  ginv := twGenInv h
  ginv_mem := twGenInv_mem h
  ginv_mul := twGenInv_mul h
  mul_ginv := mul_twGenInv h
  tr := towerTr z h
  tr_mul_comm := towerTr_mul_comm z h
  tr_one := towerTr_one z h
  z := z
  zinv := z - h
  markov := fun m _ hX => towerTr_markov z h m hX
  markov_inv := fun m _ hX => towerTr_mul_twGenInv z h m hX

instance braidedTower_towerMarkov : BraidedTower (towerMarkov z h) where
  quad m := ⟨h, twGen_quad h m⟩
  far m k hk := twGen_far h m k hk
  braid m := twGen_braid h m

/-- **`prop:writhe-normalised-markov-invariance`**, all items. Let `a b = z` and `b⁻¹ a = z - h`. Then
`a² = z (z - h)` and `b² (z - h) = z`; the normalised trace is unchanged by conjugation and by both
stabilisations; and there is exactly one function on the link types whose value at the closure of a
braid is the normalised trace of the image of the braid. The image sends the generator `σ_i` to
`twGen h i`. -/
theorem writhe_normalised_markov_invariance (hz : ((a * b : Rˣ) : R) = z)
    (hz' : ((b⁻¹ * a : Rˣ) : R) = z - h) :
    ((a : R) ^ 2 = z * (z - h) ∧ (b : R) ^ 2 * (z - h) = z) ∧
    (∀ (m : ℕ) (e : ℤ) (u : (HeckeTower R h)ˣ) (X : HeckeTower R h),
      normTr z h a b m e (u * X * ↑u⁻¹) = normTr z h a b m e X) ∧
    (∀ (m : ℕ) (e : ℤ), ∀ X ∈ twH h m,
      normTr z h a b (m + 1) (e + 1) (X * twGen h m) = normTr z h a b m e X) ∧
    (∀ (m : ℕ) (e : ℤ), ∀ X ∈ twH h m,
      normTr z h a b (m + 1) (e - 1) (X * twGenInv h m) = normTr z h a b m e X) ∧
    (∀ (n : ℕ) (i : Fin n), ((rep (towerMarkov z h) n (σ i) : (HeckeTower R h)ˣ) : HeckeTower R h)
      = twGen h i) ∧
    ∃! F : linkTypes.carrier → R, ∀ x : AnyBraid, F (linkTypes.close x) =
      normTr z h a b (lib x).1 (writhe (lib x).1 (lib x).2)
        (rep (towerMarkov z h) (lib x).1 (lib x).2 : (HeckeTower R h)ˣ) := by
  refine ⟨⟨?_, ?_⟩, normTr_conj z h a b, fun m e _ hX => normTr_stab_pos z h a b hz m e hX,
    fun m e _ hX => normTr_stab_neg z h a b hz' m e hX, fun n i => by rw [rep_σ]; rfl,
    QOU.BraidsAndKnots.WritheNormalised.existsUnique_linkInvariant (towerMarkov z h) hz hz'⟩
  · rw [← hz', ← hz, ← Units.val_mul, ← Units.val_pow_eq_pow_val]
    congr 1
    rw [mul_assoc, mul_inv_cancel_left, sq]
  · rw [← hz', ← Units.val_pow_eq_pow_val, ← Units.val_mul, ← hz]
    congr 1
    rw [sq, mul_assoc, mul_inv_cancel_left, mul_comm]

end QOU.BraidKnot.HeckeFunctional.WritheNormalised
