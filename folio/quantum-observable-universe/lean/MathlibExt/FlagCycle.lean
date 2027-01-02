import MathlibExt.SubdivisionCone

/-!
# The flags of a triangulation give a relative cycle

The flags `x` of a closed triangulated space (a tetrahedron with a vertex, an edge at it, and a face at the edge) carry signs `ε x` and four
fixed-point-free involutions that change the sign: change the vertex, the edge, the face, or the tetrahedron. A group acts on the simplices, and
crossing a face moves the points of the flag by an element of the group.

A flag has a cone point `v x` and three points: `p x 0` on the edge, `p x 1` on the face, `p x 2` in the tetrahedron. Let `q x` be three other
points, which may depend on the vertex, and which play the same roles. Then the prisms between the triangles `p x` and `q x`, together with the
cones on the triangles `q x`, form a relative cycle: the hypotheses of `SubdivisionCone.local_to_global` hold (`flag_cycle`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.FlagCycle

open Finsupp MathlibExt.LinearSimplices MathlibExt.SingularSubdivision MathlibExt.SubdivisionCone MathlibExt.AffineSimplicialEmbedding

universe u

/-- The pairs of a cone point and a simplex. -/
def coneOver (S : Type u) (A : AffineSimplicial.{u}) : AffineSimplicial.{u} where
  S n := S × A.S n
  act w σ := (σ.1, A.act w σ.2)
  act_vert σ := Prod.ext rfl (A.act_vert σ.2)
  act_act u v σ := Prod.ext rfl (A.act_act u v σ.2)

/-- Forget the cone point. -/
def forget (S : Type u) (A : AffineSimplicial.{u}) : Hom (coneOver S A) A where
  f σ := σ.2
  f_act _ _ := rfl

/-- The chains `γσ - σ`. -/
def moved (k : Type*) [CommRing k] (Γ : Type*) {X : Type*} [SMul Γ X] : Submodule k (X →₀ k) :=
  Submodule.span k (Set.range fun x : Γ × X => single (x.1 • x.2) (1 : k) - single x.2 1)

variable {k : Type*} [CommRing k] {Γ : Type*} {Y S F : Type u} [SMul Γ Y] [SMul Γ S] [Fintype F]

/-- The flags of a triangulation, with a cone point and points at each flag. -/
structure Flags (Γ : Type*) {Y S F : Type u} [SMul Γ Y] [SMul Γ S] (ε : F → ℤ) (v : F → S) (p q : F → Fin 3 → Y) where
  /-- Change the vertex, the edge, the face, or the tetrahedron. -/
  r : Fin 4 → F → F
  invol : ∀ i x, r i (r i x) = x
  ne : ∀ i x, r i x ≠ x
  sign : ∀ i x, ε (r i x) = -ε x
  vertex : ∀ x j, p (r 0 x) j = p x j
  edge : ∀ x, v (r 1 x) = v x ∧ ∀ j, j ≠ 0 → p (r 1 x) j = p x j ∧ q (r 1 x) j = q x j
  face : ∀ x, v (r 2 x) = v x ∧ ∀ j, j ≠ 1 → p (r 2 x) j = p x j ∧ q (r 2 x) j = q x j
  cross : ∀ x, ∃ γ : Γ, v (r 3 x) = γ • v x ∧ ∀ j, j ≠ 2 → p (r 3 x) j = γ • p x j ∧ q (r 3 x) j = γ • q x j

variable {ε : F → ℤ} {v : F → S} {p q : F → Fin 3 → Y}

/-- A sum with signs over the flags of a function that an involution preserves vanishes. -/
theorem Flags.sum_eq_zero (h : Flags Γ ε v p q) (i : Fin 4) {G : Type*} [AddCommGroup G] {f : F → G} (hf : ∀ x, f (h.r i x) = f x) :
    ∑ x, ε x • f x = 0 :=
  Finset.sum_involution (fun x _ => h.r i x) (fun x _ => by rw [hf, h.sign, neg_smul, add_neg_cancel]) (fun x _ _ => h.ne i x)
    (fun _ _ => Finset.mem_univ _) fun x _ => h.invol i x

/-- A sum with signs over the flags of chains that move under the change of the tetrahedron consists of chains `γσ - σ`. -/
theorem Flags.sum_mem (h : Flags Γ ε v p q) {X : Type*} [SMul Γ X] {f : F → X} (hf : ∀ x, ∃ γ : Γ, f (h.r 3 x) = γ • f x) :
    ∑ x, ε x • single (f x) (1 : k) ∈ moved k Γ (X := X) := by
  rw [← Submodule.Quotient.mk_eq_zero]
  have e : ∀ x, (Submodule.Quotient.mk (single (f (h.r 3 x)) (1 : k)) : _ ⧸ moved k Γ (X := X)) = Submodule.Quotient.mk (single (f x) 1) := fun x => by
    obtain ⟨γ, hγ⟩ := hf x
    rw [Submodule.Quotient.eq, hγ]
    exact Submodule.subset_span ⟨(γ, f x), rfl⟩
  have := h.sum_eq_zero 3 (f := fun x => (Submodule.Quotient.mk (single (f x) (1 : k)) : _ ⧸ moved k Γ (X := X))) e
  rw [← this, ← Submodule.mkQ_apply, map_sum]
  exact Finset.sum_congr rfl fun x _ => map_zsmul (moved k Γ (X := X)).mkQ _ _

variable {A : AffineSimplicial.{u}} [∀ n, SMul Γ (A.S n)] (str : ∀ {n : ℕ}, (Fin (n + 1) → Y) → A.S n)

/-- The three simplices of the prism between two triangles. -/
def prism (k : Type*) [CommRing k] (p q : Fin 3 → Y) : SC A k 3 :=
  single (str ![p 0, q 0, q 1, q 2]) 1 - single (str ![p 0, p 1, q 1, q 2]) 1 + single (str ![p 0, p 1, p 2, q 2]) 1

/-- The chain of prisms. -/
def prisms (k : Type*) [CommRing k] (ε : F → ℤ) (p q : F → Fin 3 → Y) : SC A k 3 := -∑ x, ε x • prism str k (p x) (q x)

/-- The chain of cones. -/
def cones (k : Type*) [CommRing k] (ε : F → ℤ) (v : F → S) (q : F → Fin 3 → Y) : SC (coneOver S A) k 2 := ∑ x, ε x • single (v x, str (q x)) 1

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false in
set_option backward.isDefEq.respectTransparency false in
set_option backward.isDefEq.respectTransparency false in
/-- **The flags of a triangulation give a relative cycle.** -/
theorem flag_cycle (h : Flags Γ ε v p q) (hs : ∀ (γ : Γ) {n : ℕ} (w : Fin (n + 1) → Y), str (fun j => γ • w j) = γ • str w)
    (hf : ∀ {n : ℕ} (w : Fin (n + 2) → Y) i, A.act (fv n i) (str w) = str (w ∘ i.succAbove)) :
    sbd 2 (prisms str k ε p q) + fwd k (forget S A) 2 (cones str k ε v q) ∈ moved k Γ (X := A.S 2) ∧
      sbd 1 (cones str k ε v q) ∈ moved k Γ (X := S × A.S 1) := by
  have b2 : ∀ w : Fin 3 → Y, ∀ s : S, sbd (A := coneOver S A) 1 (single (s, str w) (1 : k)) =
      (single (s, str ![w 1, w 2]) 1 - single (s, str ![w 0, w 2]) 1 + single (s, str ![w 0, w 1]) 1 : SC (coneOver S A) k 1) := fun w s => by
    have e : ∀ i, (coneOver S A).act (fv 1 i) (s, str w) = (s, str (w ∘ i.succAbove)) := fun i => Prod.ext rfl (hf w i)
    rw [sbd_single (A := coneOver S A), Fin.sum_univ_three, e, e, e, show w ∘ Fin.succAbove 0 = ![w 1, w 2] from funext fun j => by fin_cases j <;> rfl,
      show w ∘ Fin.succAbove 1 = ![w 0, w 2] from funext fun j => by fin_cases j <;> rfl,
      show w ∘ Fin.succAbove 2 = ![w 0, w 1] from funext fun j => by fin_cases j <;> rfl]
    simp [sub_eq_add_neg]
  have b3 : ∀ a b c d : Y, sbd 2 (single (str ![a, b, c, d] : A.S 3) (1 : k)) =
      single (str ![b, c, d]) 1 - single (str ![a, c, d]) 1 + single (str ![a, b, d]) 1 - single (str ![a, b, c]) 1 := fun a b c d => by
    rw [sbd_single, Fin.sum_univ_four, hf, hf, hf, hf, show ![a, b, c, d] ∘ Fin.succAbove 0 = ![b, c, d] from funext fun j => by fin_cases j <;> rfl,
      show ![a, b, c, d] ∘ Fin.succAbove 1 = ![a, c, d] from funext fun j => by fin_cases j <;> rfl,
      show ![a, b, c, d] ∘ Fin.succAbove 2 = ![a, b, d] from funext fun j => by fin_cases j <;> rfl,
      show ![a, b, c, d] ∘ Fin.succAbove 3 = ![a, b, c] from funext fun j => by fin_cases j <;> rfl]
    simp [sub_eq_add_neg, pow_succ]
  have s2 : ∀ (γ : Γ) (a b : Y), str ![γ • a, γ • b] = γ • str ![a, b] := fun γ a b => by
    rw [← hs]; congr 1; funext j; fin_cases j <;> rfl
  have s3 : ∀ (γ : Γ) (a b c : Y), str ![γ • a, γ • b, γ • c] = γ • str ![a, b, c] := fun γ a b c => by
    rw [← hs]; congr 1; funext j; fin_cases j <;> rfl
  constructor
  · let P : F → Fin 3 → Fin 3 → SC A k 2 := fun x i j => single (str ![p x i, q x i, q x j]) 1 - single (str ![p x i, p x j, q x j]) 1
    have key : ∀ x, sbd 2 (prism str k (p x) (q x)) = single (str (q x)) 1 - single (str (p x)) 1 - (P x 1 2 - P x 0 2 + P x 0 1) := fun x => by
      rw [show q x = ![q x 0, q x 1, q x 2] from funext fun j => by fin_cases j <;> rfl, show p x = ![p x 0, p x 1, p x 2] from
        funext fun j => by fin_cases j <;> rfl]
      simp only [prism, map_add, map_sub, b3, P, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
      abel
    have h0 : ∑ x, ε x • (single (str (p x)) 1 : SC A k 2) = 0 := h.sum_eq_zero 0 fun x => by rw [funext (h.vertex x)]
    have h1 : ∑ x, ε x • P x 1 2 = 0 := h.sum_eq_zero 1 fun x => by
      obtain ⟨-, e⟩ := h.edge x
      simp only [P, e 1 (by decide), e 2 (by decide)]
    have h2 : ∑ x, ε x • P x 0 2 = 0 := h.sum_eq_zero 2 fun x => by
      obtain ⟨-, e⟩ := h.face x
      simp only [P, e 0 (by decide), e 2 (by decide)]
    have e1 : fwd k (forget S A) 2 (cones str k ε v q) = ∑ x, ε x • single (str (q x)) 1 := by
      rw [cones, map_sum]
      refine Finset.sum_congr rfl fun x _ => ?_
      rw [map_zsmul, fwd, lmapDomain_apply, mapDomain_single]; rfl
    have e2 : sbd 2 (prisms str k ε p q) + fwd k (forget S A) 2 (cones str k ε v q) = ∑ x, ε x • P x 0 1 := by
      rw [e1, prisms, map_neg, map_sum, neg_add_eq_sub]
      have : ∀ x, sbd 2 (ε x • prism str k (p x) (q x)) = ε x • single (str (q x)) 1 - ε x • single (str (p x)) 1 -
          (ε x • P x 1 2 - ε x • P x 0 2 + ε x • P x 0 1) := fun x => by
        rw [map_zsmul, key, smul_sub, smul_sub, smul_add, smul_sub]
      simp only [this, Finset.sum_sub_distrib, Finset.sum_add_distrib, h0, h1, h2]
      abel
    rw [e2]
    simp only [P, smul_sub, Finset.sum_sub_distrib]
    refine Submodule.sub_mem _ (h.sum_mem fun x => ?_) (h.sum_mem fun x => ?_)
    all_goals
      obtain ⟨γ, -, e⟩ := h.cross x
      refine ⟨γ, ?_⟩
      rw [(e 0 (by decide)).1, (e 1 (by decide)).2]
      first
        | rw [(e 0 (by decide)).2, s3]
        | rw [(e 1 (by decide)).1, s3]
  · have h0 : ∑ x, ε x • (single (v x, str ![q x 1, q x 2]) 1 : SC (coneOver S A) k 1) = 0 := h.sum_eq_zero 1 fun x => by
      obtain ⟨e0, e⟩ := h.edge x
      rw [e0, (e 1 (by decide)).2, (e 2 (by decide)).2]
    have h1 : ∑ x, ε x • (single (v x, str ![q x 0, q x 2]) 1 : SC (coneOver S A) k 1) = 0 := h.sum_eq_zero 2 fun x => by
      obtain ⟨e0, e⟩ := h.face x
      rw [e0, (e 0 (by decide)).2, (e 2 (by decide)).2]
    have e1 : sbd 1 (cones str k ε v q) = ∑ x, ε x • (single (v x, str ![q x 0, q x 1]) 1 : SC (coneOver S A) k 1) := by
      rw [cones, map_sum]
      simp only [map_zsmul, b2, smul_add, smul_sub, Finset.sum_add_distrib, Finset.sum_sub_distrib, h0, h1]
      abel
    rw [e1]
    refine h.sum_mem (f := fun x => (v x, (str ![q x 0, q x 1] : A.S 1))) fun x => ?_
    obtain ⟨γ, e0, e⟩ := h.cross x
    exact ⟨γ, Prod.ext e0 (by show str _ = γ • str _; rw [(e 0 (by decide)).2, (e 1 (by decide)).2, s2])⟩

end MathlibExt.FlagCycle
