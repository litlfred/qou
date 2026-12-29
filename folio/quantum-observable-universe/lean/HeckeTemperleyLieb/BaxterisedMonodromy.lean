import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Module
import Mathlib.RingTheory.TensorProduct.Maps

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Baxterised R-matrix on two factors and the train relation

Let `k` be a commutative ring and `E` a `k`-algebra. A *flip element* `P ∈ E ⊗ E` satisfies
`P² = 1` and `P (x ⊗ y) = (y ⊗ x) P`; for `E = End V` it is the swap of `V ⊗ V`. Let
`σ ∈ E ⊗ E` satisfy `σ² = hσ + 1` and the braid relation in `E ⊗ E ⊗ E`.

For algebra maps `f, g : E → C` with commuting ranges, `two f g` sends `x ⊗ y` to `f x * g y`.
The homogeneous Baxterised R-matrix is `rMat f g a b = two f g P * ((a - b) * two f g σ + b * h)`
for central `a, b`; with `a = u`, `b = u⁻¹` it is the usual `R(u) = P ((u - u⁻¹) σ + u⁻¹ h)`.

* `baxter_hom`: the Yang–Baxter equation in homogeneous form, for commuting `a, b, a', b'`.
* `rMat_ybe`: the same for `R₁₂ R₁₃ R₂₃ = R₂₃ R₁₃ R₁₂`.
* `train`: the relation passes to ordered products over any list of sites.

No parameter is required to be invertible.
-/

set_option autoImplicit false

open scoped TensorProduct

namespace QOU.BaxterisedTransfer

variable {k E C : Type*} [CommRing k] [Ring E] [Algebra k E]

section Defs

variable [Semiring C] [Algebra k C]

/-- The ranges of two algebra maps commute elementwise. -/
def Comm (f g : E →ₐ[k] C) : Prop := ∀ x y, Commute (f x) (g y)

theorem Comm.symm {f g : E →ₐ[k] C} (H : Comm f g) : Comm g f := fun x y => (H y x).symm

/-- `x ⊗ y ↦ f x * g y`. -/
def two (f g : E →ₐ[k] C) : E ⊗[k] E →ₗ[k] C :=
  LinearMap.mul' k C ∘ₗ TensorProduct.map f.toLinearMap g.toLinearMap

end Defs

variable [Ring C] [Algebra k C]

@[simp] theorem two_tmul (f g : E →ₐ[k] C) (x y : E) : two f g (x ⊗ₜ y) = f x * g y := rfl

theorem two_mul {f g : E →ₐ[k] C} (H : Comm f g) (s t : E ⊗[k] E) :
    two f g (s * t) = two f g s * two f g t := by
  induction s with
  | add s s' hs hs' => simp only [add_mul, map_add, hs, hs']
  | tmul x y =>
    induction t with
    | add t t' ht ht' => simp only [mul_add, map_add, ht, ht']
    | tmul x' y' =>
      simp only [Algebra.TensorProduct.tmul_mul_tmul, two_tmul, map_mul]
      rw [mul_assoc, ← mul_assoc (f x'), (H x' y).eq]; simp only [mul_assoc]

@[simp] theorem two_one (f g : E →ₐ[k] C) : two f g 1 = 1 := by
  rw [Algebra.TensorProduct.one_def, two_tmul, map_one, map_one, one_mul]

theorem map_two {D : Type*} [Ring D] [Algebra k D] (φ : C →ₐ[k] D) (f g : E →ₐ[k] C)
    (s : E ⊗[k] E) : φ (two f g s) = two (φ.comp f) (φ.comp g) s := by
  induction s with
  | add s s' hs hs' => simp only [map_add, hs, hs']
  | tmul x y => simp

/-- An element commuting with both ranges commutes with `two f g s`. -/
theorem commute_two {f g : E →ₐ[k] C} {c : C} (hf : ∀ x, Commute c (f x))
    (hg : ∀ x, Commute c (g x)) (s : E ⊗[k] E) : Commute c (two f g s) := by
  induction s with
  | add s s' hs hs' => rw [map_add]; exact hs.add_right hs'
  | tmul x y => exact (hf x).mul_right (hg y)

/-- A flip element of `E ⊗ E`. -/
structure IsFlip (P : E ⊗[k] E) : Prop where
  sq : P * P = 1
  flip : ∀ x y : E, P * (x ⊗ₜ[k] y) = (y ⊗ₜ[k] x) * P

/-- The three standard maps `E → E ⊗ (E ⊗ E)`. -/
def leg₁ : E →ₐ[k] E ⊗[k] (E ⊗[k] E) := Algebra.TensorProduct.includeLeft
/-- The second standard map. -/
def leg₂ : E →ₐ[k] E ⊗[k] (E ⊗[k] E) :=
  Algebra.TensorProduct.includeRight.comp Algebra.TensorProduct.includeLeft
/-- The third standard map. -/
def leg₃ : E →ₐ[k] E ⊗[k] (E ⊗[k] E) :=
  Algebra.TensorProduct.includeRight.comp Algebra.TensorProduct.includeRight

/-- `σ` satisfies the Hecke quadratic in `E ⊗ E` and the braid relation in `E ⊗ E ⊗ E`. -/
structure IsHeckeBraid (h : k) (σ : E ⊗[k] E) : Prop where
  quad : σ * σ = h • σ + 1
  braid : two leg₁ leg₂ σ * two leg₂ leg₃ σ * two leg₁ leg₂ σ
    = two leg₂ leg₃ σ * two leg₁ leg₂ σ * two leg₂ leg₃ σ

section Relations

variable {P σ : E ⊗[k] E} {h : k} {f g e : E →ₐ[k] C}

theorem IsFlip.two_mul_two (hP : IsFlip P) (H : Comm f g) : two f g P * two f g P = 1 := by
  rw [← two_mul H, hP.sq, two_one]

theorem IsFlip.mul_left (hP : IsFlip P) (H : Comm f g) (x : E) :
    two f g P * f x = g x * two f g P := by
  have := congrArg (two f g) (hP.flip x 1)
  simpa [two_mul H] using this

theorem IsFlip.mul_right (hP : IsFlip P) (H : Comm f g) (x : E) :
    two f g P * g x = f x * two f g P := by
  have := congrArg (two f g) (hP.flip 1 x)
  simpa [two_mul H] using this

/-- `P₁₂ X₁₃ = X₂₃ P₁₂`. -/
theorem IsFlip.move₁ (hP : IsFlip P) (H : Comm f g) (hf : Comm f e) (hg : Comm g e)
    (s : E ⊗[k] E) : two f g P * two f e s = two g e s * two f g P := by
  induction s with
  | add s s' hs hs' => simp only [map_add, mul_add, add_mul, hs, hs']
  | tmul x y =>
    have hc : Commute (e y) (two f g P) :=
      commute_two (fun z => (hf z y).symm) (fun z => (hg z y).symm) P
    simp only [two_tmul]
    rw [← mul_assoc, hP.mul_left H, mul_assoc, ← hc.eq, mul_assoc]

/-- `P₁₂ X₂₃ = X₁₃ P₁₂`. -/
theorem IsFlip.move₂ (hP : IsFlip P) (H : Comm f g) (hf : Comm f e) (hg : Comm g e)
    (s : E ⊗[k] E) : two f g P * two g e s = two f e s * two f g P := by
  have h1 := hP.move₁ H hf hg s
  have h2 := hP.two_mul_two H
  calc two f g P * two g e s = two f g P * (two g e s * two f g P) * two f g P := by
        rw [mul_assoc, mul_assoc, h2, mul_one]
    _ = two f e s * two f g P := by rw [← h1, ← mul_assoc, h2, one_mul]

/-- `P₁₂ X₃₁ = X₃₂ P₁₂`. -/
theorem IsFlip.move₃ (hP : IsFlip P) (H : Comm f g) (hf : Comm f e) (hg : Comm g e)
    (s : E ⊗[k] E) : two f g P * two e f s = two e g s * two f g P := by
  induction s with
  | add s s' hs hs' => simp only [map_add, mul_add, add_mul, hs, hs']
  | tmul x y =>
    have hc : Commute (e x) (two f g P) :=
      commute_two (fun z => (hf z x).symm) (fun z => (hg z x).symm) P
    simp only [two_tmul]
    rw [← mul_assoc, ← hc.eq, mul_assoc, hP.mul_left H, mul_assoc]

/-- `P₁₂ X₁₂ = X₂₁ P₁₂`. -/
theorem IsFlip.move₀ (hP : IsFlip P) (H : Comm f g) (s : E ⊗[k] E) :
    two f g P * two f g s = two g f s * two f g P := by
  induction s with
  | add s s' hs hs' => simp only [map_add, mul_add, add_mul, hs, hs']
  | tmul x y =>
    simp only [two_tmul]
    rw [← mul_assoc, hP.mul_left H, mul_assoc, hP.mul_right H, mul_assoc]

/-- The flip element is symmetric. -/
theorem IsFlip.two_comm (hP : IsFlip P) (H : Comm f g) : two g f P = two f g P := by
  have h1 := hP.move₀ H P
  have h2 := hP.two_mul_two H
  calc two g f P = two g f P * two f g P * two f g P := by rw [mul_assoc, h2, mul_one]
    _ = two f g P := by rw [← h1, h2, one_mul]

theorem IsHeckeBraid.two_sq (hσ : IsHeckeBraid h σ) (H : Comm f g) :
    two f g σ * two f g σ = h • two f g σ + 1 := by
  rw [← two_mul H, hσ.quad, map_add, map_smul, two_one]

/-- The braid relation transports to any three commuting copies of `E`. -/
theorem IsHeckeBraid.two_braid (hσ : IsHeckeBraid h σ) (h₁ : Comm f g) (h₂ : Comm f e)
    (h₃ : Comm g e) :
    two f g σ * two g e σ * two f g σ = two g e σ * two f g σ * two g e σ := by
  let ψ : E ⊗[k] E →ₐ[k] C := Algebra.TensorProduct.lift g e h₃
  have hψ : ∀ x y, Commute (f x) (ψ y) := by
    intro x y
    induction y with
    | add y y' hy hy' => rw [map_add]; exact hy.add_right hy'
    | tmul y z =>
      rw [Algebra.TensorProduct.lift_tmul]; exact (h₁ x y).mul_right (h₂ x z)
  let φ : E ⊗[k] (E ⊗[k] E) →ₐ[k] C := Algebra.TensorProduct.lift f ψ hψ
  have e1 : φ.comp leg₁ = f := by ext x; simp [φ, leg₁]
  have e2 : φ.comp leg₂ = g := by ext x; simp [φ, ψ, leg₂]
  have e3 : φ.comp leg₃ = e := by ext x; simp [φ, ψ, leg₃]
  have := congrArg φ hσ.braid
  simpa only [map_mul, map_two, e1, e2, e3] using this

end Relations

/-! ## The Yang–Baxter equation in homogeneous form -/

theorem baxter_hom_aux {Z : Type*} [CommRing Z] [Algebra Z C] {h : Z} {s t : C}
    (hs : s * s = h • s + 1) (ht : t * t = h • t + 1) (hb : s * t * s = t * s * t)
    (a b a' b' : Z) :
    ((a * b' - b * a') • t + (h * (b * a')) • (1 : C)) * ((a - b) • s + (h * b) • (1 : C))
        * ((a' - b') • t + (h * b') • (1 : C))
      = ((a' - b') • s + (h * b') • (1 : C)) * ((a - b) • t + (h * b) • (1 : C))
        * ((a * b' - b * a') • s + (h * (b * a')) • (1 : C)) := by
  have hb2 : t * (s * t) = s * (t * s) := by rw [← mul_assoc, ← mul_assoc, hb]
  simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_add,
    smul_smul, mul_assoc, hs, ht, hb2]
  match_scalars <;> ring1

/-- **The Baxterised Yang–Baxter equation for units.** With
`R(u) = (u - u⁻¹) σ + h u⁻¹`, `R₀(u) R₁(uv) R₀(v) = R₁(v) R₀(uv) R₁(u)`. -/
theorem baxter_units {h : k} (u v : kˣ) {σ₀ σ₁ : C}
    (H0 : σ₀ * σ₀ = h • σ₀ + 1) (H1 : σ₁ * σ₁ = h • σ₁ + 1)
    (Hb : σ₀ * σ₁ * σ₀ = σ₁ * σ₀ * σ₁) :
    (((u : k) - (u⁻¹ : kˣ)) • σ₀ + (h * (u⁻¹ : kˣ)) • (1 : C))
        * ((((u * v : kˣ) : k) - ((u * v)⁻¹ : kˣ)) • σ₁ + (h * ((u * v)⁻¹ : kˣ)) • (1 : C))
        * (((v : k) - (v⁻¹ : kˣ)) • σ₀ + (h * (v⁻¹ : kˣ)) • (1 : C))
      = (((v : k) - (v⁻¹ : kˣ)) • σ₁ + (h * (v⁻¹ : kˣ)) • (1 : C))
        * ((((u * v : kˣ) : k) - ((u * v)⁻¹ : kˣ)) • σ₀ + (h * ((u * v)⁻¹ : kˣ)) • (1 : C))
        * (((u : k) - (u⁻¹ : kˣ)) • σ₁ + (h * (u⁻¹ : kˣ)) • (1 : C)) := by
  have key := baxter_hom_aux H1 H0 Hb.symm
    ((u * v : kˣ) : k) ((u * v)⁻¹ : kˣ) (v : k) (v⁻¹ : kˣ)
  have e1 : ((u * v : kˣ) : k) * (v⁻¹ : kˣ) = u := by
    rw [← Units.val_mul, mul_inv_cancel_right]
  have e2 : (((u * v)⁻¹ : kˣ) : k) * v = (u⁻¹ : kˣ) := by
    rw [← Units.val_mul, mul_inv_rev, mul_comm v⁻¹, inv_mul_cancel_right]
  rw [e1, e2] at key
  exact key

/-- **The Baxterised Yang–Baxter equation, homogeneous form.** For central elements
`a, b, a', b'`. With `a/b = u²`, `a'/b' = v²` the three parameters are `u/v`, `u`, `v`. -/
theorem baxter_hom {h : k} {s t a b a' b' : C}
    (hs : s * s = h • s + 1) (ht : t * t = h • t + 1) (hb : s * t * s = t * s * t)
    (ha : ∀ x, Commute a x) (hb₀ : ∀ x, Commute b x) (ha' : ∀ x, Commute a' x)
    (hb₁ : ∀ x, Commute b' x) :
    ((a * b' - b * a') * t + h • (b * a')) * ((a - b) * s + h • b) * ((a' - b') * t + h • b')
      = ((a' - b') * s + h • b') * ((a - b) * t + h • b)
        * ((a * b' - b * a') * s + h • (b * a')) := by
  let Z := Subalgebra.center k C
  letI : Algebra Z C := RingHom.toAlgebra' Z.val.toRingHom fun z x =>
    (Subalgebra.mem_center_iff.1 z.2 x).symm
  have mem : ∀ {z : C}, (∀ x, Commute z x) → z ∈ Z := fun {z} hz =>
    Subalgebra.mem_center_iff.2 fun x => (hz x).eq.symm
  have key : ∀ (z : Z) (x : C), z • x = (z : C) * x := fun _ _ => rfl
  have hη : ((algebraMap k Z h : Z) : C) = algebraMap k C h := rfl
  have e : ∀ x : C, h • x = (algebraMap k Z h : Z) • x := fun x => by
    rw [key, hη, Algebra.smul_def]
  have := baxter_hom_aux (C := C) (h := algebraMap k Z h) ((e s) ▸ hs) ((e t) ▸ ht) hb
    ⟨a, mem ha⟩ ⟨b, mem hb₀⟩ ⟨a', mem ha'⟩ ⟨b', mem hb₁⟩
  simpa only [key, Subalgebra.coe_mul, Subalgebra.coe_sub, Subalgebra.coe_smul, hη, mul_one,
    ← Algebra.smul_def] using this

/-! ## The R-matrix and the train relation -/

/-- An element of `C` is central. -/
def Cen (z : C) : Prop := ∀ x, Commute z x

theorem Cen.mul {a b : C} (ha : Cen a) (hb : Cen b) : Cen (a * b) :=
  fun x => (ha x).mul_left (hb x)

theorem Cen.sub {a b : C} (ha : Cen a) (hb : Cen b) : Cen (a - b) :=
  fun x => (ha x).sub_left (hb x)

theorem Cen.add {a b : C} (ha : Cen a) (hb : Cen b) : Cen (a + b) :=
  fun x => (ha x).add_left (hb x)

theorem Cen.smul {a : C} (ha : Cen a) (h : k) : Cen (h • a) := fun x => (ha x).smul_left h

/-- The braid form `(a - b) σ + b h` on the copies `f, g`. -/
def rCheck (σ : E ⊗[k] E) (h : k) (f g : E →ₐ[k] C) (a b : C) : C :=
  (a - b) * two f g σ + h • b

/-- The Baxterised R-matrix `P ((a - b) σ + b h)` on the copies `f, g`. -/
def rMat (P σ : E ⊗[k] E) (h : k) (f g : E →ₐ[k] C) (a b : C) : C :=
  two f g P * rCheck σ h f g a b

/-- The monodromy: the ordered product of the R-matrices of the copy `f` with the sites of the
list `l`. For `l = [eₙ, …, e₁]` it is `R₀ₙ ⋯ R₀₁`. -/
def mono (P σ : E ⊗[k] E) (h : k) (f : E →ₐ[k] C) (l : List (E →ₐ[k] C)) (a b : C) : C :=
  (l.map fun e => rMat P σ h f e a b).prod

section Train

variable {P σ : E ⊗[k] E} {h : k} {f g e : E →ₐ[k] C} {a b a' b' : C}

theorem commute_rCheck {c : C} (hf : ∀ x, Commute c (f x)) (hg : ∀ x, Commute c (g x))
    (ha : Cen a) (hb : Cen b) : Commute c (rCheck σ h f g a b) :=
  (((ha.sub hb) c).symm.mul_right (commute_two hf hg σ)).add_right
    (((hb c).symm).smul_right h)

theorem commute_rMat {c : C} (hf : ∀ x, Commute c (f x)) (hg : ∀ x, Commute c (g x))
    (ha : Cen a) (hb : Cen b) : Commute c (rMat P σ h f g a b) :=
  (commute_two hf hg P).mul_right (commute_rCheck hf hg ha hb)

theorem commute_mono {c : C} {l : List (E →ₐ[k] C)} (hf : ∀ x, Commute c (f x))
    (hl : ∀ e ∈ l, ∀ x, Commute c (e x)) (ha : Cen a) (hb : Cen b) :
    Commute c (mono P σ h f l a b) := by
  apply Commute.list_prod_right
  intro x hx
  obtain ⟨e, he, rfl⟩ := List.mem_map.1 hx
  exact commute_rMat hf (hl e he) ha hb

/-- Moving a flip through a braid-form factor, given how it moves through `σ`. -/
theorem rCheck_move {p : C} {f' g' : E →ₐ[k] C} (ha : Cen a) (hb : Cen b)
    (H : p * two f g σ = two f' g' σ * p) :
    p * rCheck σ h f g a b = rCheck σ h f' g' a b * p := by
  unfold rCheck
  rw [mul_add, add_mul, ← mul_assoc, ← ((ha.sub hb) p).eq, mul_assoc, H, mul_assoc,
    mul_smul_comm, smul_mul_assoc, (hb p).eq]

/-- **The Yang–Baxter equation** `R₁₂ R₁₃ R₂₃ = R₂₃ R₁₃ R₁₂` for the Baxterised R-matrix, with
parameters `(a b', b a')`, `(a, b)`, `(a', b')`. -/
theorem rMat_ybe (hP : IsFlip P) (hσ : IsHeckeBraid h σ) (h₁ : Comm f g) (h₂ : Comm f e)
    (h₃ : Comm g e) (ha : Cen a) (hb : Cen b) (ha' : Cen a') (hb' : Cen b') :
    rMat P σ h f g (a * b') (b * a') * rMat P σ h f e a b * rMat P σ h g e a' b'
      = rMat P σ h g e a' b' * rMat P σ h f e a b * rMat P σ h f g (a * b') (b * a') := by
  have hx := ha.mul hb'
  have hy := hb.mul ha'
  unfold rMat
  -- moves on the left-hand side
  have m1 : two f e P * rCheck σ h e g (a * b') (b * a')
      = rCheck σ h f g (a * b') (b * a') * two f e P :=
    rCheck_move hx hy (hP.move₂ h₂ h₁ h₃.symm σ)
  have m2 : two g e P * rCheck σ h g e (a * b') (b * a')
      = rCheck σ h e g (a * b') (b * a') * two g e P := rCheck_move hx hy (hP.move₀ h₃ σ)
  have m3 : two g e P * rCheck σ h f g a b = rCheck σ h f e a b * two g e P :=
    rCheck_move ha hb (hP.move₃ h₃ h₁.symm h₂.symm σ)
  -- moves on the right-hand side
  have n1 : two f e P * rCheck σ h g f a' b' = rCheck σ h g e a' b' * two f e P :=
    rCheck_move ha' hb' (hP.move₃ h₂ h₁ h₃.symm σ)
  have n2 : two f g P * rCheck σ h f g a' b' = rCheck σ h g f a' b' * two f g P :=
    rCheck_move ha' hb' (hP.move₀ h₁ σ)
  have n3 : two f g P * rCheck σ h g e a b = rCheck σ h f e a b * two f g P :=
    rCheck_move ha hb (hP.move₂ h₁ h₂ h₃ σ)
  have pp : two f g P * (two f e P * two g e P) = two g e P * (two f e P * two f g P) := by
    rw [← mul_assoc, hP.move₁ h₁ h₂ h₃, mul_assoc, hP.move₂ h₁ h₂ h₃]
  have yb := baxter_hom (hσ.two_sq h₁) (hσ.two_sq h₃) (hσ.two_braid h₁ h₂ h₃) ha hb ha' hb'
  change rCheck σ h g e (a * b') (b * a') * rCheck σ h f g a b * rCheck σ h g e a' b'
    = rCheck σ h f g a' b' * rCheck σ h g e a b * rCheck σ h f g (a * b') (b * a') at yb
  have L : two f g P * rCheck σ h f g (a * b') (b * a') * (two f e P * rCheck σ h f e a b)
        * (two g e P * rCheck σ h g e a' b')
      = two f g P * (two f e P * two g e P) * (rCheck σ h g e (a * b') (b * a')
        * rCheck σ h f g a b * rCheck σ h g e a' b') := by
    simp only [mul_assoc]
    rw [← mul_assoc (rCheck σ h f e a b), ← m3, ← mul_assoc (rCheck σ h f g (a * b') (b * a')),
      ← m1]
    simp only [mul_assoc]
    rw [← mul_assoc (rCheck σ h e g (a * b') (b * a')), ← m2]
    simp only [mul_assoc]
  have R : two g e P * rCheck σ h g e a' b' * (two f e P * rCheck σ h f e a b)
        * (two f g P * rCheck σ h f g (a * b') (b * a'))
      = two g e P * (two f e P * two f g P) * (rCheck σ h f g a' b' * rCheck σ h g e a b
        * rCheck σ h f g (a * b') (b * a')) := by
    simp only [mul_assoc]
    rw [← mul_assoc (rCheck σ h f e a b), ← n3, ← mul_assoc (rCheck σ h g e a' b'), ← n1]
    simp only [mul_assoc]
    rw [← mul_assoc (rCheck σ h g f a' b'), ← n2]
    simp only [mul_assoc]
  rw [L, R, pp, yb]

/-- A relation `Q X_e Y_e = Y_e X_e Q` at every site gives the same relation for the ordered
products, when factors at different sites commute. -/
theorem train_aux {ι : Type*} (Q : C) (X Y : ι → C) (l : List ι)
    (hl : l.Pairwise fun i j => Commute (X j) (Y i) ∧ Commute (Y j) (X i))
    (H : ∀ i ∈ l, Q * X i * Y i = Y i * X i * Q) :
    Q * (l.map X).prod * (l.map Y).prod = (l.map Y).prod * (l.map X).prod * Q := by
  induction l with
  | nil => simp
  | cons i l ih =>
    rw [List.pairwise_cons] at hl
    have ih' := ih hl.2 fun j hj => H j (List.mem_cons_of_mem _ hj)
    have h0 := H i List.mem_cons_self
    have cX : Commute (l.map X).prod (Y i) := by
      refine (Commute.list_prod_right _ _ fun x hx => ?_).symm
      obtain ⟨j, hj, rfl⟩ := List.mem_map.1 hx
      exact (hl.1 j hj).1.symm
    have cY : Commute (l.map Y).prod (X i) := by
      refine (Commute.list_prod_right _ _ fun x hx => ?_).symm
      obtain ⟨j, hj, rfl⟩ := List.mem_map.1 hx
      exact (hl.1 j hj).2.symm
    simp only [List.map_cons, List.prod_cons]
    calc Q * (X i * (l.map X).prod) * (Y i * (l.map Y).prod)
        = Q * X i * ((l.map X).prod * Y i) * (l.map Y).prod := by simp only [mul_assoc]
      _ = Q * X i * Y i * ((l.map X).prod * (l.map Y).prod) := by
          rw [cX.eq]; simp only [mul_assoc]
      _ = Y i * X i * (Q * (l.map X).prod * (l.map Y).prod) := by
          rw [h0]; simp only [mul_assoc]
      _ = Y i * (X i * (l.map Y).prod) * (l.map X).prod * Q := by
          rw [ih']; simp only [mul_assoc]
      _ = Y i * (l.map Y).prod * (X i * (l.map X).prod) * Q := by
          rw [← cY.eq]; simp only [mul_assoc]

/-- **The train relation** for the monodromies over any list of pairwise commuting sites. -/
theorem train (hP : IsFlip P) (hσ : IsHeckeBraid h σ) (h₁ : Comm f g)
    (l : List (E →ₐ[k] C)) (hl : l.Pairwise Comm) (hf : ∀ e ∈ l, Comm f e)
    (hg : ∀ e ∈ l, Comm g e) (ha : Cen a) (hb : Cen b) (ha' : Cen a') (hb' : Cen b') :
    rMat P σ h f g (a * b') (b * a') * mono P σ h f l a b * mono P σ h g l a' b'
      = mono P σ h g l a' b' * mono P σ h f l a b * rMat P σ h f g (a * b') (b * a') := by
  refine train_aux _ _ _ l ?_ fun e he => rMat_ybe hP hσ h₁ (hf e he) (hg e he) ha hb ha' hb'
  refine hl.imp_of_mem fun {i j} hi hj hij => ⟨?_, ?_⟩
  · exact commute_rMat (fun x => (commute_rMat (fun y => (h₁ y x).symm)
      (fun y => ((hg j hj) x y)) ha hb).symm) (fun x => (commute_rMat
      (fun y => (hf i hi y x).symm) (fun y => hij x y) ha hb).symm) ha' hb'
  · exact commute_rMat (fun x => (commute_rMat (fun y => h₁ x y)
      (fun y => ((hf j hj) x y)) ha' hb').symm) (fun x => (commute_rMat
      (fun y => (hg i hi y x).symm) (fun y => hij x y) ha' hb').symm) ha hb

/-- The flip-only monodromy satisfies the train relation with the intertwiner `R₁₂` itself, at the
same parameters. -/
theorem train_flip (hP : IsFlip P) (h₁ : Comm f g) (l : List (E →ₐ[k] C))
    (hl : l.Pairwise Comm) (hf : ∀ e ∈ l, Comm f e) (hg : ∀ e ∈ l, Comm g e)
    (ha : Cen a) (hb : Cen b) :
    rMat P σ h f g a b * mono P σ h f l a b * (l.map fun e => two g e P).prod
      = (l.map fun e => two g e P).prod * mono P σ h f l a b * rMat P σ h f g a b := by
  refine train_aux _ _ _ l ?_ fun e he => ?_
  · refine hl.imp_of_mem fun {i j} hi hj hij => ⟨?_, ?_⟩
    · exact commute_two (fun x => (commute_rMat (fun y => (h₁ y x).symm)
        (fun y => ((hg j hj) x y)) ha hb).symm) (fun x => (commute_rMat
        (fun y => (hf i hi y x).symm) (fun y => hij x y) ha hb).symm) P
    · exact commute_rMat (fun x => (commute_two (fun y => h₁ x y)
        (fun y => ((hf j hj) x y)) P).symm) (fun x => (commute_two
        (fun y => (hg i hi y x).symm) (fun y => hij x y) P).symm) ha hb
  · have hge := hg e he
    have hfe := hf e he
    have mv : ∀ {u v u' v' : E →ₐ[k] C}, two g e P * two u v P = two u' v' P * two g e P →
        two g e P * two u v σ = two u' v' σ * two g e P →
        two g e P * rMat P σ h u v a b = rMat P σ h u' v' a b * two g e P := by
      intro u v u' v' e1 e2
      unfold rMat
      rw [← mul_assoc, e1, mul_assoc, rCheck_move ha hb e2, mul_assoc]
    have k1 : ∀ s : E ⊗[k] E, two g e P * two f g s = two f e s * two g e P :=
      hP.move₃ hge h₁.symm hfe.symm
    have k2 : ∀ s : E ⊗[k] E, two g e P * two f e s = two f g s * two g e P := fun s => by
      have := hP.move₃ hge.symm hfe.symm h₁.symm s
      rwa [hP.two_comm hge] at this
    have m1 := mv (k1 P) (k1 σ)
    have m2 := mv (k2 P) (k2 σ)
    rw [mul_assoc, ← m1, ← mul_assoc, ← m2]

/-- The product of the two braid-form factors with inverse parameters is central. -/
theorem rCheck_mul_rCheck (hσ : IsHeckeBraid h σ) (h₁ : Comm f g) (ha : Cen a) (hb : Cen b) :
    rCheck σ h f g a b * rCheck σ h f g b a = h • h • (a * b) - (a - b) * (a - b) := by
  have hs := hσ.two_sq h₁
  unfold rCheck
  generalize two f g σ = s at hs
  have e1 : (a - b) * s * ((b - a) * s) = (a - b) * (b - a) * (s * s) := by
    rw [mul_assoc, ← mul_assoc s, ← ((hb.sub ha) s).eq]; simp only [mul_assoc]
  have e2 : (a - b) * s * (h • a) = h • ((a - b) * a * s) := by
    rw [mul_smul_comm, mul_assoc, ← (ha s).eq, mul_assoc]
  have e3 : h • b * ((b - a) * s) = h • (b * (b - a) * s) := by
    rw [smul_mul_assoc, mul_assoc]
  have hab := (ha b).eq
  rw [add_mul, mul_add, mul_add, e1, e2, e3, hs, mul_add, mul_smul_comm, mul_one,
    smul_mul_smul_comm, smul_smul, ← hab]
  have e4 : (a - b) * (b - a) * s + (a - b) * a * s + b * (b - a) * s = 0 := by
    have : (a - b) * (b - a) + (a - b) * a + b * (b - a) = 0 := by
      simp only [sub_mul, mul_sub, hab]; abel
    rw [← add_mul, ← add_mul, this, zero_mul]
  have e5 : (a - b) * (b - a) = -((a - b) * (a - b)) := by rw [← mul_neg, neg_sub]
  calc _ = h • ((a - b) * (b - a) * s + (a - b) * a * s + b * (b - a) * s)
        + ((h * h) • (a * b) + (a - b) * (b - a)) := by simp only [smul_add]; abel
    _ = _ := by rw [e4, e5, smul_zero, zero_add, ← sub_eq_add_neg]

end Train

/-- Algebra maps carry monodromies to monodromies. -/
theorem map_mono {D : Type*} [Ring D] [Algebra k D] (φ : C →ₐ[k] D) (P σ : E ⊗[k] E) (h : k)
    (f : E →ₐ[k] C) (l : List (E →ₐ[k] C)) (a b : C) :
    φ (mono P σ h f l a b) = mono P σ h (φ.comp f) (l.map φ.comp) (φ a) (φ b) := by
  unfold mono rMat rCheck
  rw [map_list_prod, List.map_map, List.map_map]
  congr 1
  refine List.map_congr_left fun e _ => ?_
  simp only [Function.comp_apply, map_mul, map_add, map_sub, map_smul, map_two]

end QOU.BaxterisedTransfer
