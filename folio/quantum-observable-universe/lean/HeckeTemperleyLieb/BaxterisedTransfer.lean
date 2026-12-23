import HeckeTemperleyLieb.BaxterisedMonodromy
import Mathlib.Algebra.Polynomial.Monic
import Mathlib.Algebra.Polynomial.Eval.Coeff
import Mathlib.Algebra.Polynomial.AlgebraMap

/-!
# Transfer matrices of the Baxterised R-matrix commute

`E` is an algebra over a commutative ring `k` with a trace `τ` (a linear form with
`τ (x y) = τ (y x)`) and a flip element `P`; `σ ∈ E ⊗ E` satisfies the Hecke quadratic and the
braid relation. For a list `l` of pairwise commuting algebra maps `E → B` (the sites) and central
`a, b ∈ B`, the transfer matrix `transfer P σ h τ l a b ∈ B` is the trace over an auxiliary copy
of `E` of the monodromy.

`transfer_commute`: any two of them commute, for all values of the parameters. The intertwiner
`R₁₂` need not be invertible at the given values. The relation is first proved up to a factor over
`B[X]`, with both parameter pairs shifted by `X`; there the factor is monic up to sign, so it can
be cancelled, and `X = 0` gives the claim.
-/

set_option autoImplicit false

open scoped TensorProduct

namespace QOU.BaxterisedTransfer

variable {k E B : Type*} [CommRing k] [Ring E] [Algebra k E] [Ring B] [Algebra k B]

/-- The trace over the auxiliary factor, `x ⊗ b ↦ τ x • b`. -/
def ptr (τ : E →ₗ[k] k) : E ⊗[k] B →ₗ[k] B :=
  (TensorProduct.lid k B).toLinearMap ∘ₗ TensorProduct.map τ LinearMap.id

@[simp] theorem ptr_tmul (τ : E →ₗ[k] k) (x : E) (b : B) : ptr τ (x ⊗ₜ[k] b) = τ x • b := rfl

/-- The auxiliary copy of `E`. -/
abbrev aux : E →ₐ[k] E ⊗[k] B := Algebra.TensorProduct.includeLeft

/-- The physical factor. -/
abbrev phys : B →ₐ[k] E ⊗[k] B := Algebra.TensorProduct.includeRight

theorem ptr_mul_phys (τ : E →ₗ[k] k) (X : E ⊗[k] B) (b : B) :
    ptr τ (X * phys b) = ptr τ X * b := by
  induction X with
  | zero => simp
  | add X Y hX hY => simp only [add_mul, map_add, hX, hY]
  | tmul x y => simp

theorem ptr_phys_mul (τ : E →ₗ[k] k) (X : E ⊗[k] B) (b : B) :
    ptr τ (phys b * X) = b * ptr τ X := by
  induction X with
  | zero => simp
  | add X Y hX hY => simp only [mul_add, map_add, hX, hY]
  | tmul x y => simp

theorem ptr_natural {B' : Type*} [Ring B'] [Algebra k B'] (φ : B →ₐ[k] B') (τ : E →ₗ[k] k)
    (X : E ⊗[k] B) :
    φ (ptr τ X) = ptr τ (Algebra.TensorProduct.map (AlgHom.id k E) φ X) := by
  induction X with
  | zero => simp
  | add X Y hX hY => simp only [map_add, hX, hY]
  | tmul x y => simp

/-- **The transfer matrix**: the auxiliary trace of the monodromy `R₀ₙ ⋯ R₀₁`. -/
def transfer (P σ : E ⊗[k] E) (h : k) (τ : E →ₗ[k] k) (l : List (E →ₐ[k] B)) (a b : B) : B :=
  ptr τ (mono P σ h aux (l.map phys.comp) (phys a) (phys b))

theorem comm_aux_phys (e : E →ₐ[k] B) : Comm (aux (B := B)) (phys.comp e) := fun x y => by
  simp [Commute, SemiconjBy]

theorem cen_phys {a : B} (ha : Cen a) : Cen (phys (k := k) (E := E) a) := fun X => by
  induction X with
  | zero => simp
  | add X Y hX hY => exact hX.add_right hY
  | tmul x y => simp [Commute, SemiconjBy, (ha y).eq]

theorem transfer_natural {B' : Type*} [Ring B'] [Algebra k B'] (φ : B →ₐ[k] B')
    (P σ : E ⊗[k] E) (h : k) (τ : E →ₗ[k] k) (l : List (E →ₐ[k] B)) (a b : B) :
    φ (transfer P σ h τ l a b) = transfer P σ h τ (l.map φ.comp) (φ a) (φ b) := by
  unfold transfer
  rw [ptr_natural, map_mono, List.map_map, List.map_map]
  congr 2
  ext x; simp

/-! ## Two auxiliary copies -/

/-- The trace over both auxiliary copies. -/
def ptr₂ (τ : E →ₗ[k] k) : E ⊗[k] (E ⊗[k] B) →ₗ[k] B := ptr τ ∘ₗ ptr τ

/-- The first auxiliary copy. -/
abbrev auxA : E →ₐ[k] E ⊗[k] (E ⊗[k] B) := aux
/-- The second auxiliary copy. -/
abbrev auxB : E →ₐ[k] E ⊗[k] (E ⊗[k] B) := phys.comp aux
/-- The physical factor under both copies. -/
abbrev phys₂ : B →ₐ[k] E ⊗[k] (E ⊗[k] B) := phys.comp phys

theorem comm_auxA_auxB : Comm (auxA (k := k) (E := E) (B := B)) auxB := comm_aux_phys _

/-- `x ⊗ b ↦ x ⊗ (1 ⊗ b)`. -/
def skip : E ⊗[k] B →ₐ[k] E ⊗[k] (E ⊗[k] B) := Algebra.TensorProduct.map (AlgHom.id k E) phys

theorem ptr₂_skip_mul (τ : E →ₗ[k] k) (X Y : E ⊗[k] B) :
    ptr₂ τ (skip X * phys Y) = ptr τ X * ptr τ Y := by
  unfold ptr₂
  rw [LinearMap.comp_apply, ptr_mul_phys]
  induction X with
  | zero => simp
  | add X X' hX hX' => simp only [map_add, add_mul, hX, hX']
  | tmul x b =>
    simp only [skip, Algebra.TensorProduct.map_tmul, AlgHom.id_apply, ptr_tmul, smul_mul_assoc,
      map_smul, ptr_phys_mul]

theorem ptr₂_mul_skip (τ : E →ₗ[k] k) (X Y : E ⊗[k] B) :
    ptr₂ τ (phys Y * skip X) = ptr τ Y * ptr τ X := by
  unfold ptr₂
  rw [LinearMap.comp_apply, ptr_phys_mul]
  induction X with
  | zero => simp
  | add X X' hX hX' => simp only [map_add, mul_add, hX, hX']
  | tmul x b =>
    simp only [skip, Algebra.TensorProduct.map_tmul, AlgHom.id_apply, ptr_tmul, mul_smul_comm,
      map_smul, ptr_mul_phys]

/-- The double trace is cyclic for elements supported on the auxiliary copies. -/
theorem ptr₂_cyclic {τ : E →ₗ[k] k} (hτ : ∀ x y, τ (x * y) = τ (y * x)) (s : E ⊗[k] E)
    (X : E ⊗[k] (E ⊗[k] B)) :
    ptr₂ τ (two auxA auxB s * X) = ptr₂ τ (X * two auxA auxB s) := by
  induction s with
  | zero => simp
  | add s s' hs hs' => simp only [map_add, add_mul, mul_add, hs, hs']
  | tmul x y =>
    induction X with
    | zero => simp
    | add X X' hX hX' => simp only [map_add, add_mul, mul_add, hX, hX']
    | tmul x' Y =>
      induction Y with
      | zero => simp
      | add Y Y' hY hY' => simp only [TensorProduct.tmul_add, map_add, add_mul, mul_add, hY, hY']
      | tmul y' b => simp [ptr₂, hτ x x', hτ y y']

theorem ptr₂_phys₂_mul (τ : E →ₗ[k] k) (X : E ⊗[k] (E ⊗[k] B)) (b : B) :
    ptr₂ τ (phys₂ b * X) = b * ptr₂ τ X := by
  simp only [ptr₂, phys₂, LinearMap.comp_apply, AlgHom.comp_apply, ptr_phys_mul]

theorem ptr₂_rCheck_cyclic {τ : E →ₗ[k] k} (hτ : ∀ x y, τ (x * y) = τ (y * x)) (σ : E ⊗[k] E)
    (h : k) {a b : B} (ha : Cen a) (hb : Cen b) (X : E ⊗[k] (E ⊗[k] B)) :
    ptr₂ τ (rCheck σ h auxA auxB (phys₂ a) (phys₂ b) * X)
      = ptr₂ τ (X * rCheck σ h auxA auxB (phys₂ a) (phys₂ b)) := by
  have hab : Cen (phys₂ (k := k) (E := E) (a - b)) := cen_phys (cen_phys (ha.sub hb))
  have hb' : Cen (phys₂ (k := k) (E := E) b) := cen_phys (cen_phys hb)
  unfold rCheck
  rw [← map_sub]
  rw [add_mul, mul_add, map_add, map_add, mul_assoc, ptr₂_phys₂_mul, ptr₂_cyclic hτ,
    ← ptr₂_phys₂_mul, ← mul_assoc, (hab X).eq, mul_assoc, smul_mul_assoc, mul_smul_comm,
    (hb' X).eq]

section Commute

variable {P σ : E ⊗[k] E} {h : k} {τ : E →ₗ[k] k} {a b a' b' : B}

theorem skip_mono (l : List (E →ₐ[k] B)) (a b : B) :
    skip (mono P σ h aux (l.map phys.comp) (phys a) (phys b))
      = mono P σ h auxA (l.map phys₂.comp) (phys₂ a) (phys₂ b) := by
  rw [map_mono, List.map_map]
  congr 1

theorem phys_mono (l : List (E →ₐ[k] B)) (a b : B) :
    phys (E := E) (mono P σ h aux (l.map phys.comp) (phys a) (phys b))
      = mono P σ h auxB (l.map phys₂.comp) (phys₂ a) (phys₂ b) := by
  rw [map_mono, List.map_map]
  rfl

theorem sites_pairwise {l : List (E →ₐ[k] B)} (hl : l.Pairwise Comm) :
    (l.map (phys₂ (k := k) (E := E)).comp).Pairwise Comm := by
  rw [List.pairwise_map]
  exact hl.imp fun {i j} hij x y => (hij x y).map phys₂

theorem comm_auxA_phys₂ (e : E →ₐ[k] B) : Comm (auxA (B := B)) (phys₂.comp e) :=
  comm_aux_phys (phys.comp e)

theorem comm_auxB_phys₂ (e : E →ₐ[k] B) : Comm (auxB (B := B)) (phys₂.comp e) :=
  fun x y => ((comm_aux_phys e) x y).map phys

theorem sites_auxA (l : List (E →ₐ[k] B)) :
    ∀ e ∈ l.map (phys₂ (k := k) (E := E)).comp, Comm auxA e :=
  List.forall_mem_map.2 fun e _ => comm_auxA_phys₂ e

theorem sites_auxB (l : List (E →ₐ[k] B)) :
    ∀ e ∈ l.map (phys₂ (k := k) (E := E)).comp, Comm auxB e :=
  List.forall_mem_map.2 fun e _ => comm_auxB_phys₂ e

theorem neg_diff_sq {C : Type*} [Ring C] (x y : C) : (y - x) * (y - x) = (x - y) * (x - y) := by
  rw [← neg_sub x y, neg_mul_neg]

/-- The cancellation behind the commuting transfer matrices, in any ring with a function `t`
that is cyclic for `p` and `r'`. -/
theorem cyclic_cancel {C D : Type*} [Ring C] {t : C → D} {p r r' z X X' : C} (hp : p * p = 1)
    (h₁ : r * r' = z) (h₂ : r' * r = z) (hz : Cen z) (tp : ∀ Y, t (p * Y) = t (Y * p))
    (tr : ∀ Y, t (r' * Y) = t (Y * r')) (H : p * r * X = X' * (p * r)) :
    t (z * X) = t (z * X') := by
  have H' : r' * (p * (p * r * X)) = z * X := by
    calc r' * (p * (p * r * X)) = r' * (p * p) * r * X := by simp only [mul_assoc]
      _ = _ := by rw [hp, mul_one, h₂]
  rw [← H', H, tr, mul_assoc, tp]
  congr 1
  calc X' * (p * r) * r' * p = X' * p * (r * r') * p := by simp only [mul_assoc]
    _ = z * X' := by
      rw [h₁, mul_assoc, (hz p).eq, ← mul_assoc, mul_assoc X', hp, mul_one, (hz X').eq]

/-- If the intertwiner `R₁₂(a, b)` satisfies `R₁₂ X Y = Y X R₁₂`, the double traces of `X Y` and
`Y X` agree up to the central factor `h² a b - (a - b)²`. -/
theorem ptr₂_intertwine (hτ : ∀ x y, τ (x * y) = τ (y * x)) (hP : IsFlip P)
    (hσ : IsHeckeBraid h σ) (ha : Cen a) (hb : Cen b) (X : E ⊗[k] (E ⊗[k] B))
    (X' : E ⊗[k] (E ⊗[k] B))
    (H : rMat P σ h auxA auxB (phys₂ a) (phys₂ b) * X
      = X' * rMat P σ h auxA auxB (phys₂ a) (phys₂ b)) :
    (h • h • (a * b) - (a - b) * (a - b)) * ptr₂ τ X
      = (h • h • (a * b) - (a - b) * (a - b)) * ptr₂ τ X' := by
  set c := h • h • (a * b) - (a - b) * (a - b) with hc
  have cA : Cen (phys₂ (k := k) (E := E) a) := cen_phys (cen_phys ha)
  have cB : Cen (phys₂ (k := k) (E := E) b) := cen_phys (cen_phys hb)
  have hpp := hP.two_mul_two (comm_auxA_auxB (B := B))
  have ab := (ha b).eq
  have c1 := rCheck_mul_rCheck hσ (comm_auxA_auxB (B := B)) cA cB
  have c2 := rCheck_mul_rCheck hσ (comm_auxA_auxB (B := B)) cB cA
  have d1 : h • h • (phys₂ (k := k) (E := E) a * phys₂ b)
      - (phys₂ a - phys₂ b) * (phys₂ a - phys₂ b) = phys₂ c := by
    rw [hc]; simp only [map_sub, map_smul, map_mul]
  have d2 : h • h • (phys₂ (k := k) (E := E) b * phys₂ a)
      - (phys₂ b - phys₂ a) * (phys₂ b - phys₂ a) = phys₂ c := by
    rw [← d1, (cB (phys₂ a)).eq, neg_diff_sq (phys₂ a) (phys₂ b)]
  have cc : Cen (phys₂ (k := k) (E := E) c) := cen_phys (cen_phys
    ((((ha.mul hb).smul h).smul h).sub ((ha.sub hb).mul (ha.sub hb))))
  rw [← ptr₂_phys₂_mul, ← ptr₂_phys₂_mul]
  exact cyclic_cancel (t := ptr₂ τ) hpp (c1.trans d1) (c2.trans d2) cc
    (ptr₂_cyclic hτ P) (fun Y => ptr₂_rCheck_cyclic hτ σ h hb ha Y) H

/-- Commutativity up to the central factor. -/
theorem transfer_commute_factor (hτ : ∀ x y, τ (x * y) = τ (y * x)) (hP : IsFlip P)
    (hσ : IsHeckeBraid h σ) {l : List (E →ₐ[k] B)} (hl : l.Pairwise Comm)
    (ha : Cen a) (hb : Cen b) (ha' : Cen a') (hb' : Cen b') :
    (h • h • (a * b' * (b * a')) - (a * b' - b * a') * (a * b' - b * a'))
        * (transfer P σ h τ l a b * transfer P σ h τ l a' b')
      = (h • h • (a * b' * (b * a')) - (a * b' - b * a') * (a * b' - b * a'))
        * (transfer P σ h τ l a' b' * transfer P σ h τ l a b) := by
  have := ptr₂_intertwine (τ := τ) hτ hP hσ (ha.mul hb') (hb.mul ha')
    (mono P σ h auxA (l.map phys₂.comp) (phys₂ a) (phys₂ b)
      * mono P σ h auxB (l.map phys₂.comp) (phys₂ a') (phys₂ b'))
    (mono P σ h auxB (l.map phys₂.comp) (phys₂ a') (phys₂ b')
      * mono P σ h auxA (l.map phys₂.comp) (phys₂ a) (phys₂ b)) (by
      rw [map_mul, map_mul, ← mul_assoc]
      exact train hP hσ comm_auxA_auxB _ (sites_pairwise hl) (sites_auxA l) (sites_auxB l)
        (cen_phys (cen_phys ha)) (cen_phys (cen_phys hb)) (cen_phys (cen_phys ha'))
        (cen_phys (cen_phys hb')))
  rwa [← skip_mono, ← phys_mono, ptr₂_skip_mul, ptr₂_mul_skip] at this

/-- The product of the flips with the sites, traced over the auxiliary copy. By `cyc_eq` it is the
cyclic shift of the sites. -/
def cyc (P : E ⊗[k] E) (τ : E →ₗ[k] k) (l : List (E →ₐ[k] B)) : B :=
  ptr τ ((l.map phys.comp).map fun e => two aux e P).prod

theorem map_flips {C D : Type*} [Ring C] [Algebra k C] [Ring D] [Algebra k D] (φ : C →ₐ[k] D)
    (P : E ⊗[k] E) (f : E →ₐ[k] C) (l : List (E →ₐ[k] C)) :
    φ (l.map fun e => two f e P).prod = ((l.map φ.comp).map fun e => two (φ.comp f) e P).prod := by
  rw [map_list_prod, List.map_map, List.map_map]
  congr 1
  exact List.map_congr_left fun e _ => map_two φ f e P

theorem cyc_natural {B' : Type*} [Ring B'] [Algebra k B'] (φ : B →ₐ[k] B') (P : E ⊗[k] E)
    (τ : E →ₗ[k] k) (l : List (E →ₐ[k] B)) : φ (cyc P τ l) = cyc P τ (l.map φ.comp) := by
  unfold cyc
  rw [ptr_natural, map_flips]
  simp only [List.map_map]
  congr 2
  refine List.map_congr_left fun e _ => ?_
  have h1 : (Algebra.TensorProduct.map (AlgHom.id k E) φ).comp aux = aux (B := B') := by
    ext x; simp
  have h2 : (Algebra.TensorProduct.map (AlgHom.id k E) φ).comp (phys.comp e)
      = phys.comp (φ.comp e) := by ext x; simp
  simp only [Function.comp_apply, h1, h2]

theorem transfer_cyc_factor (hτ : ∀ x y, τ (x * y) = τ (y * x)) (hP : IsFlip P)
    (hσ : IsHeckeBraid h σ) {l : List (E →ₐ[k] B)} (hl : l.Pairwise Comm)
    (ha : Cen a) (hb : Cen b) :
    (h • h • (a * b) - (a - b) * (a - b)) * (transfer P σ h τ l a b * cyc P τ l)
      = (h • h • (a * b) - (a - b) * (a - b)) * (cyc P τ l * transfer P σ h τ l a b) := by
  have e : ((l.map (phys₂ (k := k) (E := E)).comp).map fun e => two auxB e P).prod
      = phys (E := E) ((l.map phys.comp).map fun e => two aux e P).prod := by
    rw [map_flips, List.map_map, List.map_map, List.map_map]; rfl
  have := ptr₂_intertwine (τ := τ) hτ hP hσ ha hb
    (mono P σ h auxA (l.map phys₂.comp) (phys₂ a) (phys₂ b)
      * ((l.map phys₂.comp).map fun e => two auxB e P).prod)
    (((l.map phys₂.comp).map fun e => two auxB e P).prod
      * mono P σ h auxA (l.map phys₂.comp) (phys₂ a) (phys₂ b)) (by
      rw [← mul_assoc]
      exact train_flip hP comm_auxA_auxB _ (sites_pairwise hl) (sites_auxA l) (sites_auxB l)
        (cen_phys (cen_phys ha)) (cen_phys (cen_phys hb)))
  rwa [← skip_mono, e, ptr₂_skip_mul, ptr₂_mul_skip] at this

end Commute

/-! ## Removing the factor -/

section Generic

open Polynomial

/-- Evaluation at `X = 0` as a map of `k`-algebras. -/
def atZero : B[X] →ₐ[k] B :=
  { Polynomial.constantCoeff with
    commutes' := fun r => by
      change Polynomial.constantCoeff (algebraMap k B[X] r) = _
      rw [Polynomial.algebraMap_apply]; simp }

@[simp] theorem atZero_C (b : B) : atZero (k := k) (C b) = b := by
  change Polynomial.constantCoeff (C b) = b
  simp

@[simp] theorem atZero_X : atZero (k := k) (X : B[X]) = 0 := by
  change Polynomial.constantCoeff (X : B[X]) = 0
  simp

theorem cen_C {a : B} (ha : Cen a) : Cen (C a) := fun p => by
  change C a * p = p * C a
  ext n
  rw [coeff_C_mul, coeff_mul_C, (ha _).eq]

theorem cen_X : Cen (X : B[X]) := fun p => commute_X p

theorem sites_C {l : List (E →ₐ[k] B)} (hl : l.Pairwise Comm) :
    (l.map (CAlgHom (R := k) (A := B)).comp).Pairwise Comm := by
  rw [List.pairwise_map]
  exact hl.imp fun {i j} hij x y => (hij x y).map (CAlgHom (R := k) (A := B))

theorem sites_atZero (l : List (E →ₐ[k] B)) :
    (l.map (CAlgHom (R := k) (A := B)).comp).map (atZero (k := k)).comp = l := by
  rw [List.map_map]
  conv_rhs => rw [← List.map_id l]
  refine List.map_congr_left fun e _ => ?_
  ext x
  exact atZero_C (k := k) (e x)

/-- A polynomial `s - m * m` with `m` monic and `s` of smaller degree can be cancelled. -/
theorem cancel_factor {m s x y : B[X]} (hm : m.Monic) (hs : s.degree < (m * m).degree)
    (H : (s - m * m) * x = (s - m * m) * y) : x = y := by
  have hmon : (m * m - s).Monic := (hm.mul hm).sub_of_left hs
  refine hmon.isRegular.left ?_
  change (m * m - s) * x = (m * m - s) * y
  rw [← neg_sub s (m * m), neg_mul, neg_mul, H]

variable {P σ : E ⊗[k] E} {h : k} {τ : E →ₗ[k] k} {a b a' b' : B}

/-- **Transfer matrices commute**, for every list of sites and all central parameters. -/
theorem transfer_commute (hτ : ∀ x y, τ (x * y) = τ (y * x)) (hP : IsFlip P)
    (hσ : IsHeckeBraid h σ) {l : List (E →ₐ[k] B)} (hl : l.Pairwise Comm)
    (ha : Cen a) (hb : Cen b) (ha' : Cen a') (hb' : Cen b') :
    Commute (transfer P σ h τ l a b) (transfer P σ h τ l a' b') := by
  rcases subsingleton_or_nontrivial B with hB | hB
  · exact Subsingleton.elim _ _
  have H := transfer_commute_factor hτ hP hσ (sites_C hl) ((cen_X (B := B)).add (cen_C ha))
    (cen_C hb) (cen_C ha') ((cen_X (B := B)).add (cen_C hb'))
  have hQ : ((X + C a) * (X + C b')).Monic := (monic_X_add_C a).mul (monic_X_add_C b')
  have dQ : ((X + C a) * (X + C b')).degree = 2 := by
    rw [(monic_X_add_C b').degree_mul, degree_X_add_C, degree_X_add_C]; rfl
  have dc : (C b * C a' : B[X]).degree ≤ 0 := by rw [← C_mul]; exact degree_C_le
  have dc2 : (C b * C a' : B[X]).degree < ((X + C a) * (X + C b')).degree :=
    dc.trans_lt (by rw [dQ]; norm_num)
  have hm : ((X + C a) * (X + C b') - C b * C a').Monic := hQ.sub_of_left dc2
  have dm : ((X + C a) * (X + C b') - C b * C a').degree = 2 := by
    rw [degree_sub_eq_left_of_degree_lt dc2, dQ]
  have := cancel_factor hm (by
    rw [hm.degree_mul, dm]
    refine ((degree_smul_le _ _).trans (degree_smul_le _ _)).trans_lt ?_
    refine (degree_mul_le _ _).trans_lt ?_
    rw [dQ]
    exact (add_le_add le_rfl dc).trans_lt (by decide)) H
  have := congrArg (atZero (k := k)) this
  simpa only [map_mul, transfer_natural, sites_atZero, map_add, atZero_C, atZero_X, zero_add]
    using this

/-- The cyclic shift commutes with every transfer matrix. -/
theorem transfer_commute_cyc (hτ : ∀ x y, τ (x * y) = τ (y * x)) (hP : IsFlip P)
    (hσ : IsHeckeBraid h σ) {l : List (E →ₐ[k] B)} (hl : l.Pairwise Comm)
    (ha : Cen a) (hb : Cen b) : Commute (transfer P σ h τ l a b) (cyc P τ l) := by
  rcases subsingleton_or_nontrivial B with hB | hB
  · exact Subsingleton.elim _ _
  have H := transfer_cyc_factor hτ hP hσ (sites_C hl) ((cen_X (B := B)).add (cen_C ha)) (cen_C hb)
  have e : (X + C a - C b : B[X]) = X + C (a - b) := by rw [C_sub]; abel
  rw [e] at H
  have := cancel_factor (monic_X_add_C (a - b)) (by
    rw [(monic_X_add_C _).degree_mul, degree_X_add_C]
    refine ((degree_smul_le _ _).trans (degree_smul_le _ _)).trans_lt ?_
    refine (degree_mul_le _ _).trans_lt ?_
    rw [degree_X_add_C]
    exact (add_le_add le_rfl degree_C_le).trans_lt (by decide)) H
  have := congrArg (atZero (k := k)) this
  simpa only [map_mul, transfer_natural, cyc_natural, sites_atZero, map_add, atZero_C, atZero_X,
    zero_add] using this

end Generic

end QOU.BaxterisedTransfer
