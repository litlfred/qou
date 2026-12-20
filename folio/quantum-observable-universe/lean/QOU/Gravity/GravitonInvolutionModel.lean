import QOU.Gravity.GravitonFromSymmetricDuality
import Mathlib.Algebra.Category.ModuleCat.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases

/-!
# QOU.Gravity.GravitonInvolutionModel — the premise holds on any involution-paired residual

Bean `qou-l0k8`. `GravitonFromSymmetricDuality.lean` reduces the graviton of
`def:graviton` to one premise, `SymmetricResidualDuality`. This file gives an
**instance** of that premise, and a nonzero graviton, on a concrete family of
two-vacuum objects in `ModuleCat K`:

* the object `X` has basis `Option I` (`none` = the vacuum line, `some i` = the
  residual), so `Y = X ⊗ X` is the space of functions `Option I × Option I → K`;
* the residual carries a **pairing by an involution** `τ : I → I`: the
  coevaluation is `η = ∑ᵢ e_{some i} ⊗ e_{some (τ i)}` and the evaluation is
  `ε f = ∑ᵢ f (some i, some (τ i))`, with `ε ∘ η = |I|`.

Two cases matter. `τ = id` is the Euclidean frame (`I = Fin n`). The swap
`τ (a, b) = (b, a)` on `I = Fin 2 × Fin 2` is the **canonical trace form**
`⟨A, B⟩ = tr (A B)` on `End V = V ⊗ V*` for `V` of rank two, the frame object
of named choice N46: that pairing needs no choice of metric. In both cases
`|I| = 4` is a unit when `2` is, and `graviton_ne_zero` gives `g ≠ 0`.

What this does and does not show. It proves the premise is **consistent and
non-vacuous**: the conditional theorem is inhabited, with a nonzero graviton,
on the rank-four frame. It does **not** identify the paper's `X` with this
object: `def:graviton` is stated on the corpus's two-vacuum object, whose
residual on `A^{(H)}` has rank one (and there `g = 0`). So `def:graviton` stays
a conjecture; what this file derives is the graviton on the frame object, given
that the frame object is the two-vacuum object's residual.

Base ring: any nontrivial commutative ring `K` in which `2` and `|I|` are units,
each given with its inverse (`half` with `2 * half = 1` for `P₊`, `dInv` with
`dInv * |I| = 1`), and residual weights `w i` given with inverses `wInv i`. Ring-first:
no field, no division. No archimedean input, no measured value.
-/

namespace QOU.Gravity.InvolutionModel

open CategoryTheory QOU.QuantumObservableUniverses

set_option linter.unusedSectionVars false

variable (K : Type) [CommRing K] (I : Type) [Fintype I] [DecidableEq I]

/-- The two-vacuum object: functions on `Option I × Option I`. -/
abbrev Y : ModuleCat K := ModuleCat.of K (Option I × Option I → K)

/-- The unit object. -/
abbrev U : ModuleCat K := ModuleCat.of K K

variable {I}

/-- Both indices residual. -/
def resid2 (p : Option I × Option I) : Prop := p.1 ≠ none ∧ p.2 ≠ none

instance (p : Option I × Option I) : Decidable (resid2 p) := by
  unfold resid2; infer_instance

/-- The pairing relation of the involution: `(some i, some (τ i))`. -/
def paired (τ : I → I) : Option I × Option I → Prop
  | (some i, some j) => j = τ i
  | _ => False

instance (τ : I → I) (p : Option I × Option I) : Decidable (paired τ p) := by
  rcases p with ⟨_ | i, _ | j⟩ <;> unfold paired <;> infer_instance

variable {K}

/-- `s = P₊ (r ⊗ r)` as a linear map, with `half` the inverse of `2`. -/
def sLin (half : K) : (Option I × Option I → K) →ₗ[K] (Option I × Option I → K) where
  toFun f p := if resid2 p then half * (f p + f p.swap) else 0
  map_add' f g := by
    funext p; simp only [Pi.add_apply]; split_ifs <;> ring
  map_smul' c f := by
    funext p; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; split_ifs <;> ring

/-- `E = e ⊗ e`. -/
def ELin : (Option I × Option I → K) →ₗ[K] (Option I × Option I → K) where
  toFun f p := if p = (none, none) then f p else 0
  map_add' f g := by
    funext p; simp only [Pi.add_apply]; split_ifs <;> ring
  map_smul' c f := by
    funext p; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; split_ifs <;> ring

/-- The weight of a residual pair: `w i` on `(some i, _)`, `1` elsewhere. -/
def pw (w : I → K) : Option I × Option I → K
  | (some i, _) => w i
  | _ => 1

/-- The coevaluation `η = ∑ᵢ wInv i · e_{some i} ⊗ e_{some (τ i)}`. -/
def ptLin (τ : I → I) (wInv : I → K) : K →ₗ[K] (Option I × Option I → K) where
  toFun c p := if paired τ p then c * pw wInv p else 0
  map_add' a b := by
    funext p; simp only [Pi.add_apply]; split_ifs <;> ring
  map_smul' c a := by
    funext p; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; split_ifs <;> ring

/-- The evaluation `ε f = ∑ᵢ w i · f (some i, some (τ i))`. -/
def coptLin (τ : I → I) (w : I → K) : (Option I × Option I → K) →ₗ[K] K where
  toFun f := ∑ i, w i * f (some i, some (τ i))
  map_add' f g := by simp [mul_add, Finset.sum_add_distrib]
  map_smul' c f := by
    simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
    apply Finset.sum_congr rfl; intro i _; ring

theorem paired_some (τ : I → I) (i j : I) : paired τ (some i, some j) ↔ j = τ i := Iff.rfl

theorem paired_swap {τ : I → I} (hτ : Function.Involutive τ) (p : Option I × Option I) :
    paired τ p.swap ↔ paired τ p := by
  rcases p with ⟨_ | i, _ | j⟩ <;> simp only [Prod.swap, paired]
  constructor
  · intro h; rw [h, hτ]
  · intro h; rw [h, hτ]

theorem pw_swap {τ : I → I} (hτ : Function.Involutive τ) {w : I → K}
    (hw : ∀ i, w (τ i) = w i) {p : Option I × Option I} (h : paired τ p) :
    pw w p.swap = pw w p := by
  rcases p with ⟨_ | i, _ | j⟩ <;> simp_all [paired, pw, Prod.swap]

theorem paired_resid {τ : I → I} {p : Option I × Option I} (h : paired τ p) : resid2 p := by
  rcases p with ⟨_ | i, _ | j⟩ <;> simp_all [paired, resid2]

/-- Inverses of `τ`-invariant weights are `τ`-invariant. -/
theorem wInv_invariant {τ : I → I} {w wInv : I → K} (hwInv : ∀ i, wInv i * w i = 1)
    (hw : ∀ i, w (τ i) = w i) (i : I) : wInv (τ i) = wInv i := by
  calc wInv (τ i) = wInv (τ i) * (w i * wInv i) := by
        rw [mul_comm (w i), hwInv, mul_one]
    _ = (wInv (τ i) * w (τ i)) * wInv i := by rw [hw]; ring
    _ = wInv i := by rw [hwInv, one_mul]

/-- The instance of the graviton premise on the involution-paired residual. -/
noncomputable def duality (half : K) (h2 : 2 * half = 1) (τ : I → I) (hτ : Function.Involutive τ)
    (w wInv : I → K) (hwInv : ∀ i, wInv i * w i = 1) (hw : ∀ i, w (τ i) = w i)
    (dInv : K) (hd : dInv * (Fintype.card I : K) = 1) :
    SymmetricResidualDuality (K := K) (U K) (Y K I) where
  s := ModuleCat.ofHom (sLin half)
  E := ModuleCat.ofHom ELin
  s_idem := by
    apply ModuleCat.hom_ext; apply LinearMap.ext; intro f; funext p
    simp only [ModuleCat.hom_comp, ModuleCat.hom_ofHom, LinearMap.coe_comp, Function.comp_apply]
    show (if resid2 p then half * ((if resid2 p then half * (f p + f p.swap) else 0) +
      (if resid2 p.swap then half * (f p.swap + f p.swap.swap) else 0)) else 0) =
      (if resid2 p then half * (f p + f p.swap) else 0)
    have hs : resid2 p.swap ↔ resid2 p := by simp [resid2, and_comm]
    rw [Prod.swap_swap]
    by_cases h : resid2 p
    · simp only [if_pos h, if_pos (hs.mpr h)]
      linear_combination (half * (f p + f p.swap)) * h2
    · simp only [if_neg h]
  s_comp_E := by
    apply ModuleCat.hom_ext; apply LinearMap.ext; intro f; funext p
    simp only [ModuleCat.hom_comp, ModuleCat.hom_ofHom, LinearMap.coe_comp, Function.comp_apply,
      ModuleCat.hom_zero, LinearMap.zero_apply]
    show (if p = (none, none) then (if resid2 p then half * (f p + f p.swap) else 0) else 0) = 0
    split_ifs with h1 h2
    · subst h1; simp [resid2] at h2
    · rfl
    · rfl
  E_comp_s := by
    apply ModuleCat.hom_ext; apply LinearMap.ext; intro f; funext p
    simp only [ModuleCat.hom_comp, ModuleCat.hom_ofHom, LinearMap.coe_comp, Function.comp_apply,
      ModuleCat.hom_zero, LinearMap.zero_apply]
    show (if resid2 p then half * ((if p = (none, none) then f p else 0) +
      (if p.swap = (none, none) then f p.swap else 0)) else 0) = 0
    rcases p with ⟨a, b⟩
    by_cases h : resid2 (a, b)
    · obtain ⟨ha, hb⟩ := h
      rw [if_pos ⟨ha, hb⟩]
      simp [ha, hb, Prod.swap]
    · rw [if_neg h]
  P :=
    { pt := ModuleCat.ofHom (ptLin τ wInv)
      copt := ModuleCat.ofHom (coptLin τ w)
      scalar := Fintype.card I
      scalarInv := dInv
      scalarInv_mul := hd
      pt_comp_copt := by
        apply ModuleCat.hom_ext; apply LinearMap.ext; intro c
        simp only [ModuleCat.hom_comp, ModuleCat.hom_ofHom, LinearMap.coe_comp,
          Function.comp_apply, ModuleCat.hom_smul, ModuleCat.hom_id, LinearMap.smul_apply,
          LinearMap.id_coe, id_eq, smul_eq_mul]
        show (∑ i, w i * (if paired τ (some i, some (τ i)) then
          c * pw wInv (some i, some (τ i)) else 0)) = (Fintype.card I : K) * c
        have : ∀ i, w i * (if paired τ (some i, some (τ i)) then
            c * pw wInv (some i, some (τ i)) else 0) = c := fun i => by
          rw [if_pos ((paired_some τ i (τ i)).mpr rfl)]
          simp only [pw]
          linear_combination c * hwInv i
        simp only [this, Finset.sum_const, Finset.card_univ, nsmul_eq_mul] }
  pt_comp_s := by
    apply ModuleCat.hom_ext; apply LinearMap.ext; intro c; funext p
    simp only [ModuleCat.hom_comp, ModuleCat.hom_ofHom, LinearMap.coe_comp, Function.comp_apply]
    show (if resid2 p then half * ((if paired τ p then c * pw wInv p else 0) +
      (if paired τ p.swap then c * pw wInv p.swap else 0)) else 0) =
      (if paired τ p then c * pw wInv p else 0)
    simp only [paired_swap hτ]
    by_cases hp : paired τ p
    · simp only [if_pos (paired_resid hp), if_pos hp,
        pw_swap hτ (wInv_invariant hwInv hw) hp]
      linear_combination (c * pw wInv p) * h2
    · rw [if_neg hp]; split_ifs <;> simp
  s_comp_copt := by
    apply ModuleCat.hom_ext; apply LinearMap.ext; intro f
    simp only [ModuleCat.hom_comp, ModuleCat.hom_ofHom, LinearMap.coe_comp, Function.comp_apply]
    show (∑ i, w i * (if resid2 (some i, some (τ i)) then
      half * (f (some i, some (τ i)) + f (some (τ i), some i)) else 0)) =
      ∑ i, w i * f (some i, some (τ i))
    have hr : ∀ i : I, resid2 ((some i, some (τ i)) : Option I × Option I) := fun i => by
      simp [resid2]
    simp only [hr, if_true]
    have hperm : (∑ i, w i * f (some (τ i), some i)) = ∑ i, w i * f (some i, some (τ i)) := by
      exact Fintype.sum_equiv (hτ.toPerm τ) (fun i => w i * f (some (τ i), some i))
        (fun i => w i * f (some i, some (τ i)))
        (fun i => by simp [Function.Involutive.coe_toPerm, hτ i, hw i])
    have hsplit : ∀ i, w i * (half * (f (some i, some (τ i)) + f (some (τ i), some i))) =
        (w i * f (some i, some (τ i)) + w i * f (some (τ i), some i)) * half := fun i => by
      ring
    simp only [hsplit]
    rw [← Finset.sum_mul, Finset.sum_add_distrib, hperm]
    linear_combination (∑ i, w i * f (some i, some (τ i))) * h2

/-- The test vector `e_{(i,j)} + e_{(j,i)}`. -/
def testVec (i j : I) : Option I × Option I → K :=
  fun p => if p = (some i, some j) ∨ p = (some j, some i) then 1 else 0

/-- **The graviton is nonzero** on any involution-paired residual with two indices
that are not paired (`τ i ≠ j`). For `τ = id` this needs `|I| ≥ 2`; for the trace
form on `End V` (`τ` the swap) take two diagonal units. With `|I| = 1` no such pair
exists, matching the rank-one obstruction. -/
theorem graviton_ne_zero [Nontrivial K] (half : K) (h2 : 2 * half = 1) (τ : I → I)
    (hτ : Function.Involutive τ) (w wInv : I → K) (hwInv : ∀ i, wInv i * w i = 1)
    (hw : ∀ i, w (τ i) = w i) (dInv : K) (hd : dInv * (Fintype.card I : K) = 1)
    {i j : I} (hτij : τ i ≠ j) :
    (duality half h2 τ hτ w wInv hwInv hw dInv hd).graviton ≠ 0 := by
  intro h
  have hv := congrArg (fun φ : (Y K I ⟶ Y K I) => φ.hom (testVec i j) (some i, some j)) h
  have hcopt : (coptLin (K := K) τ w) (testVec i j) = 0 := by
    show (∑ k, w k * testVec (K := K) i j (some k, some (τ k))) = 0
    apply Finset.sum_eq_zero
    intro k _
    unfold testVec
    rw [if_neg, mul_zero]
    rintro (hk | hk)
    · simp only [Prod.mk.injEq, Option.some.injEq] at hk
      exact hτij (hk.1 ▸ hk.2)
    · simp only [Prod.mk.injEq, Option.some.injEq] at hk
      apply hτij
      rw [← hk.2, ← hk.1, hτ]
  simp only [SymmetricResidualDuality.graviton, SymmetricResidualDuality.P0,
    UnitPointCopoint.proj, ModuleCat.hom_sub, ModuleCat.hom_smul, ModuleCat.hom_comp,
    ModuleCat.hom_zero, LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.comp_apply,
    LinearMap.zero_apply, Pi.sub_apply, Pi.smul_apply] at hv
  simp only [duality, ModuleCat.hom_ofHom] at hv
  rw [hcopt, map_zero] at hv
  simp only [Pi.zero_apply, smul_zero, sub_zero] at hv
  change (if resid2 ((some i, some j) : Option I × Option I) then
    half * (testVec (K := K) i j (some i, some j) + testVec (K := K) i j (some j, some i))
    else 0) = 0 at hv
  have h1 : testVec (K := K) i j (some i, some j) = 1 := by simp [testVec]
  have h1' : testVec (K := K) i j (some j, some i) = 1 := by simp [testVec]
  rw [if_pos (by simp [resid2]), h1, h1'] at hv
  exact one_ne_zero (α := K) (by linear_combination -h2 + hv)

/-- **The frame instance.** On `End V = V ⊗ V*` for `V` of rank two, with the canonical
trace form `⟨A, B⟩ = tr (A B)` (the involution swaps the two matrix indices), the
graviton premise holds with `d = 4` and the graviton is nonzero, whenever `2` is a
unit of `K`. -/
theorem frame_graviton_ne_zero [Nontrivial K] (half : K) (h2 : 2 * half = 1) :
    ∃ D : SymmetricResidualDuality (K := K) (U K) (Y K (Fin 2 × Fin 2)), D.graviton ≠ 0 := by
  have hτ : Function.Involutive (Prod.swap : Fin 2 × Fin 2 → Fin 2 × Fin 2) :=
    Prod.swap_swap
  have hd : half * half * (Fintype.card (Fin 2 × Fin 2) : K) = 1 := by
    have : (Fintype.card (Fin 2 × Fin 2) : K) = 2 * 2 := by
      rw [Fintype.card_prod, Fintype.card_fin]; push_cast; ring
    rw [this]; linear_combination (2 * half + 1) * h2
  exact ⟨duality half h2 Prod.swap hτ (fun _ => 1) (fun _ => 1) (fun _ => one_mul 1)
      (fun _ => rfl) _ hd,
    graviton_ne_zero half h2 Prod.swap hτ (fun _ => 1) (fun _ => 1) (fun _ => one_mul 1)
      (fun _ => rfl) _ hd (i := (0, 0)) (j := (1, 1)) (by decide)⟩

/-- **The bidoublet instance.** Take the two-vacuum object to be `End V` itself, with
vacuum the identity and copoint the trace. The residual is `sl(V)`, with basis
`H, E, F` (indices `0, 1, 2`). The trace form pairs `H` with itself with weight `2` and
swaps `E` and `F` with weight `1`. The graviton premise then holds with `d = 3`,
and the graviton is nonzero whenever `2` and `3` are units of `K`. This is a
model of the premise, not a derivation of it: it does not say the corpus object
is `End V`. -/
theorem bidoublet_graviton_ne_zero [Nontrivial K] (half third : K) (h2 : 2 * half = 1)
    (h3 : third * 3 = 1) :
    ∃ D : SymmetricResidualDuality (K := K) (U K) (Y K (Fin 3)), D.graviton ≠ 0 := by
  have hτ : Function.Involutive (Equiv.swap (1 : Fin 3) 2) :=
    fun x => Equiv.swap_apply_self _ _ _
  have hwInv : ∀ i, (![half, 1, 1] : Fin 3 → K) i * (![2, 1, 1] : Fin 3 → K) i = 1 := by
    intro i; fin_cases i <;> simp [mul_comm half, h2]
  have hw : ∀ i, (![2, 1, 1] : Fin 3 → K) (Equiv.swap (1 : Fin 3) 2 i) =
      (![2, 1, 1] : Fin 3 → K) i := by
    intro i; fin_cases i <;> rfl
  have hd : third * (Fintype.card (Fin 3) : K) = 1 := by
    rw [Fintype.card_fin]; exact_mod_cast h3
  exact ⟨duality half h2 _ hτ _ _ hwInv hw third hd,
    graviton_ne_zero half h2 _ hτ _ _ hwInv hw third hd (i := 0) (j := 1) (by decide)⟩

end QOU.Gravity.InvolutionModel
