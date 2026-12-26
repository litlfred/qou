import MathlibExt.AlgebraicKOneLocal
import Mathlib.Data.Fintype.Prod
import Mathlib.GroupTheory.NoncommPiCoprod

/-!
# Matrices in a block of indices

Let `e : ℕ → ℕ` be injective. `KTheory.push e` puts an endomorphism of the free module on `ℕ` in the
block of the indices `e 0, e 1, …`, and is the identity on the other indices. It is a homomorphism, and
sends `GL(R)` to `GL(R)` and `E(R)` to `E(R)`.

* `KTheory.push_commute`: matrices in disjoint blocks commute.
* `KTheory.exists_elementary_conj`: let `e, e' : ι × ℕ → ℕ` be injective, `ι` finite. For every `N` there
  is an `h` in `E(R)` that carries, for all `i` and all `g ∈ GL_N(R)`, the matrix `g` in the block `e (i, ·)`
  to `g` in the block `e' (i, ·)`, by conjugation. So the block sum of a finite family does not depend on the
  blocks, up to conjugation by an elementary matrix.
-/

set_option autoImplicit false

namespace KTheory

universe u

variable {R : Type u} [Ring R]

section Push

variable (e : ℕ → ℕ)

variable (R) in
/-- The inclusion of the block. -/
noncomputable def blockIn : StableEnd R := Finsupp.lmapDomain R R e

variable (R) in
/-- The projection to the block. -/
noncomputable def blockOut (he : Function.Injective e) : StableEnd R := Finsupp.lcomapDomain e he

variable {e} (he : Function.Injective e)

theorem blockIn_mul_matUnit (i j : ℕ) (c : R) : blockIn R e * matUnit i j c = matUnit (e i) j c :=
  LinearMap.ext fun v => by
    rw [Module.End.mul_apply, matUnit_apply, matUnit_apply]
    exact Finsupp.mapDomain_single

theorem matUnit_mul_blockOut (i j : ℕ) (c : R) : matUnit i j c * blockOut R e he = matUnit i (e j) c :=
  LinearMap.ext fun v => by
    rw [Module.End.mul_apply, matUnit_apply, matUnit_apply]
    rfl

theorem blockOut_mul_blockIn : blockOut R e he * blockIn R e = 1 := LinearMap.ext fun v =>
  Finsupp.ext fun i => by erw [Module.End.mul_apply]; exact Finsupp.mapDomain_apply_of_injective he v i

theorem blockOut_mul_blockIn_of_disjoint {e' : ℕ → ℕ} (h : ∀ i j, e i ≠ e' j) :
    blockOut R e he * blockIn R e' = 0 := LinearMap.ext fun v =>
  Finsupp.ext fun i => Finsupp.mapDomain_notin_range v (e i) fun ⟨j, hj⟩ => h i j hj.symm

/-- An endomorphism in the block `e`, and the identity elsewhere. -/
noncomputable def push : StableEnd R →* StableEnd R where
  toFun x := 1 + blockIn R e * (x - 1) * blockOut R e he
  map_one' := by rw [sub_self, mul_zero, zero_mul, add_zero]
  map_mul' x y := by
    have h : blockIn R e * (x - 1) * blockOut R e he * (blockIn R e * (y - 1) * blockOut R e he) =
        blockIn R e * ((x - 1) * (y - 1)) * blockOut R e he := by
      rw [show blockIn R e * (x - 1) * blockOut R e he * (blockIn R e * (y - 1) * blockOut R e he) =
        blockIn R e * (x - 1) * (blockOut R e he * blockIn R e) * (y - 1) * blockOut R e he by
          simp only [mul_assoc], blockOut_mul_blockIn, mul_one]
      simp only [mul_assoc]
    have h₁ : x * y - 1 = (x - 1) + (y - 1) + (x - 1) * (y - 1) := by
      rw [sub_mul, mul_sub, mul_one, one_mul]
      abel
    rw [add_mul, one_mul, mul_add, mul_one, h, h₁, mul_add, mul_add, add_mul, add_mul]
    abel

theorem push_apply (x : StableEnd R) : push he x = 1 + blockIn R e * (x - 1) * blockOut R e he := rfl

theorem push_one_add_matUnit (i j : ℕ) (c : R) :
    push he (1 + matUnit i j c) = 1 + matUnit (e i) (e j) c := by
  rw [push_apply, add_sub_cancel_left, blockIn_mul_matUnit, matUnit_mul_blockOut]

/-- Matrices in disjoint blocks commute. -/
theorem push_commute {e' : ℕ → ℕ} (he' : Function.Injective e') (h : ∀ i j, e i ≠ e' j)
    (x y : StableEnd R) : Commute (push he x) (push he' y) := by
  have h₁ : blockIn R e * (x - 1) * blockOut R e he * (blockIn R e' * (y - 1) * blockOut R e' he') = 0 := by
    rw [show blockIn R e * (x - 1) * blockOut R e he * (blockIn R e' * (y - 1) * blockOut R e' he') =
      blockIn R e * (x - 1) * (blockOut R e he * blockIn R e') * (y - 1) * blockOut R e' he' by
        simp only [mul_assoc], blockOut_mul_blockIn_of_disjoint he h, mul_zero, zero_mul, zero_mul]
  have h₂ : blockIn R e' * (y - 1) * blockOut R e' he' * (blockIn R e * (x - 1) * blockOut R e he) = 0 := by
    rw [show blockIn R e' * (y - 1) * blockOut R e' he' * (blockIn R e * (x - 1) * blockOut R e he) =
      blockIn R e' * (y - 1) * (blockOut R e' he' * blockIn R e) * (x - 1) * blockOut R e he by
        simp only [mul_assoc], blockOut_mul_blockIn_of_disjoint he' fun i j => (h j i).symm, mul_zero,
      zero_mul, zero_mul]
  rw [commute_iff_eq, push_apply, push_apply, add_mul, mul_add, mul_add, h₁, add_mul, mul_add, mul_add, h₂]
  simp only [one_mul, mul_one, add_zero]
  abel

/-- The homomorphism on the units. -/
noncomputable def pushUnits : (StableEnd R)ˣ →* (StableEnd R)ˣ := Units.map (push he)

theorem pushUnits_elem {i j : ℕ} (h : i ≠ j) (c : R) :
    pushUnits he (elem i j h c) = elem (e i) (e j) (he.ne h) c :=
  Units.ext (push_one_add_matUnit he i j c)

theorem pushUnits_mem_elementary {g : (StableEnd R)ˣ} (hg : g ∈ elementary R) :
    pushUnits he g ∈ elementary R := by
  have h : elementary R ≤ (elementary R).comap (pushUnits he) := by
    conv_lhs => rw [elementary]
    rw [Subgroup.closure_le]
    rintro _ ⟨i, j, h, c, rfl⟩
    exact (congrArg (· ∈ elementary R) (pushUnits_elem he h c)).mpr (elem_mem_elementary _ c)
  exact h hg

theorem sub_one_eq_sum {N : ℕ} {g : (StableEnd R)ˣ} (hg : g ∈ levelGL R N) :
    ∃ c : ℕ → ℕ → R, (g : StableEnd R) - 1 =
      ∑ i ∈ Finset.range N, ∑ j ∈ Finset.range N, matUnit i j (c i j) := by
  obtain ⟨g1, g2⟩ := hg
  refine ⟨fun i j => ((g : StableEnd R) - 1) (Finsupp.single j 1) i, ?_⟩
  nth_rw 1 [← g1, ← g2]
  simp only [proj, Finset.sum_mul, Finset.mul_sum, ← mul_assoc, matUnit_mul_mul]
  try rw [Finset.sum_comm]

theorem push_eq_sum {N : ℕ} {g : (StableEnd R)ˣ} {c : ℕ → ℕ → R}
    (hc : (g : StableEnd R) - 1 = ∑ i ∈ Finset.range N, ∑ j ∈ Finset.range N, matUnit i j (c i j)) :
    push he (g : StableEnd R) =
      1 + ∑ i ∈ Finset.range N, ∑ j ∈ Finset.range N, matUnit (e i) (e j) (c i j) := by
  rw [push_apply, hc]
  simp only [Finset.mul_sum, Finset.sum_mul, blockIn_mul_matUnit, matUnit_mul_blockOut]

theorem pushUnits_mem_stableGL {g : (StableEnd R)ˣ} (hg : g ∈ stableGL R) :
    pushUnits he g ∈ stableGL R := by
  obtain ⟨N, hg⟩ := mem_stableGL.mp hg
  obtain ⟨c, hc⟩ := sub_one_eq_sum hg
  obtain ⟨M, hM⟩ : ∃ M, ∀ i ∈ Finset.range N, e i ∈ Finset.range M :=
    ⟨(Finset.range N).sup e + 1, fun i hi =>
      Finset.mem_range.mpr (Nat.lt_succ_of_le (Finset.le_sup (f := e) hi))⟩
  have h : ((pushUnits he g : (StableEnd R)ˣ) : StableEnd R) - 1 =
      ∑ i ∈ Finset.range N, ∑ j ∈ Finset.range N, matUnit (e i) (e j) (c i j) := by
    refine (congrArg (· - 1) (push_eq_sum he hc)).trans (add_sub_cancel_left _ _)
  refine mem_stableGL.mpr ⟨M, ?_, ?_⟩
  · rw [h, Finset.mul_sum]
    refine Finset.sum_congr rfl fun i hi => ?_
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun j _ => proj_mul_matUnit (hM i hi) _ _
  · rw [h, Finset.sum_mul]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Finset.sum_mul]
    exact Finset.sum_congr rfl fun j hj => matUnit_mul_proj (hM j hj) _ _

end Push

section Ring

variable {S : Type*} [Ring S] {s t x y : S}

theorem neg_add_mul_add (h : t * t = 0) : (1 + -t) * (1 + t) = 1 := by
  rw [add_mul, one_mul, mul_add, mul_one, neg_mul, h, neg_zero, add_zero, add_assoc, add_neg_cancel,
    add_zero]

theorem move_left (h₁ : s * x = y) (h₂ : s * y = 0) (h₃ : t * y = x) (h₄ : t * x = 0) :
    (1 + s) * (1 + -t) * (1 + s) * x = y := by
  have e₁ : (1 + s) * x = x + y := by rw [add_mul, one_mul, h₁]
  have e₂ : (1 + -t) * (x + y) = y := by
    rw [add_mul, one_mul, neg_mul, mul_add, h₄, h₃, zero_add, add_comm x y, add_neg_cancel_right]
  rw [mul_assoc, e₁, mul_assoc, e₂, add_mul, one_mul, h₂, add_zero]

theorem move_right (h₁ : y * s = x) (h₂ : x * s = 0) (h₃ : x * t = y) :
    x * ((1 - s) * (1 + t) * (1 - s)) = y := by
  have e₁ : x * (1 - s) = x := by rw [mul_sub, mul_one, h₂, sub_zero]
  have e₂ : x * (1 + t) = x + y := by rw [mul_add, mul_one, h₃]
  rw [← mul_assoc, ← mul_assoc, e₁, e₂, mul_sub, mul_one, add_mul, h₂, h₁, zero_add, add_sub_cancel_left]

end Ring

section Move

variable {J : Type*} [Fintype J]

/-- `h` moves the indices `a j` to `b j`: on rows and, for the inverse, on columns. -/
def Moves (h : (StableEnd R)ˣ) (a b : J → ℕ) : Prop := ∀ (j : J) (l : ℕ) (c : R),
  (h : StableEnd R) * matUnit (a j) l c = matUnit (b j) l c ∧
    matUnit l (a j) c * ((h⁻¹ : (StableEnd R)ˣ) : StableEnd R) = matUnit l (b j) c

omit [Fintype J] in
theorem Moves.mul {h h' : (StableEnd R)ˣ} {a b c : J → ℕ} (H : Moves h a b) (H' : Moves h' b c) :
    Moves (h' * h) a c := fun j l r =>
  ⟨by rw [Units.val_mul, mul_assoc, (H j l r).1, (H' j l r).1],
    by rw [mul_inv_rev, Units.val_mul, ← mul_assoc, (H j l r).2, (H' j l r).2]⟩

/-- Indices can be moved to disjoint ones by an elementary matrix. -/
theorem exists_moves_of_disjoint {a b : J → ℕ} (ha : Function.Injective a) (hb : Function.Injective b)
    (hab : ∀ i j, a i ≠ b j) : ∃ h ∈ elementary R, Moves h a b := by
  let s : StableEnd R := ∑ j, matUnit (b j) (a j) 1
  let t : StableEnd R := ∑ j, matUnit (a j) (b j) 1
  let A := Finset.univ.map ⟨a, ha⟩
  let B := Finset.univ.map ⟨b, hb⟩
  have mA j : a j ∈ A := Finset.mem_map.mpr ⟨j, Finset.mem_univ _, rfl⟩
  have mB j : b j ∈ B := Finset.mem_map.mpr ⟨j, Finset.mem_univ _, rfl⟩
  have hAB : Disjoint A B := by
    rw [Finset.disjoint_left]
    intro i hi hi'
    obtain ⟨j, -, rfl⟩ := Finset.mem_map.mp hi
    obtain ⟨l, -, h⟩ := Finset.mem_map.mp hi'
    exact hab j l h.symm
  have hs₁ : proj B * s = s := by
    rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun j _ => proj_mul_matUnit (mB j) _ _
  have hs₂ : s * proj A = s := by
    rw [Finset.sum_mul]; exact Finset.sum_congr rfl fun j _ => matUnit_mul_proj (mA j) _ _
  have ht₁ : proj A * t = t := by
    rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun j _ => proj_mul_matUnit (mA j) _ _
  have ht₂ : t * proj B = t := by
    rw [Finset.sum_mul]; exact Finset.sum_congr rfl fun j _ => matUnit_mul_proj (mB j) _ _
  have ss : s * s = 0 := by
    simp only [s, Finset.sum_mul_sum]
    exact Finset.sum_eq_zero fun i _ => Finset.sum_eq_zero fun j _ => matUnit_mul_of_ne (hab i j) _ _ _ _
  have tt : t * t = 0 := by
    simp only [t, Finset.sum_mul_sum]
    exact Finset.sum_eq_zero fun i _ => Finset.sum_eq_zero fun j _ =>
      matUnit_mul_of_ne (hab j i).symm _ _ _ _
  obtain ⟨u, hu, eu⟩ := exists_elementary (R := R) hAB.symm hs₁ hs₂
  obtain ⟨v, hv, ev⟩ := exists_elementary (R := R) hAB (y := -t)
    ((mul_neg _ _).trans (congrArg Neg.neg ht₁)) ((neg_mul _ _).trans (congrArg Neg.neg ht₂))
  have eu' : ((u⁻¹ : (StableEnd R)ˣ) : StableEnd R) = 1 - s := by
    refine Units.inv_eq_of_mul_eq_one_right ?_
    rw [eu, add_mul, one_mul, mul_sub, mul_one, ss, sub_zero, sub_add_cancel]
  have ev' : ((v⁻¹ : (StableEnd R)ˣ) : StableEnd R) = 1 + t := by
    refine Units.inv_eq_of_mul_eq_one_right ?_
    rw [ev]
    exact neg_add_mul_add tt
  refine ⟨u * v * u, mul_mem (mul_mem hu hv) hu, fun j l c => ?_⟩
  have s₁ : s * matUnit (a j) l c = matUnit (b j) l c := by
    rw [Finset.sum_mul, Finset.sum_eq_single j (fun i _ h => matUnit_mul_of_ne (ha.ne h) _ _ _ _)
      (fun h => absurd (Finset.mem_univ _) h), matUnit_mul_same, mul_one]
  have s₂ : s * matUnit (b j) l c = 0 := by
    rw [Finset.sum_mul]; exact Finset.sum_eq_zero fun i _ => matUnit_mul_of_ne (hab i j) _ _ _ _
  have t₁ : t * matUnit (b j) l c = matUnit (a j) l c := by
    rw [Finset.sum_mul, Finset.sum_eq_single j (fun i _ h => matUnit_mul_of_ne (hb.ne h) _ _ _ _)
      (fun h => absurd (Finset.mem_univ _) h), matUnit_mul_same, mul_one]
  have t₂ : t * matUnit (a j) l c = 0 := by
    rw [Finset.sum_mul]; exact Finset.sum_eq_zero fun i _ => matUnit_mul_of_ne (hab j i).symm _ _ _ _
  have s₃ : matUnit l (b j) c * s = matUnit l (a j) c := by
    rw [Finset.mul_sum, Finset.sum_eq_single j (fun i _ h => matUnit_mul_of_ne (hb.ne h.symm) _ _ _ _)
      (fun h => absurd (Finset.mem_univ _) h), matUnit_mul_same, one_mul]
  have s₄ : matUnit l (a j) c * s = 0 := by
    rw [Finset.mul_sum]; exact Finset.sum_eq_zero fun i _ => matUnit_mul_of_ne (hab j i) _ _ _ _
  have t₃ : matUnit l (a j) c * t = matUnit l (b j) c := by
    rw [Finset.mul_sum, Finset.sum_eq_single j (fun i _ h => matUnit_mul_of_ne (ha.ne h.symm) _ _ _ _)
      (fun h => absurd (Finset.mem_univ _) h), matUnit_mul_same, one_mul]
  constructor
  · rw [Units.val_mul, Units.val_mul, eu, ev]
    exact move_left s₁ s₂ t₁ t₂
  · rw [mul_inv_rev, mul_inv_rev, Units.val_mul, Units.val_mul, eu', ev', ← mul_assoc (1 - s)]
    exact move_right s₃ s₄ t₃

/-- **Finitely many indices can be moved to any others by an elementary matrix.** -/
theorem exists_moves {a b : J → ℕ} (ha : Function.Injective a) (hb : Function.Injective b) :
    ∃ h ∈ elementary R, Moves h a b := by
  let M := Finset.univ.sup a + Finset.univ.sup b + 1
  let e := Fintype.equivFin J
  let c : J → ℕ := fun j => M + e j
  have hc : Function.Injective c := fun i j h => e.injective (Fin.ext (Nat.add_left_cancel h))
  have ha' j : a j < M := by
    have := Finset.le_sup (f := a) (Finset.mem_univ j)
    omega
  have hb' j : b j < M := by
    have := Finset.le_sup (f := b) (Finset.mem_univ j)
    omega
  obtain ⟨h, h₁, H⟩ := exists_moves_of_disjoint (R := R) ha hc fun i j => by
    have := ha' i
    change a i ≠ M + e j
    omega
  obtain ⟨h', h₂, H'⟩ := exists_moves_of_disjoint (R := R) hc hb fun i j => by
    have := hb' j
    change M + e i ≠ b j
    omega
  exact ⟨h' * h, mul_mem h₂ h₁, H.mul H'⟩

end Move

/-- **The block sum does not depend on the blocks, up to conjugation by an elementary matrix.** -/
theorem exists_elementary_conj {ι : Type*} [Finite ι] {e e' : ι → ℕ → ℕ}
    (he : Function.Injective fun x : ι × ℕ => e x.1 x.2)
    (he' : Function.Injective fun x : ι × ℕ => e' x.1 x.2) (hi : ∀ i, Function.Injective (e i))
    (hi' : ∀ i, Function.Injective (e' i)) (N : ℕ) : ∃ h ∈ elementary R, ∀ i, ∀ g ∈ levelGL R N,
      h * pushUnits (hi i) g * h⁻¹ = pushUnits (hi' i) g := by
  have : Fintype ι := Fintype.ofFinite ι
  have hj : Function.Injective fun x : ι × Fin N => (x.1, (x.2 : ℕ)) := fun x y h =>
    have h : (x.1, (x.2 : ℕ)) = (y.1, (y.2 : ℕ)) := h
    Prod.ext (congrArg (fun z : ι × ℕ => z.1) h) (Fin.ext (congrArg (fun z : ι × ℕ => z.2) h))
  obtain ⟨h, h₁, H⟩ := exists_moves (R := R) (he.comp hj) (he'.comp hj)
  refine ⟨h, h₁, fun i g hg => Units.ext ?_⟩
  obtain ⟨c, hc⟩ := sub_one_eq_sum hg
  rw [Units.val_mul, Units.val_mul]
  change (h : StableEnd R) * push (hi i) (g : StableEnd R) * _ = push (hi' i) (g : StableEnd R)
  rw [push_eq_sum _ hc, push_eq_sum _ hc, mul_add, add_mul, mul_one, Units.mul_inv]
  congr 1
  simp only [Finset.mul_sum, Finset.sum_mul]
  refine Finset.sum_congr rfl fun a ha => Finset.sum_congr rfl fun b hb => ?_
  have h₂ := (H (i, ⟨a, Finset.mem_range.mp ha⟩) (e i b) (c a b)).1
  have h₃ := (H (i, ⟨b, Finset.mem_range.mp hb⟩) (e' i a) (c a b)).2
  exact (congrArg (· * _) h₂).trans h₃

/-! ## Block sums in `GL(R)` -/

/-- A finite set in `GL(R)` lies in some `GL_N(R)`. -/
theorem exists_levelGL_of_finite {T : Set (stableGL R)} (hT : T.Finite) :
    ∃ N, ∀ t ∈ T, (t : (StableEnd R)ˣ) ∈ levelGL R N := by
  induction T, hT using Set.Finite.induction_on with
  | empty => exact ⟨0, fun _ h => h.elim⟩
  | @insert t T _ _ ih =>
    obtain ⟨N, hN⟩ := ih
    obtain ⟨M, hM⟩ := mem_stableGL.mp t.2
    refine ⟨max M N, ?_⟩
    rintro s (rfl | hs)
    · exact levelGL_mono R (le_max_left _ _) hM
    · exact levelGL_mono R (le_max_right _ _) (hN s hs)

/-- `GL(R) → GL(R)`: a matrix in the block `e`. -/
noncomputable def pushGL {e : ℕ → ℕ} (he : Function.Injective e) : stableGL R →* stableGL R :=
  ((pushUnits he).comp (stableGL R).subtype).codRestrict _ fun g => pushUnits_mem_stableGL he g.2

theorem pushGL_id (g : stableGL R) : pushGL Function.injective_id g = g :=
  Subtype.ext (Units.ext (by
    change push Function.injective_id ((g : (StableEnd R)ˣ) : StableEnd R) = _
    have h₁ : blockIn R id = 1 := LinearMap.ext fun v => Finsupp.mapDomain_id
    have h₂ : blockOut R id Function.injective_id = 1 := LinearMap.ext fun v => Finsupp.ext fun i => rfl
    rw [push_apply, h₁, h₂, one_mul, mul_one, add_sub_cancel]))

section BlockSum

variable {ι : Type*} [Fintype ι] {e : ι → ℕ → ℕ} (he : Function.Injective fun x : ι × ℕ => e x.1 x.2)

include he in
omit [Fintype ι] in
theorem injective_block (i : ι) : Function.Injective (e i) := fun a b h =>
  congrArg (fun x : ι × ℕ => x.2) (@he (i, a) (i, b) h)

include he in
omit [Fintype ι] in
theorem commute_block {i j : ι} (hij : i ≠ j) (x y : stableGL R) :
    Commute (pushGL (injective_block he i) x) (pushGL (injective_block he j) y) :=
  Subtype.ext (Units.ext (push_commute (injective_block he i) (injective_block he j)
    (fun a b h => hij (congrArg (fun x : ι × ℕ => x.1) (@he (i, a) (j, b) h))) _ _))

variable (R) in
/-- **The block sum** of a finite family of matrices: the matrix `g i` in the block `e (i, ·)`. -/
noncomputable def blockSum : (ι → stableGL R) →* stableGL R :=
  MonoidHom.noncommPiCoprod (fun i => pushGL (injective_block he i)) fun _ _ hij => commute_block he hij

theorem blockSum_mulSingle [DecidableEq ι] (i : ι) (g : stableGL R) :
    blockSum R he (Pi.mulSingle i g) = pushGL (injective_block he i) g :=
  MonoidHom.noncommPiCoprod_mulSingle (fun i => pushGL (injective_block he i))
    (hcomm := fun _ _ hij => commute_block he hij) i g

/-- **Two block sums are conjugate on every finite set, by an elementary matrix.** -/
theorem exists_blockSum_conj {e' : ι → ℕ → ℕ} (he' : Function.Injective fun x : ι × ℕ => e' x.1 x.2)
    {T : Set (ι → stableGL R)} (hT : T.Finite) :
    ∃ h ∈ (elementary R).subgroupOf (stableGL R), ∀ t ∈ T, blockSum R he' t = h * blockSum R he t * h⁻¹ := by
  obtain ⟨N, hN⟩ := exists_levelGL_of_finite (R := R)
    (Set.finite_iUnion fun i : ι => hT.image fun t => t i)
  obtain ⟨h, h₁, H⟩ := exists_elementary_conj (R := R) (e := e) (e' := e') he he' (injective_block he)
    (injective_block he') N
  let h' : stableGL R := ⟨h, elementary_le_stableGL h₁⟩
  refine ⟨h', h₁, fun t ht => ?_⟩
  have key : ∀ i, pushGL (injective_block he' i) (t i) =
      (MulAut.conj h').toMonoidHom (pushGL (injective_block he i) (t i)) := fun i =>
    Subtype.ext (H i _ (hN (t i) (Set.mem_iUnion.mpr ⟨i, t, ht, rfl⟩))).symm
  exact (Finset.noncommProd_congr rfl (fun i _ => key i)
    (fun _ _ _ _ hij => commute_block he' hij _ _)).trans
    (Finset.map_noncommProd Finset.univ (fun i => pushGL (injective_block he i) (t i))
      (fun _ _ _ _ hij => commute_block he hij _ _) (MulAut.conj h').toMonoidHom).symm

end BlockSum

/-- A matrix in the block `e` is conjugate to the matrix, uniformly on every finite set, by an elementary
matrix. -/
theorem exists_pushGL_conj {e : ℕ → ℕ} (he : Function.Injective e) {T : Set (stableGL R)} (hT : T.Finite) :
    ∃ h ∈ (elementary R).subgroupOf (stableGL R), ∀ t ∈ T, t = h * pushGL he t * h⁻¹ := by
  obtain ⟨N, hN⟩ := exists_levelGL_of_finite hT
  obtain ⟨h, h₁, H⟩ := exists_elementary_conj (R := R) (ι := Unit) (e := fun _ => e) (e' := fun _ => id)
    (fun x y h => Prod.ext rfl (he h)) (fun x y h => Prod.ext rfl h) (fun _ => he)
    (fun _ => Function.injective_id) N
  refine ⟨⟨h, elementary_le_stableGL h₁⟩, h₁, fun t ht => ?_⟩
  exact (pushGL_id t).symm.trans (Subtype.ext (H () _ (hN t ht)).symm)

/-- Moving a matrix to a block does not change its class in `K₁(R)`. -/
theorem kOneMk_pushGL {e : ℕ → ℕ} (he : Function.Injective e) (g : stableGL R) :
    kOneMk (pushGL he g) = kOneMk g := by
  obtain ⟨h, hh, H⟩ := exists_pushGL_conj he (Set.finite_singleton g)
  have e₁ : kOneMk (R := R) h = 1 := kOneMk_eq_one.mpr hh
  refine Eq.trans ?_ (congrArg (kOneMk (R := R)) (H g rfl)).symm
  rw [map_mul, map_mul, map_inv, e₁, one_mul, inv_one, mul_one]

/-- **Conjugation by an element of `GL(R)` agrees on every finite set with conjugation by an elementary
matrix.** -/
theorem exists_elementary_conj_eq (g : stableGL R) {T : Set (stableGL R)} (hT : T.Finite) :
    ∃ s ∈ (elementary R).subgroupOf (stableGL R), (∀ t ∈ T, g * t * g⁻¹ = s * t * s⁻¹) := by
  have h₀ : Function.Injective fun a : ℕ => 2 * a := fun a b h => by
    have h : 2 * a = 2 * b := h
    omega
  have h₁ : Function.Injective fun a : ℕ => 2 * a + 1 := fun a b h => by
    have h : 2 * a + 1 = 2 * b + 1 := h
    omega
  obtain ⟨h, hh, H⟩ := exists_pushGL_conj h₀ hT
  let u : stableGL R := h * pushGL h₁ g * h⁻¹
  have hu : g * u⁻¹ ∈ (elementary R).subgroupOf (stableGL R) := by
    refine Subgroup.mem_subgroupOf.mpr ((kOneMk_eq_one (R := R)).mp ?_)
    have e₁ : kOneMk (R := R) h = 1 := kOneMk_eq_one.mpr hh
    have e₂ := kOneMk_pushGL h₁ g
    rw [map_mul, map_inv, map_mul, map_mul, map_inv, e₁, e₂, one_mul, inv_one, mul_one, mul_inv_cancel]
  refine ⟨g * u⁻¹, hu, fun t ht => ?_⟩
  have c : Commute u t := by
    rw [H t ht]
    refine Commute.map (f := (MulAut.conj h).toMonoidHom) (?_ : Commute (pushGL h₁ g) (pushGL h₀ t))
    exact Subtype.ext (Units.ext (push_commute h₁ h₀ (fun a b h => by
      have h : 2 * a + 1 = 2 * b := h
      omega) _ _))
  have c' : u⁻¹ * t * u = t := by rw [c.inv_left.eq, inv_mul_cancel_right]
  calc g * t * g⁻¹ = g * (u⁻¹ * t * u) * g⁻¹ := by rw [c']
    _ = g * u⁻¹ * t * (g * u⁻¹)⁻¹ := by simp only [mul_inv_rev, inv_inv, mul_assoc]

end KTheory
