/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import HeckeTemperleyLieb.FormFibre.Linear

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The functor of a bilinear form from the Temperley–Lieb category

Let `E X : ι → ι → K` be a form and a coform with the two snake identities and with loop value `δ = ∑ a b, X a b * E a b`. The maps of
the diagrams give a linear functor from the Temperley–Lieb category with loop value `δ` to the `K`-modules (`formFunctor`). No
condition on `δ` is used.

**Proof.** The generators and the caps are respected (`Linear.lean`), and a cap cancels on the right, so every morphism `n ⟶ m` with
`n ≤ m` is respected as the first factor. For `m ≥ 1` the identity of `m` strands is a zigzag: a cup, a generator and a cap. So a
composition through `m` strands is a composition through `m + 2` strands, and induction reaches the first case. For `m = 0` add one
strand on the right.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace QOU.HeckeTemperleyLieb.FormFibre

open CategoryTheory RTL RTL.Assoc TLRect
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open TLRectFibre (ofCoeff coeff ofCoeff_apply coeff_ofCoeff ext_coeff coeff_comp coeff_smul coeff_id coeff_sum apply_eq_sum sum_comp
  capD cupD Cap_comp comp_Cup cap_comp_coeff comp_cup_coeff hom_ext_dg hom_eq_zero_of_odd prod_range_sh)

universe u

variable {K : Type u} [CommRing K] {ι : Type} [Fintype ι] [DecidableEq ι] [Inhabited ι] (E X : ι → ι → K)

section Morphisms
variable {δ : K}

/-- ρ extended linearly to the morphisms of `TLCat K δ`: the linear map
`∑_d f(d) ρ(d) : (K²)^{⊗P.n} → (K²)^{⊗Q.n}`. -/
noncomputable def rhoM {P Q : TLCat K δ} (f : P ⟶ Q) :
    ((Fin P.n → ι) → K) →ₗ[K] ((Fin Q.n → ι) → K) :=
  ∑ d : TLDiagram P.n Q.n, f d • rhoL E X d

theorem coeff_rhoM {P Q : TLCat K δ} (f : P ⟶ Q) (x : Fin Q.n → ι) (y : Fin P.n → ι) :
    coeff (rhoM E X f) x y = ∑ d, f d * wt E X d x y := by
  simp [rhoM]

theorem rhoM_dg {n m : ℕ} (d : TLDiagram n m) : rhoM E X (dg (δ := δ) d) = rhoL E X d := by
  unfold rhoM
  simp_rw [dg_apply, ite_smul, one_smul, zero_smul]
  rw [Finset.sum_ite_eq' Finset.univ d, if_pos (Finset.mem_univ _)]

theorem rhoM_add {P Q : TLCat K δ} (f g : P ⟶ Q) : rhoM E X (f + g) = rhoM E X f + rhoM E X g := by
  unfold rhoM
  simp_rw [hom_add_apply, add_smul]
  exact Finset.sum_add_distrib

theorem rhoM_smul {P Q : TLCat K δ} (r : K) (f : P ⟶ Q) : rhoM E X (r • f) = r • rhoM E X f := by
  unfold rhoM
  simp_rw [hom_smul_apply, mul_smul]
  rw [Finset.smul_sum]

theorem rhoM_zero {P Q : TLCat K δ} : rhoM E X (0 : P ⟶ Q) = 0 := by
  have := rhoM_smul E X (0 : K) (0 : P ⟶ Q)
  rwa [zero_smul, zero_smul] at this

theorem rhoM_sum {P Q : TLCat K δ} {ι : Type*} [DecidableEq ι] (s : Finset ι) (f : ι → (P ⟶ Q)) :
    rhoM E X (∑ j ∈ s, f j) = ∑ j ∈ s, rhoM E X (f j) := by
  induction s using Finset.induction_on with
  | empty => simp [rhoM_zero]
  | insert a s ha ih => rw [Finset.sum_insert ha, Finset.sum_insert ha, rhoM_add, ih]

theorem rhoM_id (n : ℕ) : rhoM E X (𝟙 (obj δ n)) = LinearMap.id := by
  rw [id_eq_dg, rhoM_dg, rho_id]

/-- `f` is **good** if ρ is multiplicative on every composite starting with `f`. -/
def Good {P Q : TLCat K δ} (f : P ⟶ Q) : Prop :=
  ∀ (R : TLCat K δ) (g : Q ⟶ R), rhoM E X (f ≫ g) = rhoM E X g ∘ₗ rhoM E X f

variable {E X}

theorem good_add {P Q : TLCat K δ} {f f' : P ⟶ Q} (hf : Good E X f) (hf' : Good E X f') :
    Good E X (f + f') := fun R g => by
  rw [Preadditive.add_comp, rhoM_add, rhoM_add, hf, hf', LinearMap.comp_add]

theorem good_smul {P Q : TLCat K δ} (r : K) {f : P ⟶ Q} (hf : Good E X f) : Good E X (r • f) :=
  fun R g => by rw [Linear.smul_comp, rhoM_smul, rhoM_smul, hf, LinearMap.comp_smul]

theorem good_zero {P Q : TLCat K δ} : Good E X (0 : P ⟶ Q) := fun R g => by
  rw [Limits.zero_comp, rhoM_zero, rhoM_zero, LinearMap.comp_zero]

theorem good_sum {P Q : TLCat K δ} {ι : Type*} [DecidableEq ι] (s : Finset ι) (f : ι → (P ⟶ Q))
    (hf : ∀ j ∈ s, Good E X (f j)) : Good E X (∑ j ∈ s, f j) := by
  induction s using Finset.induction_on with
  | empty => rw [Finset.sum_empty]; exact good_zero
  | insert a s ha ih =>
    rw [Finset.sum_insert ha]
    exact good_add (hf a (Finset.mem_insert_self a s))
      (ih fun j hj => hf j (Finset.mem_insert_of_mem hj))

theorem good_comp {P Q R : TLCat K δ} {f : P ⟶ Q} {f' : Q ⟶ R} (hf : Good E X f) (hf' : Good E X f') :
    Good E X (f ≫ f') := fun W g => by
  rw [Category.assoc, hf, hf', hf, LinearMap.comp_assoc]

theorem good_id (n : ℕ) : Good E X (𝟙 (obj δ n)) := fun R g => by
  rw [Category.id_comp, rhoM_id, LinearMap.comp_id]

/-- Goodness is linear: it suffices to check the diagrams. -/
theorem good_of_dg {n m : ℕ} (h : ∀ d : TLDiagram n m, Good E X (dg (δ := δ) d))
    (f : obj δ n ⟶ obj δ m) : Good E X f := by
  rw [eq_sum_dg δ f]
  exact good_sum _ _ fun d _ => good_smul _ (h d)

/-- A diagram is good as soon as ρ is multiplicative on its stackings with diagrams. -/
theorem good_dg_of {n m : ℕ} (d1 : TLDiagram n m)
    (h : ∀ (k : ℕ) (d2 : TLDiagram m k) (e : TLDiagram n k) (L : ℕ), d1.comp d2 = some (e, L) →
      rhoL E X d2 ∘ₗ rhoL E X d1 = δ ^ L • rhoL E X e) : Good E X (dg (δ := δ) d1) := by
  intro R g
  change obj δ m ⟶ obj δ R.n at g
  rw [eq_sum_dg δ g, Preadditive.comp_sum, rhoM_sum, rhoM_sum, sum_comp]
  refine Finset.sum_congr rfl fun d2 _ => ?_
  rw [Linear.comp_smul, rhoM_smul, rhoM_smul, LinearMap.smul_comp]
  congr 1
  obtain ⟨e, L, he, -⟩ := comp_planar d1 d2
  rw [dg_comp he, rhoM_smul, rhoM_dg, rhoM_dg, rhoM_dg, h _ d2 e L he]

end Morphisms
section Generators

variable {E X} {δ : K} (h1 : ∀ u b, ∑ a, E u a * X a b = if u = b then 1 else 0)
  (h2 : ∀ a w, ∑ b, X a b * E b w = if a = w then 1 else 0) (hδ : ∑ a, ∑ b, X a b * E a b = δ)

include h1 in
/-- **ρ(∩) cancels on the right.** -/
theorem mul_Cap_cancel {c N : ℕ} {A B : ((Fin N → ι) → K) →ₗ[K] ((Fin c → ι) → K)}
    (h : A ∘ₗ rhoL E X (TLRect.Cap N) = B ∘ₗ rhoL E X (TLRect.Cap N)) : A = B := by
  refine ext_coeff fun z x => ?_
  have key : ∀ (A : ((Fin N → ι) → K) →ₗ[K] ((Fin c → ι) → K)) (a b : ι),
      coeff (A ∘ₗ rhoL E X (TLRect.Cap N)) z (Fin.snoc (Fin.snoc x a : Fin (N + 1) → ι) b) = coeff A z x * E a b := fun A a b => by
    have hr : restr (Fin.snoc (Fin.snoc x a : Fin (N + 1) → ι) b : Fin (N + 2) → ι) = x := by
      funext j
      change (Fin.snoc (Fin.snoc x a : Fin (N + 1) → ι) b : Fin (N + 2) → ι) (Fin.castSucc (Fin.castSucc j)) = x j
      rw [Fin.snoc_castSucc, Fin.snoc_castSucc]
    have h0 : wordAt (Fin.snoc (Fin.snoc x a : Fin (N + 1) → ι) b : Fin (N + 2) → ι) N = a := by
      rw [wordAt_of_lt _ (by omega)]
      change (Fin.snoc (Fin.snoc x a : Fin (N + 1) → ι) b : Fin (N + 2) → ι) (Fin.castSucc (Fin.last N)) = a
      rw [Fin.snoc_castSucc, Fin.snoc_last]
    have h1' : wordAt (Fin.snoc (Fin.snoc x a : Fin (N + 1) → ι) b : Fin (N + 2) → ι) (N + 1) = b := by
      rw [wordAt_of_lt _ (by omega)]
      change (Fin.snoc (Fin.snoc x a : Fin (N + 1) → ι) b : Fin (N + 2) → ι) (Fin.last (N + 1)) = b
      rw [Fin.snoc_last]
    rw [coeff_comp]
    simp only [coeff_rhoL]
    simp_rw [rho_Cap, ← mul_assoc, mul_ite, mul_one, mul_zero, ite_mul, zero_mul]
    rw [Finset.sum_ite_eq' Finset.univ, if_pos (Finset.mem_univ _), hr, h0, h1']
  have h3 := h1 default default
  rw [if_pos rfl] at h3
  have k : ∀ A : ((Fin N → ι) → K) →ₗ[K] ((Fin c → ι) → K), coeff A z x =
      ∑ b, coeff (A ∘ₗ rhoL E X (TLRect.Cap N)) z (Fin.snoc (Fin.snoc x default : Fin (N + 1) → ι) b) * X b default := fun A => by
    simp_rw [key, mul_assoc]
    rw [← Finset.mul_sum, h3, mul_one]
  rw [k A, k B, h]

include h1 h2 hδ in
theorem good_U (N i : ℕ) (h : i + 1 < N) : Good E X (dg (δ := δ) (TLRect.U N i h)) :=
  good_dg_of _ fun _ d2 _ _ he => rho_U_left E X h1 h2 hδ h d2 he

theorem good_Cap (N : ℕ) : Good E X (dg (δ := δ) (TLRect.Cap N)) :=
  good_dg_of _ fun _ d2 e L he => by
    rw [Cap_comp] at he
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj (Option.some.inj he)
    rw [rho_mul_Cap, pow_zero, one_smul]

include h1 h2 hδ in
theorem good_toEnd (n : ℕ) (x : TLFin K δ n) : Good E X (toEnd δ n x).asHom := by
  induction mem_adjoin_e x using Algebra.adjoin_induction with
  | mem y hy =>
    obtain ⟨i, rfl⟩ := hy
    rw [toEnd_e]
    exact good_U h1 h2 hδ (n + 1) i.val _
  | algebraMap r =>
    rw [AlgHom.commutes, Algebra.algebraMap_eq_smul_one]
    exact good_smul r (good_id (n + 1))
  | add x y _ _ hx hy => rw [map_add]; exact good_add hx hy
  | mul x y _ _ hx hy => rw [toEnd_mul]; exact good_comp hy hx

include h1 h2 hδ in
/-- **Square diagrams are good**: each is a loop-free product of generators (`dg_mem_range`). -/
theorem good_square (N : ℕ) (d : TLDiagram N N) : Good E X (dg (δ := δ) d) := by
  cases N with
  | zero =>
    have : d = TLDiagram.id 0 := TLDiagram.ext' (by
      have h1 := d.len; have h2 := (TLDiagram.id 0).len
      rw [List.length_eq_zero_iff.mp h1, List.length_eq_zero_iff.mp h2])
    rw [this, ← id_eq_dg]; exact good_id 0
  | succ n =>
    obtain ⟨x, hx⟩ := dg_mem_range δ n d
    have h := good_toEnd h1 h2 hδ n x
    have hx' : toEnd δ n x = End.of (dg d) := hx
    rw [hx'] at h; exact h

include h1 h2 hδ in
/-- **The cup is good**: `∩ ≫ ∪ = U_N`, both `∩` and `U_N` are good, and `ρ(∩)` cancels on the
right. -/
theorem good_Cup (N : ℕ) : Good E X (dg (δ := δ) (TLRect.Cup N)) := by
  intro R g
  apply mul_Cap_cancel h1 (N := N)
  have hcu : dg (δ := δ) (TLRect.Cap N) ≫ dg (TLRect.Cup N) = dg (TLRect.U (N + 2) N (by omega)) :=
    dg_comp0 δ Cap_comp_Cup
  rw [← rhoM_dg E X (δ := δ) (TLRect.Cap N), ← good_Cap N _ (dg (TLRect.Cup N) ≫ g),
    ← Category.assoc, hcu, good_U h1 h2 hδ _ _ _ _ g, ← hcu, good_Cap N _ (dg (TLRect.Cup N)),
    LinearMap.comp_assoc]

include h1 h2 hδ in
/-- **Diagrams `n → m` with `n ≤ m` are good.** Induction on `m − n`: precompose with the cap
`n + 2 → n`, which is good and whose ρ cancels on the right. -/
theorem good_le : ∀ (k n m : ℕ), m - n = k → n ≤ m → ∀ f : obj δ n ⟶ obj δ m, Good E X f := by
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    intro n m hk hnm f
    by_cases hpar : (n + m) % 2 = 1
    · rw [hom_eq_zero_of_odd hpar f]; exact good_zero
    by_cases heq : n = m
    · subst heq; exact good_of_dg (good_square h1 h2 hδ n) f
    have hC := ih (m - (n + 2)) (by omega) (n + 2) m rfl (by omega) (dg (TLRect.Cap n) ≫ f)
    intro R g
    apply mul_Cap_cancel h1 (N := n)
    rw [← rhoM_dg E X (δ := δ) (TLRect.Cap n), ← good_Cap n _ (f ≫ g), ← Category.assoc, hC,
      good_Cap n _ f, LinearMap.comp_assoc]
/-- A cup over a morphism is respected. -/
theorem rhoM_comp_Cup {n m : ℕ} (f : obj δ n ⟶ obj δ m) :
    rhoM E X (f ≫ dg (TLRect.Cup m)) = rhoL E X (TLRect.Cup m) ∘ₗ rhoM E X f := by
  rw [eq_sum_dg δ f, Preadditive.sum_comp, rhoM_sum, rhoM_sum]
  have h : ∀ (s : Finset (TLDiagram n m)) (F : TLDiagram n m → ((Fin n → ι) → K) →ₗ[K] ((Fin m → ι) → K)),
      rhoL E X (TLRect.Cup m) ∘ₗ (∑ d ∈ s, F d) = ∑ d ∈ s, rhoL E X (TLRect.Cup m) ∘ₗ F d := fun s F => by
    refine LinearMap.ext fun v => ?_
    simp only [LinearMap.comp_apply, LinearMap.sum_apply, map_sum]
  rw [h]
  refine Finset.sum_congr rfl fun d _ => ?_
  rw [Linear.smul_comp, rhoM_smul, rhoM_smul, LinearMap.comp_smul, TLRect.dg_comp0 δ (comp_Cup d), rhoM_dg, rhoM_dg, rho_Cup_mul]

/-- A morphism is determined by its composition with the cap below and the cup above. -/
theorem eq_of_cap_cup {n m : ℕ} {f g : obj δ n ⟶ obj δ m}
    (h : dg (TLRect.Cap n) ≫ f ≫ dg (TLRect.Cup m) = dg (TLRect.Cap n) ≫ g ≫ dg (TLRect.Cup m)) : f = g :=
  hom_ext_dg fun d => by
    rw [← comp_cup_coeff f d, ← comp_cup_coeff g d, ← cap_comp_coeff (f ≫ _), ← cap_comp_coeff (g ≫ _), h]

/-- The identity of at least one strand is a zigzag. -/
theorem zigzag (m : ℕ) : dg (δ := δ) (TLRect.Cup (m + 1)) ≫ Uh (m + 3) m (by omega) ≫ dg (TLRect.Cap (m + 1)) = 𝟙 (obj δ (m + 1)) := by
  have hc : dg (δ := δ) (TLRect.Cap (m + 1)) ≫ dg (TLRect.Cup (m + 1)) = Uh (m + 3) (m + 1) (by omega) := by
    rw [dg_comp Cap_comp_Cup, pow_zero, one_smul]
  refine eq_of_cap_cup ?_
  rw [Category.id_comp, hc, Category.assoc, Category.assoc, hc, ← Category.assoc, hc]
  exact Uh_adj' (by omega)

include h1 h2 hδ in
/-- Morphisms to at least one strand are respected. -/
theorem good_pos : ∀ (k n m : ℕ), n - m = k → 1 ≤ m → ∀ f : obj δ n ⟶ obj δ m, Good E X f := by
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    intro n m hk hm f
    by_cases hnm : n ≤ m
    · exact good_le h1 h2 hδ _ n m rfl hnm f
    obtain ⟨m, rfl⟩ : ∃ m', m = m' + 1 := ⟨m - 1, by omega⟩
    intro R g
    have hC := ih (n - (m + 3)) (by omega) n (m + 3) rfl (by omega) (f ≫ dg (TLRect.Cup (m + 1)))
    have hp : Good E X (Uh (δ := δ) (m + 3) m (by omega) ≫ dg (TLRect.Cap (m + 1))) :=
      good_comp (good_U h1 h2 hδ _ _ _) (good_Cap _)
    have e : f ≫ g = (f ≫ dg (TLRect.Cup (m + 1))) ≫ (Uh (δ := δ) (m + 3) m (by omega) ≫ dg (TLRect.Cap (m + 1))) ≫ g := by
      have := congrArg (fun t => f ≫ t ≫ g) (zigzag (δ := δ) m)
      simp only [Category.assoc, Category.id_comp] at this ⊢
      exact this.symm
    have e2 : rhoM E X (Uh (δ := δ) (m + 3) m (by omega) ≫ dg (TLRect.Cap (m + 1))) ∘ₗ rhoL E X (TLRect.Cup (m + 1)) =
        LinearMap.id := by
      rw [← rhoM_id E X (δ := δ) (m + 1), ← zigzag, good_Cup h1 h2 hδ, rhoM_dg]
    rw [e, hC, hp, rhoM_comp_Cup]
    calc _ = rhoM E X g ∘ₗ (rhoM E X (Uh (δ := δ) (m + 3) m (by omega) ≫ dg (TLRect.Cap (m + 1))) ∘ₗ
          rhoL E X (TLRect.Cup (m + 1))) ∘ₗ rhoM E X f := rfl
      _ = _ := by rw [e2, LinearMap.id_comp]

end Generators

/-! ## Adding a strand: `ρ(f ⊔ |) = ρ(f) ⊗ 1` -/

theorem lab_sh_add {n m : ℕ} (x : Fin (m + 1) → ι) (y : Fin (n + 1) → ι) {r : ℕ}
    (hr : r < n + m) : lab x y (sh n r) = lab (Fin.init x) (Fin.init y) r := by
  unfold lab sh
  by_cases h : r < n
  · simp only [h, if_true, show r < n + 1 by omega]
    rw [wordAt_of_lt _ (by omega), wordAt_of_lt _ h]; rfl
  · simp only [h, if_false, show ¬ r + 2 < n + 1 by omega]
    rw [show n + 1 + (m + 1) - 1 - (r + 2) = n + m - 1 - r by omega,
      wordAt_of_lt _ (by omega), wordAt_of_lt _ (by omega)]
    rfl

/-- **ρ of `d ⊔ |`**: ρ of `d` on all letters but the last, times the Kronecker delta of the new
strand. The matching of `d ⊔ |` is `d`'s, shifted past the new pair, plus the new through strand
`n ↔ n + 1`. -/
theorem rho_addD {n m : ℕ} (d : TLDiagram n m) (x : Fin (m + 1) → ι)
    (y : Fin (n + 1) → ι) :
    wt E X (addD d) x y = wt E X d (Fin.init x) (Fin.init y) *
      (if y (Fin.last n) = x (Fin.last m) then 1 else 0) := by
  rw [rho_eq_Wt, rho_eq_Wt, Wt_congr E X (π' := addPi n (partner d.w)) (fun p hp => partner_addD d hp)]
  unfold Wt
  rw [show n + 1 + (m + 1) = n + 2 + m by omega, prod_range_sh, addPi_n, addPi_n1, if_pos (by omega),
    if_neg (by omega), mul_one]
  have hN : arcW E X (n + 1) (lab x y) n (n + 1) = if y (Fin.last n) = x (Fin.last m) then 1 else 0 := by
    unfold arcW
    rw [if_neg (by omega), if_neg (by omega), lab_of_lt x y (by omega), lab_of_ge x y (by omega),
      show n + 1 + (m + 1) - 1 - (n + 1) = m by omega, wordAt_of_lt _ (by omega),
      wordAt_of_lt _ (by omega)]
    rfl
  rw [hN, mul_comm]
  congr 1
  refine Finset.prod_congr rfl fun r hr => ?_
  have hr' := Finset.mem_range.mp hr
  obtain ⟨-, -, hlt⟩ := pinv d (p := r) hr'
  rw [addPi_sh]
  simp only [sh_lt_sh]
  split_ifs with hlt'
  · unfold arcW
    rw [lab_sh_add x y hr', lab_sh_add x y hlt]
    have e1 : sh n (partner d.w r) < n + 1 ↔ partner d.w r < n := by unfold sh; split_ifs <;> omega
    have e2 : n + 1 ≤ sh n r ↔ n ≤ r := by unfold sh; split_ifs <;> omega
    simp only [e1, e2]
  · rfl

/-- Split a word on `n + 1` letters into its first `n` letters and its last letter. -/
def splitW (n : ℕ) : (Fin (n + 1) → ι) ≃ (Fin n → ι) × ι where
  toFun x := (Fin.init x, x (Fin.last n))
  invFun p := Fin.snoc p.1 p.2
  left_inv x := Fin.snoc_init_self x
  right_inv p := by simp [Fin.init_snoc, Fin.snoc_last]

/-- **`F ⊗ 1`: a through strand added on the right**, as a map on words: `F` acts on the first
letters and the last letter is kept, `e_y ↦ ∑_x F(x, init y) δ(x_last, y_last) e_x`. -/
noncomputable def addR {n m : ℕ} (F : ((Fin n → ι) → K) →ₗ[K] ((Fin m → ι) → K)) :
    ((Fin (n + 1) → ι) → K) →ₗ[K] ((Fin (m + 1) → ι) → K) :=
  ofCoeff fun x y => coeff F (Fin.init x) (Fin.init y) *
    if y (Fin.last n) = x (Fin.last m) then 1 else 0

theorem coeff_addR {n m : ℕ} (F : ((Fin n → ι) → K) →ₗ[K] ((Fin m → ι) → K))
    (x : Fin (m + 1) → ι) (y : Fin (n + 1) → ι) :
    coeff (addR F) x y = coeff F (Fin.init x) (Fin.init y) *
      if y (Fin.last n) = x (Fin.last m) then 1 else 0 :=
  coeff_ofCoeff _ x y

/-- `addR F` is `F ⊗ 1` on the slices: at a word `x` it applies `F` to the slice of `v` with the
last letter `x_last`, and reads the result at the first letters of `x`. -/
theorem addR_apply {n m : ℕ} (F : ((Fin n → ι) → K) →ₗ[K] ((Fin m → ι) → K))
    (v : (Fin (n + 1) → ι) → K) (x : Fin (m + 1) → ι) :
    addR F v x = F (fun u => v (Fin.snoc u (x (Fin.last m)))) (Fin.init x) := by
  rw [addR, ofCoeff_apply, apply_eq_sum, ← (splitW n).symm.sum_comp, Fintype.sum_prod_type]
  refine Finset.sum_congr rfl fun u _ => ?_
  simp [splitW, Fin.init_snoc, Fin.snoc_last, mul_ite, ite_mul, Finset.sum_ite_eq']

/-- **Compatibility with adding a strand**: `ρ(f ⊔ |) = ρ(f) ⊗ 1`, the map `addR` on words. -/
theorem rhoM_addStrand {δ : K} {n m : ℕ} (f : obj δ n ⟶ obj δ m) :
    rhoM E X ((addStrand K δ).map f) = addR (rhoM E X f) := by
  refine ext_coeff fun x y => ?_
  rw [addStrand_map, coeff_addR, addMap_apply, rhoM_sum]
  simp only [rhoM_smul, rhoM_dg, coeff_sum, coeff_smul, coeff_rhoL, rho_addD]
  rw [coeff_rhoM, Finset.sum_mul]
  simp only [mul_assoc]

theorem addR_comp {n m k : ℕ} (F : ((Fin m → ι) → K) →ₗ[K] ((Fin k → ι) → K)) (G : ((Fin n → ι) → K) →ₗ[K] ((Fin m → ι) → K)) :
    addR (F ∘ₗ G) = addR F ∘ₗ addR G := by
  refine LinearMap.ext fun v => funext fun x => ?_
  rw [LinearMap.comp_apply, addR_apply, addR_apply, LinearMap.comp_apply]
  refine congrArg (fun t => F t (Fin.init x)) (funext fun u => ?_)
  rw [addR_apply, Fin.init_snoc, Fin.snoc_last]

theorem addR_injective {n m : ℕ} {F G : ((Fin n → ι) → K) →ₗ[K] ((Fin m → ι) → K)} (h : addR F = addR G) : F = G := by
  refine ext_coeff fun x y => ?_
  have := congrArg (fun H => coeff H (Fin.snoc x default) (Fin.snoc y default)) h
  simpa [coeff_addR, Fin.init_snoc, Fin.snoc_last] using this

section Functor

variable {E X} {δ : K} (h1 : ∀ u b, ∑ a, E u a * X a b = if u = b then 1 else 0)
  (h2 : ∀ a w, ∑ b, X a b * E b w = if a = w then 1 else 0) (hδ : ∑ a, ∑ b, X a b * E a b = δ)

include h1 h2 hδ in
/-- **Composition is respected.** -/
theorem rhoM_comp {S T U : TLCat K δ} (f : S ⟶ T) (g : T ⟶ U) : rhoM E X (f ≫ g) = rhoM E X g ∘ₗ rhoM E X f := by
  refine addR_injective ?_
  rw [addR_comp]
  have h : ∀ {n m : ℕ} (f : obj δ n ⟶ obj δ m), rhoM E X ((addStrand K δ).map f) = addR (rhoM E X f) := fun f => rhoM_addStrand E X f
  have h3 := good_pos h1 h2 hδ _ (S.n + 1) (T.n + 1) rfl (by omega) ((addStrand K δ).map f) _ ((addStrand K δ).map g)
  rw [← Functor.map_comp] at h3
  exact (h (n := S.n) (m := U.n) (f ≫ g)).symm.trans (h3.trans (congrArg₂ _ (h g) (h f)))

/-- **The functor of a form.** The object with `n` strands goes to the functions on the words with `n` letters. -/
noncomputable def formFunctor : TLCat K δ ⥤ ModuleCat.{u} K where
  obj S := ModuleCat.of K ((Fin S.n → ι) → K)
  map f := ModuleCat.ofHom (rhoM E X f)
  map_id S := by rw [show rhoM E X (𝟙 S) = LinearMap.id from rhoM_id E X S.n]; rfl
  map_comp f g := by rw [rhoM_comp h1 h2 hδ]; rfl

instance : (formFunctor h1 h2 hδ).Additive where
  map_add {S T f g} := by
    change ModuleCat.ofHom (rhoM E X (f + g)) = _
    rw [rhoM_add]; rfl

instance : (formFunctor h1 h2 hδ).Linear K where
  map_smul {S T} f r := by
    change ModuleCat.ofHom (rhoM E X (r • f)) = _
    rw [rhoM_smul]; rfl

end Functor

end QOU.HeckeTemperleyLieb.FormFibre
