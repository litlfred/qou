import MathlibExt.FlagValue

/-!
# The faces at the cone points

Suppose that the cochain `Λ'` on the faces that contain a cone point is invariant up to coboundaries of its points. Then its sum over the
subdivided boundary of the cones of a triangulation is a sum over the pairs of glued faces (`sum_cones`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.FlagCycle

open Finsupp MathlibExt.LinearSimplices MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains MathlibExt.SubdivisionCone
  MathlibExt.AffineSimplicialEmbedding

universe u

variable {k : Type*} [CommRing k] {Γ : Type*} {Y S F : Type u} [SMul Γ Y] [SMul Γ S] [Fintype F] {ε : F → ℤ} {v : F → S} {p q : F → Fin 3 → Y}
  {A : AffineSimplicial.{u}} [∀ n, SMul Γ (A.S n)] {str : ∀ {n : ℕ}, (Fin (n + 1) → Y) → A.S n} {G : Type*} [AddCommGroup G] [Module k G]
  {I : SC A k 3 →ₗ[k] G} {K : SC (coneOver S A) k 2 →ₗ[k] G} {Λ' : SC (coneOver S A) k 1 →ₗ[k] G}

/-- Subdivision does not change the points. -/
theorem sS_pow_zero {X : AffineSimplicial.{u}} (r : ℕ) (y : SC X k 0) : (sS 0 ^ r) y = y := by
  have h : ∀ y : SC X k 0, sS 0 y = y := fun y => by
    induction y using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [map_add, hx, hy]
    | single σ c =>
      rw [← mul_one c, ← smul_eq_mul, ← smul_single, map_smul, sS_single]
      show c • ev σ 0 (single (vert 0) 1) = _
      rw [ev_single, X.act_vert]
  induction r with
  | zero => simp
  | succ r ih => rw [pow_succ, Module.End.mul_apply, h, ih]

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false in
/-- **The sum over the faces at the cone points.** -/
theorem sum_cones [DecidableEq F] (h : Flags Γ ε v p q) (hε : ∀ x, ε x = 1 ∨ ε x = -1) {γ : F → Γ} (hv : ∀ x, v (h.r 3 x) = γ x • v x)
    (hq : ∀ x j, j ≠ 2 → q (h.r 3 x) j = γ x • q x j) (hs : ∀ (γ : Γ) {n : ℕ} (w : Fin (n + 1) → Y), str (fun j => γ • w j) = γ • str w)
    (hf : ∀ {n : ℕ} (w : Fin (n + 2) → Y) i, A.act (fv n i) (str w) = str (w ∘ i.succAbove))
    (hc : ∀ (γ : Γ) {m p : ℕ} (w : Fin (m + 1) → Δ p) (σ : A.S p), γ • A.act w σ = A.act w (γ • σ)) {W : Sieve (coneOver S A)}
    (hW : ∀ x, ∃ r, Leb (A := coneOver S A) W (v x, str (q x)) r) {Ψ : F → SC A k 0 →ₗ[k] G}
    (hΨ : ∀ x σ, W.P (A := coneOver S A) (v x, σ) → Λ' (single (γ x • v x, γ x • σ) 1) - Λ' (single (v x, σ) 1) = Ψ x (sbd 0 (single σ 1))) :
    ∃ R, ∀ r, R ≤ r → Λ' ((sS 1 ^ r) (sbd 1 (cones str k ε v q))) =
      -∑ x ∈ Finset.univ.filter (ε · = 1), (Ψ x (single (str ![q x 1]) 1) - Ψ x (single (str ![q x 0]) 1)) := by
  choose R hR using hW
  refine ⟨Finset.univ.sup R, fun r hr => ?_⟩
  let e : F → SC (coneOver S A) k 1 := fun x => single (v x, str ![q x 0, q x 1]) 1
  let f : F → G := fun x => Λ' ((sS 1 ^ r) (e x))
  -- the boundary of the cones
  have hb : sbd 1 (cones str k ε v q) = ∑ x, ε x • e x := by
    have b2 : ∀ w : Fin 3 → Y, ∀ s : S, sbd (A := coneOver S A) 1 (single (s, str w) (1 : k)) =
        (single (s, str ![w 1, w 2]) 1 - single (s, str ![w 0, w 2]) 1 + single (s, str ![w 0, w 1]) 1 : SC (coneOver S A) k 1) := fun w s => by
      have e : ∀ i, (coneOver S A).act (fv 1 i) (s, str w) = (s, str (w ∘ i.succAbove)) := fun i => Prod.ext rfl (hf w i)
      rw [sbd_single (A := coneOver S A), Fin.sum_univ_three, e, e, e, show w ∘ Fin.succAbove 0 = ![w 1, w 2] from funext fun j => by fin_cases j <;> rfl,
        show w ∘ Fin.succAbove 1 = ![w 0, w 2] from funext fun j => by fin_cases j <;> rfl,
        show w ∘ Fin.succAbove 2 = ![w 0, w 1] from funext fun j => by fin_cases j <;> rfl]
      simp [sub_eq_add_neg]
    have h0 : ∑ x, ε x • (single (v x, str ![q x 1, q x 2]) 1 : SC (coneOver S A) k 1) = 0 := h.sum_eq_zero 1 fun x => by
      obtain ⟨e0, e⟩ := h.edge x
      rw [e0, (e 1 (by decide)).2, (e 2 (by decide)).2]
    have h1 : ∑ x, ε x • (single (v x, str ![q x 0, q x 2]) 1 : SC (coneOver S A) k 1) = 0 := h.sum_eq_zero 2 fun x => by
      obtain ⟨e0, e⟩ := h.face x
      rw [e0, (e 0 (by decide)).2, (e 2 (by decide)).2]
    rw [cones, map_sum]
    simp only [map_zsmul, b2, smul_add, smul_sub, Finset.sum_add_distrib, Finset.sum_sub_distrib, h0, h1, e]
    abel
  -- the terms of the two sides of a face
  have hx : ∀ x, f (h.r 3 x) - f x = Ψ x (single (str ![q x 1]) 1) - Ψ x (single (str ![q x 0]) 1) := fun x => by
    let σ : A.S 1 := str ![q x 0, q x 1]
    have hc' : ∀ {m p : ℕ} (w : Fin (m + 1) → Δ p) (τ : (coneOver S A).S p), ((γ x • τ.1, γ x • ((coneOver S A).act w τ).2) : S × A.S m) =
        (coneOver S A).act w ((γ x • τ.1, γ x • τ.2) : S × A.S p) := fun w τ => Prod.ext rfl (hc _ w τ.2)
    let g : Hom (coneOver S A) (coneOver S A) := ⟨fun τ => (γ x • τ.1, γ x • τ.2), fun w τ => hc' w τ⟩
    have e1 : e (h.r 3 x) = fwd k g 1 (e x) := by
      rw [fwd, lmapDomain_apply, mapDomain_single]
      show single (v (h.r 3 x), str ![q (h.r 3 x) 0, q (h.r 3 x) 1]) 1 = single (γ x • v x, γ x • str ![q x 0, q x 1]) 1
      rw [hv, hq x 0 (by decide), hq x 1 (by decide), ← hs]
      congr 3; funext j; fin_cases j <;> rfl
    have fp : ∀ (r : ℕ) (y : SC (coneOver S A) k 1), (sS 1 ^ r) (fwd k g 1 y) = fwd k g 1 ((sS 1 ^ r) y) := fun r => by
      induction r with
      | zero => intro y; simp
      | succ r ih => intro y; rw [pow_succ, Module.End.mul_apply, Module.End.mul_apply, ← fwd_sS, ih]
    have fp' : ∀ (r : ℕ) (y : SC (coneOver S A) k 1), fwd k (forget S A) 1 ((sS 1 ^ r) y) = (sS 1 ^ r) (fwd k (forget S A) 1 y) := fun r => by
      induction r with
      | zero => intro y; simp
      | succ r ih => intro y; rw [pow_succ, pow_succ, Module.End.mul_apply, Module.End.mul_apply, ih, fwd_sS]
    have bp : ∀ (r : ℕ) (y : SC A k 1), sbd 0 ((sS 1 ^ r) y) = sbd 0 y := fun r y => by
      have : ∀ r, ∀ y : SC A k 1, sbd 0 ((sS 1 ^ r) y) = (sS 0 ^ r) (sbd 0 y) := fun r => by
        induction r with
        | zero => intro y; simp
        | succ r ih => intro y; rw [pow_succ, pow_succ, Module.End.mul_apply, Module.End.mul_apply, ih, sbd_sS]
      rw [this, sS_pow_zero]
    let W' : Sieve (coneOver S A) := ⟨fun τ => W.P τ ∧ τ.1 = v x, fun w _ hτ => ⟨W.act_mem w hτ.1, hτ.2⟩⟩
    have hL : Leb (A := coneOver S A) W' (v x, σ) (R x) := fun a w hw => by
      have hd := (hR x).face (A := coneOver S A) (n := 1) (Fin.last 2) a w hw
      refine ⟨?_, rfl⟩
      have e : (coneOver S A).act (fv 1 (Fin.last 2)) (v x, str (q x)) = (v x, σ) := Prod.ext rfl ((hf (q x) _).trans (by
        show str _ = str _
        congr 1; funext j; fin_cases j <;> rfl))
      rwa [e] at hd
    have hm : (sS 1 ^ r) (e x) ∈ Csm W' k 1 := sS_pow_mem (hL.mono ((Finset.le_sup (Finset.mem_univ x)).trans hr))
    have key := MathlibExt.SubdivisionDetection.apply_of_mem (I := Λ'.comp (fwd k g 1) - Λ' - (Ψ x).comp ((sbd 0).comp (fwd k (forget S A) 1)))
      (V := W') (fun τ hτ => by
        obtain ⟨h1, h2⟩ := hτ
        have := hΨ x τ.2 (by rw [← h2]; exact h1)
        rw [LinearMap.sub_apply, LinearMap.sub_apply, LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.comp_apply, fwd, lmapDomain_apply,
          mapDomain_single, fwd, lmapDomain_apply, mapDomain_single]
        rw [← h2] at this
        exact sub_eq_zero.2 this) hm
    rw [LinearMap.sub_apply, LinearMap.sub_apply, sub_eq_zero, LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.comp_apply, ← fp, ← e1, fp',
      bp] at key
    refine key.trans ?_
    have : fwd k (forget S A) 1 (e x) = single σ 1 := by rw [fwd, lmapDomain_apply, mapDomain_single]; rfl
    rw [this, sbd_single, Fin.sum_univ_two, hf, hf, show ![q x 0, q x 1] ∘ Fin.succAbove 0 = ![q x 1] from funext fun j => by fin_cases j; rfl,
      show ![q x 0, q x 1] ∘ Fin.succAbove 1 = ![q x 0] from funext fun j => by fin_cases j; rfl]
    simp [sub_eq_add_neg]
  have hsum : Λ' ((sS 1 ^ r) (sbd 1 (cones str k ε v q))) = ∑ x, ε x • f x := by
    rw [hb, map_sum, map_sum]; exact Finset.sum_congr rfl fun x _ => by rw [map_zsmul, map_zsmul]
  have hn : Finset.univ.filter (¬ ε · = 1) = (Finset.univ.filter (ε · = 1)).image (h.r 3) := by
    ext x
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_image]
    constructor
    · intro hx; exact ⟨h.r 3 x, by rw [h.sign, (hε x).resolve_left hx]; rfl, h.invol 3 x⟩
    · rintro ⟨y, hy, rfl⟩; rw [h.sign, hy]; decide
  rw [hsum, ← Finset.sum_filter_add_sum_filter_not _ (ε · = 1), hn, Finset.sum_image fun x _ y _ hxy => by rw [← h.invol 3 x, hxy, h.invol],
    ← Finset.sum_add_distrib, ← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun x hx' => ?_
  rw [h.sign, (Finset.mem_filter.1 hx').2, ← hx, one_smul, neg_smul, one_smul]
  abel

end MathlibExt.FlagCycle
