import BraidKnotOctonion.SymPowerModel

/-!
# The content of a word, and the operators that keep it

A word `a : Fin n → Fin d` has the content `i ↦ #{x : a(x) = i}`. On `(R^d)^{⊗(m+1)}`:

* `contentAlg`: the operators that do not mix words of different contents form an algebra. It contains the permutations
  of the factors (`perm_mem_contentAlg`) and Jimbo's braidings (`strandBraid_mem_contentAlg`);
* `onContent μ`: such an operator acts on the span of the words of content `μ`. Conversely `glue` assembles an operator
  from operators on these spans;
* `commute_pw`: an operator that keeps the content keeps every weight that is additive in the letters.

Base ring: any commutative ring.
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open General QOU.MathlibExt.Braid QOU.Mass.KohnoAssemblyGL QOU.IwahoriHecke.TensorEmbedGL
open QOU.SchurWeyl QOU.SchurWeyl.SiteEmbedding QOU.HeckeTemperleyLieb.CableBraid
open QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SymPowerModel

variable {R : Type*} [CommRing R] {d m : ℕ}

/-- The number of times each letter occurs in a word. -/
def content {n : ℕ} (a : Fin n → Fin d) (i : Fin d) : ℕ := ∑ x, if a x = i then 1 else 0

theorem content_perm {n : ℕ} (a : Fin n → Fin d) (π : Equiv.Perm (Fin n)) : content (a ∘ π) = content a :=
  funext fun i => Equiv.sum_comp π fun x => if a x = i then 1 else 0

/-- The span of the words of content `μ`, as functions on these words. -/
abbrev WSpace (R : Type*) (d m : ℕ) (μ : Fin d → ℕ) := {a : Fin (m + 1) → Fin d // content a = μ} → R

/-- Restriction to the words of content `μ`. -/
def wres (μ : Fin d → ℕ) : Tensor R d (m + 1) →ₗ[R] WSpace R d m μ where
  toFun φ a := φ a
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

/-- Extension by zero. -/
def wext (μ : Fin d → ℕ) : WSpace R d m μ →ₗ[R] Tensor R d (m + 1) where
  toFun φ a := if h : content a = μ then φ ⟨a, h⟩ else 0
  map_add' φ ψ := funext fun a => by simp only [Pi.add_apply]; split_ifs <;> simp
  map_smul' c φ := funext fun a => by simp only [Pi.smul_apply, RingHom.id_apply]; split_ifs <;> simp

@[simp] theorem wres_wext (μ : Fin d → ℕ) (φ : WSpace R d m μ) : wres μ (wext μ φ) = φ :=
  funext fun a => dif_pos a.2

/-- `X` does not mix words of different contents. -/
def KeepsContent (X : MatW R d (m + 1)) : Prop := ∀ a b, content a ≠ content b → X a b = 0

theorem KeepsContent.wres {X : MatW R d (m + 1)} (hX : KeepsContent X) (μ : Fin d → ℕ) (φ : Tensor R d (m + 1)) :
    wres μ (endOf R d (m + 1) X φ) = wres μ (endOf R d (m + 1) X (wext μ (Cabling.wres μ φ))) := funext fun a => by
  change endOf R d (m + 1) X φ a = endOf R d (m + 1) X (wext μ (Cabling.wres μ φ)) a
  rw [endOf_apply, endOf_apply]
  refine Finset.sum_congr rfl fun b _ => ?_
  by_cases h : content b = μ
  · refine congrArg (X a b * ·) ?_
    change _ = dite _ _ _
    rw [dif_pos h]; rfl
  · rw [hX a b (by rw [a.2]; exact Ne.symm h), zero_mul, zero_mul]

theorem one_entry {a b : Fin (m + 1) → Fin d} (h : content a ≠ content b) : (1 : MatW R d (m + 1)) a b = 0 := by
  rw [← map_one permRepN, permRepN_apply, if_neg]
  exact fun e => h (by rw [e]; rfl)

/-- The operators that keep the content, as an algebra. -/
def contentAlg (R : Type*) [CommRing R] (d m : ℕ) : Subalgebra R (MatW R d (m + 1)) where
  carrier := {X | KeepsContent X}
  zero_mem' _ _ _ := rfl
  one_mem' _ _ h := one_entry h
  add_mem' {X Y} hX hY a b h := by
    change X a b + Y a b = 0
    rw [hX a b h, hY a b h, add_zero]
  mul_mem' {X Y} hX hY a b h := by
    change ∑ c, X a c * Y c b = 0
    refine Finset.sum_eq_zero fun c _ => ?_
    by_cases hc : content a = content c
    · rw [hY c b fun e => h (hc.trans e), mul_zero]
    · rw [hX a c hc, zero_mul]
  algebraMap_mem' c a b h := by
    rw [Algebra.algebraMap_eq_smul_one]
    change c * (1 : MatW R d (m + 1)) a b = 0
    rw [one_entry h, mul_zero]

theorem perm_mem_contentAlg (π : Equiv.Perm (Fin (m + 1))) : (permRepN π : MatW R d (m + 1)) ∈ contentAlg R d m := fun a b h => by
  rw [permRepN_apply, if_neg]
  rintro rfl
  exact h (content_perm a π).symm

theorem strandBraid_mem_contentAlg (q qi : R) (j : Fin m) :
    (strandBraid (d := d) q qi j : MatW R d (m + 1)) ∈ contentAlg R d m := fun a b h => by
  rw [strandBraid, braidAt, embedPair_apply]
  split_ifs with h1
  swap
  · rfl
  rw [rCheckN_apply]
  split_ifs with h2 h3 h4 h5
  · exact absurd (congrArg content (funext fun x => by
      by_cases hx : x = j.castSucc
      · rw [hx]; exact congrArg Prod.fst h2
      by_cases hx' : x = j.succ
      · rw [hx']; exact congrArg Prod.snd h2
      exact h1 x hx hx')) h
  · exact absurd (congrArg content (funext fun x => by
      by_cases hx : x = j.castSucc
      · rw [hx]; exact congrArg Prod.fst h2
      by_cases hx' : x = j.succ
      · rw [hx']; exact congrArg Prod.snd h2
      exact h1 x hx hx')) h
  · rfl
  · refine absurd ?_ h
    rw [← content_perm b (Equiv.swap j.castSucc j.succ)]
    refine congrArg content (funext fun x => ?_)
    by_cases hx : x = j.castSucc
    · rw [hx, Function.comp_apply, Equiv.swap_apply_left]; exact congrArg Prod.fst h5
    by_cases hx' : x = j.succ
    · rw [hx', Function.comp_apply, Equiv.swap_apply_right]; exact congrArg Prod.snd h5
    rw [Function.comp_apply, Equiv.swap_apply_of_ne_of_ne hx hx']; exact h1 x hx hx'
  · rfl

/-- An operator that keeps the content, on the words of content `μ`. -/
noncomputable def onContent (μ : Fin d → ℕ) : contentAlg R d m →ₐ[R] Module.End R (WSpace R d m μ) :=
  AlgHom.ofLinearMap
    { toFun := fun X => wres μ ∘ₗ endOf R d (m + 1) (X : MatW R d (m + 1)) ∘ₗ wext μ
      map_add' := fun X Y => by
        rw [Subalgebra.coe_add, map_add, LinearMap.add_comp, LinearMap.comp_add]
      map_smul' := fun c X => by
        rw [Subalgebra.coe_smul, map_smul, LinearMap.smul_comp, LinearMap.comp_smul]; rfl }
    (LinearMap.ext fun φ => by
      change wres μ (endOf R d (m + 1) ((1 : contentAlg R d m) : MatW R d (m + 1)) (wext μ φ)) = φ
      rw [Subalgebra.coe_one, map_one, Module.End.one_apply, wres_wext])
    fun X Y => LinearMap.ext fun φ => by
      change wres μ (endOf R d (m + 1) ((X * Y : contentAlg R d m) : MatW R d (m + 1)) (wext μ φ)) =
        wres μ (endOf R d (m + 1) X (wext μ (wres μ (endOf R d (m + 1) Y (wext μ φ)))))
      rw [Subalgebra.coe_mul, map_mul, Module.End.mul_apply, X.2.wres]

theorem onContent_wres (μ : Fin d → ℕ) (X : contentAlg R d m) (φ : Tensor R d (m + 1)) :
    onContent μ X (wres μ φ) = wres μ (endOf R d (m + 1) (X : MatW R d (m + 1)) φ) := (X.2.wres μ φ).symm

/-- The matrix of an operator on the words of content `μ` is a block of the matrix. -/
theorem onContent_entry (μ : Fin d → ℕ) (X : contentAlg R d m) (a b : {a : Fin (m + 1) → Fin d // content a = μ}) :
    LinearMap.toMatrixAlgEquiv' (onContent μ X) a b = (X : MatW R d (m + 1)) a b := by
  rw [LinearMap.toMatrixAlgEquiv'_apply]
  change endOf R d (m + 1) (X : MatW R d (m + 1)) (wext μ fun b' => if b' = b then 1 else 0) a = _
  rw [endOf_apply, Finset.sum_eq_single (b : Fin (m + 1) → Fin d)]
  · change _ * dite _ _ _ = _
    rw [dif_pos b.2]
    exact (congrArg _ (if_pos rfl)).trans (mul_one _)
  · intro b' _ hb
    change _ * dite _ _ _ = _
    split_ifs with h1
    · exact (congrArg _ (if_neg fun h2 => hb (congrArg Subtype.val h2))).trans (mul_zero _)
    · exact mul_zero _
  · intro h; exact absurd (Finset.mem_univ _) h

/-- An operator given on the words of each content. -/
noncomputable def glue (U : ∀ μ : Fin d → ℕ, Module.End R (WSpace R d m μ)) : Module.End R (Tensor R d (m + 1)) where
  toFun φ a := U (content a) (wres (content a) φ) ⟨a, rfl⟩
  map_add' φ ψ := funext fun a => by rw [map_add, map_add]; rfl
  map_smul' c φ := funext fun a => by rw [map_smul, map_smul]; rfl

theorem wres_glue (U : ∀ μ : Fin d → ℕ, Module.End R (WSpace R d m μ)) (μ : Fin d → ℕ) (φ : Tensor R d (m + 1)) :
    wres μ (glue U φ) = U μ (wres μ φ) := funext fun ⟨a, ha⟩ => by subst ha; rfl

theorem ext_wres {φ ψ : Tensor R d (m + 1)} (h : ∀ μ, wres μ φ = wres μ ψ) : φ = ψ := funext fun a =>
  congrFun (h (content a)) ⟨a, rfl⟩

theorem wtW_eq_content {d n : ℕ} (w : Fin d → ℤ) (a : Fin n → Fin d) : wtW w a = ∑ i, (content a i : ℤ) * w i := by
  simp only [content, Nat.cast_sum, Finset.sum_mul]
  rw [Finset.sum_comm, wtW]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [Finset.sum_eq_single (a x) (fun i _ hi => by rw [if_neg hi.symm, Nat.cast_zero, zero_mul])
    fun h => absurd (Finset.mem_univ _) h, if_pos rfl, Nat.cast_one, one_mul]

theorem commute_pw {d r : ℕ} {X : MatW R d (r + 1)} (hX : X ∈ contentAlg R d r) (w : Fin d → ℤ) (μ : ℤ) :
    Commute (endOf R d (r + 1) X) (pw w μ) := LinearMap.ext fun ψ => funext fun c => by
  change endOf R d (r + 1) X (pw w μ ψ) c = pw w μ (endOf R d (r + 1) X ψ) c
  rw [pw_apply, endOf_apply, endOf_apply]
  have h : ∀ b, X c b * pw w μ ψ b = if wtW w c = μ then X c b * ψ b else 0 := fun b => by
    rw [pw_apply]
    by_cases hb : content c = content b
    · rw [wtW_eq_content w b, ← hb, ← wtW_eq_content w c, mul_ite, mul_zero]
    · rw [hX c b hb, zero_mul, zero_mul, ite_self]
  simp only [h]
  split_ifs
  · rfl
  · exact Finset.sum_const_zero

end KZHolonomy.Cabling
