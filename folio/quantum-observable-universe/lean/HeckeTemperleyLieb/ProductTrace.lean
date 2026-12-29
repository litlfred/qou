import HeckeTemperleyLieb.SeminormalHeckeRep
import Mathlib.LinearAlgebra.Trace

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Traces of products of distinct generators in the seminormal form, ring-first

Over any commutative ring `R` and any seminormal data `D`, Hoefsmit's operator `σ_i`
(`SeminormalGeneral.genLin`) sends the basis vector of a standard tableau `T` to
`a(ρ_T) v_T + c(ρ_T) v_{s_i T}`. In a product of pairwise distinct generators a diagonal
entry collects only the paths that never swap: any nonempty product of distinct adjacent
transpositions moves some entry, and a standard tableau is injective. Hence

  `tr(σ_i σ_k)     = Σ_T a(ρ_T(i)) a(ρ_T(k))`              (`i ≠ k`),
  `tr(σ_i σ_j σ_k) = Σ_T a(ρ_T(i)) a(ρ_T(j)) a(ρ_T(k))`    (`i, j, k` distinct),

with `ρ_T(i)` the axial distance of the entries `i, i + 1` of `T`.

Base ring: generic `[CommRing R]`. No division, no matrix statement.

-- Ref: [hoefsmit1974] Hoefsmit, PhD thesis (UBC 1974), the seminormal form.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.ProductTrace

open QOU.BraidKnot.SeminormalGeneral

variable {μ : YoungDiagram} {m : ℕ}

/-- The transposition of the entries `i, i + 1`. -/
abbrev sw (i : Fin m) : Equiv.Perm (Fin (m + 1)) := Equiv.swap i.castSucc i.succ

/-- The axial distance of the entries `i, i + 1`. -/
abbrev ax (p : Filling μ (m + 1)) (i : Fin m) : ℤ := rho p i.castSucc i.succ

/-- A swap of two distinct entries changes an injective filling. -/
theorem comp_swap_ne (T : SYT μ (m + 1)) (i : Fin m) : T.1 ∘ sw i ≠ T.1 := by
  intro h
  have h1 := congrFun h i.castSucc
  simp only [Function.comp_apply, Equiv.swap_apply_left] at h1
  have := T.2.injective h1
  exact absurd (congrArg Fin.val this) (by simp)

/-- Two distinct adjacent transpositions never compose to the identity. -/
theorem sw_sw_ne {i k : Fin m} (hik : i ≠ k) : ∃ x, sw i (sw k x) ≠ x := by
  have hv : (i : ℕ) ≠ k := fun h => hik (Fin.ext h)
  rcases Nat.lt_or_gt_of_ne hv with h | h
  · refine ⟨i.castSucc, ?_⟩
    have e : sw k i.castSucc = i.castSucc :=
      Equiv.swap_apply_of_ne_of_ne (by rw [Ne, Fin.ext_iff]; simp; omega)
        (by rw [Ne, Fin.ext_iff]; simp; omega)
    rw [e, Equiv.swap_apply_left]
    rw [Ne, Fin.ext_iff]; simp
  · refine ⟨i.succ, ?_⟩
    have e : sw k i.succ = i.succ :=
      Equiv.swap_apply_of_ne_of_ne (by rw [Ne, Fin.ext_iff]; simp; omega)
        (by rw [Ne, Fin.ext_iff]; simp; omega)
    rw [e, Equiv.swap_apply_right]
    rw [Ne, Fin.ext_iff]; simp

theorem comp_sw_sw_ne (T : SYT μ (m + 1)) {i k : Fin m} (hik : i ≠ k) :
    T.1 ∘ sw i ∘ sw k ≠ T.1 := by
  intro h
  obtain ⟨x, hx⟩ := sw_sw_ne hik
  exact hx (T.2.injective (congrFun h x))

/-- An odd product of three transpositions is never the identity. -/
theorem comp_sw_sw_sw_ne (T : SYT μ (m + 1)) (i j k : Fin m) :
    T.1 ∘ sw i ∘ sw j ∘ sw k ≠ T.1 := by
  intro h
  have hid : sw i * sw j * sw k = 1 := by
    ext x
    have := T.2.injective (congrFun h x)
    simpa [Equiv.Perm.mul_apply] using congrArg Fin.val this
  have hs := congrArg Equiv.Perm.sign hid
  simp only [Equiv.Perm.sign_mul, Equiv.Perm.sign_one] at hs
  rw [Equiv.Perm.sign_swap (Fin.castSucc_lt_succ (i := _)).ne, Equiv.Perm.sign_swap
    (Fin.castSucc_lt_succ (i := _)).ne, Equiv.Perm.sign_swap (Fin.castSucc_lt_succ (i := _)).ne] at hs
  exact absurd hs (by decide)

variable {R : Type*} [CommRing R] (D : SeminormalData R)

/-- The operator `σ_i`. -/
abbrev G (i : Fin m) : Module.End R (SYT μ (m + 1) → R) := genLin D μ m i

/-- `σ_i` read at `S`. -/
theorem G_apply (i : Fin m) (f : SYT μ (m + 1) → R) (S : SYT μ (m + 1)) :
    G (μ := μ) D i f S = D.a (ax S.1 i) * f S +
      (if h : IsStd μ (m + 1) (S.1 ∘ sw i) then D.c (-ax S.1 i) * f ⟨_, h⟩ else 0) := rfl

/-- `σ_k v_T` read at `S`: zero unless `S = T` or `S = s_k T`. -/
theorem G_single_apply (k : Fin m) (T S : SYT μ (m + 1)) :
    G (μ := μ) D k (Pi.single T 1) S =
      (if S = T then D.a (ax S.1 k) else 0) +
      (if h : IsStd μ (m + 1) (S.1 ∘ sw k) then
        (if (⟨_, h⟩ : SYT μ (m + 1)) = T then D.c (-ax S.1 k) else 0) else 0) := by
  rw [G_apply]
  congr 1
  · by_cases hST : S = T
    · subst hST; simp
    · simp [hST]
  · split_ifs with h1 h2
    · subst h2; simp
    · simp [h2]
    · rfl

theorem trace_eq_sum (f : Module.End R (SYT μ (m + 1) → R)) :
    LinearMap.trace R _ f = ∑ T : SYT μ (m + 1), f (Pi.single T 1) T := by
  rw [LinearMap.trace_eq_matrix_trace R (Pi.basisFun R (SYT μ (m + 1)))]
  refine Finset.sum_congr rfl fun T _ => ?_
  show LinearMap.toMatrix _ _ _ T T = _
  rw [LinearMap.toMatrix_apply, Pi.basisFun_apply, Pi.basisFun_repr]

theorem syt_ne_of_comp (T : SYT μ (m + 1)) {p : Filling μ (m + 1)} (hp : IsStd μ (m + 1) p)
    (hne : p ≠ T.1) : (⟨p, hp⟩ : SYT μ (m + 1)) ≠ T :=
  fun h => hne (congrArg Subtype.val h)

/-- `σ_k v_T` vanishes at `S` when neither `S` nor `s_k S` is `T`. -/
theorem G_single_zero (k : Fin m) (T S : SYT μ (m + 1)) (hS : S ≠ T)
    (hs : ∀ h : IsStd μ (m + 1) (S.1 ∘ sw k), (⟨_, h⟩ : SYT μ (m + 1)) ≠ T) :
    G (μ := μ) D k (Pi.single T 1) S = 0 := by
  rw [G_single_apply, if_neg hS]
  split_ifs with h1 h2
  · exact absurd h2 (hs h1)
  · ring
  · ring

/-- The diagonal entry of `σ_k` at `T` is `a(ρ_T(k))`. -/
theorem G_single_self (k : Fin m) (T : SYT μ (m + 1)) :
    G (μ := μ) D k (Pi.single T 1) T = D.a (ax T.1 k) := by
  rw [G_single_apply, if_pos rfl]
  split_ifs with h1 h2
  · exact absurd h2 (syt_ne_of_comp T h1 (comp_swap_ne T k))
  · ring
  · ring

/-- **`tr(σ_i σ_k) = Σ_T a(ρ_T(i)) a(ρ_T(k))`** for `i ≠ k`. -/
theorem trace_pair {i k : Fin m} (hik : i ≠ k) :
    LinearMap.trace R _ (G (μ := μ) D i * G D k) =
      ∑ T : SYT μ (m + 1), D.a (ax T.1 i) * D.a (ax T.1 k) := by
  rw [trace_eq_sum]
  refine Finset.sum_congr rfl fun T _ => ?_
  rw [Module.End.mul_apply, G_apply, G_single_self]
  split_ifs with h1
  · rw [G_single_apply, if_neg (syt_ne_of_comp T h1 (comp_swap_ne T i))]
    split_ifs with h2 h3
    · exact absurd h3 (syt_ne_of_comp T h2 (by
        simpa [Function.comp_assoc] using comp_sw_sw_ne T hik))
    · ring
    · ring
  · ring

/-- **`tr(σ_i σ_j σ_k) = Σ_T a(ρ_T(i)) a(ρ_T(j)) a(ρ_T(k))`** for distinct `i, j, k`. -/
theorem trace_triple {i j k : Fin m} (hij : i ≠ j) (hjk : j ≠ k) (hik : i ≠ k) :
    LinearMap.trace R _ (G (μ := μ) D i * G D j * G D k) =
      ∑ T : SYT μ (m + 1), D.a (ax T.1 i) * D.a (ax T.1 j) * D.a (ax T.1 k) := by
  rw [trace_eq_sum]
  refine Finset.sum_congr rfl fun T _ => ?_
  -- the vector `σ_j σ_k v_T` read at `T` and at `s_i T`
  have hT : (G (μ := μ) D j (G D k (Pi.single T 1))) T = D.a (ax T.1 j) * D.a (ax T.1 k) := by
    rw [G_apply, G_single_self]
    split_ifs with h1
    · rw [G_single_apply, if_neg (syt_ne_of_comp T h1 (comp_swap_ne T j))]
      split_ifs with h2 h3
      · exact absurd h3 (syt_ne_of_comp T h2 (by
          simpa [Function.comp_assoc] using comp_sw_sw_ne T hjk))
      · ring
      · ring
    · ring
  have hS : ∀ h : IsStd μ (m + 1) (T.1 ∘ sw i),
      (G (μ := μ) D j (G D k (Pi.single T 1))) ⟨_, h⟩ = 0 := by
    intro h
    rw [G_apply, G_single_zero D k T _ (syt_ne_of_comp T h (comp_swap_ne T i))
      (fun h2 => syt_ne_of_comp T h2 (by
        simpa [Function.comp_assoc] using comp_sw_sw_ne T hik))]
    split_ifs with h4
    · rw [G_single_zero D k T _ (syt_ne_of_comp T h4 (by
          simpa [Function.comp_assoc] using comp_sw_sw_ne T hij))
        (fun h6 => syt_ne_of_comp T h6 (by
          simpa [Function.comp_assoc] using comp_sw_sw_sw_ne T i j k))]
      ring
    · ring
  rw [Module.End.mul_apply, Module.End.mul_apply, G_apply, hT]
  split_ifs with h1
  · rw [hS h1]; ring
  · ring

end QOU.SchurWeyl.ProductTrace
