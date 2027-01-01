/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.PermSubdivision
import MathlibExt.OrbitChains

set_option backward.isDefEq.respectTransparency false

/-!
# Subdividing a labelled cycle

Label the points of a simplex by elements of a set `X` on which a group `G` acts: a *labelled simplex* is any map `Δⁿ → X`,
with no condition. Its vertices give a tuple of labels. Let `z` be a chain of labelled simplices whose boundary cancels up
to translates by `G` and permutations of the vertices (`glue`). Then the tuples of the subdivided chain and those of `z`
differ by a boundary, translates, permutations and tuples with a repeated label (`vtx_sS_pow_sub_mem`).

So a cocycle of tuples has the same value on a triangulated cycle and on every subdivision of it, for every labelling of the
new vertices. The coefficients are in any commutative ring.

**Why.** The subdivision homotopy `T` is natural, so it respects `glue`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.LabelledSubdivision

open Finsupp Equiv MathlibExt.ConeSubdivisionChains MathlibExt.LinearSimplices MathlibExt.SingularSubdivision
  MathlibExt.PermSubdivision MathlibExt.OrbitChains

/-- Labelled simplices: all maps `Δⁿ → X`. -/
abbrev lab (X : Type) : AffineSimplicial.{0} where
  S n := Δ n → X
  act w σ := fun t => σ (lin w t)
  act_vert σ := funext fun t => congrArg σ (lin_vert _ t)
  act_act u v σ := funext fun t => congrArg σ (lin_lin u v t)

variable {R : Type} [CommRing R] {G X : Type} [Group G] [MulAction G X]

/-- The labels of the vertices. -/
def vtx (n : ℕ) : SC (lab X) R n →ₗ[R] C R X (n + 1) := lmapDomain R R fun σ => σ ∘ vert n

theorem vtx_single {n : ℕ} (σ : Δ n → X) : vtx n (single (α := (lab X).S n) σ (1 : R)) = single (σ ∘ vert n) 1 := by
  simp [vtx]

theorem vtx_sbd (n : ℕ) (c : SC (lab X) R (n + 1)) : vtx n (sbd n c) = d R X (n + 1) (vtx (n + 1) c) := by
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy]
  | single σ a =>
    rw [← smul_single_one, map_smul, map_smul, map_smul, map_smul, sbd_single, vtx_single, d_single, dS, map_sum]
    congr 1
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [map_smul]
    congr 1
    refine (vtx_single _).trans (congrArg (single · 1) (funext fun j => ?_))
    exact congrArg σ (lin_vert_apply _ _)

variable (R G X) in
/-- Two labelled simplices are *glued* if they differ by a permutation of the vertices, with its sign, or by a translate. -/
def glue (n : ℕ) : Submodule R (SC (lab X) R n) := Submodule.span R
  ({c | ∃ (σ : (lab X).S n) (π : Perm (Fin (n + 1))),
      c = single ((lab X).act (vert n ∘ π) σ) 1 - sg R π • single σ 1} ∪
   {c | ∃ (σ : Δ n → X) (g : G), c = single (α := (lab X).S n) (fun t => g • σ t) 1 - single (α := (lab X).S n) σ 1})

/-- Translation of labelled chains. -/
def tr (g : G) (n : ℕ) : SC (lab X) R n →ₗ[R] SC (lab X) R n := lmapDomain R R fun σ t => g • σ t

theorem tr_single (g : G) {n : ℕ} (σ : Δ n → X) :
    tr g n (single (α := (lab X).S n) σ (1 : R)) = single (α := (lab X).S n) (fun t => g • σ t) 1 := by simp [tr]

theorem tr_ev (g : G) {n p : ℕ} (σ : Δ p → X) (y : Ch R (Δ p) n) :
    tr g n (ev (A := lab X) σ n y) = ev (A := lab X) (fun t => g • σ t) n y := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy]
  | single w a =>
    rw [← smul_single_one, map_smul, map_smul, map_smul, ev_single, ev_single]
    exact congrArg _ (tr_single g _)

theorem tr_sub_mem (g : G) {n : ℕ} (c : SC (lab X) R n) : tr g n c - c ∈ glue R G X n := by
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb => rw [map_add, add_sub_add_comm]; exact Submodule.add_mem _ ha hb
  | single σ a =>
    rw [← smul_single_one, map_smul, ← smul_sub]
    exact Submodule.smul_mem _ _ (Submodule.subset_span (.inr ⟨σ, g, by rw [tr_single]⟩))

theorem sS_mem_glue {n : ℕ} {c : SC (lab X) R n} (hc : c ∈ glue R G X n) : sS n c ∈ glue R G X n := by
  refine (Submodule.span_le (p := (glue R G X n).comap (sS n))).2 ?_ hc
  rintro _ (⟨σ, π, rfl⟩ | ⟨σ, g, rfl⟩)
  · rw [SetLike.mem_coe, Submodule.mem_comap, map_sub, map_smul, sS_perm, sub_self]
    exact Submodule.zero_mem _
  · rw [SetLike.mem_coe, Submodule.mem_comap, map_sub, sS_single, sS_single, ← tr_ev]
    exact tr_sub_mem g _

/-! ### The homotopy and permutations -/

variable (R) in
/-- The differences of a linear simplex with permuted vertices and its multiple by the sign. -/
def pm (P : Type*) (m : ℕ) : Submodule R (Ch R P m) :=
  Submodule.span R {c | ∃ (w : Fin (m + 1) → P) (π : Perm (Fin (m + 1))), c = single (w ∘ π) 1 - sg R π • single w 1}

theorem cons_perm {P : Type*} (b : P) {m : ℕ} (w : Fin (m + 1) → P) (π : Perm (Fin (m + 1))) :
    (Fin.cons b (w ∘ π) : Fin (m + 2) → P) = (Fin.cons b w : Fin (m + 2) → P) ∘ Perm.decomposeFin.symm (0, π) := by
  funext j
  refine Fin.cases ?_ (fun j => ?_) j
  · simp
  · simp [Perm.decomposeFin_symm_apply_succ]

theorem cone_mem_pm {P : Type*} (b : P) {m : ℕ} {c : Ch R P m} (hc : c ∈ pm R P m) : cone b m c ∈ pm R P (m + 1) := by
  refine (Submodule.span_le (p := (pm R P (m + 1)).comap (cone b m))).2 ?_ hc
  rintro _ ⟨w, π, rfl⟩
  refine Submodule.subset_span ⟨Fin.cons b w, Perm.decomposeFin.symm (0, π), ?_⟩
  rw [map_sub, map_smul, cone_single, cone_single, cons_perm]
  simp [sg, Perm.decomposeFin.symm_sign]

theorem T_perm {P : Type*} (b : ∀ m : ℕ, (Fin (m + 1) → P) → P) (hb : ∀ m w (π : Perm (Fin (m + 1))), b m (w ∘ π) = b m w) :
    ∀ (m : ℕ) (w : Fin (m + 1) → P) (π : Perm (Fin (m + 1))),
      T (k := R) b m (single (w ∘ π) 1) - sg R π • T b m (single w 1) ∈ pm R P (m + 1)
  | 0, w, π => by
    have : π = 1 := Equiv.ext fun j => by fin_cases j; exact Subsingleton.elim (α := Fin 1) _ _
    subst this
    simp [sg]
  | m + 1, w, π => by
    have e : ∀ v : Fin (m + 2) → P, T (k := R) b (m + 1) (single v 1) =
        cone (b (m + 1) v) (m + 1) (single v 1 - T b m (ConeSubdivisionChains.bd m (single v 1))) := fun v => by simp [T]
    rw [e, e, hb, ← map_smul, ← map_sub]
    refine cone_mem_pm _ ?_
    rw [smul_sub, sub_sub_sub_comm]
    refine Submodule.sub_mem _ (Submodule.subset_span ⟨w, π, rfl⟩) ?_
    have h : sg R π • T (k := R) b m (ConeSubdivisionChains.bd m (single w 1)) = ∑ i : Fin (m + 2),
        sg R π • (-1 : R) ^ (π i : ℕ) • T (k := R) b m (single (w ∘ (π i).succAbove) 1) := by
      rw [bd_single, map_sum, Finset.smul_sum]
      refine Eq.trans (Finset.sum_congr rfl fun i _ => by rw [map_smul]) (Equiv.sum_comp π fun i =>
        sg R π • (-1 : R) ^ (i : ℕ) • T (k := R) b m (single (w ∘ i.succAbove) 1)).symm
    rw [h, bd_single, map_sum, ← Finset.sum_sub_distrib]
    refine Submodule.sum_mem _ fun i _ => ?_
    obtain ⟨ρ, h1, h2⟩ := exists_face_perm π i
    have h3 : (w ∘ π) ∘ i.succAbove = (w ∘ (π i).succAbove) ∘ ρ := funext fun j => congrArg w (h1 j)
    rw [map_smul, h3, smul_smul, mul_comm (sg R π), ← sg_face h2, ← smul_smul, ← smul_sub]
    exact Submodule.smul_mem _ _ (T_perm b hb m _ ρ)

theorem vtx_ev_mem {n p : ℕ} (σ : (lab X).S p) {y : Ch R (Δ p) n} (hy : y ∈ pm R (Δ p) n) :
    vtx n (ev σ n y) ∈ rel R G X (n + 1) := by
  refine (Submodule.span_le (p := (rel R G X (n + 1)).comap (vtx n ∘ₗ ev σ n))).2 ?_ hy
  rintro _ ⟨w, π, rfl⟩
  have h : ∀ v : Fin (n + 1) → Δ p, vtx n (ev σ n (single v (1 : R))) = single (σ ∘ v) 1 := fun v => by
    rw [ev_single]
    refine (vtx_single _).trans (congrArg (single · 1) (funext fun j => ?_))
    exact congrArg σ (lin_vert_apply _ _)
  rw [SetLike.mem_coe, Submodule.mem_comap, LinearMap.comp_apply, map_sub, map_sub, map_smul, map_smul, h, h]
  exact perm_mem_rel (σ ∘ w) π

theorem vtx_tr (g : G) {n : ℕ} (c : SC (lab X) R n) : vtx n (tr g n c) - vtx n c ∈ rel R G X (n + 1) := by
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb => rw [map_add, map_add, map_add, add_sub_add_comm]; exact Submodule.add_mem _ ha hb
  | single σ a =>
    rw [← smul_single_one, map_smul, map_smul, map_smul, ← smul_sub, tr_single]
    refine Submodule.smul_mem _ _ ?_
    rw [vtx_single, vtx_single]
    exact smul_mem_rel (σ ∘ vert n) g

theorem vtx_sT_mem {n : ℕ} {c : SC (lab X) R n} (hc : c ∈ glue R G X n) : vtx (n + 1) (sT n c) ∈ rel R G X (n + 2) := by
  refine (Submodule.span_le (p := (rel R G X (n + 2)).comap (vtx (n + 1) ∘ₗ sT n))).2 ?_ hc
  rintro _ (⟨σ, π, rfl⟩ | ⟨σ, g, rfl⟩)
  · rw [SetLike.mem_coe, Submodule.mem_comap, LinearMap.comp_apply, map_sub, map_smul, ← ev_single, sT_ev, sT_single, ← map_smul, ← map_sub]
    exact vtx_ev_mem σ (T_perm _ (fun m w π => baryΔ_perm m w π) n (vert n) π)
  · rw [SetLike.mem_coe, Submodule.mem_comap, LinearMap.comp_apply, map_sub, map_sub, sT_single, sT_single, ← tr_ev]
    exact vtx_tr g _

/-- The vertices of a glued chain are a relation between tuples. -/
theorem vtx_mem_rel {n : ℕ} {c : SC (lab X) R n} (hc : c ∈ glue R G X n) : vtx n c ∈ rel R G X (n + 1) := by
  refine (Submodule.span_le (p := (rel R G X (n + 1)).comap (vtx n))).2 ?_ hc
  rintro _ (⟨σ, π, rfl⟩ | ⟨σ, g, rfl⟩)
  · have h := vtx_ev_mem (G := G) σ (Submodule.subset_span ⟨vert n, π, rfl⟩ :
      single (vert n ∘ π) (1 : R) - sg R π • single (vert n) 1 ∈ pm R (Δ n) n)
    rwa [map_sub, map_smul, ev_single, ev_single, (lab X).act_vert] at h
  · rw [SetLike.mem_coe, Submodule.mem_comap, map_sub, ← tr_single, ← map_sub]
    rw [map_sub]; exact vtx_tr g _

/-- **Subdivision does not change the class of the labels.** -/
theorem vtx_sS_pow_sub_mem {n : ℕ} {z : SC (lab X) R (n + 1)} (hz : sbd n z ∈ glue R G X n) (r : ℕ) :
    vtx (n + 1) (((sS (n + 1)) ^ r) z) - vtx (n + 1) z ∈ bd R G X (n + 2) := by
  induction r generalizing z with
  | zero => simp
  | succ r ih =>
    have h1 : sbd n (sS (n + 1) z) ∈ glue R G X n := by rw [sbd_sS]; exact sS_mem_glue hz
    have h2 : vtx (n + 1) (sS (n + 1) z) - vtx (n + 1) z ∈ bd R G X (n + 2) := by
      have h3 := congrArg (vtx (n + 1)) (sbd_sT_add_sT_sbd n z)
      rw [map_add, map_sub, vtx_sbd] at h3
      rw [← neg_mem_iff, neg_sub, ← h3]
      exact Submodule.add_mem _ (d_mem_bd _) (rel_le_bd _ (vtx_sT_mem hz))
    have := Submodule.add_mem _ (ih h1) h2
    rwa [sub_add_sub_cancel, ← Module.End.mul_apply, ← pow_succ] at this

end MathlibExt.LabelledSubdivision
