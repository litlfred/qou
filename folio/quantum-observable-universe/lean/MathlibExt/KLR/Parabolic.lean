/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.KLR.Basis
import Mathlib.Algebra.Algebra.NonUnitalSubalgebra
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.RingTheory.TensorProduct.Maps

/-!
# The map from a tensor product of Khovanov–Lauda–Rouquier algebras to a larger one

The algebra `R(S₁) ⊗ R(S₂)` on `m` and `n` strands maps to `R(S)` on `m + n` strands by putting
diagrams side by side. The map does not preserve `1`: it sends `1` to the idempotent
`ε = ∑ e (u v)`, the sum over the concatenations of a word `u ∈ S₁` and a word `v ∈ S₂`. So it is a
homomorphism to the corner algebra `ε R(S) ε`.

* `Corner ε`: the algebra of the elements `x` with `ε * x = x = x * ε`, with unit `ε`.
* `windowHom`: the homomorphism from the algebra on a window of the strands to the corner.

-- Ref: [khovanovlauda2009] M. Khovanov, A. D. Lauda, A diagrammatic approach to categorification
--   of quantum groups I, Represent. Theory 13 (2009) 309–347, §2.6.
-/

namespace MathlibExt.KLR

open Equiv

/-! ## The corner of an idempotent -/

section Corner

variable (k : Type*) [CommRing k] {A : Type*} [Ring A] [Algebra k A]

/-- The elements on which `ε` acts as a unit from both sides. -/
def cornerSub (ε : A) : NonUnitalSubalgebra k A where
  carrier := {x | ε * x = x ∧ x * ε = x}
  add_mem' ha hb := ⟨by rw [mul_add, ha.1, hb.1], by rw [add_mul, ha.2, hb.2]⟩
  zero_mem' := ⟨mul_zero _, zero_mul _⟩
  mul_mem' ha hb := ⟨by rw [← mul_assoc, ha.1], by rw [mul_assoc, hb.2]⟩
  smul_mem' c x hx := ⟨by rw [mul_smul_comm, hx.1], by rw [smul_mul_assoc, hx.2]⟩

/-- The corner algebra `ε A ε` of an idempotent. -/
def Corner {ε : A} (_ : ε * ε = ε) : Type _ := cornerSub k ε

variable {k} {ε : A} (hε : ε * ε = ε)

noncomputable instance : NonUnitalRing (Corner k hε) :=
  inferInstanceAs (NonUnitalRing (cornerSub k ε))

noncomputable instance : Module k (Corner k hε) := inferInstanceAs (Module k (cornerSub k ε))

noncomputable instance : IsScalarTower k (Corner k hε) (Corner k hε) :=
  inferInstanceAs (IsScalarTower k (cornerSub k ε) (cornerSub k ε))

noncomputable instance : SMulCommClass k (Corner k hε) (Corner k hε) :=
  inferInstanceAs (SMulCommClass k (cornerSub k ε) (cornerSub k ε))

noncomputable instance : One (Corner k hε) := ⟨⟨ε, hε, hε⟩⟩

noncomputable instance : Ring (Corner k hε) :=
  { (inferInstance : NonUnitalRing (Corner k hε)), (inferInstance : One (Corner k hε)) with
    one_mul := fun x => Subtype.ext x.2.1
    mul_one := fun x => Subtype.ext x.2.2 }

noncomputable instance : Algebra k (Corner k hε) :=
  Algebra.ofModule (fun c x y => smul_mul_assoc c x y) fun c x y => mul_smul_comm c x y

/-- The inclusion of the corner. -/
def Corner.val : Corner k hε →ₗ[k] A := (cornerSub k ε).toSubmodule.subtype

theorem Corner.val_mul (x y : Corner k hε) : Corner.val hε (x * y) =
    Corner.val hε x * Corner.val hε y := rfl

theorem Corner.val_one : Corner.val (k := k) hε 1 = ε := rfl

theorem Corner.val_injective : Function.Injective (Corner.val (k := k) hε) :=
  Subtype.val_injective

theorem Corner.val_mul_self (x : Corner k hε) : Corner.val hε x * ε = Corner.val hε x := x.2.2

/-- The elements that commute with `ε` map to the corner, by `x ↦ ε * x`. -/
noncomputable def toCorner : Subalgebra.centralizer k {ε} →ₐ[k] Corner k hε :=
  AlgHom.ofLinearMap
    { toFun := fun x => ⟨ε * x, by rw [← mul_assoc, hε], by
        rw [mul_assoc, ← (Subalgebra.mem_centralizer_iff k).1 x.2 ε rfl, ← mul_assoc, hε]⟩
      map_add' := fun x y => Subtype.ext (mul_add ε (x : A) y)
      map_smul' := fun c x => Subtype.ext (mul_smul_comm c ε (x : A)) }
    (Subtype.ext (mul_one ε))
    fun x y => Subtype.ext (by
      change ε * ((x : A) * y) = ε * x * (ε * y)
      rw [mul_assoc, ← mul_assoc (x : A) ε, ← (Subalgebra.mem_centralizer_iff k).1 x.2 ε rfl,
        ← mul_assoc, ← mul_assoc, ← mul_assoc, hε, mul_assoc])

theorem val_toCorner (x : Subalgebra.centralizer k {ε}) :
    Corner.val hε (toCorner hε x) = ε * x := rfl

end Corner

theorem coe_eval₂ {k : Type*} [CommRing k] {A : Type*} [Ring A] [Algebra k A] (Z : Subalgebra k A)
    (f : ℕ × ℕ →₀ k) (u v : Z) : ((eval₂ f u v : Z) : A) = eval₂ f (u : A) v :=
  map_eval₂ Z.val f u v

theorem coe_divDiff {k : Type*} [CommRing k] {A : Type*} [Ring A] [Algebra k A]
    (Z : Subalgebra k A) (f : ℕ × ℕ →₀ k) (u v w : Z) :
    ((divDiff f u v w : Z) : A) = divDiff f (u : A) v w := map_divDiff Z.val f u v w

/-! ## A window of the strands -/

section Window

variable {k : Type*} [CommRing k] {A : Type*} [Ring A] [Algebra k A]
variable {I : Type*} [DecidableEq I] {N : ℕ}
variable {Q : I → I → (ℕ × ℕ →₀ k)} {S : Finset (Fin N → I)}
variable {e : (Fin N → I) → A} {y ψ : ℕ → A} (h : Relations Q S e y ψ)

include h in
/-- The product of the sum of the idempotents of a set of words with one idempotent. -/
theorem sum_e_mul (T : Finset (Fin N → I)) (w : Fin N → I) :
    (∑ v ∈ T, e v) * e w = if w ∈ T then e w else 0 := by
  rw [Finset.sum_mul]
  split_ifs with hw
  · rw [Finset.sum_eq_single w (fun v _ hv => h.e_mul_ne v w hv) fun h1 => absurd hw h1,
      h.e_mul_self]
  · exact Finset.sum_eq_zero fun v hv => h.e_mul_ne v w fun h1 => hw (h1 ▸ hv)

include h in
theorem sum_e_mul_sum_e (T T' : Finset (Fin N → I)) :
    (∑ v ∈ T, e v) * (∑ v ∈ T', e v) = ∑ v ∈ T' with v ∈ T, e v := by
  rw [Finset.mul_sum, Finset.sum_filter]
  exact Finset.sum_congr rfl fun w _ => sum_e_mul h T w

include h in
/-- A crossing moves past the sum of the idempotents of a set of words; the words get swapped. -/
theorem ψ_mul_sum_e {r : ℕ} (hr : r + 1 < N) {T T' : Finset (Fin N → I)}
    (hT : ∀ w ∈ T, swapAt r hr w ∈ T') (hT' : ∀ w ∈ T', swapAt r hr w ∈ T) :
    ψ r * (∑ v ∈ T, e v) = (∑ v ∈ T', e v) * ψ r := by
  have hinv : ∀ w : Fin N → I, swapAt r hr (swapAt r hr w) = w := fun w => by
    rw [swapAt_eq, swapAt_eq]; funext i; simp [← Perm.mul_apply, sw_mul_self]
  rw [Finset.mul_sum, Finset.sum_mul]
  exact Finset.sum_bij' (fun w _ => swapAt r hr w) (fun w _ => swapAt r hr w) hT hT'
    (fun w _ => hinv w) (fun w _ => hinv w) fun w _ => h.ψ_e r hr w

include h in
theorem y_mul_sum_e {r : ℕ} (hr : r < N) (T : Finset (Fin N → I)) :
    y r * (∑ v ∈ T, e v) = (∑ v ∈ T, e v) * y r := by
  rw [Finset.mul_sum, Finset.sum_mul]
  exact Finset.sum_congr rfl fun w _ => h.y_e r w hr

/-- The part of a word in the window of `m` places that starts at `c`. -/
def win (c m : ℕ) (hc : c + m ≤ N) (w : Fin N → I) : Fin m → I := fun i => w ⟨c + i, by omega⟩

variable {c m : ℕ} (hc : c + m ≤ N) {T : Finset (Fin N → I)} {S₁ : Finset (Fin m → I)}
variable (hT : ∀ r (hr : r + 1 < m), ∀ w ∈ T,
  swapAt (c + r) (show c + r + 1 < N by omega) w ∈ T)
variable (hTS : ∀ w ∈ T, win c m hc w ∈ S₁)

omit [DecidableEq I] in
theorem win_swapAt {r : ℕ} (hr : r + 1 < m) (w : Fin N → I) :
    win c m hc (swapAt (c + r) (by omega) w) = swapAt r hr (win c m hc w) := by
  funext i
  simp only [win, swapAt, Function.comp_apply, swap_apply_def, Fin.ext_iff]
  congr 1
  split_ifs <;> first | rfl | (exfalso; omega)

/-- The idempotent of a word in the window. -/
def winE (e : (Fin N → I) → A) (T : Finset (Fin N → I)) (u : Fin m → I) : A :=
  ∑ w ∈ T with win c m hc w = u, e w

omit [DecidableEq I] in
theorem swapAt_swapAt {r : ℕ} (hr : r + 1 < m) (u : Fin m → I) :
    swapAt r hr (swapAt r hr u) = u := by
  rw [swapAt_eq, swapAt_eq]; funext i; simp [← Perm.mul_apply, sw_mul_self]

include h in
theorem idem_of_sum (T : Finset (Fin N → I)) : (∑ w ∈ T, e w) * (∑ w ∈ T, e w) = ∑ w ∈ T, e w := by
  rw [sum_e_mul_sum_e h, Finset.filter_mem_eq_inter, Finset.inter_self]

/-- The idempotent of a word in the window, in the corner. -/
noncomputable def cE (u : Fin m → I) : Corner k (idem_of_sum h T) :=
  toCorner _ ⟨winE hc e T u, (Subalgebra.mem_centralizer_iff k).2 (by
    rintro _ rfl
    rw [winE, sum_e_mul_sum_e h, sum_e_mul_sum_e h]
    refine Finset.sum_congr ?_ fun _ _ => rfl
    ext w; simp only [Finset.mem_filter]; tauto)⟩

include hc in
theorem lt_of_win {r : ℕ} (hr : r < m) : c + r < N := by omega

include hc in
theorem succ_lt_of_win {r : ℕ} (hr : r + 1 < m) : c + r + 1 < N := by omega

/-- A dot in the window, in the corner. -/
noncomputable def cY (r : ℕ) : Corner k (idem_of_sum h T) :=
  if hr : r < m then toCorner _ ⟨y (c + r), (Subalgebra.mem_centralizer_iff k).2 (by
    rintro _ rfl; exact (y_mul_sum_e h (lt_of_win hc hr) T).symm)⟩ else 0

/-- A crossing in the window, in the corner. -/
noncomputable def cΨ (r : ℕ) : Corner k (idem_of_sum h T) :=
  if hr : r + 1 < m then toCorner _ ⟨ψ (c + r), (Subalgebra.mem_centralizer_iff k).2 (by
    rintro _ rfl; exact (ψ_mul_sum_e h (show c + r + 1 < N by omega) (hT r hr) (hT r hr)).symm)⟩ else 0

/-- To compare two elements of the corner on the idempotent of a word in the window, compare them
on the idempotents of the words with that window. -/
theorem toCorner_mul_cE {X Y : Subalgebra.centralizer k {∑ w ∈ T, e w}} {u : Fin m → I}
    (hXY : ∀ w, win c m hc w = u → (X : A) * e w = Y * e w) :
    toCorner (idem_of_sum h T) X * cE h hc u = toCorner (idem_of_sum h T) Y * cE h hc u := by
  rw [cE, ← map_mul, ← map_mul]
  refine congrArg _ (Subtype.ext ?_)
  change (X : A) * winE hc e T u = Y * winE hc e T u
  rw [winE, Finset.mul_sum, Finset.mul_sum]
  exact Finset.sum_congr rfl fun w hw => hXY w (Finset.mem_filter.1 hw).2

include hTS in
/-- The elements in the window satisfy the relations of the smaller algebra, in the corner. -/
theorem window_relations :
    Relations Q S₁ (cE (T := T) h hc) (cY h hc) (cΨ h hc hT) where
  e_mul_self u := by
    rw [cE, ← map_mul]; refine congrArg _ (Subtype.ext ?_)
    change winE hc e T u * winE hc e T u = winE hc e T u
    exact idem_of_sum h _
  e_mul_ne u v huv := by
    rw [cE, cE, ← map_mul, ← map_zero (toCorner (idem_of_sum h T))]
    refine congrArg _ (Subtype.ext ?_)
    change winE hc e T u * winE hc e T v = 0
    rw [winE, winE, sum_e_mul_sum_e h]
    refine Finset.sum_eq_zero fun w hw => ?_
    simp only [Finset.mem_filter] at hw
    exact absurd (hw.2.2.symm.trans hw.1.2) huv
  e_eq_zero u hu := by
    rw [cE, ← map_zero (toCorner (idem_of_sum h T))]
    refine congrArg _ (Subtype.ext ?_)
    change winE hc e T u = 0
    refine Finset.sum_eq_zero fun w hw => ?_
    simp only [Finset.mem_filter] at hw
    exact absurd (hw.2 ▸ hTS w hw.1) hu
  sum_e := by
    simp only [cE]
    rw [← map_sum, ← map_one (toCorner (idem_of_sum h T))]
    refine Subtype.ext ?_
    change (∑ w ∈ T, e w) * _ = (∑ w ∈ T, e w) * 1
    rw [AddSubmonoidClass.coe_finset_sum]
    change (∑ w ∈ T, e w) * (∑ u ∈ S₁, winE hc e T u) = _
    rw [mul_one]
    unfold winE
    rw [Finset.sum_fiberwise_of_maps_to hTS, idem_of_sum h]
  y_comm r s hr hs := by
    rw [cY, cY, dif_pos hr, dif_pos hs, ← map_mul, ← map_mul]
    exact congrArg _ (Subtype.ext (h.y_comm _ _ (lt_of_win hc hr) (lt_of_win hc hs)))
  y_e r u hr := by
    rw [cY, cE, dif_pos hr, ← map_mul, ← map_mul]
    exact congrArg _ (Subtype.ext (y_mul_sum_e h (lt_of_win hc hr) _))
  ψ_e r hr u := by
    rw [cΨ, cE, cE, dif_pos hr, ← map_mul, ← map_mul]
    refine congrArg _ (Subtype.ext (ψ_mul_sum_e h (succ_lt_of_win hc hr) ?_ ?_))
    · intro w hw
      rw [Finset.mem_filter] at hw ⊢
      exact ⟨hT r hr w hw.1, by rw [win_swapAt hc hr, hw.2]⟩
    · intro w hw
      rw [Finset.mem_filter] at hw ⊢
      exact ⟨hT r hr w hw.1, by rw [win_swapAt hc hr, hw.2, swapAt_swapAt]⟩
  ψ_y_far r s hr hs h1 h2 := by
    rw [cΨ, cY, dif_pos hr, dif_pos hs, ← map_mul, ← map_mul]
    exact congrArg _ (Subtype.ext (h.ψ_y_far _ _ (succ_lt_of_win hc hr) (lt_of_win hc hs)
      (by omega) (by omega)))
  ψ_ψ_far r s h1 hs := by
    have hr : r + 1 < m := by omega
    rw [cΨ, cΨ, dif_pos hr, dif_pos hs, ← map_mul, ← map_mul]
    exact congrArg _ (Subtype.ext (h.ψ_ψ_far _ _ (by omega) (succ_lt_of_win hc hs)))
  ψ_y_succ r hr u := by
    rw [cΨ, cY, cY, dif_pos hr, dif_pos hr, dif_pos (Nat.lt_of_succ_lt hr), ← map_mul, ← map_mul,
      ← map_sub]
    split_ifs with hu
    · refine (toCorner_mul_cE h hc (Y := 1) ?_).trans (by rw [map_one, one_mul])
      rintro w rfl
      exact ((h.ψ_y_succ _ (succ_lt_of_win hc hr) w).trans (if_pos hu)).trans (one_mul _).symm
    · refine (toCorner_mul_cE h hc (Y := 0) ?_).trans (by rw [map_zero, zero_mul])
      rintro w rfl
      exact ((h.ψ_y_succ _ (succ_lt_of_win hc hr) w).trans (if_neg hu)).trans (zero_mul _).symm
  y_succ_ψ r hr u := by
    rw [cΨ, cY, cY, dif_pos hr, dif_pos hr, dif_pos (Nat.lt_of_succ_lt hr), ← map_mul, ← map_mul,
      ← map_sub]
    split_ifs with hu
    · refine (toCorner_mul_cE h hc (Y := 1) ?_).trans (by rw [map_one, one_mul])
      rintro w rfl
      exact ((h.y_succ_ψ _ (succ_lt_of_win hc hr) w).trans (if_pos hu)).trans (one_mul _).symm
    · refine (toCorner_mul_cE h hc (Y := 0) ?_).trans (by rw [map_zero, zero_mul])
      rintro w rfl
      exact ((h.y_succ_ψ _ (succ_lt_of_win hc hr) w).trans (if_neg hu)).trans (zero_mul _).symm
  ψ_sq r hr u := by
    rw [cΨ, cY, cY, dif_pos hr, dif_pos hr, dif_pos (Nat.lt_of_succ_lt hr), ← map_mul, ← map_eval₂]
    refine toCorner_mul_cE h hc ?_
    rintro w rfl
    rw [coe_eval₂]
    exact h.ψ_sq _ (succ_lt_of_win hc hr) w
  ψ_braid r hr u := by
    have h1 : r + 1 < m := by omega
    have h0 : r < m := by omega
    rw [cΨ, cΨ, cY, cY, cY, dif_pos hr, dif_pos h1, dif_pos h0, dif_pos h1, dif_pos hr, ← map_mul,
      ← map_mul, ← map_mul, ← map_mul, ← map_sub, ← map_divDiff]
    split_ifs with hu
    · refine toCorner_mul_cE h hc ?_
      rintro w rfl
      rw [coe_divDiff]
      exact (h.ψ_braid _ (show c + r + 2 < N by omega) w).trans (if_pos hu)
    · refine (toCorner_mul_cE h hc (Y := 0) ?_).trans (by rw [map_zero, zero_mul])
      rintro w rfl
      exact ((h.ψ_braid _ (show c + r + 2 < N by omega) w).trans (if_neg hu)).trans (zero_mul _).symm

/-- **Diagrams in a window**: the homomorphism from the algebra on `m` strands to the corner of the
algebra on `N` strands. -/
noncomputable def windowHom : KLRAlgebra Q S₁ →ₐ[k] Corner k (idem_of_sum h T) :=
  KLRAlgebra.lift (window_relations h hc hT hTS)

end Window

end MathlibExt.KLR
