/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.KLR.Parabolic
import MathlibExt.KLR.Shuffle
import Mathlib.LinearAlgebra.TensorProduct.Basis

/-!
# The larger algebra is free over the pair of smaller ones

Let `S₁`, `S₂`, `S` be sets of words of length `m`, `n` and `m + n`, closed under permutation of
the letters, such that `S` contains the concatenations `u v` of `u ∈ S₁` and `v ∈ S₂`. Diagrams
side by side give the homomorphism `pairHom` from `R(S₁) ⊗ R(S₂)` to the corner `ε R(S) ε`, where
`ε = ∑ e (u v)`. We prove that `R(S) ε` is a free right module over `R(S₁) ⊗ R(S₂)`, with one basis
element `ψ_{ρ d}` for each shuffle `d`: the map `(x_d) ↦ ∑ d, ψ_{ρ d} * x_d` is injective
(`shuffleMap_injective`) and its image is `R(S) ε` (`exists_shuffleMap`).

-- Ref: [khovanovlauda2009] M. Khovanov, A. D. Lauda, A diagrammatic approach to categorification
--   of quantum groups I, Represent. Theory 13 (2009) 309–347, Proposition 2.16.
-/

namespace MathlibExt.KLR

open Equiv TensorProduct

variable {k : Type*} [CommRing k] {I : Type*} [DecidableEq I] {m n : ℕ}
variable {Q : I → I → (ℕ × ℕ →₀ k)}
variable {S₁ : Finset (Fin m → I)} {S₂ : Finset (Fin n → I)} {S : Finset (Fin (m + n) → I)}

/-- The concatenations of the words of two sets. -/
def concat (S₁ : Finset (Fin m → I)) (S₂ : Finset (Fin n → I)) : Finset (Fin (m + n) → I) :=
  (S₁ ×ˢ S₂).image fun p => Fin.append p.1 p.2

theorem mem_concat {w : Fin (m + n) → I} :
    w ∈ concat S₁ S₂ ↔ ∃ u ∈ S₁, ∃ v ∈ S₂, Fin.append u v = w := by
  simp [concat, and_assoc]

omit [DecidableEq I] in
theorem win_append_left (u : Fin m → I) (v : Fin n → I) :
    win 0 m (by omega) (Fin.append u v) = u := by
  funext i
  have h : (⟨0 + i, by omega⟩ : Fin (m + n)) = Fin.castAdd n i := Fin.ext (Nat.zero_add _)
  rw [win, h, Fin.append_left]

omit [DecidableEq I] in
theorem win_append_right (u : Fin m → I) (v : Fin n → I) :
    win m n le_rfl (Fin.append u v) = v := by
  funext i
  exact Fin.append_right u v i

omit [DecidableEq I] in
theorem append_win (w : Fin (m + n) → I) :
    Fin.append (win 0 m (by omega) w) (win m n le_rfl w) = w := by
  funext i
  induction i using Fin.addCases with
  | left i => rw [Fin.append_left]; exact congrArg w (Fin.ext (Nat.zero_add _))
  | right i => rw [Fin.append_right]; rfl

theorem mem_concat_iff {w : Fin (m + n) → I} : w ∈ concat S₁ S₂ ↔
    win 0 m (by omega) w ∈ S₁ ∧ win m n le_rfl w ∈ S₂ := by
  rw [mem_concat]
  constructor
  · rintro ⟨u, hu, v, hv, rfl⟩
    rw [win_append_left, win_append_right]; exact ⟨hu, hv⟩
  · rintro ⟨h1, h2⟩
    exact ⟨_, h1, _, h2, append_win w⟩

omit [DecidableEq I] in
/-- A swap outside a window does not change the word in the window. -/
theorem win_swapAt_of_disjoint {N c l r : ℕ} (hc : c + l ≤ N) (hr : r + 1 < N)
    (h : r + 1 < c ∨ c + l ≤ r) (w : Fin N → I) :
    win c l hc (swapAt r hr w) = win c l hc w := by
  funext i
  simp only [win, swapAt, Function.comp_apply]
  rw [swap_apply_of_ne_of_ne] <;> simp only [ne_eq, Fin.ext_iff] <;> omega

theorem swapAt_mem_left (h₁ : PermClosed S₁) (r : ℕ) (hr : r + 1 < m) :
    ∀ w ∈ concat S₁ S₂, swapAt (0 + r) (show 0 + r + 1 < m + n by omega) w ∈ concat S₁ S₂ := by
  intro w hw
  rw [mem_concat_iff] at hw ⊢
  rw [win_swapAt (c := 0) (by omega) hr, win_swapAt_of_disjoint _ _ (by omega), swapAt_eq]
  exact ⟨h₁ _ _ hw.1, hw.2⟩

theorem swapAt_mem_right (h₂ : PermClosed S₂) (r : ℕ) (hr : r + 1 < n) :
    ∀ w ∈ concat S₁ S₂, swapAt (m + r) (show m + r + 1 < m + n by omega) w ∈ concat S₁ S₂ := by
  intro w hw
  rw [mem_concat_iff] at hw ⊢
  rw [win_swapAt (c := m) le_rfl hr, win_swapAt_of_disjoint _ _ (by omega), swapAt_eq]
  exact ⟨hw.1, h₂ _ _ hw.2⟩

section Pair

variable {A : Type*} [Ring A] [Algebra k A] {e : (Fin (m + n) → I) → A} {y ψ : ℕ → A}
variable (h : Relations Q S e y ψ) (h₁ : PermClosed S₁) (h₂ : PermClosed S₂)

/-- The diagrams on the first `m` strands. -/
noncomputable def leftHom : KLRAlgebra Q S₁ →ₐ[k] Corner k (idem_of_sum h (concat S₁ S₂)) :=
  windowHom h (c := 0) (by omega) (swapAt_mem_left h₁) fun _ hw => (mem_concat_iff.1 hw).1

/-- The diagrams on the last `n` strands. -/
noncomputable def rightHom : KLRAlgebra Q S₂ →ₐ[k] Corner k (idem_of_sum h (concat S₁ S₂)) :=
  windowHom h (c := m) le_rfl (swapAt_mem_right h₂) fun _ hw => (mem_concat_iff.1 hw).2

/-- An element that commutes with the images of the generators commutes with the image. -/
theorem commute_of_generators {l : ℕ} {S' : Finset (Fin l → I)} {B : Type*} [Ring B] [Algebra k B]
    (φ : KLRAlgebra Q S' →ₐ[k] B) {b : B} (he : ∀ w, Commute (φ (KLRAlgebra.e Q S' w)) b)
    (hy : ∀ r, r < l → Commute (φ (KLRAlgebra.y Q S' r)) b)
    (hψ : ∀ r, r + 1 < l → Commute (φ (KLRAlgebra.ψ Q S' r)) b) (x : KLRAlgebra Q S') :
    Commute (φ x) b := by
  have hx : x ∈ Algebra.adjoin k (Set.range (KLRAlgebra.e Q S') ∪
      {a | ∃ r < l, a = KLRAlgebra.y Q S' r} ∪ {a | ∃ r, r + 1 < l ∧ a = KLRAlgebra.ψ Q S' r}) := by
    rw [KLRAlgebra.adjoin_eq_top]; trivial
  induction hx using Algebra.adjoin_induction with
  | mem a ha =>
    rcases ha with (⟨w, rfl⟩ | ⟨r, hr, rfl⟩) | ⟨r, hr, rfl⟩
    · exact he w
    · exact hy r hr
    · exact hψ r hr
  | algebraMap c => rw [AlgHom.commutes]; exact Algebra.commute_algebraMap_left c b
  | add a a' _ _ ha ha' => rw [map_add]; exact ha.add_left ha'
  | mul a a' _ _ ha ha' => rw [map_mul]; exact ha.mul_left ha'

theorem toCorner_commute {ε : A} (hε : ε * ε = ε) {x z : Subalgebra.centralizer k {ε}}
    (hxz : (x : A) * z = z * x) : Commute (toCorner hε x) (toCorner hε z) := by
  rw [commute_iff_eq, ← map_mul, ← map_mul]
  exact congrArg _ (Subtype.ext hxz)

/-- **Diagrams on the two sides commute.** -/
theorem left_right_commute (a : KLRAlgebra Q S₁) (b : KLRAlgebra Q S₂) :
    Commute (leftHom (S₂ := S₂) h h₁ a) (rightHom (S₁ := S₁) h h₂ b) := by
  refine commute_of_generators _ (fun u => ?_) (fun r hr => ?_) (fun r hr => ?_) a
  · rw [leftHom, windowHom, KLRAlgebra.lift_e]
    refine (commute_of_generators _ (fun v => ?_) (fun s hs => ?_) (fun s hs => ?_) b).symm
    · rw [rightHom, windowHom, KLRAlgebra.lift_e]
      refine toCorner_commute _ ?_
      change (∑ _ ∈ _, _) * (∑ _ ∈ _, _) = (∑ _ ∈ _, _) * (∑ _ ∈ _, _)
      rw [sum_e_mul_sum_e h, sum_e_mul_sum_e h]
      refine Finset.sum_congr ?_ fun _ _ => rfl
      ext w; simp only [Finset.mem_filter]; tauto
    · rw [rightHom, windowHom, KLRAlgebra.lift_y _ hs, cY, dif_pos hs]
      exact toCorner_commute _ (y_mul_sum_e h (by omega) _)
    · rw [rightHom, windowHom, KLRAlgebra.lift_ψ _ hs, cΨ, dif_pos hs]
      refine toCorner_commute _ (ψ_mul_sum_e h (by omega) ?_ ?_) <;>
      · intro w hw
        rw [Finset.mem_filter] at hw ⊢
        exact ⟨swapAt_mem_right h₂ s hs w hw.1, by
          rw [win_swapAt_of_disjoint _ _ (by omega), hw.2]⟩
  · rw [leftHom, windowHom, KLRAlgebra.lift_y _ hr, cY, dif_pos hr]
    refine (commute_of_generators _ (fun v => ?_) (fun s hs => ?_) (fun s hs => ?_) b).symm
    · rw [rightHom, windowHom, KLRAlgebra.lift_e]
      exact toCorner_commute _ (y_mul_sum_e h (by omega) _).symm
    · rw [rightHom, windowHom, KLRAlgebra.lift_y _ hs, cY, dif_pos hs]
      exact toCorner_commute _ (h.y_comm _ _ (by omega) (by omega))
    · rw [rightHom, windowHom, KLRAlgebra.lift_ψ _ hs, cΨ, dif_pos hs]
      exact toCorner_commute _ (h.ψ_y_far _ _ (by omega) (by omega) (by omega) (by omega))
  · rw [leftHom, windowHom, KLRAlgebra.lift_ψ _ hr, cΨ, dif_pos hr]
    refine (commute_of_generators _ (fun v => ?_) (fun s hs => ?_) (fun s hs => ?_) b).symm
    · rw [rightHom, windowHom, KLRAlgebra.lift_e]
      refine toCorner_commute _ (ψ_mul_sum_e h (by omega) ?_ ?_).symm <;>
      · intro w hw
        rw [Finset.mem_filter] at hw ⊢
        exact ⟨swapAt_mem_left h₁ r hr w hw.1, by
          rw [win_swapAt_of_disjoint _ _ (by omega), hw.2]⟩
    · rw [rightHom, windowHom, KLRAlgebra.lift_y _ hs, cY, dif_pos hs]
      exact toCorner_commute _ (h.ψ_y_far _ _ (by omega) (by omega) (by omega) (by omega)).symm
    · rw [rightHom, windowHom, KLRAlgebra.lift_ψ _ hs, cΨ, dif_pos hs]
      exact toCorner_commute _ (h.ψ_ψ_far _ _ (by omega) (by omega)).symm

/-- **Diagrams side by side**: the homomorphism from `R(S₁) ⊗ R(S₂)` to the corner. -/
noncomputable def pairHom :
    KLRAlgebra Q S₁ ⊗[k] KLRAlgebra Q S₂ →ₐ[k] Corner k (idem_of_sum h (concat S₁ S₂)) :=
  Algebra.TensorProduct.lift (leftHom h h₁) (rightHom h h₂) (left_right_commute h h₁ h₂)

theorem pairHom_tmul (a : KLRAlgebra Q S₁) (b : KLRAlgebra Q S₂) :
    pairHom h h₁ h₂ (a ⊗ₜ b) = leftHom h h₁ a * rightHom h h₂ b :=
  Algebra.TensorProduct.lift_tmul _ _ _ a b

/-! ## The image of a basis element -/

/-- Multiplying the corner by the image of an element that commutes with `ε`. -/
theorem val_toCorner_mul {ε : A} (hε : ε * ε = ε) (x : Subalgebra.centralizer k {ε})
    (z : Corner k hε) : Corner.val hε (toCorner hε x * z) = x * Corner.val hε z := by
  rw [Corner.val_mul, val_toCorner, (Subalgebra.mem_centralizer_iff k).1 x.2 ε rfl, mul_assoc]
  exact congrArg _ z.2.1

theorem val_left_word {L : List ℕ} (hL : ∀ r ∈ L, r + 1 < m)
    (z : Corner k (idem_of_sum h (concat S₁ S₂))) :
    Corner.val _ (leftHom h h₁ (L.map (KLRAlgebra.ψ Q S₁)).prod * z) =
      (L.map ψ).prod * Corner.val _ z := by
  induction L with
  | nil => simp
  | cons r L ih =>
    have hr := hL r (List.mem_cons_self ..)
    rw [List.map_cons, List.prod_cons, map_mul (leftHom h h₁), mul_assoc, List.map_cons, List.prod_cons,
      mul_assoc, ← ih fun s hs => hL s (List.mem_cons_of_mem _ hs)]
    conv_lhs => rw [leftHom, windowHom, KLRAlgebra.lift_ψ _ hr, cΨ, dif_pos hr]
    rw [val_toCorner_mul]
    change ψ (0 + r) * _ = _
    rw [Nat.zero_add]; rfl

theorem val_right_word {L : List ℕ} (hL : ∀ r ∈ L, r + 1 < n)
    (z : Corner k (idem_of_sum h (concat S₁ S₂))) :
    Corner.val _ (rightHom h h₂ (L.map (KLRAlgebra.ψ Q S₂)).prod * z) =
      ((L.map (m + ·)).map ψ).prod * Corner.val _ z := by
  induction L with
  | nil => simp
  | cons r L ih =>
    have hr := hL r (List.mem_cons_self ..)
    rw [List.map_cons, List.prod_cons, map_mul (rightHom h h₂), mul_assoc, List.map_cons,
      List.map_cons, List.prod_cons, mul_assoc, ← ih fun s hs => hL s (List.mem_cons_of_mem _ hs)]
    conv_lhs => rw [rightHom, windowHom, KLRAlgebra.lift_ψ _ hr, cΨ, dif_pos hr]
    rw [val_toCorner_mul]
    rfl

theorem val_left_poly (f : MvPolynomial (Fin m) k)
    (z : Corner k (idem_of_sum h (concat S₁ S₂))) :
    Corner.val _ (leftHom h h₁ (poly (KLRAlgebra.relations Q S₁) f) * z) =
      poly h (MvPolynomial.rename (Fin.castAdd n) f) * Corner.val _ z := by
  induction f using MvPolynomial.induction_on generalizing z with
  | C a =>
    rw [MvPolynomial.rename_C, ← MvPolynomial.algebraMap_eq, ← MvPolynomial.algebraMap_eq,
      AlgHom.commutes, AlgHom.commutes, AlgHom.commutes, ← Algebra.smul_def, ← Algebra.smul_def,
      map_smul]
  | add f g hf hg => simp only [map_add, add_mul, hf, hg]
  | mul_X f r hf =>
    rw [map_mul (poly _), map_mul (leftHom h h₁), mul_assoc, hf, map_mul (MvPolynomial.rename _),
      map_mul (poly _), mul_assoc, poly_X, MvPolynomial.rename_X, poly_X]
    conv_lhs => rw [leftHom, windowHom, KLRAlgebra.lift_y _ r.2, cY, dif_pos r.2]
    rw [val_toCorner_mul]
    change _ * (y (0 + r) * _) = _
    rw [Nat.zero_add]; rfl

theorem val_right_poly (f : MvPolynomial (Fin n) k)
    (z : Corner k (idem_of_sum h (concat S₁ S₂))) :
    Corner.val _ (rightHom h h₂ (poly (KLRAlgebra.relations Q S₂) f) * z) =
      poly h (MvPolynomial.rename (Fin.natAdd m) f) * Corner.val _ z := by
  induction f using MvPolynomial.induction_on generalizing z with
  | C a =>
    rw [MvPolynomial.rename_C, ← MvPolynomial.algebraMap_eq, ← MvPolynomial.algebraMap_eq,
      AlgHom.commutes, AlgHom.commutes, AlgHom.commutes, ← Algebra.smul_def, ← Algebra.smul_def,
      map_smul]
  | add f g hf hg => simp only [map_add, add_mul, hf, hg]
  | mul_X f r hf =>
    rw [map_mul (poly _), map_mul (rightHom h h₂), mul_assoc, hf, map_mul (MvPolynomial.rename _),
      map_mul (poly _), mul_assoc, poly_X, MvPolynomial.rename_X, poly_X]
    conv_lhs => rw [rightHom, windowHom, KLRAlgebra.lift_y _ r.2, cY, dif_pos r.2]
    rw [val_toCorner_mul]
    rfl

/-- The product of the idempotents of the two windows is the idempotent of the concatenation. -/
theorem val_e_e {u : Fin m → I} (hu : u ∈ S₁) {v : Fin n → I} (hv : v ∈ S₂) :
    Corner.val _ (leftHom (S₂ := S₂) h h₁ (KLRAlgebra.e Q S₁ u) *
      rightHom (S₁ := S₁) h h₂ (KLRAlgebra.e Q S₂ v)) = e (Fin.append u v) := by
  rw [leftHom, rightHom, windowHom, windowHom, KLRAlgebra.lift_e, KLRAlgebra.lift_e, cE,
    val_toCorner_mul, cE, val_toCorner]
  change (∑ _ ∈ _, _) * ((∑ _ ∈ _, _) * (∑ _ ∈ _, _)) = _
  rw [sum_e_mul_sum_e h, sum_e_mul_sum_e h, Finset.sum_eq_single_of_mem (Fin.append u v)]
  · simp only [Finset.mem_filter]
    exact ⟨⟨⟨mem_concat.2 ⟨u, hu, v, hv, rfl⟩, win_append_right u v⟩,
      mem_concat.2 ⟨u, hu, v, hv, rfl⟩⟩, mem_concat.2 ⟨u, hu, v, hv, rfl⟩, win_append_left u v⟩
  · intro w hw hne
    simp only [Finset.mem_filter] at hw
    exact absurd (by rw [← append_win w, hw.1.1.2, hw.2.2]) hne

/-- `(x_d) ↦ ∑ d, ψ_{ρ d} * x_d`, the sum over the shuffles. -/
noncomputable def shuffleMap (ρ₀ : Shuffles m n → List ℕ) :
    (Shuffles m n → KLRAlgebra Q S₁ ⊗[k] KLRAlgebra Q S₂) →ₗ[k] A :=
  ∑ d, (LinearMap.mulLeft k ((ρ₀ d).map ψ).prod) ∘ₗ Corner.val _ ∘ₗ
    (pairHom h h₁ h₂).toLinearMap ∘ₗ LinearMap.proj d

theorem shuffleMap_apply (ρ₀ : Shuffles m n → List ℕ)
    (x : Shuffles m n → KLRAlgebra Q S₁ ⊗[k] KLRAlgebra Q S₂) : shuffleMap h h₁ h₂ ρ₀ x =
      ∑ d, ((ρ₀ d).map ψ).prod * Corner.val _ (pairHom h h₁ h₂ (x d)) := by
  simp [shuffleMap]

theorem shuffleMap_single (ρ₀ : Shuffles m n → List ℕ) (d : Shuffles m n)
    (x : KLRAlgebra Q S₁ ⊗[k] KLRAlgebra Q S₂) : shuffleMap h h₁ h₂ ρ₀ (Pi.single d x) =
      ((ρ₀ d).map ψ).prod * Corner.val _ (pairHom h h₁ h₂ x) := by
  rw [shuffleMap_apply, Finset.sum_eq_single d]
  · rw [Pi.single_eq_same]
  · intro u _ hu; rw [Pi.single_eq_of_ne hu, map_zero, map_zero, mul_zero]
  · intro hv; exact absurd (Finset.mem_univ _) hv

/-- The map is linear for the right action of the pair of smaller algebras. -/
theorem shuffleMap_mul (ρ₀ : Shuffles m n → List ℕ)
    (x : Shuffles m n → KLRAlgebra Q S₁ ⊗[k] KLRAlgebra Q S₂)
    (c : KLRAlgebra Q S₁ ⊗[k] KLRAlgebra Q S₂) : shuffleMap h h₁ h₂ ρ₀ (fun d => x d * c) =
      shuffleMap h h₁ h₂ ρ₀ x * Corner.val _ (pairHom h h₁ h₂ c) := by
  rw [shuffleMap_apply, shuffleMap_apply, Finset.sum_mul]
  exact Finset.sum_congr rfl fun d _ => by rw [map_mul, Corner.val_mul, mul_assoc]

theorem shuffleMap_mul_idem (ρ₀ : Shuffles m n → List ℕ)
    (x : Shuffles m n → KLRAlgebra Q S₁ ⊗[k] KLRAlgebra Q S₂) :
    shuffleMap h h₁ h₂ ρ₀ x * (∑ w ∈ concat S₁ S₂, e w) = shuffleMap h h₁ h₂ ρ₀ x := by
  have h3 := shuffleMap_mul h h₁ h₂ ρ₀ x 1
  rw [map_one, Corner.val_one] at h3
  rw [← h3]; simp only [mul_one]

/-- The value on a product of basis elements. -/
theorem val_pairHom_basis {L₁ L₂ : List ℕ} (hL₁ : ∀ r ∈ L₁, r + 1 < m)
    (hL₂ : ∀ r ∈ L₂, r + 1 < n) (f : MvPolynomial (Fin m) k) (g : MvPolynomial (Fin n) k)
    {u : Fin m → I} (hu : u ∈ S₁) {v : Fin n → I} (hv : v ∈ S₂) :
    Corner.val _ (pairHom h h₁ h₂
      (((L₁.map (KLRAlgebra.ψ Q S₁)).prod *
        (poly (KLRAlgebra.relations Q S₁) f * KLRAlgebra.e Q S₁ u)) ⊗ₜ
      ((L₂.map (KLRAlgebra.ψ Q S₂)).prod *
        (poly (KLRAlgebra.relations Q S₂) g * KLRAlgebra.e Q S₂ v)))) =
      ((L₁ ++ L₂.map (m + ·)).map ψ).prod *
        (poly h (MvPolynomial.rename (Fin.castAdd n) f * MvPolynomial.rename (Fin.natAdd m) g) *
          e (Fin.append u v)) := by
  rw [pairHom_tmul, map_mul (leftHom h h₁), map_mul (rightHom h h₂), mul_assoc,
    ← mul_assoc (leftHom h h₁ _) (rightHom h h₂ _), (left_right_commute h h₁ h₂ _ _).eq, mul_assoc,
    val_left_word h h₁ hL₁, val_right_word h h₂ hL₂, map_mul (leftHom h h₁),
    map_mul (rightHom h h₂), mul_assoc, ← mul_assoc (leftHom h h₁ _) (rightHom h h₂ _),
    (left_right_commute h h₁ h₂ _ _).eq, mul_assoc, val_left_poly, val_right_poly,
    val_e_e h h₁ h₂ hu hv, List.map_append, List.prod_append, map_mul (poly h)]
  simp only [mul_assoc]

end Pair

/-! ## The algebra is free over the pair -/

section Free

variable (hQ0 : ∀ i, Q i i = 0) (hQ : ∀ i j, Q j i = flip (Q i j))
variable (h₁ : PermClosed S₁) (h₂ : PermClosed S₂) (hS : PermClosed S)
variable (hcat : concat S₁ S₂ ⊆ S)
variable {ρ₀ : Shuffles m n → List ℕ} (hρ₀ : ∀ d, IsRed (m + n) (ρ₀ d))
variable (hw₀ : ∀ d, wordPerm (m + n) (ρ₀ d) = d.1)

/-- The exponents of a monomial on `m + n` strands from those on the two sides. -/
noncomputable def joinExp (a : Fin m →₀ ℕ) (b : Fin n →₀ ℕ) : Fin (m + n) →₀ ℕ :=
  a.mapDomain (Fin.castAdd n) + b.mapDomain (Fin.natAdd m)

theorem joinExp_castAdd (a : Fin m →₀ ℕ) (b : Fin n →₀ ℕ) (i : Fin m) :
    joinExp a b (Fin.castAdd n i) = a i := by
  rw [joinExp, Finsupp.add_apply, Finsupp.mapDomain_apply_of_injective (Fin.castAdd_injective m n),
    Finsupp.mapDomain_notin_range, add_zero]
  rintro ⟨j, hj⟩
  have := congrArg Fin.val hj
  simp at this; omega

theorem joinExp_natAdd (a : Fin m →₀ ℕ) (b : Fin n →₀ ℕ) (i : Fin n) :
    joinExp a b (Fin.natAdd m i) = b i := by
  rw [joinExp, Finsupp.add_apply, Finsupp.mapDomain_apply_of_injective (Fin.natAdd_injective n m),
    Finsupp.mapDomain_notin_range, zero_add]
  rintro ⟨j, hj⟩
  have := congrArg Fin.val hj
  simp at this; omega

theorem exists_joinExp (c : Fin (m + n) →₀ ℕ) : ∃ a b, joinExp a b = c := by
  refine ⟨Finsupp.equivFunOnFinite.symm fun i => c (Fin.castAdd n i),
    Finsupp.equivFunOnFinite.symm fun i => c (Fin.natAdd m i), ?_⟩
  ext i
  induction i using Fin.addCases with
  | left i => rw [joinExp_castAdd]; rfl
  | right i => rw [joinExp_natAdd]; rfl

/-- The labels of the basis elements on `l` strands. -/
abbrev Lab {l : ℕ} (S' : Finset (Fin l → I)) : Type _ := Σ _ : Perm (Fin l), Σ _ : S', Fin l →₀ ℕ

/-- The label on `m + n` strands from a shuffle and labels on the two sides. -/
noncomputable def joinLab (t : Σ _ : Shuffles m n, Lab S₁ × Lab S₂) : Lab S :=
  ⟨t.1.1 * blockPerm t.2.1.1 t.2.2.1,
    ⟨Fin.append t.2.1.2.1.1 t.2.2.2.1.1,
      hcat (mem_concat.2 ⟨_, t.2.1.2.1.2, _, t.2.2.2.1.2, rfl⟩)⟩,
    joinExp t.2.1.2.2 t.2.2.2.2⟩

theorem joinLab_injective : Function.Injective (joinLab (S₁ := S₁) (S₂ := S₂) hcat) := by
  rintro ⟨d, ⟨w₁, ⟨u, hu⟩, a⟩, ⟨w₂, ⟨v, hv⟩, b⟩⟩ ⟨d', ⟨w₁', ⟨u', hu'⟩, a'⟩, ⟨w₂', ⟨v', hv'⟩, b'⟩⟩ h
  simp only [joinLab, Sigma.mk.injEq, Subtype.mk.injEq, heq_eq_eq] at h
  obtain ⟨h1, h2, h3⟩ := h
  have h4 := shuffle_mul_injective (a₁ := (d, w₁, w₂)) (a₂ := (d', w₁', w₂')) h1
  have h5 : u = u' := by rw [← win_append_left u v, h2, win_append_left]
  have h6 : v = v' := by rw [← win_append_right u v, h2, win_append_right]
  have h7 : a = a' := by ext i; rw [← joinExp_castAdd a b, h3, joinExp_castAdd]
  have h8 : b = b' := by ext i; rw [← joinExp_natAdd a b, h3, joinExp_natAdd]
  simp only [Prod.mk.injEq] at h4
  obtain ⟨h4, h4', h4''⟩ := h4
  subst h4 h4' h4'' h5 h6 h7 h8
  rfl

theorem exists_joinLab (t : Lab S) (ht : t.2.1.1 ∈ concat S₁ S₂) :
    ∃ s, joinLab (S₁ := S₁) (S₂ := S₂) hcat s = t := by
  obtain ⟨σ, ⟨w, hw⟩, c⟩ := t
  obtain ⟨u, hu, v, hv, rfl⟩ := mem_concat.1 ht
  obtain ⟨⟨d, w₁, w₂⟩, rfl⟩ := shuffle_mul_surjective (m := m) (n := n) σ
  obtain ⟨a, b, rfl⟩ := exists_joinExp c
  exact ⟨⟨d, ⟨w₁, ⟨u, hu⟩, a⟩, ⟨w₂, ⟨v, hv⟩, b⟩⟩, rfl⟩

/-- A reduced word for each permutation of the `m + n` strands, from those of the shuffles and of
the permutations of the two sides. -/
noncomputable def joinWord (ρ₀ : Shuffles m n → List ℕ) (ρ₁ : Perm (Fin m) → List ℕ)
    (ρ₂ : Perm (Fin n) → List ℕ) (σ : Perm (Fin (m + n))) : List ℕ :=
  ρ₀ ((shuffleEquiv m n).symm σ).1 ++ (ρ₁ ((shuffleEquiv m n).symm σ).2.1 ++
    (ρ₂ ((shuffleEquiv m n).symm σ).2.2).map (m + ·))

theorem joinWord_mul (ρ₀ : Shuffles m n → List ℕ) (ρ₁ : Perm (Fin m) → List ℕ)
    (ρ₂ : Perm (Fin n) → List ℕ) (d : Shuffles m n) (w₁ : Perm (Fin m)) (w₂ : Perm (Fin n)) :
    joinWord ρ₀ ρ₁ ρ₂ (d.1 * blockPerm w₁ w₂) = ρ₀ d ++ (ρ₁ w₁ ++ (ρ₂ w₂).map (m + ·)) := by
  rw [joinWord, ← shuffleEquiv_apply, Equiv.symm_apply_apply]

include hQ0 hQ h₁ h₂ hS hcat hρ₀ hw₀ in
/-- The map carries a basis to a part of a basis. -/
theorem exists_basis_shuffleMap :
    ∃ (B : Module.Basis (Σ _ : Shuffles m n, Lab S₁ × Lab S₂) k
        (Shuffles m n → KLRAlgebra Q S₁ ⊗[k] KLRAlgebra Q S₂))
      (b : Module.Basis (Lab S) k (KLRAlgebra Q S)),
      (∀ t, shuffleMap (KLRAlgebra.relations Q S) h₁ h₂ ρ₀ (B t) = b (joinLab hcat t)) ∧
        ∀ t, b t * (∑ w ∈ concat S₁ S₂, KLRAlgebra.e Q S w) =
          if t.2.1.1 ∈ concat S₁ S₂ then b t else 0 := by
  choose ρ₁ hρ₁ hw₁ using exists_isRed (n := m)
  choose ρ₂ hρ₂ hw₂ using exists_isRed (n := n)
  have hj : ∀ σ, IsRed (m + n) (joinWord ρ₀ ρ₁ ρ₂ σ) ∧
      wordPerm (m + n) (joinWord ρ₀ ρ₁ ρ₂ σ) = σ := by
    intro σ
    obtain ⟨⟨d, w₁, w₂⟩, rfl⟩ := shuffle_mul_surjective (m := m) (n := n) σ
    change IsRed (m + n) (joinWord ρ₀ ρ₁ ρ₂ (d.1 * blockPerm w₁ w₂)) ∧
      wordPerm (m + n) (joinWord ρ₀ ρ₁ ρ₂ (d.1 * blockPerm w₁ w₂)) = d.1 * blockPerm w₁ w₂
    rw [joinWord_mul]
    have h3 := isRed_shuffle (hρ₀ d) (hw₀ d) (hρ₁ w₁) (hρ₂ w₂)
    rwa [hw₁, hw₂] at h3
  let b := klrBasis hQ0 hQ hS (fun σ => (hj σ).1) fun σ => (hj σ).2
  refine ⟨Pi.basis fun _ => (klrBasis hQ0 hQ h₁ hρ₁ hw₁).tensorProduct
    (klrBasis hQ0 hQ h₂ hρ₂ hw₂), b, ?_, ?_⟩
  · rintro ⟨d, ⟨w₁, ⟨u, hu⟩, a₁⟩, ⟨w₂, ⟨v, hv⟩, a₂⟩⟩
    rw [Pi.basis_apply, shuffleMap_single, Module.Basis.tensorProduct_apply, klrBasis_apply,
      klrBasis_apply, val_pairHom_basis _ _ _ (hρ₁ w₁).1 (hρ₂ w₂).1 _ _ hu hv, ← mul_assoc,
      ← List.prod_append, ← List.map_append, MvPolynomial.rename_monomial,
      MvPolynomial.rename_monomial, MvPolynomial.monomial_mul, one_mul]
    refine Eq.trans ?_ (klrBasis_apply hQ0 hQ hS _ _ _ _ _).symm
    change _ = ((joinWord ρ₀ ρ₁ ρ₂ (d.1 * blockPerm w₁ w₂)).map _).prod * _
    rw [joinWord_mul]
    rfl
  · rintro ⟨σ, v, a⟩
    have h3 : KLRAlgebra.e Q S v.1 * (∑ w ∈ concat S₁ S₂, KLRAlgebra.e Q S w) =
        if v.1 ∈ concat S₁ S₂ then KLRAlgebra.e Q S v.1 else 0 := by
      have h4 := sum_e_mul_sum_e (KLRAlgebra.relations Q S) {v.1} (concat S₁ S₂)
      rw [Finset.sum_singleton] at h4
      rw [h4]
      simp only [Finset.mem_singleton]
      rw [Finset.sum_filter, Finset.sum_ite_eq']
    change b ⟨σ, v, a⟩ * _ = _
    rw [klrBasis_apply, mul_assoc, mul_assoc, h3]
    simp only
    split_ifs
    · rfl
    · rw [mul_zero, mul_zero]

include hQ0 hQ hS hcat hρ₀ hw₀ in
/-- **Freeness, independence**: `(x_d) ↦ ∑ d, ψ_{ρ d} * x_d` is injective. -/
theorem shuffleMap_injective :
    Function.Injective (shuffleMap (KLRAlgebra.relations Q S) h₁ h₂ ρ₀) := by
  obtain ⟨B, b, hB, -⟩ := exists_basis_shuffleMap hQ0 hQ h₁ h₂ hS hcat hρ₀ hw₀
  have hli : LinearIndependent k (fun t => shuffleMap (KLRAlgebra.relations Q S) h₁ h₂ ρ₀ (B t)) := by
    rw [funext hB]
    exact b.linearIndependent.comp _ (joinLab_injective hcat)
  rw [injective_iff_map_eq_zero]
  intro x hx
  rw [← B.linearCombination_repr x, Finsupp.apply_linearCombination] at hx
  have h3 := (injective_iff_map_eq_zero _).1 hli _ hx
  rwa [LinearEquiv.map_eq_zero_iff] at h3

include hQ0 hQ hS hcat hρ₀ hw₀ in
/-- **Freeness, spanning**: the image is `R(S) ε`. -/
theorem exists_shuffleMap {x : KLRAlgebra Q S}
    (hx : x * (∑ w ∈ concat S₁ S₂, KLRAlgebra.e Q S w) = x) :
    ∃ z, shuffleMap (KLRAlgebra.relations Q S) h₁ h₂ ρ₀ z = x := by
  obtain ⟨B, b, hB, hε⟩ := exists_basis_shuffleMap hQ0 hQ h₁ h₂ hS hcat hρ₀ hw₀
  change x ∈ LinearMap.range _
  rw [← hx, ← b.linearCombination_repr x, Finsupp.linearCombination_apply, Finsupp.sum,
    Finset.sum_mul]
  refine Submodule.sum_mem _ fun t _ => ?_
  rw [smul_mul_assoc, hε]
  refine Submodule.smul_mem _ _ ?_
  split_ifs with ht
  · obtain ⟨s, rfl⟩ := exists_joinLab hcat t ht
    exact ⟨B s, hB s⟩
  · exact Submodule.zero_mem _

end Free

end MathlibExt.KLR
