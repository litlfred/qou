import HeckeTemperleyLieb.BaxterisedTransfer
import Mathlib.Algebra.DualNumber

/-!
# The first-order term of the Baxterised transfer matrix

Setting as in `HeckeTemperleyLieb.BaxterisedTransfer`: sites `l = [eₙ, …, e₁]`, `n ≥ 2`, and a trace
`τ` normalised by `(τ ⊗ 1) P = 1`. Put `H = σ + (σ - h)`, which is `σ + σ⁻¹`.

* `cyc_eq`, `cyc_mul_site`, `cyc_mul_last`: the traced product of flips is the cyclic shift `S`.
* `transfer_first_order`: for central `ε` with `ε² = 0`,
  `t(1 + ε) = hⁿ S + ε hⁿ⁻¹ S (H₁₂ + H₂₃ + ⋯ + Hₙ₋₁,ₙ + Hₙ,₁)`.
* `hamiltonian_commute`: `hⁿ⁻¹` times the commutator of the periodic sum with any transfer matrix
  vanishes; in particular they commute when `h` is a unit.
-/

set_option autoImplicit false

open scoped TensorProduct

namespace QOU.BaxterisedTransfer

variable {k E C : Type*} [CommRing k] [Ring E] [Algebra k E] [Ring C] [Algebra k C]

/-- The density `σ + σ⁻¹ = σ + (σ - h)`. -/
def density (σ : E ⊗[k] E) (h : k) : E ⊗[k] E := σ + (σ - h • (1 : E ⊗[k] E))

/-- `σ - h` is the inverse of `σ`. -/
theorem IsHeckeBraid.mul_inv {σ : E ⊗[k] E} {h : k} (hσ : IsHeckeBraid h σ) :
    σ * (σ - h • (1 : E ⊗[k] E)) = 1 ∧ (σ - h • (1 : E ⊗[k] E)) * σ = 1 := by
  constructor
  · rw [mul_sub, hσ.quad, mul_smul_comm, mul_one]; abel
  · rw [sub_mul, hσ.quad, smul_mul_assoc, one_mul]; abel

/-- The ordered product of the flips of `f` with the sites of `l`. -/
def flips (P : E ⊗[k] E) (f : E →ₐ[k] C) (l : List (E →ₐ[k] C)) : C :=
  (l.map fun e => two f e P).prod

/-- The last entry of `e :: l`. -/
def last (e : E →ₐ[k] C) : List (E →ₐ[k] C) → (E →ₐ[k] C)
  | [] => e
  | e' :: l => last e' l

/-- The sum of `X` over neighbours of the open chain `e :: l`, read from right to left. -/
def openSum (X : E ⊗[k] E) (e : E →ₐ[k] C) : List (E →ₐ[k] C) → C
  | [] => 0
  | e' :: l => two e' e X + openSum X e' l

/-- The sum of `X` over neighbours of the periodic chain `e :: l`. -/
def periodicSum (X : E ⊗[k] E) (e : E →ₐ[k] C) (l : List (E →ₐ[k] C)) : C :=
  openSum X e l + two e (last e l) X

theorem last_mem (e : E →ₐ[k] C) (l : List (E →ₐ[k] C)) : last e l ∈ e :: l := by
  induction l generalizing e with
  | nil => simp [last]
  | cons e' l ih => exact List.mem_cons_of_mem _ (ih e')

theorem last_map {D : Type*} [Ring D] [Algebra k D] (φ : C →ₐ[k] D) (e : E →ₐ[k] C)
    (l : List (E →ₐ[k] C)) : last (φ.comp e) (l.map φ.comp) = φ.comp (last e l) := by
  induction l generalizing e with
  | nil => rfl
  | cons e' l ih => exact ih e'

theorem openSum_map {D : Type*} [Ring D] [Algebra k D] (φ : C →ₐ[k] D) (X : E ⊗[k] E)
    (e : E →ₐ[k] C) (l : List (E →ₐ[k] C)) :
    openSum X (φ.comp e) (l.map φ.comp) = φ (openSum X e l) := by
  induction l generalizing e with
  | nil => simp [openSum]
  | cons e' l ih => simp only [List.map_cons, openSum, map_add, map_two, ih]

section Flips

variable {P : E ⊗[k] E} {f g : E →ₐ[k] C}

theorem commute_flips {c : C} {l : List (E →ₐ[k] C)} (hf : ∀ x, Commute c (f x))
    (hl : ∀ e ∈ l, ∀ x, Commute c (e x)) : Commute c (flips P f l) := by
  refine Commute.list_prod_right _ _ fun x hx => ?_
  obtain ⟨e, he, rfl⟩ := List.mem_map.1 hx
  exact commute_two hf (hl e he) P

/-- `P_{fg} ∏ P_{fe} = (∏ P_{ge}) P_{fg}`. -/
theorem flip_mul_flips (hP : IsFlip P) (h₁ : Comm f g) (l : List (E →ₐ[k] C))
    (hf : ∀ e ∈ l, Comm f e) (hg : ∀ e ∈ l, Comm g e) :
    two f g P * flips P f l = flips P g l * two f g P := by
  induction l with
  | nil => simp [flips]
  | cons e l ih =>
    have ih' := ih (fun e he => hf e (List.mem_cons_of_mem _ he))
      fun e he => hg e (List.mem_cons_of_mem _ he)
    unfold flips at ih' ⊢
    rw [List.map_cons, List.prod_cons, List.map_cons, List.prod_cons, ← mul_assoc,
      hP.move₁ h₁ (hf e List.mem_cons_self) (hg e List.mem_cons_self), mul_assoc, ih', mul_assoc]

/-- `X_{fe} (P_{fe'} ∏ P_{fj}) = (P_{fe'} ∏ P_{fj}) X_{e'e}`. -/
theorem two_mul_flips (hP : IsFlip P) (X : E ⊗[k] E) {e e' : E →ₐ[k] C} {l : List (E →ₐ[k] C)}
    (hf : ∀ j ∈ e :: e' :: l, Comm f j) (hl : (e :: e' :: l).Pairwise Comm) :
    two f e X * flips P f (e' :: l) = flips P f (e' :: l) * two e' e X := by
  rw [List.pairwise_cons, List.pairwise_cons] at hl
  have fe := hf e (by simp)
  have fe' := hf e' (by simp)
  have ee' : Comm e' e := (hl.1 e' (by simp)).symm
  have hc : Commute (two e' e X) (flips P f l) := by
    refine commute_flips (fun x => ?_) fun j hj x => ?_
    · exact (commute_two (fun y => fe' x y) (fun y => fe x y) X).symm
    · exact (commute_two (fun y => (hl.2.1 j hj y x).symm)
        (fun y => (hl.1 j (List.mem_cons_of_mem _ hj) y x).symm) X).symm
  unfold flips at hc ⊢
  rw [List.map_cons, List.prod_cons, ← mul_assoc, ← hP.move₂ fe' fe ee', mul_assoc, hc.eq,
    mul_assoc]

theorem flips_isUnit (hP : IsFlip P) {l : List (E →ₐ[k] C)} (hf : ∀ e ∈ l, Comm f e) :
    IsUnit (flips P f l) := by
  induction l with
  | nil => simp [flips]
  | cons e l ih =>
    unfold flips at ih ⊢
    rw [List.map_cons, List.prod_cons]
    have h := hP.two_mul_two (hf e List.mem_cons_self)
    have hu : IsUnit (two f e P) := ⟨⟨two f e P, two f e P, h, h⟩, rfl⟩
    exact hu.mul (ih fun e he => hf e (List.mem_cons_of_mem _ he))

/-- The product of flips moves each site to the next one. -/
theorem flips_mul_site (hP : IsFlip P) {u v : E →ₐ[k] C} {l₁ l₂ : List (E →ₐ[k] C)}
    (hf : ∀ j ∈ l₁ ++ u :: v :: l₂, Comm f j) (hl : (l₁ ++ u :: v :: l₂).Pairwise Comm) (x : E) :
    flips P f (l₁ ++ u :: v :: l₂) * v x = u x * flips P f (l₁ ++ u :: v :: l₂) := by
  rw [List.pairwise_append, List.pairwise_cons, List.pairwise_cons] at hl
  obtain ⟨-, ⟨-, hv, -⟩, h12⟩ := hl
  have fu := hf u (by simp)
  have fv := hf v (by simp)
  have c2 : Commute (v x) (flips P f l₂) :=
    commute_flips (fun y => (fv y x).symm) fun j hj y => hv j hj x y
  have c1 : Commute (u x) (flips P f l₁) :=
    commute_flips (fun y => (fu y x).symm) fun j hj y => (h12 j hj u (by simp) y x).symm
  have e : flips P f (l₁ ++ u :: v :: l₂)
      = flips P f l₁ * (two f u P * (two f v P * flips P f l₂)) := by
    simp only [flips, List.map_append, List.map_cons, List.prod_append, List.prod_cons]
  rw [e]
  calc _ = flips P f l₁ * (two f u P * (two f v P * (flips P f l₂ * v x))) := by
        simp only [mul_assoc]
    _ = flips P f l₁ * (two f u P * (two f v P * v x * flips P f l₂)) := by
        rw [← c2.eq]; simp only [mul_assoc]
    _ = flips P f l₁ * (two f u P * f x * (two f v P * flips P f l₂)) := by
        rw [hP.mul_right fv]; simp only [mul_assoc]
    _ = flips P f l₁ * u x * (two f u P * (two f v P * flips P f l₂)) := by
        rw [hP.mul_left fu]; simp only [mul_assoc]
    _ = _ := by rw [← c1.eq]; simp only [mul_assoc]

/-- The product of flips moves the auxiliary copy to the last site. -/
theorem flips_mul_first (hP : IsFlip P) {e : E →ₐ[k] C} {l : List (E →ₐ[k] C)}
    (hf : ∀ j ∈ e :: l, Comm f j) (hl : (e :: l).Pairwise Comm) (x : E) :
    flips P f (e :: l) * f x = last e l x * flips P f (e :: l) := by
  induction l generalizing e with
  | nil =>
    simpa [flips, last] using hP.mul_left (hf e (by simp)) x
  | cons e' l ih =>
    rw [List.pairwise_cons] at hl
    have ih' := ih (e := e') (fun j hj => hf j (List.mem_cons_of_mem _ hj)) hl.2
    have hm := last_mem e' l
    have c : Commute (last e' l x) (two f e P) :=
      commute_two (fun y => (hf _ (List.mem_cons_of_mem _ hm) y x).symm)
        (fun y => (hl.1 _ hm y x).symm) P
    have e1 : flips P f (e :: e' :: l) = two f e P * flips P f (e' :: l) := by
      simp only [flips, List.map_cons, List.prod_cons]
    rw [e1, mul_assoc, ih', ← mul_assoc, ← c.eq, mul_assoc]
    rfl

end Flips

/-! ## First-order expansion of the monodromy -/

/-- At `a = 1 + ε`, `b = 1 - ε` with `ε² = 0`, the R-matrix is `P (h + ε H)`. -/
theorem rMat_first_order (P σ : E ⊗[k] E) (h : k) (f e : E →ₐ[k] C) (ε : C) :
    rMat P σ h f e (1 + ε) (1 - ε) = two f e P * (h • 1 + ε * two f e (density σ h)) := by
  unfold rMat rCheck density
  congr 1
  rw [map_add, map_sub, map_smul, two_one, show (1 + ε - (1 - ε) : C) = ε + ε by abel, add_mul,
    smul_sub, mul_add, mul_sub, mul_smul_comm, mul_one]
  abel

theorem mono_cons_first_order (P σ : E ⊗[k] E) (h : k) (f e : E →ₐ[k] C) (l : List (E →ₐ[k] C))
    (ε : C) : mono P σ h f (e :: l) (1 + ε) (1 - ε)
      = two f e P * (h • 1 + ε * two f e (density σ h)) * mono P σ h f l (1 + ε) (1 - ε) := by
  unfold mono
  rw [List.map_cons, List.prod_cons, rMat_first_order]

/-- **First-order expansion of the monodromy** over the sites `e :: l`. -/
theorem mono_first_order {P σ : E ⊗[k] E} {h : k} {f : E →ₐ[k] C} (hP : IsFlip P) {ε : C}
    (hε : Cen ε) (hε2 : ε * ε = 0) (e : E →ₐ[k] C) (l : List (E →ₐ[k] C))
    (hf : ∀ j ∈ e :: l, Comm f j) (hl : (e :: l).Pairwise Comm) :
    mono P σ h f (e :: l) (1 + ε) (1 - ε)
      = h ^ (l.length + 1) • flips P f (e :: l)
        + h ^ l.length • (ε * (flips P f (e :: l)
          * (openSum (density σ h) e l + two f (last e l) (density σ h)))) := by
  induction l generalizing e with
  | nil =>
    rw [mono_cons_first_order]
    simp only [mono, flips, List.map_nil, List.prod_nil, List.map_cons, List.prod_cons, mul_one,
      List.length_nil, zero_add, pow_one, pow_zero, one_smul, openSum, last]
    rw [mul_add, mul_smul_comm, mul_one, ← mul_assoc, ← (hε _).eq, mul_assoc]
  | cons e' l ih =>
    have hl' := hl
    rw [List.pairwise_cons] at hl
    have ih' := ih e' (fun j hj => hf j (List.mem_cons_of_mem _ hj)) hl.2
    rw [mono_cons_first_order, ih']
    have key := two_mul_flips (P := P) hP (density σ h) hf hl'
    have e1 : flips P f (e :: e' :: l) = two f e P * flips P f (e' :: l) := by
      simp only [flips, List.map_cons, List.prod_cons]
    rw [e1]
    simp only [openSum, last, List.length_cons]
    generalize flips P f (e' :: l) = F at key ⊢
    generalize two f e P = p
    generalize two f e (density σ h) = H at key ⊢
    generalize openSum (density σ h) e' l = U
    generalize two f (last e' l) (density σ h) = V
    generalize two e' e (density σ h) = W at key ⊢
    have h2 : ε * H * (ε * (F * (U + V))) = 0 := by
      calc ε * H * (ε * (F * (U + V))) = ε * (H * ε) * (F * (U + V)) := by simp only [mul_assoc]
        _ = ε * ε * (H * (F * (U + V))) := by rw [← (hε H).eq]; simp only [mul_assoc]
        _ = 0 := by rw [hε2, zero_mul]
    calc _ = p * (h ^ (l.length + 1 + 1) • F + h ^ (l.length + 1) • (ε * (F * (U + V)))
          + h ^ (l.length + 1) • (ε * (H * F))
          + h ^ l.length • (ε * H * (ε * (F * (U + V))))) := by
          rw [mul_assoc]
          congr 1
          simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, smul_add, smul_smul,
            mul_assoc]
          module
      _ = _ := by
          have c : ∀ Y, p * (ε * Y) = ε * (p * Y) := fun Y => by
            rw [← mul_assoc, ← (hε p).eq, mul_assoc]
          rw [h2, smul_zero, add_zero, key]
          simp only [mul_add, mul_smul_comm, c, smul_add, mul_assoc]
          abel

/-! ## The traced expansion -/

section Traced

variable {B : Type*} [Ring B] [Algebra k B] {P σ : E ⊗[k] E} {h : k} {τ : E →ₗ[k] k}

/-- The normalisation `(τ ⊗ 1) P = 1`: the partial trace of the flip is the identity. -/
def IsNormalised (P : E ⊗[k] E) (τ : E →ₗ[k] k) : Prop := ptr τ P = 1

theorem ptr_two_flip (hτP : IsNormalised P τ) (e : E →ₐ[k] B) :
    ptr τ (two aux (phys.comp e) P) = 1 := by
  have key : ∀ s : E ⊗[k] E, ptr τ (two aux (phys.comp e) s) = e (ptr τ s) := fun s => by
    induction s with
    | zero => simp
    | add s s' hs hs' => simp only [map_add, hs, hs']
    | tmul x y => simp
  rw [key, hτP, map_one]

theorem ptr_two_cyclic (hτ : ∀ x y, τ (x * y) = τ (y * x)) (x : E) (X : E ⊗[k] B) :
    ptr τ (aux x * X) = ptr τ (X * aux x) := by
  induction X with
  | zero => simp
  | add X Y hX hY => simp only [mul_add, add_mul, map_add, hX, hY]
  | tmul y b => simp [hτ x y]

theorem phys_flips (e : E →ₐ[k] B) (l : List (E →ₐ[k] B)) :
    flips P (phys.comp e) (l.map (phys (k := k) (E := E)).comp) = phys (flips P e l) :=
  (map_flips phys P e l).symm

theorem comm_aux_sites (l : List (E →ₐ[k] B)) :
    ∀ j ∈ l.map (phys (k := k) (E := E)).comp, Comm aux j :=
  List.forall_mem_map.2 fun e _ => comm_aux_phys e

theorem comm_phys_sites {e : E →ₐ[k] B} {l : List (E →ₐ[k] B)} (hl : ∀ j ∈ l, Comm e j) :
    ∀ j ∈ l.map (phys (k := k) (E := E)).comp, Comm (phys.comp e) j :=
  List.forall_mem_map.2 fun j hj x y => (hl j hj x y).map phys

theorem flips_cons_aux (hP : IsFlip P) {e : E →ₐ[k] B} {l : List (E →ₐ[k] B)}
    (hl : ∀ j ∈ l, Comm e j) :
    flips P aux ((e :: l).map (phys (k := k) (E := E)).comp)
      = phys (flips P e l) * two aux (phys.comp e) P := by
  rw [← phys_flips, ← flip_mul_flips hP (comm_aux_phys e) _ (comm_aux_sites l)
    (comm_phys_sites hl)]
  rfl

/-- **The traced product of flips** is `Pₙ,ₙ₋₁ ⋯ Pₙ,₁`. -/
theorem cyc_eq (hP : IsFlip P) (hτP : IsNormalised P τ) {e : E →ₐ[k] B} {l : List (E →ₐ[k] B)}
    (hl : ∀ j ∈ l, Comm e j) : cyc P τ (e :: l) = flips P e l := by
  change ptr τ (flips P aux ((e :: l).map (phys (k := k) (E := E)).comp)) = _
  rw [flips_cons_aux hP hl, ptr_phys_mul, ptr_two_flip hτP, mul_one]

theorem cyc_isUnit (hP : IsFlip P) (hτP : IsNormalised P τ) {e : E →ₐ[k] B}
    {l : List (E →ₐ[k] B)} (hl : ∀ j ∈ l, Comm e j) : IsUnit (cyc P τ (e :: l)) := by
  rw [cyc_eq hP hτP hl]; exact flips_isUnit hP hl

/-- `S vₓ = uₓ S` for neighbouring sites `u, v` of the list. -/
theorem cyc_mul_site (hP : IsFlip P) {u v : E →ₐ[k] B} {l₁ l₂ : List (E →ₐ[k] B)}
    (hl : (l₁ ++ u :: v :: l₂).Pairwise Comm) (x : E) :
    cyc P τ (l₁ ++ u :: v :: l₂) * v x = u x * cyc P τ (l₁ ++ u :: v :: l₂) := by
  have hl' : ((l₁ ++ u :: v :: l₂).map (phys (k := k) (E := E)).comp).Pairwise Comm := by
    rw [List.pairwise_map]; exact hl.imp fun {i j} hij x y => (hij x y).map phys
  have hf := comm_aux_sites (l₁ ++ u :: v :: l₂)
  rw [List.map_append, List.map_cons, List.map_cons] at hl' hf
  have := congrArg (ptr τ) (flips_mul_site hP hf hl' x)
  rw [← List.map_cons, ← List.map_cons, ← List.map_append] at this
  exact ((ptr_mul_phys τ _ (v x)).symm.trans this).trans (ptr_phys_mul τ _ (u x))

/-- `S eₓ = (last)ₓ S` for the first entry `e` of the list, which closes the cycle. -/
theorem cyc_mul_last (hτ : ∀ x y, τ (x * y) = τ (y * x)) (hP : IsFlip P) {e : E →ₐ[k] B}
    {l : List (E →ₐ[k] B)} (hl : (e :: l).Pairwise Comm) (x : E) :
    cyc P τ (e :: l) * e x = last e l x * cyc P τ (e :: l) := by
  have hl' : ((e :: l).map (phys (k := k) (E := E)).comp).Pairwise Comm := by
    rw [List.pairwise_map]; exact hl.imp fun {i j} hij x y => (hij x y).map phys
  have hf := comm_aux_sites (e :: l)
  have h1 := congrArg (ptr τ) (flips_mul_first hP hf hl' x)
  rw [show last (phys.comp e) (l.map (phys (k := k) (E := E)).comp) x = phys (last e l x) from
    DFunLike.congr_fun (last_map phys e l) x, ptr_phys_mul, ← ptr_two_cyclic hτ] at h1
  refine Eq.trans ?_ h1
  have hf1 := hf (phys.comp e) (by simp)
  have e1 : aux x * flips P aux ((e :: l).map (phys (k := k) (E := E)).comp)
      = flips P aux ((e :: l).map (phys (k := k) (E := E)).comp) * phys (e x) := by
    rw [flips_cons_aux hP (List.pairwise_cons.1 hl).1]
    have := hP.mul_right hf1 x
    have c : Commute (aux (k := k) (B := B) x) (phys (flips P e l)) := by
      simp [Commute, SemiconjBy]
    rw [← mul_assoc, c.eq, mul_assoc, ← this, mul_assoc]
    rfl
  exact ((congrArg (ptr τ) e1).trans (ptr_mul_phys τ _ (e x))).symm

/-- **First-order expansion of the transfer matrix.** For central `ε` with `ε² = 0` and at least
two sites, `t(1 + ε) = hⁿ S + ε hⁿ⁻¹ S ∑ (σ + σ⁻¹)`, the sum over the periodic chain. -/
theorem transfer_first_order (hP : IsFlip P)
    (hτP : IsNormalised P τ) {ε : B} (hε : Cen ε) (hε2 : ε * ε = 0) {e e' : E →ₐ[k] B}
    {l : List (E →ₐ[k] B)} (hl : (e :: e' :: l).Pairwise Comm) :
    transfer P σ h τ (e :: e' :: l) (1 + ε) (1 - ε)
      = h ^ (l.length + 2) • cyc P τ (e :: e' :: l)
        + h ^ (l.length + 1) • (ε * (cyc P τ (e :: e' :: l)
          * periodicSum (density σ h) e (e' :: l))) := by
  have hl0 := hl
  rw [List.pairwise_cons] at hl0
  have hl' : ((e :: e' :: l).map (phys (k := k) (E := E)).comp).Pairwise Comm := by
    rw [List.pairwise_map]; exact hl.imp fun {i j} hij x y => (hij x y).map phys
  have hf := comm_aux_sites (e :: e' :: l)
  have m := mono_first_order (σ := σ) (h := h) hP (cen_phys (E := E) (k := k) hε)
    (by rw [← map_mul, hε2, map_zero]) (phys.comp e) ((e' :: l).map (phys (k := k) (E := E)).comp)
    hf hl'
  have hlast : Comm e (last e (e' :: l)) := hl0.1 _ (last_mem e' l)
  -- the boundary term
  have bd : ptr τ (flips P aux ((e :: e' :: l).map (phys (k := k) (E := E)).comp)
        * two aux (phys.comp (last e (e' :: l))) (density σ h))
      = cyc P τ (e :: e' :: l) * two e (last e (e' :: l)) (density σ h) := by
    rw [flips_cons_aux hP hl0.1, mul_assoc,
      hP.move₁ (comm_aux_phys e) (comm_aux_phys _) (fun x y => (hlast x y).map phys),
      ← map_two phys e, ← mul_assoc, ← map_mul, ptr_phys_mul, ptr_two_flip hτP, mul_one,
      cyc_eq hP hτP hl0.1]
  unfold transfer
  rw [map_add, map_sub, map_one]
  rw [List.map_cons, m, last_map, openSum_map]
  rw [map_add, map_smul, map_smul, ptr_phys_mul, mul_add, map_add, ptr_mul_phys]
  rw [← List.map_cons, bd]
  rw [List.length_map, List.length_cons]
  simp only [periodicSum, mul_add]
  rfl

/-- **The periodic sum commutes with the transfer matrices**, up to `hⁿ⁻¹`. -/
theorem hamiltonian_commute (hτ : ∀ x y, τ (x * y) = τ (y * x)) (hP : IsFlip P)
    (hσ : IsHeckeBraid h σ) (hτP : IsNormalised P τ) {e e' : E →ₐ[k] B}
    {l : List (E →ₐ[k] B)} (hl : (e :: e' :: l).Pairwise Comm) {a b : B} (ha : Cen a)
    (hb : Cen b) :
    h ^ (l.length + 1) • (periodicSum (density σ h) e (e' :: l)
        * transfer P σ h τ (e :: e' :: l) a b)
      = h ^ (l.length + 1) • (transfer P σ h τ (e :: e' :: l) a b
        * periodicSum (density σ h) e (e' :: l)) := by
  let φ : B →ₐ[k] DualNumber B := TrivSqZeroExt.inlAlgHom k B B
  let ε : DualNumber B := TrivSqZeroExt.inr 1
  have hε : Cen ε := fun x => by
    apply TrivSqZeroExt.ext <;> simp [ε]
  have hε2 : ε * ε = 0 := by simp [ε]
  have hc : ∀ {z : B}, Cen z → Cen (φ z) := fun {z} hz x => by
    apply TrivSqZeroExt.ext <;> simp [φ, (hz _).eq]
  have hl' : ((e :: e' :: l).map φ.comp).Pairwise Comm := by
    rw [List.pairwise_map]; exact hl.imp fun {i j} hij x y => (hij x y).map φ
  have one : Cen (1 : DualNumber B) := fun x => Commute.one_left x
  have main := (transfer_commute (P := P) hτ hP hσ hl' (one.add hε) (one.sub hε) (hc ha)
    (hc hb)).eq
  rw [← transfer_natural φ, List.map_cons, List.map_cons,
    transfer_first_order hP hτP hε hε2 hl', ← List.map_cons, ← List.map_cons, ← cyc_natural φ,
    show periodicSum (density σ h) (φ.comp e) ((e' :: l).map φ.comp)
      = φ (periodicSum (density σ h) e (e' :: l)) by
      unfold periodicSum; rw [last_map, openSum_map, map_add, map_two]] at main
  have main' := congrArg TrivSqZeroExt.snd main
  have cs := (transfer_commute_cyc (P := P) hτ hP hσ hl ha hb).eq
  obtain ⟨u, hu⟩ := cyc_isUnit hP hτP (List.pairwise_cons.1 hl).1
  rw [← hu] at cs main'
  simp [φ, ε, add_mul, mul_add] at main'
  have h2 := congrArg (fun z => (↑u⁻¹ : B) * z) main'
  rw [← mul_assoc (transfer P σ h τ (e :: e' :: l) a b) (↑u : B), cs] at h2
  simpa only [mul_smul_comm, mul_assoc, Units.inv_mul_cancel_left] using h2

/-- When `h` is a unit, the periodic sum of `σ + σ⁻¹` commutes with every transfer matrix. -/
theorem hamiltonian_commute_of_isUnit (hτ : ∀ x y, τ (x * y) = τ (y * x)) (hP : IsFlip P)
    (hσ : IsHeckeBraid h σ) (hτP : IsNormalised P τ) (hh : IsUnit h) {e e' : E →ₐ[k] B}
    {l : List (E →ₐ[k] B)} (hl : (e :: e' :: l).Pairwise Comm) {a b : B} (ha : Cen a)
    (hb : Cen b) :
    Commute (periodicSum (density σ h) e (e' :: l)) (transfer P σ h τ (e :: e' :: l) a b) :=
  (hh.pow (l.length + 1)).smul_left_cancel.1 (hamiltonian_commute hτ hP hσ hτP hl ha hb)

end Traced

end QOU.BaxterisedTransfer
