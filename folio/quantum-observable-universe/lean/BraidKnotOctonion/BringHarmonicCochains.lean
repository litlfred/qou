/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.S5FixedRanks
import QOU.BringsSurface.BringH1Standard

set_option autoImplicit false

/-!
# Harmonic cochains of Bring's regular map

Darts are the elements of `S₅`; vertices, edges and faces are the cosets of `⟨S⟩`, `⟨A⟩` and `⟨F⟩`. A cochain `z` on the edges is harmonic
if it is closed and its sum around every vertex is `0`.

* `harmonic_types`: over every commutative ring in which `210` is a unit, the harmonic `1`-cochains are two copies of `[2,1³]`.
* `vertex_types`: over every commutative ring in which `30` is a unit, the functions on the vertices are
  `[5] + [4,1] + [2,1³] + [3,2] + 2 [2²,1] + [3,1²]`.

*Proof.* The Laplacian `Δ` on the vertices has the eigenvalue `0` on the constants and the eigenvalues `2, 4, 5, 6, 7` otherwise. So
`Δ b(Δ) = 1680 - 56 J` for a polynomial `b` with integer coefficients, where `J` is the sum over the vertices. The kernel `Γ` of `b(Δ)`
is a table of integers, and this identity is checked for it. If `210` is a unit, every closed cochain is therefore a harmonic one plus the
coboundary of a unique function up to constants, so the harmonic cochains are isomorphic to `H¹`, which is known (`h1Equiv`). ∎
-/

namespace QOU.BraidKnotOctonion.BringHarmonicCochains

open Equiv Equiv.Perm MathlibExt QOU.BringRegularMap QOU.BringsSurface.BringH1Standard QOU.BraidKnotOctonion.S5Splitting

/-- The kernel of `b(Δ)`, in the order of the Lehmer codes. -/
def tab : List ℤ :=
  [572, 22, 22, 22, 22, 32, 22, 32, 22, 572, 22, 22, 22, 22, 32, 22, 572, 22, 572, 22, 22, 22, 22, 32,
   166, 21, 21, 51, 51, 46, 51, 46, 51, 166, 21, 21, 21, 51, 46, 21, 166, 51, 166, 21, 51, 51, 21, 46,
   51, 46, 21, 166, 51, 21, 166, 21, 51, 51, 21, 46, 46, 51, 21, 21, 51, 166, 51, 21, 166, 51, 46, 21,
   51, 21, 46, 51, 166, 21, 51, 21, 166, 51, 46, 21, 21, 166, 21, 46, 51, 51, 51, 46, 51, 166, 21, 21,
   166, 21, 21, 51, 51, 46, 51, 46, 51, 166, 21, 21, 21, 51, 46, 21, 166, 51, 166, 21, 51, 51, 21, 46]

/-- The kernel of `b(Δ)`. -/
def Γ (h : Dart) : ℤ := tab.getD (code h).val 0

set_option maxRecDepth 20000 in
theorem Γ_S : ∀ h : Dart, Γ (S * h) = Γ h ∧ Γ (h * S) = Γ h := by decide +kernel

/-- The indicator function of the base vertex. -/
def base (h : Dart) : ℤ := if h = 1 ∨ h = S ∨ h = S * S ∨ h = S * S * S then 1 else 0

set_option maxRecDepth 20000 in
theorem Γ_left : ∀ h : Dart, 4 * Γ h - (Γ (A * h) + Γ (A * (S * h)) + Γ (A * (S * (S * h))) + Γ (A * (S * (S * (S * h))))) =
    1680 * base h - 56 := by decide +kernel

set_option maxRecDepth 20000 in
theorem Γ_right : ∀ h : Dart, 4 * Γ h - (Γ (h * A) + Γ (h * S * A) + Γ (h * S * S * A) + Γ (h * S * S * S * A)) =
    1680 * base h - 56 := by decide +kernel

variable {R : Type*} [CommRing R]

/-- The function `g ↦ ∑ h, Γ h f (g h)`. -/
def conv (f : Dart → R) (g : Dart) : R := ∑ h : Dart, (Γ h : R) * f (g * h)

theorem conv_shift (f : Dart → R) (g x : Dart) : ∑ h : Dart, (Γ h : R) * f (g * x * h) = ∑ h : Dart, (Γ (x⁻¹ * h) : R) * f (g * h) := by
  rw [← Equiv.sum_comp (Equiv.mulLeft x⁻¹)]
  exact Finset.sum_congr rfl fun h _ => by rw [Equiv.coe_mulLeft, mul_assoc g x, mul_inv_cancel_left]

theorem S4 : S * S * S * S = 1 := by decide

theorem sum_base {f : Dart → R} (hf : f ∈ C0 R) (g : Dart) : ∑ h : Dart, (base h : R) * f (g * h) = 4 * f g := by
  rw [mem_C0] at hf
  have hs : ∀ h, (base h : R) = (if h = 1 then 1 else 0) + (if h = S then 1 else 0) + (if h = S * S then 1 else 0) +
      if h = S * S * S then 1 else 0 := fun h => by
    have h1 : ∀ h, base h = (if h = 1 then 1 else 0) + (if h = S then 1 else 0) + (if h = S * S then 1 else 0) +
      if h = S * S * S then 1 else 0 := by decide +kernel
    rw [h1]; push_cast; rfl
  simp only [hs, add_mul, Finset.sum_add_distrib, ite_mul, one_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ, if_true, mul_one,
    ← mul_assoc, hf]
  ring

/-- The sum of a function on the darts around the vertex of `g`. -/
def star (z : Dart → R) (g : Dart) : R := z g + z (g * S) + z (g * S * S) + z (g * S * S * S)

theorem star_mem (z : Dart → R) : star z ∈ C0 R := mem_C0.2 fun g => by
  unfold star
  have e : g * S * S * S * S = g := by rw [mul_assoc, mul_assoc, mul_assoc, ← mul_assoc S S, ← mul_assoc (S * S), S4, mul_one]
  rw [e]; ring

/-- `Δ (Γ f) = 6720 f - 56 ∑ f` for functions on the vertices. -/
theorem lap_conv {f : Dart → R} (hf : f ∈ C0 R) (g : Dart) :
    4 * conv f g - star (fun x => conv f (x * A)) g = 6720 * f g - 56 * ∑ h : Dart, f h := by
  have hA : ∀ x : Dart, ∑ h : Dart, (Γ h : R) * f (g * x * A * h) = ∑ h : Dart, (Γ (A * (x⁻¹ * h)) : R) * f (g * h) := fun x => by
    rw [mul_assoc g x A, conv_shift]
    refine Finset.sum_congr rfl fun h _ => ?_
    rw [mul_inv_rev, show (A⁻¹ : Dart) = A from by decide, mul_assoc]
  have i1 : (S⁻¹ : Dart) = S * S * S := by decide
  have i2 : ((S * S)⁻¹ : Dart) = S * S := by decide
  have i3 : ((S * S * S)⁻¹ : Dart) = S := by decide
  have e0 := hA 1; have e1 := hA S; have e2 := hA (S * S); have e3 := hA (S * S * S)
  rw [i1] at e1; rw [i2] at e2; rw [i3] at e3
  simp only [inv_one, one_mul, mul_one, ← mul_assoc g] at e0 e1 e2 e3
  have hs : ∑ h : Dart, f h = ∑ h : Dart, f (g * h) := (Equiv.sum_comp (Equiv.mulLeft g) f).symm
  have hb := sum_base hf g
  unfold star conv
  beta_reduce
  rw [e0, e1, e2, e3, hs]
  have h6 : (6720 : R) * f g = 1680 * ∑ h : Dart, (base h : R) * f (g * h) := by rw [hb]; ring
  rw [h6]
  simp only [Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun h _ => ?_
  have h7 := congrArg (Int.cast : ℤ → R) (Γ_left h)
  push_cast at h7
  simp only [mul_assoc] at h7 ⊢
  linear_combination f (g * h) * h7

theorem conv_mem {f : Dart → R} : conv f ∈ C0 R := mem_C0.2 fun g => by
  unfold conv
  rw [conv_shift]
  refine Finset.sum_congr rfl fun h _ => ?_
  have h1 := (Γ_S (S⁻¹ * h)).1
  rw [mul_inv_cancel_left] at h1
  rw [h1]

/-- `Γ (Δ f) = 6720 f - 56 ∑ f` for functions on the vertices. -/
theorem conv_lap {f : Dart → R} (hf : f ∈ C0 R) (g : Dart) :
    conv (fun x => 4 * f x - star (fun y => f (y * A)) x) g = 6720 * f g - 56 * ∑ h : Dart, f h := by
  have hf' := mem_C0.1 hf
  have hS : ∀ h, Γ (h * S⁻¹) = Γ h := fun h => by
    have := (Γ_S (h * S⁻¹)).2; rw [inv_mul_cancel_right] at this; exact this.symm
  have hfS : ∀ h, f (h * S⁻¹) = f h := fun h => by have := hf' (h * S⁻¹); rw [inv_mul_cancel_right] at this; exact this.symm
  -- both sums are `∑ h, Γ h f (g h A)`
  have a1 : ∀ v : Dart → R, ∑ h : Dart, (Γ h : R) * v (g * (h * S)) = ∑ h : Dart, (Γ h : R) * v (g * h) := fun v => by
    rw [← Equiv.sum_comp (Equiv.mulRight S⁻¹)]
    exact Finset.sum_congr rfl fun h _ => by rw [Equiv.coe_mulRight, inv_mul_cancel_right, hS]
  have a2 : ∀ v : Dart → ℤ, ∑ h : Dart, (v (h * S) : R) * f (g * h) = ∑ h : Dart, (v h : R) * f (g * h) := fun v => by
    rw [← Equiv.sum_comp (Equiv.mulRight S⁻¹)]
    exact Finset.sum_congr rfl fun h _ => by rw [Equiv.coe_mulRight, inv_mul_cancel_right, ← mul_assoc, hfS]
  have a3 : ∑ h : Dart, (Γ h : R) * f (g * h * A) = ∑ h : Dart, (Γ (h * A) : R) * f (g * h) := by
    rw [← Equiv.sum_comp (Equiv.mulRight A)]
    refine Finset.sum_congr rfl fun h _ => ?_
    rw [Equiv.coe_mulRight, mul_assoc g, mul_assoc h, show A * A = 1 from by decide, mul_one]
  have b1 := a1 fun x => f (x * A)
  have b2 := a1 fun x => f (x * S * A)
  have b3 := a1 fun x => f (x * S * S * A)
  have c1 := a2 fun x => Γ (x * A)
  have c2 := a2 fun x => Γ (x * S * A)
  have c3 := a2 fun x => Γ (x * S * S * A)
  simp only [← mul_assoc] at b1 b2 b3
  beta_reduce at c1 c2 c3
  have hs : ∑ h : Dart, f h = ∑ h : Dart, f (g * h) := (Equiv.sum_comp (Equiv.mulLeft g) f).symm
  have hb := sum_base hf g
  have h6 : (6720 : R) * f g = 1680 * ∑ h : Dart, (base h : R) * f (g * h) := by rw [hb]; ring
  have h8 : conv (fun x => 4 * f x - star (fun y => f (y * A)) x) g = 4 * (∑ h : Dart, (Γ h : R) * f (g * h)) -
      (∑ h : Dart, (Γ (h * A) : R) * f (g * h) + ∑ h : Dart, (Γ (h * S * A) : R) * f (g * h) +
        ∑ h : Dart, (Γ (h * S * S * A) : R) * f (g * h) + ∑ h : Dart, (Γ (h * S * S * S * A) : R) * f (g * h)) := by
    have h9 : conv (fun x => 4 * f x - star (fun y => f (y * A)) x) g = 4 * (∑ h : Dart, (Γ h : R) * f (g * h)) -
        (∑ h : Dart, (Γ h : R) * f (g * h * A) + ∑ h : Dart, (Γ h : R) * f (g * h * S * A) +
          ∑ h : Dart, (Γ h : R) * f (g * h * S * S * A) + ∑ h : Dart, (Γ h : R) * f (g * h * S * S * S * A)) := by
      unfold conv star
      rw [Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun h _ => by ring
    linear_combination h9 - b3 - 2 * b2 - 3 * b1 - 4 * a3 + 3 * c1 + 2 * c2 + c3
  rw [h8, hs, h6]
  simp only [Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun h _ => ?_
  have h7 := congrArg (Int.cast : ℤ → R) (Γ_right h)
  push_cast at h7
  linear_combination f (g * h) * h7

/-! ## Harmonic cochains -/

variable (R) in
/-- **The harmonic `1`-cochains**: closed cochains with the sum `0` around every vertex. -/
def Harm : Submodule R (Dart → R) where
  carrier := {z | z ∈ Z1 R ∧ ∀ g, star z g = 0}
  add_mem' := fun {a b} ha hb => ⟨Submodule.add_mem _ ha.1 hb.1, fun g => by
    have h1 := ha.2 g; have h2 := hb.2 g
    unfold star at *
    simp only [Pi.add_apply]
    linear_combination h1 + h2⟩
  zero_mem' := ⟨Submodule.zero_mem _, fun g => by simp [star]⟩
  smul_mem' := fun c a ha => ⟨Submodule.smul_mem _ _ ha.1, fun g => by
    have h1 := ha.2 g
    unfold star at *
    simp only [Pi.smul_apply, smul_eq_mul]
    linear_combination c * h1⟩

/-- The action of `S₅` on the harmonic cochains. -/
def harmRep : Representation R Dart (Harm R) where
  toFun h := (act h).restrict fun z hz => ⟨(actZ h ⟨z, hz.1⟩).2, fun g => by
    have := hz.2 (h⁻¹ * g)
    unfold star at *
    simpa [act, mul_assoc] using this⟩
  map_one' := by ext z g; simp [act, LinearMap.restrict]
  map_mul' g h := by ext z x; simp [act, LinearMap.restrict, mul_assoc]

/-- The class of a harmonic cochain. -/
def toH1 : Harm R →ₗ[R] H1 R := (Bz R).mkQ.comp (Submodule.inclusion fun _ hz => hz.1)

theorem toH1_equivariant (h : Dart) (z : Harm R) : toH1 (R := R) (harmRep (R := R) h z) = h1Rep (R := R) h (toH1 (R := R) z) := rfl

/-- **Each class contains exactly one harmonic cochain**, if `210` is a unit. -/
theorem toH1_bijective (h210 : IsUnit (210 : R)) : Function.Bijective (toH1 (R := R)) := by
  obtain ⟨w, hw⟩ := h210.exists_left_inv
  have h2 : (105 * w) * (2 : R) = 1 := by linear_combination hw
  have h105 : (2 * w) * (105 : R) = 1 := by linear_combination hw
  obtain ⟨t, ht⟩ : ∃ t : R, t * 6720 = 1 := ⟨(105 * w) ^ 6 * (2 * w), by
    have : (105 * w) ^ 6 * (2 * w) * (6720 : R) = ((105 * w) * 2) ^ 6 * ((2 * w) * 105) := by ring
    rw [this, h2, h105]; ring⟩
  have hfs : ∀ (f : C0 R) g, faceSum ((d0 f : C1 R) : Dart → R) g = 0 := fun f g => congrFun (congrArg Subtype.val (LinearMap.congr_fun
      d1_comp_d0 f)) g
  have hd0 : ∀ (f : C0 R) g, ((d0 f : C1 R) : Dart → R) g = (f : Dart → R) (g * A) - (f : Dart → R) g := fun _ _ => rfl
  constructor
  · rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro z hz
    have h1 : (⟨z.1, z.2.1⟩ : Z1 R) ∈ Bz R := (Submodule.Quotient.mk_eq_zero _).1 hz
    obtain ⟨y, ⟨f, rfl⟩, hy⟩ := h1
    have hz' : ∀ g, (z : Dart → R) g = (f : Dart → R) (g * A) - (f : Dart → R) g := fun g => by
      rw [← hd0]; exact (congrFun hy g).symm
    have hf := mem_C0.1 f.2
    have h3 : ∀ x, 4 * (f : Dart → R) x - star (fun y => (f : Dart → R) (y * A)) x = 0 := fun x => by
      have h4 := z.2.2 x
      unfold star at *
      simp only [hz', hf] at h4
      linear_combination -h4
    have h5 : ∀ g, 6720 * (f : Dart → R) g = 56 * ∑ h : Dart, (f : Dart → R) h := fun g => by
      have h6 := conv_lap f.2 g
      simp only [h3] at h6
      rw [show conv (fun _ : Dart => (0 : R)) g = 0 by simp [conv]] at h6
      linear_combination -h6
    refine Subtype.ext <| funext fun g => ?_
    rw [hz']
    change _ = (0 : R)
    linear_combination t * (h5 (g * A)) - t * h5 g - ((f : Dart → R) (g * A) - (f : Dart → R) g) * ht
  · intro c
    obtain ⟨z, rfl⟩ := Submodule.Quotient.mk_surjective _ c
    have hz := mem_Z1.1 z.2
    have hzA := mem_C1.1 hz.1
    have h0 : ∑ h : Dart, star (z : Dart → R) h = 0 := by
      have e1 : ∀ x : Dart, ∑ h : Dart, (z : Dart → R) (h * x) = ∑ h : Dart, (z : Dart → R) h := fun x =>
        Equiv.sum_comp (Equiv.mulRight x) (z : Dart → R)
      have e2 : ∑ h : Dart, (z : Dart → R) h = 0 := by
        have h3 := e1 A
        simp only [hzA, Finset.sum_neg_distrib] at h3
        linear_combination (-(105 * w)) * h3 - (∑ h : Dart, (z : Dart → R) h) * h2
      unfold star
      simp only [Finset.sum_add_distrib, mul_assoc]
      rw [e1, e1, e1, e2]; ring
    let f : C0 R := ⟨fun g => t * conv (star (z : Dart → R)) g, mem_C0.2 fun g => by rw [mem_C0.1 conv_mem]⟩
    have hf : ∀ g, star (fun x => ((d0 f : C1 R) : Dart → R) x) g = - star (z : Dart → R) g := fun g => by
      have h3 := lap_conv (star_mem (z : Dart → R)) g
      rw [h0] at h3
      have hc := mem_C0.1 (conv_mem (f := star (z : Dart → R)))
      simp only [hd0]
      change star (fun x => t * conv (star (z : Dart → R)) (x * A) - t * conv (star (z : Dart → R)) x) g = _
      generalize conv (star (z : Dart → R)) = c at h3 hc ⊢
      unfold star at h3 ⊢
      simp only [hc] at h3 ⊢
      linear_combination -t * h3 -
        ((z : Dart → R) g + (z : Dart → R) (g * S) + (z : Dart → R) (g * S * S) + (z : Dart → R) (g * S * S * S)) * ht
    have hB : (⟨((d0 f : C1 R) : Dart → R), mem_Z1.2 ⟨(d0 f).2, fun g => hfs f g⟩⟩ : Z1 R) ∈ Bz R := ⟨d0 f, ⟨f, rfl⟩, rfl⟩
    refine ⟨⟨fun g => (z : Dart → R) g + ((d0 f : C1 R) : Dart → R) g, ⟨Submodule.add_mem _ z.2 (mem_Z1.2 ⟨(d0 f).2, fun g => hfs f g⟩),
      fun g => ?_⟩⟩, ?_⟩
    · have h3 := hf g
      unfold star at *
      linear_combination h3
    · refine (Submodule.Quotient.eq _).2 ?_
      convert hB using 1
      ext g
      change ((z : Dart → R) g + ((d0 f : C1 R) : Dart → R) g) - (z : Dart → R) g = _
      ring

/-! ## The types -/

set_option backward.isDefEq.respectTransparency false in
theorem coef_std (σ : Dart) (k i : Fin 4) : sgnR (R := R) σ * stdR σ k i = (splitting.c 3 σ k i : R) := by
  have h1 : ∀ σ : Dart, ∀ k i : Fin 4, splitting.c 3 σ k i =
      (Perm.sign σ : ℤ) * ((if σ i.castSucc = k.castSucc then 1 else 0) - if σ (Fin.last 4) = k.castSucc then 1 else 0) := by decide +kernel
  have h2 : stdR (R := R) σ k i = ((if σ i.castSucc = k.castSucc then 1 else 0) - if σ (Fin.last 4) = k.castSucc then 1 else 0 : ℤ) := by
    have h3 : ∀ j : Fin 5, inclR (R := R) j i = (if j = i.castSucc then 1 else 0) - if j = Fin.last 4 then 1 else 0 := fun j => by
      fin_cases i <;> fin_cases j <;> simp [inclR]
    change ∑ j : Fin 5, (∑ l : Fin 5, projR (R := R) k l * permR σ l j) * inclR j i = _
    simp only [h3, projR, permR]
    fin_cases k <;> fin_cases i <;> simp [Fin.sum_univ_five, mul_sub, Finset.sum_sub_distrib]
  rw [h1, h2]
  simp [sgnR]

/-- The multiplicities in the harmonic cochains. -/
def mHarm : Fin 7 → ℕ := ![0, 0, 0, 2, 0, 0, 0]

theorem exists_inv_card (h30 : IsUnit (30 : R)) : ∃ u : R, u * (Fintype.card (Perm (Fin 5)) : R) = 1 := by
  obtain ⟨w, hw⟩ := h30.exists_left_inv
  refine ⟨w ^ 3 * 225, ?_⟩
  rw [Fintype.card_perm, Fintype.card_fin]
  have : ((Nat.factorial 5 : ℕ) : R) = 120 := by norm_num [Nat.factorial]
  rw [this]
  have h3 : w ^ 3 * 225 * 120 = (w * 30) ^ 3 := by ring
  rw [h3, hw, one_pow]

set_option backward.isDefEq.respectTransparency false in
/-- **The first cohomology of the Bring map is two copies of `[2,1³]`**, over every commutative ring in which `30` is a unit. -/
theorem h1_types (h30 : IsUnit (30 : R)) (r : Fin 7) :
    Nonempty (splitting.Mult (h1Rep (R := R)) r ≃ₗ[R] (Fin (mHarm r) → R)) := by
  obtain ⟨u, hu⟩ := exists_inv_card h30
  obtain ⟨w, hw⟩ := h30.exists_right_inv
  let e : H1 R ≃ₗ[R] (Fin 2 × Fin 4 → R) := h1Equiv w hw
  have he : ∀ g z, e (h1Rep (R := R) g z) = tgt g (e z) := fun g z => h1Equiv_equivariant w hw g z
  let f : (∀ r, Fin (splitting.d r) → Fin (mHarm r) → R) →ₗ[R] (Fin 2 × Fin 4 → R) :=
    { toFun := fun x p => x 3 p.2 p.1, map_add' := fun _ _ => rfl, map_smul' := fun _ _ => rfl }
  have hf : Function.Bijective f := by
    constructor
    · intro x y h
      funext r k a
      by_cases hr : r = 3
      · subst hr; exact congrFun h (a, k)
      · have h0 : ∀ r : Fin 7, r ≠ 3 → ¬ 0 < mHarm r := by decide
        exact absurd (Nat.lt_of_le_of_lt (Nat.zero_le _) a.2) (h0 r hr)
    · intro v
      exact ⟨Pi.single 3 (fun k a => v (a, k)), funext fun p => by
        change (Pi.single 3 (fun k a => v (a, k)) : ∀ r, Fin (splitting.d r) → Fin (mHarm r) → R) 3 p.2 p.1 = _
        rw [Pi.single_eq_same]⟩
  refine (splitting.mult_model (h1Rep (R := R)) u hu ((LinearEquiv.ofBijective f hf).trans e.symm) (fun g x => ?_) r ?_).map
    LinearEquiv.symm
  · apply e.injective
    rw [he]
    change e (e.symm _) = tgt g (e (e.symm _))
    rw [e.apply_symm_apply, e.apply_symm_apply]
    funext p
    rw [tgt_apply]
    change (∑ i : Fin 4, (splitting.c 3 g p.2 i : R) • x 3 i) p.1 = sgnR g * ∑ k : Fin 4, stdR g p.2 k * x 3 k p.1
    rw [Finset.sum_apply, Finset.mul_sum]
    exact Finset.sum_congr rfl fun k _ => by rw [← mul_assoc, coef_std]; rfl
  · revert r; decide

/-- **The harmonic `1`-cochains are two copies of `[2,1³]`**, over every commutative ring in which `210` is a unit. -/
theorem harmonic_types (h210 : IsUnit (210 : R)) (r : Fin 7) :
    Nonempty (splitting.Mult (harmRep (R := R)) r ≃ₗ[R] (Fin (mHarm r) → R)) := by
  have h30 : IsUnit (30 : R) := isUnit_of_mul_isUnit_left (y := 7) (by rw [show (30 : R) * 7 = 210 by norm_num]; exact h210)
  exact (h1_types h30 r).map (splitting.multCongr (harmRep (R := R)) (h1Rep (R := R)) (LinearEquiv.ofBijective toH1 (toH1_bijective h210))
    toH1_equivariant r).trans

/-- The functions on the vertices, with the action of `S₅`. -/
def vertexRep : Representation R Dart (C0 R) where
  toFun h := (act h).restrict fun f hf => mem_C0.2 fun g => by
    have := mem_C0.1 hf (h⁻¹ * g)
    simpa [act, mul_assoc] using this
  map_one' := by ext z g; simp [act, LinearMap.restrict]
  map_mul' g h := by ext z x; simp [act, LinearMap.restrict, mul_assoc]

theorem mem_zpowers_S : ∀ σ : Dart, base σ = 1 → σ ∈ Subgroup.zpowers S := fun σ h => by
  have h1 : ∀ σ, base σ = 1 → σ = 1 ∨ σ = S ∨ σ = S ^ 2 ∨ σ = S ^ 3 := by decide +kernel
  rcases h1 σ h with rfl | rfl | rfl | rfl
  · exact Subgroup.one_mem _
  · exact Subgroup.mem_zpowers S
  · exact Subgroup.pow_mem _ (Subgroup.mem_zpowers S) 2
  · exact Subgroup.pow_mem _ (Subgroup.mem_zpowers S) 3

theorem base_of_mem {σ : Dart} (h : σ ∈ Subgroup.zpowers S) : base σ = 1 := by
  let K : Submonoid Dart :=
    { carrier := {σ | base σ = 1}
      one_mem' := by decide
      mul_mem' := fun {a b} ha hb => by
        have h1 : ∀ i j : Fin 4, base (S ^ i.val * S ^ j.val) = 1 := by decide +kernel
        have h2 : ∀ a, base a = 1 → ∃ i : Fin 4, a = S ^ i.val := by decide +kernel
        obtain ⟨i, rfl⟩ := h2 a ha
        obtain ⟨j, rfl⟩ := h2 b hb
        exact h1 i j }
  have h1 : ∀ n : ℕ, S ^ n ∈ K := fun n => Submonoid.pow_mem K (show base S = 1 by decide) n
  obtain ⟨n, rfl⟩ := mem_powers_iff_mem_zpowers.2 h
  exact h1 n

set_option maxRecDepth 20000 in
/-- The stabiliser of a vertex is the class of `C₄`. -/
theorem rank_vertex (r : Fin 7) : Module.finrank ℤ (splitting.fixedInt (Subgroup.zpowers S) r) = fixRank 6 r := by
  have h1 : ∀ σ : Dart, SubgroupsS5.code σ ∈ SubgroupsS5.ce 6 ↔ base ((swap 0 4) * σ * (swap 0 4)⁻¹) = 1 := by decide +kernel
  exact rank_table (x := swap 0 4) (fun σ => SubgroupsS5.mem_rep_iff.trans ((h1 σ).trans ⟨mem_zpowers_S _, base_of_mem⟩)) r

/-- **The functions on the vertices** are `[5] + [4,1] + [2,1³] + [3,2] + 2 [2²,1] + [3,1²]`, over every commutative ring in which `30`
is a unit. -/
theorem vertex_types (h30 : IsUnit (30 : R)) (r : Fin 7) :
    Nonempty (splitting.Mult (vertexRep (R := R)) r ≃ₗ[R] (Fin ((![1, 0, 1, 1, 1, 2, 1] : Fin 7 → ℕ) r) → R)) := by
  obtain ⟨u, hu⟩ := exists_inv_card h30
  let X := Dart ⧸ Subgroup.zpowers S
  let f : (X → R) →ₗ[R] C0 R :=
    { toFun := fun φ => ⟨fun g => φ (QuotientGroup.mk g), mem_C0.2 fun g => congrArg φ <| (QuotientGroup.eq.2 <| by
        rw [← mul_assoc, inv_mul_cancel, one_mul]; exact Subgroup.mem_zpowers S).symm⟩
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  have hf : Function.Bijective f := by
    constructor
    · intro φ ψ h
      funext x
      obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective x
      exact congrFun (congrArg Subtype.val h) g
    · rintro ⟨v, hv⟩
      have h1 : ∀ (n : ℕ) g, v (g * S ^ n) = v g := fun n => by
        induction n with
        | zero => intro g; rw [pow_zero, mul_one]
        | succ n ih => intro g; rw [pow_succ, ← mul_assoc, mem_C0.1 hv, ih]
      refine ⟨fun x => Quotient.liftOn' x v fun a b hab => ?_, Subtype.ext <| funext fun g => rfl⟩
      rw [QuotientGroup.leftRel_apply] at hab
      obtain ⟨n, hn⟩ := mem_powers_iff_mem_zpowers.2 hab
      have h2 : b = a * S ^ n := by rw [show S ^ n = a⁻¹ * b from hn, mul_inv_cancel_left]
      rw [h2, h1]
  have he := (splitting.multCongr (IntegralSplitting.functions R X) (vertexRep (R := R)) (LinearEquiv.ofBijective f hf) (fun g a =>
      rfl) r).symm
  have h2 := (splitting.mult_functions (R := R) u hu (X := X) (QuotientGroup.mk 1) r).some
  have h3 : MulAction.stabilizer Dart (QuotientGroup.mk 1 : X) = Subgroup.zpowers S := MulAction.stabilizer_quotient _
  have h4 : ∀ r, fixRank 6 r = (![1, 0, 1, 1, 1, 2, 1] : Fin 7 → ℕ) r := by decide
  rw [h3, rank_vertex, h4] at h2
  exact ⟨he.trans h2⟩

end QOU.BraidKnotOctonion.BringHarmonicCochains
