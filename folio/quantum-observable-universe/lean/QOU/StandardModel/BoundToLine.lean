import QOU.StandardModel.FreeLineCrossing
import QOU.StandardModel.MatterWithoutRoots
import MathlibExt.ElementaryStrand

/-!
# Strands bound to a line

`BoundToLine q Y L L' y`: the charged strands `Y i ⊗ L^(y i)` cross with one scale `s`. Each crosses itself with the factors `s q` and
`-s q⁻¹`, and a full turn of two different ones is `s ^ 2`.

* `bound_scales`, in units: two strands of degrees `d`, `e` with trivial volumes and the charges `e m`, `-d m`. If they are bound to a line that crosses itself
  by `u`, then `(s ^ (d + e) * q) ^ 2 = 1` and `u ^ (2 d e (d + e) m²) = q ^ 2`. For `d + e` odd the squares can be left out.
* `bound_iff_connecting`: without torsion, being bound says that a letter of one strand and a dual letter of the other, put together, cross with
  nothing left over.
* `strength_of_bound_line`: the same from `BoundToLine`, in any braided linear category. It needs that the two factors fix the scale
  (`scale_unique`).
* `three_bound`, in units: three strands with trivial volumes are never bound, whatever their charges are, if `u` has infinite order and
  `q ^ 2 ≠ 1`.
* `at_most_two_bound`: the same from `BoundToLine`. Among elementary strands with trivial volumes at most two are bound to one line.
* `bound_of_one_scale`: in the Standard Model, one scale for the two self-crossings is enough.
* `BoundAxioms`: the axioms of the Standard Model with the clause that `V` and `W` are bound to `L`.
* `exists_bound_model`: the clause can be met, for every unit `u` of a field that is not a root of unity, with `q = u ^ (30 k²)`. The other
  axioms do not give it.
-/

set_option backward.isDefEq.respectTransparency false
set_option autoImplicit false

open CategoryTheory MonoidalCategory MathlibExt.ForceOfAStrand MathlibExt.MugerCentre MathlibExt.StrandsSplit
open QOU.QuantumUniverse QOU.AlgebraicSubstrate.OqMat QOU.Core.FunctorialModels MathlibExt.Noether

namespace QOU.StandardModel

open StrandGrid

section Units

variable {G : Type*} [CommGroup G]

/-- **What binding gives**, in units. `r`, `r'` are the scales of the bare strands. -/
theorem bound_scales {r r' q u s : G} {d e : ℕ} {m : ℤ} (hr : r ^ d * q = 1) (hr' : r' ^ e * q = 1)
    (h : r * u ^ ((e * m : ℤ) ^ 2) = s) (h' : r' * u ^ ((-(d * m) : ℤ) ^ 2) = s) (ht : (u ^ ((e * m : ℤ) * -(d * m))) ^ 2 = s ^ 2) :
    (s ^ (d + e) * q) ^ 2 = 1 ∧ u ^ (2 * (d * e * (d + e)) * m ^ 2 : ℤ) = q ^ 2 ∧
      (Odd (d + e) → s ^ (d + e) * q = 1 ∧ u ^ ((d * e * (d + e)) * m ^ 2 : ℤ) = q) := by
  obtain ⟨M, hM⟩ : ∃ M, M = u ^ (m ^ 2) := ⟨_, rfl⟩
  have p : ∀ n : ℤ, u ^ (n * m ^ 2) = M ^ n := fun n => by rw [hM, ← zpow_mul, mul_comm]
  have e₁ : u ^ ((e * m : ℤ) ^ 2) = M ^ (e ^ 2) := by
    rw [← zpow_natCast, ← p]; congr 1; push_cast; ring
  have e₂ : u ^ ((-(d * m) : ℤ) ^ 2) = M ^ (d ^ 2) := by
    rw [← zpow_natCast, ← p]; congr 1; push_cast; ring
  have e₃ : u ^ ((e * m : ℤ) * -(d * m)) = (M ^ (d * e))⁻¹ := by
    rw [← zpow_natCast, ← zpow_neg, ← p]; congr 1; push_cast; ring
  have e₄ : u ^ (2 * (d * e * (d + e)) * m ^ 2 : ℤ) = (M ^ (d * e * (d + e))) ^ 2 := by
    rw [p, ← pow_mul, ← zpow_natCast]; congr 1; push_cast; ring
  have e₅ : u ^ ((d * e * (d + e)) * m ^ 2 : ℤ) = M ^ (d * e * (d + e)) := by
    rw [p, ← zpow_natCast]; congr 1
  rw [e₁] at h; rw [e₂] at h'; rw [e₃] at ht; rw [e₄, e₅]
  -- `z = s M ^ (d e)` has the square one
  obtain ⟨z, hz⟩ : ∃ z, z = s * M ^ (d * e) := ⟨_, rfl⟩
  have z2 : z ^ 2 = 1 := by rw [hz, mul_pow, ← ht, inv_pow, inv_mul_cancel]
  have sz : s = z * (M ^ (d * e))⁻¹ := by rw [hz, mul_inv_cancel_right]
  have zd : z ^ d * q = M ^ (d * e * (d + e)) := by
    calc z ^ d * q = (r ^ d * q) * ((M ^ (e ^ 2)) ^ d * (M ^ (d * e)) ^ d) := by
          rw [hz, ← h, mul_pow, mul_pow]; simp only [mul_assoc, mul_comm, mul_left_comm]
      _ = M ^ (d * e * (d + e)) := by rw [hr, one_mul, ← pow_mul, ← pow_mul, ← pow_add]; congr 1; ring
  have ze : z ^ e * q = M ^ (d * e * (d + e)) := by
    calc z ^ e * q = (r' ^ e * q) * ((M ^ (d ^ 2)) ^ e * (M ^ (d * e)) ^ e) := by
          rw [hz, ← h', mul_pow, mul_pow]; simp only [mul_assoc, mul_comm, mul_left_comm]
      _ = M ^ (d * e * (d + e)) := by rw [hr', one_mul, ← pow_mul, ← pow_mul, ← pow_add]; congr 1; ring
  have sq' : ∀ n : ℕ, (z ^ n) ^ 2 = 1 := fun n => by rw [← pow_mul, mul_comm, pow_mul, z2, one_pow]
  have key : s ^ (d + e) * q = z ^ e := by
    calc s ^ (d + e) * q = z ^ e * (z ^ d * q) * ((M ^ (d * e)) ^ (d + e))⁻¹ := by
          rw [sz, mul_pow, pow_add z, inv_pow]; simp only [mul_assoc, mul_comm, mul_left_comm]
      _ = z ^ e := by rw [zd, ← pow_mul, mul_inv_cancel_right]
  have main : (M ^ (d * e * (d + e))) ^ 2 = q ^ 2 := by rw [← zd, mul_pow, sq', one_mul]
  refine ⟨by rw [key, sq'], main, fun hodd => ?_⟩
  have zz : z ^ (d + e) = 1 := by
    have : z ^ d = z ^ e := mul_right_cancel (zd.trans ze.symm)
    rw [pow_add, this, ← pow_two, sq']
  have z1 : z = 1 := by
    obtain ⟨n, hn⟩ := hodd
    rwa [hn, pow_succ, pow_mul, z2, one_pow, one_mul] at zz
  exact ⟨by rw [key, z1, one_pow], by rw [← zd, z1, one_pow, one_mul]⟩

/-- **Bound is the same as a neutral connecting pair.** `s`, `s'` are the self-crossing scales of the two charged strands and `T` is their full turn.
The strand made of one and the dual of the other crosses itself by `s s' T⁻¹` times the two crossings of the letters. This factor is `1`
exactly if `s = s'` and `T = s ^ 2`. The group has no torsion, for example the positive numbers. -/
theorem bound_iff_connecting [IsMulTorsionFree G] {r r' q u : G} {d e : ℕ} (m : ℤ) (hd : d ≠ 0) (he : e ≠ 0)
    (hr : r ^ d * q = 1) (hr' : r' ^ e * q = 1) :
    (r * u ^ ((e * m : ℤ) ^ 2)) * (r' * u ^ ((-(d * m) : ℤ) ^ 2)) = (u ^ ((e * m : ℤ) * -(d * m))) ^ 2 ↔
      r * u ^ ((e * m : ℤ) ^ 2) = r' * u ^ ((-(d * m) : ℤ) ^ 2) ∧
        (u ^ ((e * m : ℤ) * -(d * m))) ^ 2 = (r * u ^ ((e * m : ℤ) ^ 2)) ^ 2 := by
  obtain ⟨M, hM⟩ : ∃ M, M = u ^ (m ^ 2) := ⟨_, rfl⟩
  have p : ∀ n : ℤ, u ^ (n * m ^ 2) = M ^ n := fun n => by rw [hM, ← zpow_mul, mul_comm]
  have e₁ : u ^ ((e * m : ℤ) ^ 2) = M ^ (e ^ 2) := by
    rw [← zpow_natCast, ← p]; congr 1; push_cast; ring
  have e₂ : u ^ ((-(d * m) : ℤ) ^ 2) = M ^ (d ^ 2) := by
    rw [← zpow_natCast, ← p]; congr 1; push_cast; ring
  have e₃ : u ^ ((e * m : ℤ) * -(d * m)) = (M ^ (d * e))⁻¹ := by
    rw [← zpow_natCast, ← zpow_neg, ← p]; congr 1; push_cast; ring
  rw [e₁, e₂, e₃]
  refine ⟨fun h => ?_, fun ⟨h, h'⟩ => by rw [← h, h']; exact (pow_two _).symm⟩
  have h1 : r * r' * M ^ ((d + e) ^ 2) = 1 := by
    have : r * r' * M ^ ((d + e) ^ 2) = (r * M ^ e ^ 2 * (r' * M ^ d ^ 2)) * (M ^ (d * e)) ^ 2 := by
      rw [show (d + e) ^ 2 = e ^ 2 + d ^ 2 + d * e * 2 by ring, pow_add, pow_add, pow_mul M (d * e)]
      simp only [mul_assoc, mul_comm, mul_left_comm]
    rw [this, h, inv_pow, inv_mul_cancel]
  have rd : r ^ d = q⁻¹ := eq_inv_of_mul_eq_one_left hr
  have re : r' ^ e = q⁻¹ := eq_inv_of_mul_eq_one_left hr'
  have h2 : (M ^ (d * e * (d + e))) ^ (d + e) = q ^ (d + e) := by
    have a : (r * r' * M ^ ((d + e) ^ 2)) ^ (d * e) = (r ^ d) ^ e * (r' ^ e) ^ d * (M ^ (d * e * (d + e))) ^ (d + e) := by
      rw [mul_pow, mul_pow, ← pow_mul, ← pow_mul, ← pow_mul, ← pow_mul, mul_comm e d]; congr 2; ring
    rw [h1, one_pow, rd, re, ← pow_add, inv_pow, add_comm e d] at a
    exact (inv_mul_eq_one.1 a.symm).symm
  have h3 : M ^ (d * e * (d + e)) = q := IsMulTorsionFree.eq_of_pow_eq_pow_of_commute (by omega) (Commute.all _ _) h2
  have x : r = (M ^ (e * (d + e)))⁻¹ := IsMulTorsionFree.eq_of_pow_eq_pow_of_commute hd (Commute.all _ _) (by
    rw [rd, ← h3, inv_pow, ← pow_mul]; congr 2; ring)
  have x' : r' = (M ^ (d * (d + e)))⁻¹ := IsMulTorsionFree.eq_of_pow_eq_pow_of_commute he (Commute.all _ _) (by
    rw [re, ← h3, inv_pow, ← pow_mul]; congr 2; ring)
  have y : r * M ^ e ^ 2 = (M ^ (d * e))⁻¹ := by
    rw [x, show e * (d + e) = d * e + e ^ 2 by ring, pow_add, mul_inv, inv_mul_cancel_right]
  have y' : r' * M ^ d ^ 2 = (M ^ (d * e))⁻¹ := by
    rw [x', show d * (d + e) = d * e + d ^ 2 by ring, pow_add, mul_inv, inv_mul_cancel_right]
  exact ⟨y.trans y'.symm, by rw [y]⟩

/-- **Three strands are never bound** to a line, if their volumes are trivial. Here `d i`, `r i`, `y i` are the degrees, the scales and the
charges, `u` has infinite order, and `q ^ 2 ≠ 1`. Nothing is asked of the charges. -/
theorem three_bound {u s q : G} (r : Fin 3 → G) (d : Fin 3 → ℕ) (y : Fin 3 → ℤ)
    (hu : ∀ n : ℤ, u ^ n = 1 → n = 0) (hq : q ^ 2 ≠ 1)
    (volume : ∀ i, r i ^ d i * q = 1)
    (like : ∀ i, r i * u ^ (y i ^ 2) = s) (unlike : ∀ i j, i ≠ j → (u ^ (y i * y j)) ^ 2 = s ^ 2) : False := by
  have inj : ∀ a b : ℤ, (u ^ a) ^ 2 = (u ^ b) ^ 2 → a = b := fun a b h => by
    have : u ^ (2 * (a - b)) = 1 := by
      rw [mul_comm, zpow_mul, zpow_sub, zpow_ofNat, mul_pow, inv_pow, h, mul_inv_cancel]
    have := hu _ this
    omega
  -- a strand whose scale has square one gives `q ^ 2 = 1`
  have fin : ∀ i, (u ^ (y i ^ 2)) ^ 2 = s ^ 2 → False := fun i h => hq <| by
    have h1 : (r i) ^ 2 = 1 := by
      have := congrArg (· ^ 2) (like i)
      simp only [mul_pow] at this
      rw [h] at this
      exact mul_eq_right.1 this
    have h2 := congrArg (· ^ 2) (volume i)
    simp only [mul_pow, one_pow] at h2
    rwa [← pow_mul, mul_comm, mul_comm (d i) 2, pow_mul, h1, one_pow, mul_one] at h2
  have t01 := unlike 0 1 (by decide)
  have t12 := unlike 1 2 (by decide)
  have t02 := unlike 0 2 (by decide)
  have a := inj _ _ (t01.trans t12.symm)
  have b := inj _ _ (t01.trans t02.symm)
  by_cases h1 : y 1 = 0
  · exact fin 1 (by rw [← t01, h1]; simp)
  · have c : y 0 = y 2 := mul_left_cancel₀ h1 (by linear_combination a)
    exact fin 0 (by rw [← t02, ← c, pow_two (y 0)])

end Units

/-- **The numbers of the exchange reading**, without fractions. Isospin crosses by `q ^ (2 T T')` and hypercharge by `q ^ (κ Y Y')`, where
`1 / κ = 1 / 2 + 1 / 3`. Then `c`, with `1 / c = 1 / 2 + 1 / κ`, belongs to the electric charge, and `x = c / 2` is the squared sine of the weak
angle. So `κ = 6 / 5`, `c = 3 / 4` and `x = 3 / 8`. -/
theorem exchange_numbers {R : Type*} [CommRing R] [IsDomain R] [CharZero R] {κ c x : R} (hκ : κ * (2 + 3) = 2 * 3) (hc : c * (κ + 2) = 2 * κ)
    (hx : 2 * x = c) : 5 * κ = 6 ∧ 4 * c = 3 ∧ 8 * x = 3 := by
  have h4 : (4 : R) ≠ 0 := by norm_num
  have b : 4 * c = 3 := mul_left_cancel₀ h4 (by linear_combination 5 * hc + (2 - c) * hκ)
  exact ⟨by linear_combination hκ, b, by linear_combination 4 * hx + b⟩

universe v u w

section Category

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
variable [Preadditive C] [MonoidalPreadditive C]
variable {R : Type w} [CommRing R] [Linear R C]

/-- **Strands bound to a line** (`def:bound-to-a-line`): like or unlike, the charged strands `Y i ⊗ L^(y i)` cross with one scale `s`. -/
def BoundToLine {I : Type*} (q : Rˣ) (Y : I → C) (L L' : C) (y : I → ℤ) : Prop :=
  ∃ s : Rˣ, (∀ i, TwoEigenvalues ((s * q : Rˣ) : R) ((s * q⁻¹ : Rˣ) : R) (Y i ⊗ linePower L L' (y i))) ∧
    ∀ i j, i ≠ j → doubleBraiding (Y i ⊗ linePower L L' (y i)) (Y j ⊗ linePower L L' (y j)) = ((s ^ 2 : Rˣ) : R) • 𝟙 _

/-- **The axioms of the Standard Model with the clause on the line** (`def:standard-model`). -/
structure BoundAxioms (a b : R) (L L' V V' W W' : C) [ExactPairing L L'] [ExactPairing V V']
    [ExactPairing W W'] (x y : ℤ) (nGen : ℕ) (generations : Fin nGen → Position → C) : Prop
    extends Axioms a b L L' V V' W W' x y nGen generations where
  /-- **S1**: `V` and `W` are bound to `L` with the charges `y` and `x`. -/
  bound : ∃ q : Rˣ, HasTwoEigenvaluesAt q a V 2 ∧ HasTwoEigenvaluesAt q b W 3 ∧ BoundToLine q ![V, W] L L' ![y, x]

variable [MonoidalLinear R C]

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
/-- **The two factors fix the scale.** If `q - q⁻¹` is not a zero divisor, and no multiple `a β` with `a ≠ 0` of the self-crossing is a number, then
a strand crosses itself with one scale only. -/
theorem scale_unique {Y : C} {s s' q : Rˣ} (hq : ∀ a : R, a * ((q : R) - ((q⁻¹ : Rˣ) : R)) = 0 → a = 0)
    (ind : ∀ a b : R, a • (β_ Y Y).hom = b • 𝟙 _ → a = 0)
    (h : TwoEigenvalues ((s : R) * q) ((s : R) * ((q⁻¹ : Rˣ) : R)) Y) (h' : TwoEigenvalues ((s' : R) * q) ((s' : R) * ((q⁻¹ : Rˣ) : R)) Y) :
    s = s' := by
  have e := Eq.trans (Eq.symm h) h'
  have k := ind (((s : R) * q - (s : R) * ((q⁻¹ : Rˣ) : R)) - ((s' : R) * q - (s' : R) * ((q⁻¹ : Rˣ) : R)))
    ((s' : R) * q * ((s' : R) * ((q⁻¹ : Rˣ) : R)) - (s : R) * q * ((s : R) * ((q⁻¹ : Rˣ) : R))) (by
      rw [sub_smul, sub_smul _ _ (𝟙 _), sub_eq_sub_iff_add_eq_add, e, add_comm])
  exact Units.ext (sub_eq_zero.1 (hq _ (by linear_combination k)))

/-- **What binding gives** (`prop:strength-of-the-line`, items 1 and 2). `V`, `W` cross themselves with the scales `v`, `w` and one `q`, the line
crosses itself by `u`, and the three do not see each other. If `V` and `W` are bound to the line with the charges `e m` and `-d m`, the scale `s`
and the strength `u` are roots of `q`. -/
theorem strength_of_bound_line {V W L L' : C} {v w q u : Rˣ} {d e : ℕ} {m : ℤ} (hv : v ^ d * q = 1) (hw : w ^ e * q = 1)
    (hV : TwoEigenvalues ((v : R) * q) ((v : R) * ((q⁻¹ : Rˣ) : R)) V) (hW : TwoEigenvalues ((w : R) * q) ((w : R) * ((q⁻¹ : Rˣ) : R)) W)
    (hL : ∀ z : ℤ, (β_ (linePower L L' z) (linePower L L' z)).hom = ((u ^ (z ^ 2) : Rˣ) : R) • 𝟙 _)
    (hLL : ∀ x y : ℤ, doubleBraiding (linePower L L' x) (linePower L L' y) = (((u ^ (x * y)) ^ 2 : Rˣ) : R) • 𝟙 _)
    (hVW : Transparent V W) (hVL : ∀ z, Transparent V (linePower L L' z)) (hWL : ∀ z, Transparent W (linePower L L' z))
    (hq : ∀ a : R, a * ((q : R) - ((q⁻¹ : Rˣ) : R)) = 0 → a = 0)
    (iV : ∀ a b : R, a • (β_ (V ⊗ linePower L L' (e * m)) (V ⊗ linePower L L' (e * m))).hom = b • 𝟙 _ → a = 0)
    (iW : ∀ a b : R, a • (β_ (W ⊗ linePower L L' (-(d * m))) (W ⊗ linePower L L' (-(d * m)))).hom = b • 𝟙 _ → a = 0)
    (iVW : ∀ a b : R, a • 𝟙 ((V ⊗ linePower L L' (e * m)) ⊗ (W ⊗ linePower L L' (-(d * m)))) = b • 𝟙 _ → a = b)
    (h : BoundToLine q ![V, W] L L' ![e * m, -(d * m)]) :
    ∃ s : Rˣ, v * u ^ ((e * m : ℤ) ^ 2) = s ∧ w * u ^ ((-(d * m) : ℤ) ^ 2) = s ∧
      (s ^ (d + e) * q) ^ 2 = 1 ∧ u ^ (2 * (d * e * (d + e)) * m ^ 2 : ℤ) = q ^ 2 ∧
      (Odd (d + e) → s ^ (d + e) * q = 1 ∧ u ^ ((d * e * (d + e)) * m ^ 2 : ℤ) = q) := by
  obtain ⟨s, hs, ht⟩ := h
  have f : ∀ {a t : Rˣ}, ((t : R) * ((a : R) * q)) = ((a * t : Rˣ) : R) * q ∧
      ((t : R) * ((a : R) * ((q⁻¹ : Rˣ) : R))) = ((a * t : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) := fun {a t} => by
    constructor <;> push_cast <;> ring
  have cV := twoEigenvalues_tensor_line (hL (e * m)) (hVL _) hV
  have cW := twoEigenvalues_tensor_line (hL (-(d * m))) (hWL _) hW
  rw [f.1, f.2] at cV cW
  have sV := hs 0
  have sW := hs 1
  rw [Units.val_mul, Units.val_mul] at sV sW
  have eV := scale_unique hq iV cV sV
  have eW := scale_unique hq iW cW sW
  have T := turn_of_charged hVW (hVL _) (transparent_symm (hWL _)) (hLL (e * m) (-(d * m)))
  have eT := Units.ext (iVW _ _ (T.symm.trans (ht 0 1 (by decide))))
  exact ⟨s, eV, eW, bound_scales hv hw eV eW eT⟩

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
/-- An elementary strand with trivial volume has `q ^ 2 ≠ 1`. For `q ^ 2 = 1` a full turn of the strand around itself would be the number
`r ^ 2`, and its power `d` would be `1`. -/
theorem q_sq_ne_one {Y : C} {r q : Rˣ} {d : ℕ} (hd : 0 < d) (hr : r ^ d * q = 1) (hY : InfiniteOrder Y)
    (h : TwoEigenvalues ((r : R) * q) ((r : R) * ((q⁻¹ : Rˣ) : R)) Y) : q ^ 2 ≠ 1 := fun hq => by
  have hi : q⁻¹ = q := inv_eq_of_mul_eq_one_left (by rw [← pow_two, hq])
  have hM : doubleBraiding Y Y = ((r ^ 2 : Rˣ) : R) • 𝟙 _ := by
    have e := h
    unfold TwoEigenvalues at e
    rw [hi, sub_self, zero_smul, zero_add] at e
    refine Eq.trans e (congrArg (· • 𝟙 _) ?_)
    rw [← Units.val_mul, ← Units.val_mul, mul_mul_mul_comm, ← pow_two, ← pow_two, hq, mul_one]
  have hp : ∀ n : ℕ, turns Y n = (((r ^ 2) ^ n : Rˣ) : R) • 𝟙 _ := fun n => by
    induction n with
    | zero => rw [pow_zero, Units.val_one, one_smul]; rfl
    | succ n ih =>
      change turns Y n ≫ doubleBraiding Y Y = _
      rw [ih, hM, Linear.smul_comp, Linear.comp_smul, Category.comp_id, smul_smul, ← Units.val_mul, ← pow_succ]
  refine hY d hd ?_
  rw [hp, ← pow_mul, mul_comm, pow_mul, eq_inv_of_mul_eq_one_left hr, inv_pow, hq, inv_one, Units.val_one, one_smul]

/-- **At most two strands** (`def:bound-to-a-line`). Strands `Y i` of degrees `d i` cross themselves with the scales `r i` and one `q`, and
their volumes are trivial. They have infinite order, the line crosses itself by `u` of infinite order, and the strands and the line do not see
each other. If the strands are bound to the line, there are no three different ones, whatever the charges `y i` are. `hq`, `ind` and `faithful`
say that the two factors fix the scale and that a full turn fixes its number, as in `strength_of_bound_line`. -/
theorem at_most_two_bound {I : Type*} {Y : I → C} {L L' : C} {r : I → Rˣ} {q u : Rˣ} {d : I → ℕ} {y : I → ℤ} (hd : ∀ i, 0 < d i)
    (hr : ∀ i, r i ^ d i * q = 1) (hu : ∀ n : ℤ, u ^ n = 1 → n = 0) (hY : ∀ i, InfiniteOrder (Y i))
    (h2 : ∀ i, TwoEigenvalues ((r i : R) * q) ((r i : R) * ((q⁻¹ : Rˣ) : R)) (Y i))
    (hL : ∀ z : ℤ, (β_ (linePower L L' z) (linePower L L' z)).hom = ((u ^ (z ^ 2) : Rˣ) : R) • 𝟙 _)
    (hLL : ∀ x y : ℤ, doubleBraiding (linePower L L' x) (linePower L L' y) = (((u ^ (x * y)) ^ 2 : Rˣ) : R) • 𝟙 _)
    (hYY : ∀ i j, i ≠ j → Transparent (Y i) (Y j)) (hYL : ∀ i z, Transparent (Y i) (linePower L L' z))
    (hq : ∀ a : R, a * ((q : R) - ((q⁻¹ : Rˣ) : R)) = 0 → a = 0)
    (ind : ∀ i, ∀ a b : R, a • (β_ (Y i ⊗ linePower L L' (y i)) (Y i ⊗ linePower L L' (y i))).hom = b • 𝟙 _ → a = 0)
    (faithful : ∀ i j, ∀ a b : R, a • 𝟙 ((Y i ⊗ linePower L L' (y i)) ⊗ (Y j ⊗ linePower L L' (y j))) = b • 𝟙 _ → a = b)
    (h : BoundToLine q Y L L' y) : IsEmpty (Fin 3 ↪ I) := by
  obtain ⟨s, hs, ht⟩ := h
  have f : ∀ {a t : Rˣ}, ((t : R) * ((a : R) * q)) = ((a * t : Rˣ) : R) * q ∧
      ((t : R) * ((a : R) * ((q⁻¹ : Rˣ) : R))) = ((a * t : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) := fun {a t} => by
    constructor <;> push_cast <;> ring
  have like : ∀ i, r i * u ^ (y i ^ 2) = s := fun i => by
    have c := twoEigenvalues_tensor_line (hL (y i)) (hYL i _) (h2 i)
    rw [f.1, f.2] at c
    have c' := hs i
    rw [Units.val_mul, Units.val_mul] at c'
    exact scale_unique hq (ind i) c c'
  have unlike : ∀ i j, i ≠ j → (u ^ (y i * y j)) ^ 2 = s ^ 2 := fun i j hij =>
    Units.ext (faithful i j _ _
      ((turn_of_charged (hYY i j hij) (hYL i _) (transparent_symm (hYL j _)) (hLL (y i) (y j))).symm.trans (ht i j hij)))
  exact ⟨fun e => three_bound (r ∘ e) (d ∘ e) (y ∘ e) hu (q_sq_ne_one (hd (e 0)) (hr _) (hY _) (h2 _)) (fun i => hr (e i))
    (fun i => like (e i)) fun i j hij => unlike _ _ (e.injective.ne hij)⟩

/-- **In the Standard Model one scale for the two self-crossings is enough.** Then the unlike strands have it too. -/
theorem bound_of_one_scale {V W L L' : C} {v w q μ : Rˣ} {m : ℤ} (hv : v ^ 2 * q = 1) (hw : w ^ 3 * q = 1)
    (hV : TwoEigenvalues ((v : R) * q) ((v : R) * ((q⁻¹ : Rˣ) : R)) V)
    (hW : TwoEigenvalues ((w : R) * q) ((w : R) * ((q⁻¹ : Rˣ) : R)) W)
    (hA : (β_ (linePower L L' (-2 * m)) (linePower L L' (-2 * m))).hom = ((μ ^ ((-2 * m) ^ 2) : Rˣ) : R) • 𝟙 _)
    (hB : (β_ (linePower L L' (3 * m)) (linePower L L' (3 * m))).hom = ((μ ^ ((3 * m) ^ 2) : Rˣ) : R) • 𝟙 _)
    (hAB : doubleBraiding (linePower L L' (-2 * m)) (linePower L L' (3 * m)) = (((μ ^ ((-2 * m) * (3 * m))) ^ 2 : Rˣ) : R) • 𝟙 _)
    (hWV : Transparent W V) (hWA : Transparent W (linePower L L' (-2 * m))) (hWB : Transparent W (linePower L L' (3 * m)))
    (hVB : Transparent V (linePower L L' (3 * m))) (hAV : Transparent (linePower L L' (-2 * m)) V)
    (h : w * μ ^ ((-2 * m) ^ 2) = v * μ ^ ((3 * m) ^ 2)) :
    BoundToLine q ![V, W] L L' ![3 * m, -2 * m] := by
  obtain ⟨t₁, t₂, t₃, -, t₅, -⟩ := matter_without_roots hv hw hV hW hA hB hAB hWV hWA hWB hVB hAV
  have hκ := t₅.1 h
  generalize matterUnit v w μ m = κ at t₁ t₂ t₃ hκ
  subst hκ
  have g₁ : κ ^ 4 = κ⁻¹ * κ ^ 5 := by rw [pow_succ' κ 4, inv_mul_cancel_left]
  have g₂ : κ ^ 4 * ((κ ^ 5) ^ 2)⁻¹ = κ⁻¹ * (κ ^ 5)⁻¹ := by rw [g₁, pow_two, mul_inv, mul_assoc, mul_inv_cancel_left]
  have g₃ : κ ^ 9 * (κ ^ 5)⁻¹ = κ⁻¹ * κ ^ 5 := by rw [← g₁, show 9 = 4 + 5 from rfl, pow_add, mul_inv_cancel_right]
  have g₄ : κ ^ 9 * ((κ ^ 5) ^ 3)⁻¹ = κ⁻¹ * (κ ^ 5)⁻¹ := by
    rw [← g₂, show 9 = 4 + 5 from rfl, pow_add, pow_succ' (κ ^ 5) 2, mul_inv, mul_assoc, mul_inv_cancel_left]
  have g₅ : κ ^ 5 * (κ ^ 6)⁻¹ = κ⁻¹ := by rw [pow_succ κ 5, mul_inv, mul_inv_cancel_left]
  rw [g₂, g₁] at t₁
  rw [g₃, g₄] at t₂
  rw [g₅] at t₃
  refine ⟨κ⁻¹, Fin.forall_fin_two.2 ⟨t₂, t₁⟩, Fin.forall_fin_two.2 ⟨Fin.forall_fin_two.2 ⟨fun h => absurd rfl h, fun _ => ?_⟩,
    Fin.forall_fin_two.2 ⟨fun _ => t₃, fun h => absurd rfl h⟩⟩⟩
  exact turn_symm t₃

end Category

universe u₀

variable {K : Type u₀} [CommRing K]

/-- **The clause can be met, and the other axioms do not give it.** Let `s` and `u` be units of a field that are not roots of unity, and `k ≠ 0`.
There is a quantum observable universe with the axioms of the Standard Model, in which every object with a dual is built from the strands and
the odd exterior object is a dual of the even one. The matter of one generation is the even exterior object, and the matter of the three
generations is three copies of it. In it `V`, `W` have `q = s ^ 6` and the scales `s ^ (-3)`, `s ^ (-2)`, and the
line crosses itself by `u`. If `s = u ^ (5 k²)`, then `V` and `W` are bound to the line, and the axioms hold with the clause. For every whole number `m` with
`s ≠ u ^ (5 m²)` the scales of the two strands with the charges `-2 m`, `3 m` are different. -/
theorem exists_bound_model (hK : IsField K) (s u : Kˣ) (hs : ∀ m : ℕ, 0 < m → (s : K) ^ m ≠ 1)
    (hu : ∀ m : ℕ, 0 < m → (u : K) ^ m ≠ 1) {k : ℤ} (hk : k ≠ 0) :
    ∃ (D : UniverseDatum K) (i j : Fin D.n) (g : D.G) (M : Position → D.Cat), Observability D.model ∧
      (∀ j, ∃ S : FundamentalStrand D.model.transcribe D.model.fibre (show D.model.base.C from D.Y j),
        S.degree = (D.strand j).k ∧ S.crossing = (D.strand j).antiScalar) ∧
      (∀ X Y : D.Cat, ExactPairing X Y → MathlibExt.ForceOfAStrand.Generated
        (fun A => A = D.Y i ∨ A = D.Y j ∨ A = D.line g ∨ A = D.line g⁻¹) X) ∧
      (∀ (E : States D i j g (-2 * k) (3 * k) Even) (E' : States D i j g (-2 * k) (3 * k) (¬ Even ·)), Nonempty (ExactPairing E.obj E'.obj)) ∧
      (∀ E : States D i j g (-2 * k) (3 * k) Even, Nonempty (E.obj ≅ ⨁ fun p : {p // Matter p} => M p.1) ∧
        Nonempty ((⨁ fun _ : Fin 3 => ⨁ fun p : {p // Matter p} => M p.1) ≅ E.obj ⊞ E.obj ⊞ E.obj)) ∧
      (D.strand i).q = s ^ 6 ∧ (D.strand j).q = s ^ 6 ∧ (β_ (D.line g) (D.line g)).hom = (u : K) • 𝟙 _ ∧
      Axioms (D.strand i).antiScalar (D.strand j).antiScalar (D.line g) (D.line g⁻¹) (D.Y i) (D.Y' i) (D.Y j) (D.Y' j)
        (-2 * k) (3 * k) 3 (fun _ => M) ∧
      (s = u ^ (5 * k ^ 2) →
        BoundAxioms (D.strand i).antiScalar (D.strand j).antiScalar (D.line g) (D.line g⁻¹) (D.Y i) (D.Y' i) (D.Y j) (D.Y' j)
          (-2 * k) (3 * k) 3 (fun _ => M)) ∧
      (∀ m : ℤ, s ≠ u ^ (5 * m ^ 2) → (D.strand i).r * u ^ ((3 * m) ^ 2) ≠ (D.strand j).r * u ^ ((-2 * m) ^ 2)) := by
  have hs' : ∀ m : ℕ, 0 < m → IsUnit ((s : K) ^ m - 1) := fun m hm =>
    let ⟨b, hb⟩ := hK.mul_inv_cancel (sub_ne_zero.2 (hs m hm))
    .of_mul_eq_one b hb
  have : Nontrivial K := hK.nontrivial
  let _ := hK.toField
  let D := freeLineDatum s u
  let c : D.G := ⟨.ofAdd 1⟩
  have g : ∀ j, (D.strand j).Generic := oneQDatum_generic s hs'
  have q2 : (D.strand (0 : Fin 2)).q = s ^ 6 := (pow_mul s 3 2).symm
  have q3 : (D.strand (1 : Fin 2)).q = s ^ 6 := (pow_mul s 2 3).symm
  have r2 : (D.strand (0 : Fin 2)).r = (s ^ 3)⁻¹ := rfl
  have r3 : (D.strand (1 : Fin 2)).r = (s ^ 2)⁻¹ := rfl
  have hc : D.χ c c = u := by
    change u ^ ((1 : ℤ) * 1) = u
    simp
  have hg : ∀ m : ℕ, 0 < m → ((D.χ c c : K) ^ 2) ^ m ≠ 1 := fun m hm => by
    rw [hc, ← pow_mul]
    exact hu _ (Nat.mul_pos two_pos hm)
  have hg' : ∀ m : ℤ, m ≠ 0 → IsUnit ((((D.χ c c ^ 2) ^ m : Kˣ) : K) - 1) := fun m hm => by
    refine IsUnit.mk0 _ (sub_ne_zero.2 fun h => ?_)
    have h1 : (D.χ c c ^ 2) ^ m.natAbs = 1 := by
      have h2 : (D.χ c c ^ 2) ^ m = 1 := Units.ext (by rw [h, Units.val_one])
      rcases Int.natAbs_eq m with e | e
      · rw [e, zpow_natCast] at h2; exact h2
      · rw [e, zpow_neg, zpow_natCast, inv_eq_one] at h2; exact h2
    exact hg _ (Int.natAbs_pos.2 hm) (by rw [← Units.val_pow_eq_pow_val, ← Units.val_pow_eq_pow_val, h1, Units.val_one])
  have e2 : (D.strand (0 : Fin 2)).k = 2 := rfl
  have e3 : (D.strand (1 : Fin 2)).k = 3 := rfl
  have hf := D.flat_of_isField hK
  have ax := axioms_of_datum D hf (i := (0 : Fin 2)) (j := (1 : Fin 2)) (show (0 : Fin 2) ≠ 1 by decide) rfl rfl (g _) (g _) (q2.trans q3.symm) c hg hk
  refine ⟨D, (0 : Fin 2), (1 : Fin 2), c, generation D (g (0 : Fin 2)) (g (1 : Fin 2)) c (-2 * k) (3 * k),
    D.observability_of_isField hK (oneQDatum_qIntNeZero s hs), fun j => D.exists_fundamentalStrand_model j (g j).regular,
    fun X Y _ => MathlibExt.StrandsSplit.Generated.mono (fun A hA => by
        obtain ⟨l, rfl⟩ | h := hA
        · obtain rfl | rfl : l = (0 : Fin 2) ∨ l = (1 : Fin 2) := by
            change Fin 2 at l; fin_cases l; exacts [.inl rfl, .inr rfl]
          exacts [.inl rfl, .inr (.inl rfl)]
        · exact .inr (.inr h))
      (D.generated_of_dual_line hK (oneQDatum_qIntNeZero s hs) (c := c) (fun a => ⟨a.down.toAdd, ULift.ext (by
        change Multiplicative.ofAdd (1 : ℤ) ^ a.down.toAdd = a.down
        rw [← ofAdd_zsmul, smul_eq_mul, _root_.mul_one, ofAdd_toAdd])⟩) X Y),
    fun E E' => (exterior_dual_iff D _ _ (g _).two (g _).two c _ _ e3 e2 (by decide) hg' E E').2 (by push_cast; ring),
    fun E => (fun e => ⟨⟨e.symm⟩, ⟨threeCopies _ ≪≫ Limits.biprod.mapIso e (Limits.biprod.mapIso e e)⟩⟩)
      (matterIso D (g _) (g _) c _ _ ≪≫ (E.iso (levelStates D _ _ (g _).two (g _).two c _ _ e3 e2 _)).symm), q2, q3, by rw [D.line_braiding, hc], ax, fun h => ⟨ax, ?_⟩, fun m h e => h ?_⟩
  · refine ⟨(D.strand (0 : Fin 2)).q, twoEigenvaluesAt_of_datum D (0 : Fin 2) (g _),
      (q2.trans q3.symm) ▸ twoEigenvaluesAt_of_datum D (1 : Fin 2) (g _), ?_⟩
    have hL : doubleBraiding (D.line c) (D.line c) = ((D.χ c c ^ 2 : Kˣ) : K) • 𝟙 _ := line_turn D c
    have pz : ∀ (a : Kˣ) (n : ℤ), (a ^ 2) ^ n = (a ^ n) ^ 2 := fun a n => by rw [sq, sq, mul_zpow]
    refine bound_of_one_scale (v := (D.strand (0 : Fin 2)).r) (w := (D.strand (1 : Fin 2)).r) (μ := D.χ c c) (m := k) ?_ ?_
      (D.strand_twoEigenvalues (0 : Fin 2)) (by rw [q2, ← q3]; exact D.strand_twoEigenvalues (1 : Fin 2))
      (by rw [← chi_zpow]; exact power_braiding D c (-2 * k)) (by rw [← chi_zpow]; exact power_braiding D c (3 * k))
      (by rw [← pz]; exact turn_linePowers hL _ _) (transparent_symm (split_transparent ax.strands))
      (power_transparent D (1 : Fin 2) c _) (power_transparent D (1 : Fin 2) c _) (power_transparent D (0 : Fin 2) c _)
      (transparent_symm (power_transparent D (0 : Fin 2) c _)) ?_
    · rw [r2, q2, inv_pow, ← pow_mul, inv_mul_cancel]
    · rw [r3, q2, inv_pow, ← pow_mul, inv_mul_cancel]
    · rw [r2, r3, hc, h, ← zpow_natCast _ 2, ← zpow_natCast _ 3, ← zpow_mul, ← zpow_mul, ← zpow_neg, ← zpow_neg, ← zpow_add, ← zpow_add]
      congr 1
      push_cast
      ring
  · rw [r2, r3] at e
    have e' : s * (u ^ (5 * m ^ 2))⁻¹ = ((s ^ 2)⁻¹ * u ^ ((-2 * m) ^ 2)) * ((s ^ 3)⁻¹ * u ^ ((3 * m) ^ 2))⁻¹ := by
      have a₁ : u ^ ((3 * m) ^ 2) = u ^ (5 * m ^ 2) * u ^ ((-2 * m) ^ 2) := by rw [← zpow_add]; congr 1; ring
      rw [a₁, pow_succ s 2, mul_inv, mul_inv, mul_inv, inv_inv]
      simp only [mul_assoc, mul_comm, mul_left_comm, inv_mul_cancel_left, mul_inv_cancel_left]
      simp
    rw [e, mul_inv_cancel, mul_inv_eq_one] at e'
    exact e'

/-- For `s = 2` and `u = 3` this is so for every `m`. So no choice of the charges binds the strands to this line. -/
theorem two_ne_three_zpow (m : ℤ) : (2 : ℚ) ≠ 3 ^ (5 * m ^ 2) := by
  obtain ⟨n, hn⟩ : ∃ n : ℕ, 5 * m ^ 2 = n := ⟨(5 * m ^ 2).toNat, (Int.toNat_of_nonneg (by positivity)).symm⟩
  rw [hn, zpow_natCast]
  intro h
  have h' : (2 : ℕ) = 3 ^ n := by exact_mod_cast h
  have : Odd (3 ^ n) := Odd.pow (by decide)
  rw [← h'] at this
  exact absurd this (by decide)

end QOU.StandardModel
