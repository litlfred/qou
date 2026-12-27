import MathlibExt.StateOnWords
import Mathlib.Algebra.FreeMonoid.Basic
import Mathlib.Algebra.Group.AddChar
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.RingTheory.RootsOfUnity.Basic
import QOU.QuantumGroup.SUqThreeStarAlgebra

set_option autoImplicit false

/-!
# States of `SU_q(3)` invariant under the centre, and the Haar state

`IsCentral h` says that `h` is a state on the `*`-algebra `Alg E` and is invariant under the centre
`ℤ/3`. `IsHaarState h` says that `h` is a state invariant under the comultiplication, and
`IsHaarState.isCentral` that such a state is central. For `SU_q(3)` a Haar state exists and is
unique (Woronowicz 1987). That theorem is not proved here: `h` is an argument.

`isCentral_average` shows that central states exist for every `E`: the mean of the three characters
`u i j ↦ ω δ i j`. This one is supported on the centre and is not the Haar state.

On a word `w` in the entries of `u` and `u*`:

* `norm_word_le`: `|h w| ≤ 1`, from positivity and the unitarity of `u`.
* `deg_eq_one`: `h w = 0` unless the number of `u`'s minus the number of `u*`'s is divisible by `3`,
  from invariance under the centre `ℤ/3`.

Neither uses that `h` is a trace. For `q ≠ 1` the Haar state is not one.
-/

namespace QOU.QuantumGroup.SUqThree

open Finset StateOnWords
open scoped TensorProduct

variable {E : Fin 3 → Fin 3 → Fin 3 → ℝ}

/-- A state invariant under the comultiplication on both sides. -/
structure IsHaarState (h : Alg E →ₗ[ℂ] ℂ) : Prop extends IsState h where
  left : ∀ a, TensorProduct.rid ℂ (Alg E) (LinearMap.lTensor (Alg E) h (Alg.comul a)) = h a • 1
  right : ∀ a, TensorProduct.lid ℂ (Alg E) (LinearMap.rTensor (Alg E) h (Alg.comul a)) = h a • 1

/-- A state invariant under the centre `ℤ/3`. -/
structure IsCentral (h : Alg E →ₗ[ℂ] ℂ) : Prop extends IsState h where
  rot : ∀ {ω ω' : ℂ} (h1 : ω * ω' = 1) (h3 : ω ^ 3 = 1) (h3' : ω' ^ 3 = 1) (a : Alg E),
    h (Alg.rot h1 h3 h3' a) = h a

/-- The value of a word in the generators. -/
noncomputable def wordVal (E : Fin 3 → Fin 3 → Fin 3 → ℝ) : FreeMonoid Gen →* Alg E :=
  FreeMonoid.lift (Alg.x E)

/-- The degree of a word in `ℤ/3`: `u` counts `1` and `u*` counts `-1`. -/
def wordDeg : FreeMonoid Gen →* Multiplicative (ZMod 3) :=
  FreeMonoid.lift fun g => Multiplicative.ofAdd (if g.2.2 then 1 else -1)

/-- Every generator belongs to a family whose squares add up to `1`. -/
theorem inPartition (g : Gen) : IsState.InPartition (Alg.x E g) := by
  obtain ⟨i, j, s⟩ := g
  cases s
  · refine IsState.InPartition.of_fintype (fun k => Alg.v E i k) j ?_
    simp only [Alg.star_v]
    rw [(Alg.rels E).uv i i, if_pos rfl]
  · refine IsState.InPartition.of_fintype (fun k => Alg.u E k j) i ?_
    simp only [Alg.star_u]
    rw [(Alg.rels E).vu j j, if_pos rfl]

/-- **The size bound.** -/
theorem norm_word_le {h : Alg E →ₗ[ℂ] ℂ} (hs : IsState h) (w : FreeMonoid Gen) :
    ‖h (wordVal E w)‖ ≤ 1 := by
  rw [wordVal, FreeMonoid.lift_apply]
  refine hs.norm_word_le _ fun g hg => ?_
  obtain ⟨g', -, rfl⟩ := List.mem_map.1 hg
  exact inPartition g'

variable {ω ω' : ℂ}

/-- A Haar state is invariant under the centre. -/
theorem IsHaarState.rot_eq {h : Alg E →ₗ[ℂ] ℂ} (hh : IsHaarState h) (h1 : ω * ω' = 1)
    (h3 : ω ^ 3 = 1) (h3' : ω' ^ 3 = 1) (a : Alg E) : h (Alg.rot h1 h3 h3' a) = h a := by
  have key : ∀ t : Alg E ⊗[ℂ] Alg E,
      h (Algebra.TensorProduct.lid ℂ (Alg E)
        (Algebra.TensorProduct.map (Alg.centre h1 h3 h3') (AlgHom.id ℂ _) t)) =
      Alg.centre h1 h3 h3' (TensorProduct.rid ℂ (Alg E) (LinearMap.lTensor (Alg E) h t)) := by
    intro t
    induction t using TensorProduct.induction_on with
    | zero => simp only [map_zero]
    | tmul x y => simp [mul_comm]
    | add x y hx hy => simp only [map_add, hx, hy]
  rw [Alg.rot_eq, key, hh.left, map_smul, map_one, smul_eq_mul, mul_one]

/-- The Haar state is central. -/
theorem IsHaarState.isCentral {h : Alg E →ₗ[ℂ] ℂ} (hh : IsHaarState h) : IsCentral h :=
  { hh.toIsState with rot := hh.rot_eq }

/-- The character of `ℤ/3` with `1 ↦ ω`. -/
def char3 (h3 : ω ^ 3 = 1) : AddChar (ZMod 3) ℂ where
  toFun a := ω ^ a.val
  map_zero_eq_one' := by simp
  map_add_eq_mul' a b := by
    rw [ZMod.val_add, ← pow_add, ← pow_eq_pow_mod _ h3]

theorem char3_one (h3 : ω ^ 3 = 1) : char3 h3 1 = ω := pow_one ω

theorem char3_neg_one (h1 : ω * ω' = 1) (h3 : ω ^ 3 = 1) : char3 h3 (-1) = ω' := by
  have h2 : char3 h3 (-1) = ω ^ 2 := rfl
  rw [h2]
  calc ω ^ 2 = ω ^ 2 * (ω * ω') := by rw [h1, mul_one]
    _ = ω ^ 3 * ω' := by ring
    _ = ω' := by rw [h3, one_mul]

theorem rot_x (h1 : ω * ω' = 1) (h3 : ω ^ 3 = 1) (h3' : ω' ^ 3 = 1) (g : Gen) :
    Alg.rot h1 h3 h3' (Alg.x E g) = char3 h3 (if g.2.2 then 1 else -1) • Alg.x E g := by
  obtain ⟨i, j, s⟩ := g
  rw [Alg.rot, Alg.lift_x]
  cases s
  · simp only [Bool.false_eq_true, if_false, char3_neg_one h1 h3]; rfl
  · simp only [if_true, char3_one h3]; rfl

/-- The centre multiplies a word by the character of its degree. -/
theorem rot_wordVal (h1 : ω * ω' = 1) (h3 : ω ^ 3 = 1) (h3' : ω' ^ 3 = 1) (w : FreeMonoid Gen) :
    Alg.rot h1 h3 h3' (wordVal E w) = char3 h3 (wordDeg w).toAdd • wordVal E w := by
  induction w using FreeMonoid.inductionOn' with
  | one => simp
  | mul_of g w ih =>
    have hg : wordVal E (FreeMonoid.of g) = Alg.x E g := FreeMonoid.lift_eval_of _ _
    have hd : wordDeg (FreeMonoid.of g) = Multiplicative.ofAdd (if g.2.2 then 1 else -1) :=
      FreeMonoid.lift_eval_of _ _
    rw [map_mul, map_mul, ih, map_mul, toAdd_mul, AddChar.map_add_eq_mul, hg, hd, rot_x,
      smul_mul_smul_comm, toAdd_ofAdd]

/-- **Triality.** A central state vanishes on words of nonzero degree. -/
theorem deg_eq_one {h : Alg E →ₗ[ℂ] ℂ} (hh : IsCentral h) (h1 : ω * ω' = 1) (h3 : ω ^ 3 = 1)
    (hω : ω ≠ 1) (w : FreeMonoid Gen) (hw : h (wordVal E w) ≠ 0) : wordDeg w = 1 := by
  have h3' : ω' ^ 3 = 1 := by
    have : (ω * ω') ^ 3 = 1 := by rw [h1, one_pow]
    rwa [mul_pow, h3, one_mul] at this
  have e := hh.rot h1 h3 h3' (wordVal E w)
  rw [rot_wordVal, map_smul, smul_eq_mul] at e
  have hc : char3 h3 (wordDeg w).toAdd = 1 := mul_right_cancel₀ hw (by rw [e, one_mul])
  have key : ∀ a : ZMod 3, char3 h3 a = 1 → a = 0 := by
    intro a ha
    have h2 : ω ^ a.val = 1 := ha
    fin_cases a
    · rfl
    · exact absurd ((pow_one ω).symm.trans h2) hω
    · have h2 : ω ^ 2 = 1 := h2
      refine absurd ?_ hω
      calc ω = ω ^ 3 := by rw [pow_succ, h2, one_mul]
        _ = 1 := h3
  exact Multiplicative.toAdd.injective (key _ hc)

/-- A cube root of unity other than `1`. -/
theorem exists_cube_root : ∃ ω ω' : ℂ, ω * ω' = 1 ∧ ω ^ 3 = 1 ∧ ω ≠ 1 := by
  obtain ⟨z, hz⟩ := IsAlgClosed.exists_pow_nat_eq (-3 : ℂ) (n := 2) (by norm_num)
  have h1 : (-1 + z) / 2 * ((-1 - z) / 2) = 1 := by linear_combination (-1 / 4) * hz
  refine ⟨(-1 + z) / 2, (-1 - z) / 2, h1, ?_, fun h => ?_⟩
  · linear_combination ((-3 + z) / 8) * hz
  · have : z = 3 := by linear_combination 2 * h
    rw [this] at hz
    norm_num at hz

/-! ### Central states exist -/

theorem root_mul (g : rootsOfUnity 3 ℂ) : ((g : ℂˣ) : ℂ) * ((g⁻¹ : rootsOfUnity 3 ℂ) : ℂˣ) = 1 := by
  rw [← Units.val_mul, ← Subgroup.coe_mul, mul_inv_cancel]; rfl

theorem root_pow (g : rootsOfUnity 3 ℂ) : ((g : ℂˣ) : ℂ) ^ 3 = 1 := by
  rw [← Units.val_pow_eq_pow_val, (mem_rootsOfUnity 3 _).1 g.2, Units.val_one]

/-- The character `u i j ↦ g δ i j`. -/
noncomputable def point (E : Fin 3 → Fin 3 → Fin 3 → ℝ) (g : rootsOfUnity 3 ℂ) : Alg E →ₐ[ℂ] ℂ :=
  Alg.centre (root_mul g) (root_pow g) (root_pow g⁻¹)

theorem point_u (g : rootsOfUnity 3 ℂ) (i j : Fin 3) :
    point E g (Alg.u E i j) = (g : ℂˣ) * if i = j then 1 else 0 := by
  rw [point, Alg.centre, Alg.lift_u]; rfl

theorem point_v (g : rootsOfUnity 3 ℂ) (i j : Fin 3) :
    point E g (Alg.v E i j) = ((g⁻¹ : rootsOfUnity 3 ℂ) : ℂˣ) * if i = j then 1 else 0 := by
  rw [point, Alg.centre, Alg.lift_v]; rfl

theorem star_root (g : rootsOfUnity 3 ℂ) :
    star ((g : ℂˣ) : ℂ) = ((g⁻¹ : rootsOfUnity 3 ℂ) : ℂˣ) := by
  have hn : ‖((g : ℂˣ) : ℂ)‖ = 1 := Complex.norm_eq_one_of_pow_eq_one (root_pow g) (by norm_num)
  have h2 : star ((g : ℂˣ) : ℂ) * ((g : ℂˣ) : ℂ) = 1 := by
    rw [Complex.star_def, mul_comm, Complex.mul_conj, Complex.normSq_eq_norm_sq, hn]; norm_num
  calc _ = star ((g : ℂˣ) : ℂ) * (((g : ℂˣ) : ℂ) * ((g⁻¹ : rootsOfUnity 3 ℂ) : ℂˣ)) := by
        rw [root_mul, mul_one]
    _ = _ := by rw [← mul_assoc, h2, one_mul]

theorem point_star (g : rootsOfUnity 3 ℂ) (a : Alg E) : point E g (star a) = star (point E g a) := by
  let f : Alg E →ₐ[ℂ] ℂ :=
    { toFun := fun a => star (point E g (star a))
      map_one' := by simp
      map_mul' := fun a b => by simp [mul_comm]
      map_zero' := by simp
      map_add' := fun a b => by simp
      commutes' := fun c => by
        rw [Algebra.algebraMap_eq_smul_one, star_smul, star_one, map_smul, map_one]; simp }
  have h : f = point E g := by
    refine Alg.hom_ext fun ⟨i, j, s⟩ => ?_
    cases s
    · change star (point E g (star (Alg.v E i j))) = point E g (Alg.v E i j)
      rw [Alg.star_v, point_u, point_v, star_mul', star_root]; split_ifs <;> simp
    · change star (point E g (star (Alg.u E i j))) = point E g (Alg.u E i j)
      rw [Alg.star_u, point_u, point_v, star_mul', star_root, inv_inv]; split_ifs <;> simp
  have e : star (point E g (star a)) = point E g a := congrArg (fun f : Alg E →ₐ[ℂ] ℂ => f a) h
  rw [← e, star_star]

theorem point_rot (g k : rootsOfUnity 3 ℂ) (h1 : ((k : ℂˣ) : ℂ) * ω' = 1)
    (h3 : ((k : ℂˣ) : ℂ) ^ 3 = 1) (h3' : ω' ^ 3 = 1) (a : Alg E) :
    point E g (Alg.rot h1 h3 h3' a) = point E (k * g) a := by
  have hk : ω' = ((k⁻¹ : rootsOfUnity 3 ℂ) : ℂˣ) := by
    calc ω' = ((k : ℂˣ) : ℂ) * ((k⁻¹ : rootsOfUnity 3 ℂ) : ℂˣ) * ω' := by rw [root_mul, one_mul]
      _ = ((k : ℂˣ) : ℂ) * ω' * ((k⁻¹ : rootsOfUnity 3 ℂ) : ℂˣ) := by ring
      _ = _ := by rw [h1, one_mul]
  have h : (point E g).comp (Alg.rot h1 h3 h3') = point E (k * g) := by
    refine Alg.hom_ext fun ⟨i, j, s⟩ => ?_
    cases s
    · change point E g (Alg.rot h1 h3 h3' (Alg.v E i j)) = point E (k * g) (Alg.v E i j)
      rw [Alg.rot, Alg.lift_v, map_smul, point_v, point_v, hk, mul_inv]
      simp
    · change point E g (Alg.rot h1 h3 h3' (Alg.u E i j)) = point E (k * g) (Alg.u E i j)
      rw [Alg.rot, Alg.lift_u, map_smul, point_u, point_u]
      simp
  exact congrArg (fun f : Alg E →ₐ[ℂ] ℂ => f a) h

/-- The mean of the characters of the centre. -/
noncomputable def average (E : Fin 3 → Fin 3 → Fin 3 → ℝ) : Alg E →ₗ[ℂ] ℂ :=
  (((Fintype.card (rootsOfUnity 3 ℂ) : ℝ)⁻¹ : ℝ) : ℂ) • ∑ g, (point E g).toLinearMap

theorem average_apply (a : Alg E) : average E a =
    (((Fintype.card (rootsOfUnity 3 ℂ) : ℝ)⁻¹ : ℝ) : ℂ) * ∑ g, point E g a := by
  simp [average]

/-- **Central states exist**, for every tensor `E`. -/
theorem isCentral_average : IsCentral (average E) := by
  have hsq : ∀ a : Alg E, average E (star a * a) =
      (((Fintype.card (rootsOfUnity 3 ℂ) : ℝ)⁻¹ * ∑ g, Complex.normSq (point E g a) : ℝ) : ℂ) := by
    intro a
    rw [average_apply, Complex.ofReal_mul, Complex.ofReal_sum]
    congr 1
    refine sum_congr rfl fun g _ => ?_
    rw [map_mul, point_star, Complex.star_def, mul_comm, Complex.mul_conj]
  refine { one := ?_, im_eq := fun a => ?_, nonneg := fun a => ?_, rot := ?_ }
  · have hc : (Fintype.card (rootsOfUnity 3 ℂ) : ℂ) ≠ 0 := Nat.cast_ne_zero.2 Fintype.card_ne_zero
    rw [average_apply]
    simp [hc]
  · rw [hsq, Complex.ofReal_im]
  · rw [hsq, Complex.ofReal_re]
    exact mul_nonneg (inv_nonneg.2 (Nat.cast_nonneg _))
      (sum_nonneg fun g _ => Complex.normSq_nonneg _)
  · intro ω ω' h1 h3 h3' a
    obtain ⟨k, rfl⟩ : ∃ k : rootsOfUnity 3 ℂ, ((k : ℂˣ) : ℂ) = ω :=
      ⟨⟨⟨ω, ω', h1, by rw [mul_comm, h1]⟩, (mem_rootsOfUnity 3 _).2 (Units.ext (by simpa using h3))⟩,
        rfl⟩
    rw [average_apply, average_apply]
    congr 1
    rw [sum_congr rfl fun g _ => point_rot g k h1 h3 h3' a]
    exact Fintype.sum_equiv (Equiv.mulLeft k) _ _ fun g => rfl

end QOU.QuantumGroup.SUqThree
