import MathlibExt.DGBimodule.Lifting
import Mathlib.Data.Int.Interval
import Mathlib.RingTheory.Flat.Basic

/-!
# Tensor products over the ground ring, and cones

* `ten X Y`: the complex `X ⊗ Y` over `R`, with the action of `S` on `X` and of `T` on `Y`.
* `ten_exact`: `Y ⊗ F` is exact if `Y` is exact and `F` is bounded and flat over `R`.
* `cone φ`: the cone of a map of complexes. It is exact if and only if `φ` is a quasi-isomorphism.
-/

set_option autoImplicit false

open TensorProduct DirectSum

noncomputable section

namespace MathlibExt.DGBimodule

universe u v

variable {R S T S' T' : Type u} {G : Type v} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [Ring S']
  [Algebra R S'] [Ring T'] [Algebra R T'] [AddCommGroup G]
  [DecidableEq G] {𝒮 : G → Submodule R S} {𝒯 : G → Submodule R T} {𝒮' : G → Submodule R S'} {𝒯' : G → Submodule R T'}

section Ten

variable (X : BiCpx 𝒮 𝒯') (Y : BiCpx 𝒮' 𝒯)

/-- The module `X ⊗ Y` over `R`. -/
def TenX : Type u := X.X ⊗[R] Y.X

instance : AddCommGroup (TenX X Y) := inferInstanceAs (AddCommGroup (X.X ⊗[R] Y.X))
instance : Module R (TenX X Y) := inferInstanceAs (Module R (X.X ⊗[R] Y.X))

variable {X Y} in
/-- The element `x ⊗ y`. -/
def tn (x : X.X) (y : Y.X) : TenX X Y := x ⊗ₜ[R] y

variable {X Y}

theorem ten_ext {N : Type*} [AddCommGroup N] [Module R N] {f g : TenX X Y →ₗ[R] N}
    (h : ∀ x y, f (tn x y) = g (tn x y)) : f = g :=
  TensorProduct.ext' (g := (f : X.X ⊗[R] Y.X →ₗ[R] N)) (h := g) h

theorem ten_induction {p : TenX X Y → Prop} (h0 : p 0) (ht : ∀ x y, p (tn x y)) (ha : ∀ z w, p z → p w → p (z + w))
    (z : TenX X Y) : p z := TensorProduct.induction_on z h0 ht ha

theorem tn_add (x : X.X) (y y' : Y.X) : (tn x (y + y') : TenX X Y) = tn x y + tn x y' := TensorProduct.tmul_add x y y'
theorem add_tn (x x' : X.X) (y : Y.X) : (tn (x + x') y : TenX X Y) = tn x y + tn x' y := TensorProduct.add_tmul x x' y
theorem neg_tn (x : X.X) (y : Y.X) : (tn (-x) y : TenX X Y) = -tn x y := TensorProduct.neg_tmul x y
theorem tn_zero (x : X.X) : (tn x 0 : TenX X Y) = 0 := TensorProduct.tmul_zero _ x
theorem zero_tn (y : Y.X) : (tn 0 y : TenX X Y) = 0 := TensorProduct.zero_tmul _ y
theorem smul_tn (r : R) (x : X.X) (y : Y.X) : (tn (r • x) y : TenX X Y) = r • tn x y := rfl
theorem tn_smul (r : R) (x : X.X) (y : Y.X) : (tn x (r • y) : TenX X Y) = r • tn x y := TensorProduct.tmul_smul r x y

/-- The map `f ⊗ g`. -/
def tmap {X' : BiCpx 𝒮 𝒯'} {Y' : BiCpx 𝒮' 𝒯} (f : X.X →ₗ[R] X'.X) (g : Y.X →ₗ[R] Y'.X) : TenX X Y →ₗ[R] TenX X' Y' :=
  TensorProduct.map f g

@[simp] theorem tmap_tn {X' : BiCpx 𝒮 𝒯'} {Y' : BiCpx 𝒮' 𝒯} (f : X.X →ₗ[R] X'.X) (g : Y.X →ₗ[R] Y'.X) (x : X.X) (y : Y.X) :
    tmap f g (tn x y) = tn (f x) (g y) := rfl

variable (X Y)

instance : Module S (TenX X Y) := inferInstanceAs (Module S (X.X ⊗[R] Y.X))

/-- The action of `T` on the second factor. -/
def tenR : T →ₐ[R] Module.End R (X.X ⊗[R] Y.X) where
  toFun a := (Algebra.lsmul R R Y.X a).lTensor X.X
  map_one' := by rw [map_one]; exact LinearMap.lTensor_id _ _
  map_mul' a b := by rw [map_mul]; exact LinearMap.lTensor_comp _ _ _
  map_zero' := by rw [map_zero]; exact LinearMap.lTensor_zero _
  map_add' a b := by rw [map_add]; exact LinearMap.lTensor_add _ _ _
  commutes' r := TensorProduct.ext' fun x y => by
    change x ⊗ₜ[R] (algebraMap R T r • y) = r • (x ⊗ₜ[R] y)
    rw [algebraMap_smul, TensorProduct.tmul_smul]

instance tenModR : Module T (TenX X Y) := Module.compHom (X.X ⊗[R] Y.X) (tenR X Y).toRingHom

variable {X Y}

theorem left_tn (a : S) (x : X.X) (y : Y.X) : a • (tn x y : TenX X Y) = tn (a • x) y := rfl
theorem right_tn (a : T) (x : X.X) (y : Y.X) : a • (tn x y : TenX X Y) = tn x (a • y) := rfl

instance : IsScalarTower R S (TenX X Y) := inferInstanceAs (IsScalarTower R S (X.X ⊗[R] Y.X))
instance : IsScalarTower R T (TenX X Y) := ⟨fun r a z => by
  change tenR X Y (r • a) z = r • tenR X Y a z; rw [map_smul]; rfl⟩
instance : SMulCommClass S T (TenX X Y) := ⟨fun a b z => by
  refine ten_induction (p := fun z => a • b • z = b • a • z) (by simp only [smul_zero]) (fun x y => rfl)
    (fun z w hz hw => ?_) z
  simp only [smul_add, hz, hw]⟩

variable (X Y) in
/-- The differential `d (x ⊗ y) = d x ⊗ y + (-1)^p x ⊗ d y`, for `x` of degree `p`. -/
def tenD : TenX X Y →ₗ[R] TenX X Y := tmap X.d LinearMap.id + tmap X.sgn Y.d

theorem tenD_tn (x : X.X) (y : Y.X) : tenD X Y (tn x y) = tn (X.d x) y + tn (X.sgn x) (Y.d y) := rfl

variable (X Y) in
/-- The grading of `X ⊗ Y`. -/
def tenGr (i : ℤ × G) : Submodule R (TenX X Y) := tensorGr X.gr Y.gr i

theorem tn_mem {i j k : ℤ × G} (h : i + j = k) {x : X.X} (hx : x ∈ X.gr i) {y : Y.X} (hy : y ∈ Y.gr j) :
    (tn x y : TenX X Y) ∈ tenGr X Y k := tmul_mem h hx hy

/-- A linear map with values in a submodule on products of homogeneous elements of total degree `k`. -/
theorem tenGr_induction {k : ℤ × G} {N : Type*} [AddCommGroup N] [Module R N] {f : TenX X Y →ₗ[R] N} {K : Submodule R N}
    (h : ∀ i j, i + j = k → ∀ x ∈ X.gr i, ∀ y ∈ Y.gr j, f (tn x y) ∈ K) {z : TenX X Y} (hz : z ∈ tenGr X Y k) : f z ∈ K := by
  have : tenGr X Y k ≤ K.comap f := Submodule.span_le.2 (by
    rintro _ ⟨i, j, hij, x, hx, y, hy, rfl⟩; exact h i j hij x hx y hy)
  exact this hz

variable (X Y) in
/-- **The complex `X ⊗ Y` over `R`**, with the action of `S` on the first factor and of `T` on the second. -/
def ten (hS : IsInternal 𝒮) : BiCpx 𝒮 𝒯 where
  X := TenX X Y
  gr := tenGr X Y
  internal := tensor_internal X.internal Y.internal
  left_mem {p g h a z} ha hz := by
    refine tenGr_induction (K := tenGr X Y (p, g + h)) (f := Algebra.lsmul R R (TenX X Y) a) (fun i j hij x hx y hy => ?_) hz
    rw [Prod.ext_iff] at hij
    exact tn_mem (k := (p, g + h)) (i := (i.1, g + i.2)) (j := j) (Prod.ext hij.1 (by change g + i.2 + j.2 = g + h; rw [add_assoc]; exact congrArg (g + ·) hij.2))
      (X.left_mem ha hx) hy
  right_mem {p g h a z} ha hz := by
    refine tenGr_induction (K := tenGr X Y (p, g + h)) (f := Algebra.lsmul R R (TenX X Y) a) (fun i j hij x hx y hy => ?_) hz
    rw [Prod.ext_iff] at hij
    exact tn_mem (k := (p, g + h)) (i := i) (j := (j.1, g + j.2))
      (Prod.ext hij.1 (by change i.2 + (g + j.2) = g + h; rw [add_left_comm]; exact congrArg (g + ·) hij.2)) hx (Y.right_mem ha hy)
  d := tenD X Y
  d_left a z := LinearMap.congr_fun (ten_ext (f := tenD X Y ∘ₗ Algebra.lsmul R R (TenX X Y) a)
    (g := Algebra.lsmul R R (TenX X Y) a ∘ₗ tenD X Y) fun x y => by
      change tenD X Y (a • tn x y) = a • tenD X Y (tn x y)
      rw [left_tn, tenD_tn, tenD_tn, smul_add, left_tn, left_tn, X.d_left, X.sgn_left hS]) z
  d_right a z := LinearMap.congr_fun (ten_ext (f := tenD X Y ∘ₗ Algebra.lsmul R R (TenX X Y) a)
    (g := Algebra.lsmul R R (TenX X Y) a ∘ₗ tenD X Y) fun x y => by
      change tenD X Y (a • tn x y) = a • tenD X Y (tn x y)
      rw [right_tn, tenD_tn, tenD_tn, smul_add, right_tn, right_tn, Y.d_right]) z
  d_mem {p g z} hz := by
    refine tenGr_induction (f := tenD X Y) (fun i j hij x hx y hy => ?_) hz
    rw [Prod.ext_iff] at hij
    rw [tenD_tn]
    refine add_mem (tn_mem (i := (i.1 + 1, i.2)) (j := j) ?_ (X.d_mem hx) hy)
      (tn_mem (i := i) (j := (j.1 + 1, j.2)) ?_ (X.sgn_mem hx) (Y.d_mem hy))
    · exact Prod.ext ((add_right_comm _ _ _).trans (congrArg (· + 1) hij.1)) hij.2
    · exact Prod.ext ((add_assoc _ _ _).symm.trans (congrArg (· + 1) hij.1)) hij.2
  d_d z := LinearMap.congr_fun (ten_ext (f := tenD X Y ∘ₗ tenD X Y) (g := 0) fun x y => by
    rw [LinearMap.comp_apply, tenD_tn, map_add, tenD_tn, tenD_tn, X.d_d, Y.d_d, X.sgn_d, zero_tn, tn_zero, neg_tn]
    simp) z

end Ten

section Exact

variable {X : BiCpx 𝒮 𝒯'} {F : BiCpx 𝒮' 𝒯}

/-- `X ⊗ F` is exact for the differential of `X` alone, if `F` is flat. -/
theorem exists_of_d_id [Module.Flat R F.X] (hX : X.Exact) {z : TenX X F}
    (hz : tmap (X' := X) (Y' := F) X.d LinearMap.id z = 0) : ∃ w, z = tmap (X' := X) (Y' := F) X.d LinearMap.id w := by
  have h : Function.Exact X.d X.d := fun y => ⟨fun hy => by
    obtain ⟨z, hz⟩ := hX.of_cocycle hy; exact ⟨z, hz.symm⟩, by rintro ⟨w, rfl⟩; exact X.d_d w⟩
  obtain ⟨w, hw⟩ := (Module.Flat.rTensor_exact F.X h z).1 hz
  exact ⟨w, hw.symm⟩

theorem cohProj_eq_zero (p : ℤ) (h : ∀ g, F.gr (p, g) = ⊥) (y : F.X) : cohProj F p y = 0 := by
  refine LinearMap.congr_fun (hom_ext F.internal (f := cohProj F p) (g := 0) fun i y hy => ?_) y
  rw [LinearMap.zero_apply]
  by_cases hi : i.1 = p
  · subst hi
    have hy : y ∈ F.gr (i.1, i.2) := hy
    rw [h, Submodule.mem_bot] at hy; rw [hy, map_zero]
  · exact cohProj_ne hi (g := i.2) hy

theorem cohProj_cohProj (j k : ℤ) (y : F.X) : cohProj F j (cohProj F k y) = if j = k then cohProj F k y else 0 := by
  refine LinearMap.congr_fun (hom_ext F.internal (f := cohProj F j ∘ₗ cohProj F k)
    (g := if j = k then cohProj F k else 0) fun i y hy => ?_) y |>.trans (by split_ifs <;> rfl)
  rw [LinearMap.comp_apply]
  by_cases hi : i.1 = k
  · have hy : y ∈ F.gr (k, i.2) := by rw [← hi]; exact hy
    rw [cohProj_same hy]
    split_ifs with h
    · subst h; rfl
    · rw [cohProj_ne (Ne.symm h) hy]; rfl
  · rw [cohProj_ne hi (g := i.2) hy, map_zero]
    split_ifs
    · exact (cohProj_ne hi (g := i.2) hy).symm
    · rfl

theorem cohProj_d (j : ℤ) (y : F.X) : cohProj F j (F.d y) = F.d (cohProj F (j - 1) y) := by
  refine LinearMap.congr_fun (hom_ext F.internal (f := cohProj F j ∘ₗ F.d) (g := F.d ∘ₗ cohProj F (j - 1))
    fun i y hy => ?_) y
  rw [LinearMap.comp_apply, LinearMap.comp_apply]
  by_cases hi : i.1 = j - 1
  · rw [cohProj_same (F.d_mem' (p := i.1) (by omega) hy), cohProj_same (g := i.2) (by rw [← hi]; exact hy)]
  · rw [cohProj_ne (by omega) (F.d_mem hy), cohProj_ne hi (g := i.2) hy, map_zero]

/-- An element of a bounded complex is the sum of its parts. -/
theorem sum_cohProj {n : ℤ} (hn : ∀ (p : ℤ) (g : G), n < |p| → F.gr (p, g) = ⊥) (y : F.X) :
    ∑ j ∈ Finset.Icc (-n) n, cohProj F j y = y := by
  have key : ∑ j ∈ Finset.Icc (-n) n, cohProj F j = LinearMap.id := hom_ext F.internal fun i y hy => by
    rw [LinearMap.sum_apply, LinearMap.id_apply]
    by_cases hi : i.1 ∈ Finset.Icc (-n) n
    · rw [Finset.sum_eq_single i.1 (fun j _ hj => cohProj_ne (Ne.symm hj) (g := i.2) hy) fun h => (h hi).elim]
      exact cohProj_same (g := i.2) hy
    · have hy : y ∈ F.gr (i.1, i.2) := hy
      rw [hn i.1 i.2 (by rw [Finset.mem_Icc] at hi; rw [lt_abs]; omega), Submodule.mem_bot] at hy
      rw [hy]; simp
  rw [← LinearMap.sum_apply, key, LinearMap.id_apply]

/-- **`X ⊗ F` is exact if `X` is exact and `F` is bounded and flat over `R`.** -/
theorem ten_exact (hS : IsInternal 𝒮) [Module.Flat R F.X] (hb : F.Bounded) (hX : X.Exact) : (ten X F hS).Exact := by
  obtain ⟨n, hn⟩ := hb
  let e : ℤ → TenX X F →ₗ[R] TenX X F := fun j => tmap LinearMap.id (cohProj F j)
  let D : TenX X F →ₗ[R] TenX X F := tenD X F
  let D₁ : TenX X F →ₗ[R] TenX X F := tmap X.d LinearMap.id
  let D₂ : TenX X F →ₗ[R] TenX X F := tmap X.sgn F.d
  have hD : ∀ z, D z = D₁ z + D₂ z := fun z => rfl
  have hDD : ∀ z, D (D z) = 0 := (ten X F hS).d_d
  have e1 : ∀ j z, e j (D₁ z) = D₁ (e j z) := fun j z => LinearMap.congr_fun (ten_ext (f := e j ∘ₗ D₁)
    (g := D₁ ∘ₗ e j) fun x y => rfl) z
  have e2 : ∀ j z, e j (D₂ z) = D₂ (e (j - 1) z) := fun j z => LinearMap.congr_fun (ten_ext (f := e j ∘ₗ D₂)
    (g := D₂ ∘ₗ e (j - 1)) fun x y => congrArg (tn (X.sgn x)) (cohProj_d j y)) z
  have ee : ∀ j k, j = k → ∀ z, e j (e k z) = e k z := fun j k h z => LinearMap.congr_fun (ten_ext (f := e j ∘ₗ e k)
    (g := e k) fun x y => congrArg (tn x) ((cohProj_cohProj j k y).trans (if_pos h))) z
  have en : ∀ j k, j ≠ k → ∀ z, e j (e k z) = 0 := fun j k h z => LinearMap.congr_fun (ten_ext (f := e j ∘ₗ e k)
    (g := 0) fun x y => (congrArg (tn x) ((cohProj_cohProj j k y).trans (if_neg h))).trans (tn_zero x)) z
  have es : ∀ z, z = ∑ j ∈ Finset.Icc (-n) n, e j z := fun z => by
    rw [← LinearMap.sum_apply]
    refine (LinearMap.congr_fun (ten_ext (f := ∑ j ∈ Finset.Icc (-n) n, e j) (g := LinearMap.id) fun x y => ?_) z).symm
    rw [LinearMap.sum_apply, LinearMap.id_apply]
    exact (TensorProduct.tmul_sum x _ _).symm.trans (congrArg (tn x) (sum_cohProj hn y))
  have el : ∀ j < -n, ∀ z, e j z = 0 := fun j hj z => LinearMap.congr_fun (ten_ext (f := e j) (g := 0) fun x y =>
    (congrArg (tn x) (cohProj_eq_zero j (fun g => hn j g (by rw [lt_abs]; omega)) y)).trans (tn_zero x)) z
  have key : ∀ (k : ℕ) (z : TenX X F), D z = 0 → (∀ j < n + 1 - k, e j z = 0) → ∃ w, z = D w := by
    intro k
    induction k with
    | zero =>
      intro z _ hz
      refine ⟨0, ?_⟩
      rw [map_zero, es z]
      exact Finset.sum_eq_zero fun j hj => hz j (by rw [Finset.mem_Icc] at hj; push_cast; omega)
    | succ k ih =>
      intro z hz hj
      set q : ℤ := n + 1 - (k + 1 : ℕ) with hq
      have h1 : D₁ (e q z) = 0 := by
        have := congrArg (e q) ((hD z).symm.trans hz)
        rwa [map_add, map_zero, e1, e2, hj (q - 1) (by omega), map_zero, add_zero] at this
      obtain ⟨w, hw⟩ := exists_of_d_id hX h1
      have hw : e q z = D₁ w := hw
      obtain ⟨w', hw'⟩ := ih (z - D (e q w)) (by rw [map_sub, hz, hDD, sub_zero]) fun j hj' => by
        rw [map_sub, hD, map_add, e1, e2]
        by_cases h : j = q
        · rw [ee j q h, en (j - 1) q (by omega), map_zero, add_zero, ← e1, ← hw, h, ee q q rfl, sub_self]
        · rw [en j q h, map_zero, zero_add, hj j (by push_cast at hq; omega)]
          rw [en (j - 1) q (by push_cast at hq; omega), map_zero, sub_zero]
      exact ⟨w' + e q w, by rw [map_add, ← hw']; abel⟩
  intro i z _ hz
  exact key (2 * n + 1).toNat.succ z hz fun j hj => el j (by push_cast at hj; omega) z

end Exact

end MathlibExt.DGBimodule
