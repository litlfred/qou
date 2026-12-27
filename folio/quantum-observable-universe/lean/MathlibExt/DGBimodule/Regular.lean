import Mathlib.Algebra.Algebra.Opposite
import MathlibExt.DGBimodule.OfFamily

/-!
# Complexes of bimodules over a graded algebra: signs, shifts, the regular bimodule

* `Bi 𝓛`: complexes of graded bimodules over the graded algebra `L`.
* `BiCpx.sgn`: the sign `(-1)^p` on cohomological degree `p`.
* `BiCpx.shift`: the shift.
* `reg`: the bimodule `L` in cohomological degree zero.
-/

set_option autoImplicit false

open TensorProduct DirectSum MulOpposite

noncomputable section

namespace MathlibExt.DGBimodule

universe u v

variable {R L : Type u} {G : Type v} [CommRing R] [Ring L] [Algebra R L] [AddCommGroup G] [DecidableEq G]

/-- The grading of the opposite algebra. -/
def opGr (𝓛 : G → Submodule R L) (g : G) : Submodule R Lᵐᵒᵖ := (𝓛 g).comap (opLinearEquiv R (M := L)).symm.toLinearMap

omit [AddCommGroup G] [DecidableEq G] in
theorem mem_opGr {𝓛 : G → Submodule R L} {g : G} {a : Lᵐᵒᵖ} : a ∈ opGr 𝓛 g ↔ unop a ∈ 𝓛 g := Iff.rfl

omit [AddCommGroup G] in
theorem opGr_internal {𝓛 : G → Submodule R L} (h : IsInternal 𝓛) : IsInternal (opGr 𝓛) := by
  let e := opLinearEquiv R (M := L)
  refine isInternal_of_proj ?_ (fun g => e.toLinearMap ∘ₗ proj h g ∘ₗ e.symm.toLinearMap)
    (fun g x hx => ?_) fun g g' hg x hx => ?_
  · rw [eq_top_iff]
    rintro x -
    refine induction h (p := fun x => op x ∈ ⨆ i, opGr 𝓛 i) (zero_mem _) (fun x y hx hy => add_mem hx hy)
      (fun g x hx => Submodule.mem_iSup_of_mem g hx) (unop x)
  · exact unop_injective (proj_same h hx)
  · exact unop_injective (proj_ne h hg hx)

/-- Complexes of graded `L`-bimodules on which `R` acts centrally. -/
abbrev Bi (𝓛 : G → Submodule R L) := BiCpx 𝓛 (opGr 𝓛)

variable {𝓛 : G → Submodule R L}

/-- The sign `(-1)^p` on the part of cohomological degree `p`. -/
def eps (p : ℤ) : R := ((p.negOnePow : ℤ) : R)

theorem eps_succ (p : ℤ) : (eps (p + 1) : R) = -eps p := by simp [eps, Int.negOnePow_succ]

theorem eps_mul_self (p : ℤ) : (eps p * eps p : R) = 1 := by
  rw [eps, ← Int.cast_mul, ← Units.val_mul, Int.units_mul_self]; simp

namespace BiCpx

variable {S T : Type u} [Ring S] [Algebra R S] [Ring T] [Algebra R T] {𝒮 : G → Submodule R S} {𝒯 : G → Submodule R T}

/-- The sign of a complex. -/
def sgn (X : BiCpx 𝒮 𝒯) : X.X →ₗ[R] X.X := diag X.internal fun i => eps i.1

theorem sgn_apply (X : BiCpx 𝒮 𝒯) {i : ℤ × G} {x : X.X} (hx : x ∈ X.gr i) : X.sgn x = eps (R := R) i.1 • x :=
  diag_apply _ _ hx

theorem sgn_sgn (X : BiCpx 𝒮 𝒯) (x : X.X) : X.sgn (X.sgn x) = x := by
  refine LinearMap.congr_fun (hom_ext X.internal (f := X.sgn ∘ₗ X.sgn) (g := LinearMap.id) fun i x hx => ?_) x
  rw [LinearMap.comp_apply, sgn_apply X hx, map_smul, sgn_apply X hx, smul_smul, eps_mul_self, one_smul]; rfl

theorem sgn_d (X : BiCpx 𝒮 𝒯) (x : X.X) : X.sgn (X.d x) = -X.d (X.sgn x) := by
  refine LinearMap.congr_fun (hom_ext X.internal (f := X.sgn ∘ₗ X.d) (g := -(X.d ∘ₗ X.sgn)) fun i x hx => ?_) x
  rw [LinearMap.comp_apply, sgn_apply X (i := (i.1 + 1, i.2)) (X.d_mem hx), LinearMap.neg_apply, LinearMap.comp_apply,
    sgn_apply X hx, map_smul, eps_succ, neg_smul]

theorem sgn_mem (X : BiCpx 𝒮 𝒯) {i : ℤ × G} {x : X.X} (hx : x ∈ X.gr i) : X.sgn x ∈ X.gr i := by
  rw [sgn_apply X hx]; exact Submodule.smul_mem _ _ hx

theorem sgn_left (X : BiCpx 𝒮 𝒯) (hS : IsInternal 𝒮) (a : S) (x : X.X) : X.sgn (a • x) = a • X.sgn x := by
  refine LinearMap.congr_fun (hom_ext X.internal (f := X.sgn ∘ₗ Algebra.lsmul R R X.X a)
    (g := Algebra.lsmul R R X.X a ∘ₗ X.sgn) fun i x hx => ?_) x
  change X.sgn (a • x) = a • X.sgn x
  refine induction hS (p := fun a => X.sgn (a • x) = a • X.sgn x) (by simp only [zero_smul, map_zero])
    (fun a b ha hb => by simp only [add_smul, map_add, ha, hb]) (fun g a ha => ?_) a
  change X.sgn (a • x) = a • X.sgn x
  rw [sgn_apply X (i := (i.1, g + i.2)) (X.left_mem ha hx), sgn_apply X hx, smul_comm]

theorem sgn_right (X : BiCpx 𝒮 𝒯) (hT : IsInternal 𝒯) (b : T) (x : X.X) : X.sgn (b • x) = b • X.sgn x :=
  sgn_left X.swap hT b x

/-- The shift: `X[n]^p = X^(p+n)`, with differential `(-1)^n d`. -/
def shift (X : BiCpx 𝒮 𝒯) (n : ℤ) : BiCpx 𝒮 𝒯 where
  X := X.X
  gr i := X.gr (i.1 + n, i.2)
  internal := by
    refine isInternal_of_proj ?_ (fun i => proj X.internal (i.1 + n, i.2)) (fun i x hx => proj_same _ hx)
      fun i j hij x hx => proj_ne _ (fun e => hij ?_) hx
    · rw [← X.internal.submodule_iSup_eq_top]
      refine le_antisymm (iSup_le fun i => le_iSup X.gr (i.1 + n, i.2)) (iSup_le fun i => ?_)
      refine le_trans (le_of_eq ?_) (le_iSup (fun i : ℤ × G => X.gr (i.1 + n, i.2)) (i.1 - n, i.2))
      rw [sub_add_cancel]
    · rw [Prod.mk.injEq] at e
      exact Prod.ext (add_right_cancel e.1) e.2
  left_mem ha hx := X.left_mem ha hx
  right_mem hb hx := X.right_mem hb hx
  d := eps (R := R) n • X.d
  d_left a x := by rw [LinearMap.smul_apply, LinearMap.smul_apply, X.d_left, smul_comm]
  d_right a x := by rw [LinearMap.smul_apply, LinearMap.smul_apply, X.d_right, smul_comm]
  d_mem {p g x} hx := by
    have := X.d_mem hx
    rw [show p + n + 1 = p + 1 + n by ring] at this
    exact Submodule.smul_mem _ _ this
  d_d x := by rw [LinearMap.smul_apply, LinearMap.smul_apply, map_smul, X.d_d, smul_zero, smul_zero]

end BiCpx

/-! ### The regular bimodule -/

/-- A graded algebra: `L` is the direct sum of the `𝓛 g`, which contain `1` and are multiplied into each other. -/
structure IsGradedAlg (𝓛 : G → Submodule R L) : Prop where
  internal : IsInternal 𝓛
  one_mem : 1 ∈ 𝓛 0
  mul_mem : ∀ {g h : G} {a b : L}, a ∈ 𝓛 g → b ∈ 𝓛 h → a * b ∈ 𝓛 (g + h)

/-- A family placed in cohomological degree zero. -/
def inZero {V : Type u} [AddCommGroup V] [Module R V] (gr : G → Submodule R V) (i : ℤ × G) : Submodule R V :=
  if i.1 = 0 then gr i.2 else ⊥

omit [AddCommGroup G] [DecidableEq G] in
theorem inZero_zero {V : Type u} [AddCommGroup V] [Module R V] (gr : G → Submodule R V) (g : G) :
    inZero gr (0, g) = gr g := if_pos rfl

omit [AddCommGroup G] [DecidableEq G] in
theorem mem_inZero {V : Type u} [AddCommGroup V] [Module R V] {gr : G → Submodule R V} {p : ℤ} {g : G} {x : V}
    (hx : x ∈ inZero gr (p, g)) : (p = 0 ∧ x ∈ gr g) ∨ x = 0 := by
  rw [inZero] at hx
  split_ifs at hx with h
  · exact Or.inl ⟨h, hx⟩
  · exact Or.inr hx

omit [AddCommGroup G] in
theorem inZero_internal {V : Type u} [AddCommGroup V] [Module R V] {gr : G → Submodule R V} (h : IsInternal gr) :
    IsInternal (inZero gr) := by
  refine isInternal_of_proj ?_ (fun i => if i.1 = 0 then proj h i.2 else 0) (fun i x hx => ?_) fun i j hij x hx => ?_
  · rw [eq_top_iff, ← h.submodule_iSup_eq_top]
    refine iSup_le fun g => le_trans (le_of_eq (inZero_zero gr g).symm) (le_iSup (inZero gr) (0, g))
  · obtain ⟨h0, hx⟩ | rfl := mem_inZero (p := i.1) (g := i.2) hx
    · simp only [if_pos h0]; exact proj_same h hx
    · exact map_zero _
  · obtain ⟨h0, hx⟩ | rfl := mem_inZero (p := j.1) (g := j.2) hx
    · beta_reduce
      split_ifs with hi
      · exact proj_ne h (fun e => hij (Prod.ext (h0.trans hi.symm) e)) hx
      · rfl
    · exact map_zero _

/-- The bimodule `L`, as a complex in degree zero. -/
def reg (h : IsGradedAlg 𝓛) : Bi 𝓛 where
  X := L
  gr := inZero 𝓛
  internal := inZero_internal h.internal
  left_mem {p g k a x} ha hx := by
    obtain ⟨rfl, hx⟩ | rfl := mem_inZero hx
    · rw [inZero_zero]; exact h.mul_mem ha hx
    · rw [smul_zero]; exact zero_mem _
  right_mem {p g k a x} ha hx := by
    obtain ⟨rfl, hx⟩ | rfl := mem_inZero hx
    · rw [inZero_zero, add_comm]; exact h.mul_mem hx ha
    · rw [smul_zero]; exact zero_mem _
  d := 0
  d_left _ _ := (smul_zero _).symm
  d_right _ _ := (smul_zero _).symm
  d_mem _ := zero_mem _
  d_d _ := rfl

end MathlibExt.DGBimodule
