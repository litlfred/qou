/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.CuspChains.Simplices
import MathlibExt.PrismSum
import Mathlib.Topology.UnitInterval

/-!
# Every relative cycle of the quotient is straight up to a boundary

Let `M` be the quotient of `Y` by `Γ`, with horoballs that cover the complement of `K`
(`Cusps.Quot`). Suppose that two points `x, y` of `Y` are joined by a path `s ↦ G (s, x, y)` that depends
continuously on `x` and `y`, respects `Γ`, and stays in each horoball that contains `x` and `y` (`Paths`).
In hyperbolic space these are the geodesics.

Then each singular chain `u` of `M` with boundary off `K` differs by a boundary and a chain off `K` from a chain
of straight simplices `str y`, where the boundary of `y` consists of translates and of tuples in one
horoball (`Quot.straighten`).

**Why.** Move each point of a lift `τ` along the path to the corresponding point of the straight simplex
with the same vertices. This homotopy respects faces, so its prism gives a chain homotopy `D` with
`∂ D + D ∂ = str - id` (`sbd_pr`). Since the paths stay in the horoballs, `D ∂ u` is off `K`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.CuspChains

open Finsupp Set MathlibExt.OrbitChains MathlibExt.LinearSimplices MathlibExt.SingularSubdivision
  MathlibExt.SingularAffine MathlibExt.Smearing MathlibExt.StraightDegree MathlibExt.LocalHomology
  MathlibExt.MayerVietorisChains MathlibExt.SingularNaturality

variable {R : Type} [CommRing R] {Γ S Y M : Type} [Group Γ] [MulAction Γ Y]
  [TopologicalSpace Y] [TopologicalSpace M]

variable (Γ) in
/-- Paths between the points of `Y` that respect `Γ` and stay in the sets `B c`. -/
structure Paths (B : S → Set Y) where
  /-- The point at time `s` on the path from `x` to `y`. -/
  G : C(unitInterval × (Y × Y), Y)
  zero : ∀ x y, G (0, x, y) = x
  one : ∀ x y, G (1, x, y) = y
  smul : ∀ (g : Γ) s x y, G (s, g • x, g • y) = g • G (s, x, y)
  mem : ∀ c s x y, x ∈ B c → y ∈ B c → G (s, x, y) ∈ B c

/-- The time coordinate `Δ¹ → [0, 1]`. -/
def time : C(Δ 1, unitInterval) where
  toFun t := ⟨((t.1 (1 : Fin 2) : NNReal) : ℝ), NNReal.coe_nonneg _, by
    have h : t.1 (0 : Fin 2) + t.1 (1 : Fin 2) = 1 := (Fin.sum_univ_two _).symm.trans (sum_coord t)
    exact_mod_cast h ▸ le_add_self⟩
  continuous_toFun := by
    refine .subtype_mk (NNReal.continuous_coe.comp ((continuous_apply (1 : Fin 2)).comp ?_)) _
    exact continuous_subtype_val

theorem time_vert (e : Fin 2) {m : ℕ} (t : Δ m) :
    time (lin (fun _ : Fin (m + 1) => vert 1 e) t) = if e = 0 then 0 else 1 := by
  have h : (lin (fun _ : Fin (m + 1) => vert 1 e) t).1 (1 : Fin 2) = if e = 0 then 0 else 1 := by
    rw [lin_apply, ← Finset.sum_mul, sum_coord, one_mul]
    fin_cases e <;> simp [vert]
  refine Subtype.ext ?_
  show (((lin (fun _ : Fin (m + 1) => vert 1 e) t).1 (1 : Fin 2) : NNReal) : ℝ) = _
  rw [h]
  split_ifs <;> simp

namespace Paths

variable {B : S → Set Y} (P : Paths Γ B)

/-- The simplex of the prism between `τ` and `τ'` whose `k`-th vertex is at time `θ k` over the vertex `s k`. -/
def pr {m n : ℕ} (θ : Fin (m + 1) → Fin 2) (s : Fin (m + 1) → Fin (n + 1)) (τ τ' : C(Δ n, Y)) :
    C(Δ m, Y) :=
  P.G.comp ((time.comp (linC fun k => vert 1 (θ k))).prodMk
    ((τ.comp (linC fun k => vert n (s k))).prodMk (τ'.comp (linC fun k => vert n (s k)))))

theorem pr_apply {m n : ℕ} (θ : Fin (m + 1) → Fin 2) (s : Fin (m + 1) → Fin (n + 1))
    (τ τ' : C(Δ n, Y)) (t : Δ m) : P.pr θ s τ τ' t = P.G (time (lin (fun k => vert 1 (θ k)) t),
      τ (lin (fun k => vert n (s k)) t), τ' (lin (fun k => vert n (s k)) t)) := rfl

/-- A face of a simplex of the prism. -/
theorem pr_face {m n : ℕ} (θ : Fin (m + 2) → Fin 2) (s : Fin (m + 2) → Fin (n + 1))
    (τ τ' : C(Δ n, Y)) (a : Fin (m + 2)) : (P.pr θ s τ τ').comp (linC (fv m a)) =
      P.pr (θ ∘ a.succAbove) (s ∘ a.succAbove) τ τ' := ContinuousMap.ext fun t => by
  show P.pr θ s τ τ' (lin (fun l => vert (m + 1) (a.succAbove l)) t) = _
  rw [pr_apply, pr_apply, lin_comp_vert, lin_comp_vert]
  rfl

/-- The prism over a face. -/
theorem pr_over {m n : ℕ} (θ : Fin (m + 1) → Fin 2) (s : Fin (m + 1) → Fin (n + 1))
    (τ τ' : C(Δ (n + 1), Y)) (i : Fin (n + 2)) :
    P.pr θ s (τ.comp (linC (fv n i))) (τ'.comp (linC (fv n i))) = P.pr θ (i.succAbove ∘ s) τ τ' :=
  ContinuousMap.ext fun t => by
    have h : lin (fv n i) (lin (fun k => vert n (s k)) t) =
        lin (fun k => vert (n + 1) ((i.succAbove ∘ s) k)) t :=
      lin_comp_vert (fun l => vert (n + 1) (i.succAbove l)) s t
    rw [pr_apply, pr_apply, ← h]
    rfl

theorem pr_id (e : Fin 2) {n : ℕ} (τ τ' : C(Δ n, Y)) :
    P.pr (fun _ => e) id τ τ' = if e = 0 then τ else τ' := ContinuousMap.ext fun t => by
  have h : lin (fun k => vert n (id k)) t = t := lin_vert n t
  rw [pr_apply, h, time_vert]
  split_ifs
  · exact P.zero _ _
  · exact P.one _ _

/-- The time of the vertices of the `j`-th simplex. -/
def th {n : ℕ} (j : Fin (n + 1)) (k : Fin (n + 2)) : Fin 2 := if (k : ℕ) ≤ j then 0 else 1

variable (R) in
/-- The alternating sum of the simplices of the prism, in the quotient. -/
def prS (p : C(Y, M)) {n : ℕ} (τ τ' : C(Δ n, Y)) : SC (singular M) R (n + 1) :=
  ∑ j : Fin (n + 1), (-1 : R) ^ (j : ℕ) •
    single (α := (singular M).S (n + 1)) (p.comp (P.pr (th j) j.predAbove τ τ')) 1

theorem predAbove_val {n : ℕ} (j : Fin n) (k : Fin (n + 1)) :
    (j.predAbove k : ℕ) = if (j : ℕ) < k then (k : ℕ) - 1 else k := by
  rw [Fin.predAbove]
  split_ifs with h h' h' <;> first | rfl | (simp [Fin.lt_iff_val_lt_val] at h; omega)

theorem succAbove_val {n : ℕ} (i : Fin (n + 1)) (k : Fin n) :
    (i.succAbove k : ℕ) = if (k : ℕ) < i then (k : ℕ) else k + 1 := by
  rw [Fin.succAbove]
  split_ifs with h h' h' <;> first | rfl | (simp [Fin.lt_iff_val_lt_val] at h; omega)

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false in
/-- **The boundary of a prism**: `∂ D τ + D ∂ τ = τ' - τ`. -/
theorem sbd_prS (p : C(Y, M)) {n : ℕ} (τ τ' : C(Δ (n + 1), Y)) :
    sbd (n + 1) (P.prS R p τ τ') + ∑ i : Fin (n + 2), (-1 : R) ^ (i : ℕ) •
      P.prS R p (τ.comp (linC (fv n i))) (τ'.comp (linC (fv n i))) =
        single (α := (singular M).S (n + 1)) (p.comp τ') 1 -
          single (α := (singular M).S (n + 1)) (p.comp τ) 1 := by
  let q : C(Δ (n + 1), Y) → SC (singular M) R (n + 1) := fun ρ =>
    single (α := (singular M).S (n + 1)) (p.comp ρ) 1
  have key := PrismSum.prism_sum (R := R) (n := n + 1)
    (y := fun a j => q (P.pr (th j ∘ a.succAbove) (j.predAbove ∘ a.succAbove) τ τ'))
    (x := fun i j => q (P.pr (th j) (i.succAbove ∘ j.predAbove) τ τ')) ?_ ?_ ?_
  · have e1 : sbd (n + 1) (P.prS R p τ τ') = ∑ j : Fin (n + 2), ∑ a : Fin (n + 3),
        (-1 : R) ^ ((a : ℕ) + j) • q (P.pr (th j ∘ a.succAbove) (j.predAbove ∘ a.succAbove) τ τ') := by
      rw [prS, map_sum]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [map_smul, sbd_single, Finset.smul_sum]
      refine Finset.sum_congr rfl fun a _ => ?_
      rw [smul_smul, ← pow_add, add_comm (j : ℕ), ← pr_face]
      rfl
    have e2 : ∑ i : Fin (n + 2), (-1 : R) ^ (i : ℕ) •
        P.prS R p (τ.comp (linC (fv n i))) (τ'.comp (linC (fv n i))) =
        ∑ j : Fin (n + 1), ∑ i : Fin (n + 2),
          (-1 : R) ^ ((i : ℕ) + j) • q (P.pr (th j) (i.succAbove ∘ j.predAbove) τ τ') := by
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [prS, Finset.smul_sum]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [smul_smul, ← pow_add, pr_over]
    rw [e1, e2, key]
    have h1 : P.pr (th (0 : Fin (n + 2)) ∘ (0 : Fin (n + 3)).succAbove)
        ((0 : Fin (n + 2)).predAbove ∘ (0 : Fin (n + 3)).succAbove) τ τ' = τ' := by
      refine Eq.trans ?_ (P.pr_id 1 τ τ')
      congr 1
    have h2 : P.pr (th (Fin.last (n + 1)) ∘ (Fin.last (n + 2)).succAbove)
        ((Fin.last (n + 1)).predAbove ∘ (Fin.last (n + 2)).succAbove) τ τ' = τ := by
      refine Eq.trans ?_ (P.pr_id 0 τ τ')
      have hk : ∀ k : Fin (n + 2), ((Fin.last (n + 2)).succAbove k : ℕ) = k := fun k => by
        rw [succAbove_val, if_pos (by rw [Fin.val_last]; exact k.2)]
      congr 1
      · refine funext fun k => ?_
        have := k.2
        show (if _ then _ else _) = _
        rw [if_pos (by rw [hk, Fin.val_last]; omega)]
      · refine funext fun k => Fin.ext ?_
        have := k.2
        show ((Fin.last (n + 1)).predAbove _ : ℕ) = k
        rw [predAbove_val, hk, if_neg (by rw [Fin.val_last]; omega)]
    simp only [h1, h2, q]
  all_goals
    intros
    refine congrArg q (congrArg₂ (fun θ s => P.pr θ s τ τ') (funext fun k => ?_)
      (funext fun k => Fin.ext ?_)) <;>
    · simp only [Function.comp_apply, th, predAbove_val, succAbove_val, Fin.val_succ,
        Fin.coe_castSucc]
      split_ifs <;> first | rfl | omega

/-- Translates have the same prism in the quotient. -/
theorem prS_smul {p : C(Y, M)} (hp : ∀ (g : Γ) y, p (g • y) = p y) {n : ℕ} {τ τ' ρ ρ' : C(Δ n, Y)}
    {g : Γ} (h : ∀ t, ρ t = g • τ t) (h' : ∀ t, ρ' t = g • τ' t) : P.prS R p ρ ρ' = P.prS R p τ τ' := by
  refine Finset.sum_congr rfl fun j _ => ?_
  have : p.comp (P.pr (th j) j.predAbove ρ ρ') = p.comp (P.pr (th j) j.predAbove τ τ') :=
    ContinuousMap.ext fun t => by
      show p (P.pr _ _ ρ ρ' t) = p (P.pr _ _ τ τ' t)
      rw [pr_apply, pr_apply, h, h', P.smul, hp]
  rw [this]

end Paths

variable [MulAction Γ S] {H : Cusps Γ S Y} {st : Straight Γ Y} {p : C(Y, M)} {K : Set M}

variable (R) in
/-- The tuples of vertices of the lifts `l` of the simplices of a chain. -/
def lvts {n : ℕ} (l : C(Δ n, M) → C(Δ n, Y)) : SC (singular M) R n →ₗ[R] C R Y (n + 1) :=
  lmapDomain R R fun σ => vts (l σ)

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false in
/-- **Every relative cycle is straight up to a boundary and a chain off `K`.** The straight chain is
spanned by the vertices of any lifts `l` of the simplices. -/
theorem Cusps.Quot.straighten (Q : H.Quot st p K H.B) (P : Paths Γ H.B)
    {l : ∀ n, C(Δ n, M) → C(Δ n, Y)} (hl : ∀ n σ, p.comp (l n σ) = σ) {n : ℕ}
    {u : SC (singular M) R (n + 1)} (hu : sbd n u ∈ (onSetCpx R (inS Kᶜ)).N n) :
    d R Y (n + 1) (lvts R (l (n + 1)) u) ∈ trans R Y Γ (n + 1) ⊔ H.on R (n + 1) ∧
      u - str R st p (n + 1) (lvts R (l (n + 1)) u) ∈
        LinearMap.range (sbd (A := singular M) (k := R) (n + 1)) ⊔
          (onSetCpx R (inS Kᶜ)).N (n + 1) := by
  -- the lift of a face is a translate of the face of the lift
  have hf : ∀ (σ : C(Δ (n + 1), M)) (i : Fin (n + 2)), ∃ g : Γ, ∀ t,
      l n (σ.comp (linC (fv n i))) t = g • (l (n + 1) σ).comp (linC (fv n i)) t := fun σ i =>
    Q.exists_smul (by rw [hl, ← ContinuousMap.comp_assoc, hl])
  have hv : ∀ (σ : C(Δ (n + 1), M)) (i : Fin (n + 2)),
      vts ((l (n + 1) σ).comp (linC (fv n i))) = vts (l (n + 1) σ) ∘ i.succAbove := fun σ i =>
    funext fun k => vts_act (l (n + 1) σ) (fv n i) k
  -- the vertices and the straight simplex of a lift, and the prism over a simplex
  let w : ∀ m, SC (singular M) R m →ₗ[R] C R Y (m + 1) := fun m => lvts R (l m)
  let D : ∀ m, SC (singular M) R m →ₗ[R] SC (singular M) R (m + 1) := fun m =>
    linearCombination R fun σ => P.prS R p (l m σ) (st.S m (vts (l m σ)))
  have hw : ∀ m (σ : C(Δ m, M)), w m (single (α := (singular M).S m) σ 1) = single (vts (l m σ)) 1 :=
    fun m σ => by simp [w, lvts]
  have hD : ∀ m (σ : C(Δ m, M)), D m (single (α := (singular M).S m) σ 1) =
      P.prS R p (l m σ) (st.S m (vts (l m σ))) := fun m σ => by simp [D]
  have ext : ∀ {m : ℕ} {V : Type} [AddCommGroup V] [Module R V] (f : SC (singular M) R m →ₗ[R] V)
      (N : Submodule R V), (∀ σ : C(Δ m, M), f (single (α := (singular M).S m) σ 1) ∈ N) →
      ∀ c, f c ∈ N := fun {m V} _ _ f N h c => by
    rw [← Finsupp.sum_single c, Finsupp.sum, map_sum]
    refine Submodule.sum_mem _ fun σ _ => ?_
    rw [← smul_single_one, map_smul]
    exact Submodule.smul_mem _ _ (h σ)
  -- a simplex off `K` lifts into a horoball
  have hB : ∀ m (σ : C(Δ m, M)), (inS (Kᶜ : Set M)).P σ → ∃ c, ∀ t, l m σ t ∈ H.B c := by
    rintro m σ ⟨_, hσ⟩
    have h1 : ∀ t, p (l m σ t) ∉ K := fun t => by
      rw [show p (l m σ t) = σ t from DFunLike.congr_fun (hl m σ) t]
      exact hσ ⟨t, rfl⟩
    obtain ⟨c, hc⟩ := Q.exists_cusp (l m σ) h1
    refine ⟨c, fun t => ?_⟩
    obtain ⟨c', hc'⟩ := Q.cover _ (h1 t)
    rwa [← hc t, Q.κ_U c' _ hc']
  -- the chain homotopy
  have key : ∀ u, str R st p (n + 1) (w (n + 1) u) - u = sbd (n + 1) (D (n + 1) u) + D n (sbd n u) := by
    intro u
    refine sub_eq_zero.1 ?_
    let f := str R st p (n + 1) ∘ₗ w (n + 1) - LinearMap.id - (sbd (n + 1) ∘ₗ D (n + 1) + D n ∘ₗ sbd n)
    refine (Submodule.mem_bot R).1 (ext f ⊥ (fun σ => (Submodule.mem_bot R).2 ?_) u)
    let e : SC (singular M) R (n + 1) := single (α := (singular M).S (n + 1)) σ 1
    show str R st p (n + 1) (w (n + 1) e) - e - (sbd (n + 1) (D (n + 1) e) + D n (sbd n e)) = 0
    simp only [e]
    rw [hw, hD, str_single, sbd_single, map_sum]
    have h1 := P.sbd_prS (R := R) p (l (n + 1) σ) (st.S (n + 1) (vts (l (n + 1) σ)))
    rw [hl] at h1
    rw [← h1, add_sub_add_left_eq_sub, ← Finset.sum_sub_distrib]
    refine Finset.sum_eq_zero fun i _ => ?_
    rw [map_smul, ← smul_sub]
    have h2 : D n (single (α := (singular M).S n) ((singular M).act (fv n i) σ) 1) =
        P.prS R p ((l (n + 1) σ).comp (linC (fv n i)))
          ((st.S (n + 1) (vts (l (n + 1) σ))).comp (linC (fv n i))) := by
      obtain ⟨g, hg⟩ := hf σ i
      refine (hD n (σ.comp (linC (fv n i)))).trans (P.prS_smul Q.inv hg fun t => ?_)
      have h3 : vts (l n (σ.comp (linC (fv n i)))) = g • (vts (l (n + 1) σ) ∘ i.succAbove) := by
        rw [← hv]; exact funext fun k => hg _
      rw [h3, st.smul]
      exact congrArg _ (st.face n i _ t).symm
    rw [h2, sub_self, smul_zero]
  refine ⟨?_, ?_⟩
  · show d R Y (n + 1) (w (n + 1) u) ∈ _
    have h1 : d R Y (n + 1) (w (n + 1) u) - w n (sbd n u) ∈ trans R Y Γ (n + 1) := by
      refine ext (d R Y (n + 1) ∘ₗ w (n + 1) - w n ∘ₗ sbd n) _ (fun σ => ?_) u
      show d R Y (n + 1) (w (n + 1) (single σ 1)) - w n (sbd n (single σ 1)) ∈ _
      rw [hw, d_single, sbd_single, map_sum, dS, ← Finset.sum_sub_distrib]
      refine Submodule.sum_mem _ fun i _ => ?_
      rw [map_smul, ← smul_sub]
      refine Submodule.smul_mem _ _ ?_
      obtain ⟨g, hg⟩ := hf σ i
      have h3 : vts (l n (σ.comp (linC (fv n i)))) = g • (vts (l (n + 1) σ) ∘ i.succAbove) := by
        rw [← hv]; exact funext fun k => hg _
      have h4 : w n (single (α := (singular M).S n) ((singular M).act (fv n i) σ) 1) =
          single (g • (vts (l (n + 1) σ) ∘ i.succAbove)) 1 :=
        (hw n (σ.comp (linC (fv n i)))).trans (by rw [h3])
      rw [h4, ← neg_sub]
      exact Submodule.neg_mem _ (Submodule.subset_span ⟨_, g, rfl⟩)
    have h2 : w n (sbd n u) ∈ H.on R (n + 1) := by
      rw [← Finsupp.sum_single (sbd n u), Finsupp.sum, map_sum]
      refine Submodule.sum_mem _ fun σ hσ => ?_
      obtain ⟨c, hc⟩ := hB n σ ((mem_supported R _).1 hu hσ)
      rw [← smul_single_one, map_smul, hw n σ]
      exact Submodule.smul_mem _ _
        (single_mem (P := {s | ∃ c, ∀ i, s i ∈ H.B c}) ⟨c, fun i => hc _⟩ 1)
    rw [← sub_add_cancel (d R Y (n + 1) (w (n + 1) u)) (w n (sbd n u))]
    exact Submodule.add_mem _ (Submodule.mem_sup_left h1) (Submodule.mem_sup_right h2)
  · have h2 : D n (sbd n u) ∈ (onSetCpx R (inS Kᶜ)).N (n + 1) :=
      SmallSingularChains.map_mem_Csm (V := inS (Kᶜ : Set M)) (D n) (fun σ hσ => by
        obtain ⟨c, hc⟩ := hB n σ hσ
        rw [hD n σ, Paths.prS]
        refine Submodule.sum_mem _ fun j _ => Submodule.smul_mem _ _
          (SmallSingularChains.single_mem_Csm (V := inS (Kᶜ : Set M)) ⟨(), ?_⟩)
        rintro _ ⟨t, rfl⟩
        exact Q.off c _ (P.mem c _ _ _ (hc _) (Q.conv c n _ (fun i => hc _) _))) hu
    show u - str R st p (n + 1) (w (n + 1) u) ∈ _
    rw [← neg_sub, key, neg_add]
    exact Submodule.add_mem _ (Submodule.mem_sup_left (Submodule.neg_mem _ ⟨_, rfl⟩))
      (Submodule.mem_sup_right (Submodule.neg_mem _ h2))

end MathlibExt.CuspChains
