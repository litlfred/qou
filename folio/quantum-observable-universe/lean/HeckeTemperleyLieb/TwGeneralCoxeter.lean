import HeckeTemperleyLieb.Matsumoto
import HeckeTemperleyLieb.TwIndependent

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The `T_w` of a general Coxeter system: well-defined, spanning, and a basis modulo one relation

Layer 2 of the Hecke foundation (beans `qou-k4oq`, `qou-phir`), for the algebra
`QOU.MathlibExt.IwahoriHecke.HeckeAlgebra R q M` of an **arbitrary** Coxeter system
`cs : CoxeterSystem M W`, over a commutative ring `R` with no hypothesis on `q`.

In type `A` the basis theorem is already on `main` over any commutative ring
(`QOU.SchurWeyl.HeckeRegularRep.stdBasisAny`, `QOU.Hecke.TwBasis.basisTwOfField`). For a general
Coxeter system the corpus had only the existence of a `T_w` agreeing with every reduced word
(`QOU.IwahoriHecke.Matsumoto.exists_Tw`). This file takes it to spanning and, conditionally, to
the basis.

## What is proved

* `Tw cs q w` — the product of the generators along a chosen reduced word for `w`.
* `Tw_wordProd` — **well-defined**: equal to the product along *every* reduced word for `w`
  (Matsumoto's theorem, `QOU.IwahoriHecke.Matsumoto.matsumoto'`, proved in the corpus for every
  Coxeter system, plus the braid relations of the algebra).
* `Tw_one`, `Tw_simple` — `T_1 = 1`, `T_{s_i} = T_i`.
* `Tw_mul_T_of_lt` / `Tw_mul_T_of_gt` — **the multiplication rule**:
  `T_w T_i = T_{w s_i}` if `ℓ(w s_i) = ℓ(w) + 1`, else `(q − 1) T_w + q T_{w s_i}`.
* `span_Tw_eq_top` — **the `T_w` span `H(W, q)`**, unconditionally.
* `linearIndependent_Tw_of_braid` and `basisTw_of_braid` — the `T_w` are linearly independent,
  hence a basis indexed by `W`, **provided** the right-multiplication operators `Rs i` on the
  free module `W →₀ R` (`QOU.Hecke.TwBasis.Rs`) satisfy the braid relations (`RsBraid cs q`).

## Where the hypothesis is discharged

`RsBraid cs q` — the braid relations of the operators of the regular representation — is proved
for every Coxeter system in `QOU.IwahoriHecke.TwRegular.rsBraid`
(`HeckeTemperleyLieb/TwRegularRepGeneral.lean`), which also states the unconditional basis
`QOU.IwahoriHecke.TwRegular.basisTw`. It is kept as a hypothesis in this file so that the
spanning half and the reduction stay readable on their own, and because the type-`A` route
(`QOU.Hecke.TwBasis.Rs_braid`, `Rs_comm`) discharges it independently.

-- Ref: [humphreys1990] https://doi.org/10.1017/CBO9780511623646 (§7.1–7.3: the multiplication
--   rule, spanning, and the regular representation)
-- Ref: [geckpfeiffer2000] https://doi.org/10.1093/oso/9780198502500.001.0001 (Thm 4.4.6)
-- Ref: [matsumoto1964] DOI 10.1090/S0002-9904-1964-11211-9
-/

set_option autoImplicit false

namespace QOU.IwahoriHecke.TwGeneral

open QOU.MathlibExt.IwahoriHecke QOU.IwahoriHecke.BraidWord QOU.IwahoriHecke.TwMatsumoto

variable {B W : Type*} [Group W] {M : CoxeterMatrix B} (cs : CoxeterSystem M W)
variable {R : Type*} [CommRing R] (q : R)

/-- The Hecke algebra of the Coxeter system's matrix. -/
abbrev H := HeckeAlgebra R q (fun a b => M a b)

/-- `T_w`: the product of the generators along the chosen reduced word for `w`. -/
noncomputable def Tw (w : W) : H (M := M) q := heckeWord q (fun a b => M a b) (redWord cs w)

/-- **`T_w` is well defined**: it is the product along every reduced word for `w`. -/
theorem Tw_wordProd {l : List B} (hl : cs.IsReduced l) :
    Tw cs q (cs.wordProd l) = heckeWord q (fun a b => M a b) l :=
  heckeWord_eq_of_braidEquiv q (fun a b => M a b)
    (QOU.IwahoriHecke.Matsumoto.matsumoto' cs (redWord_isReduced cs _) hl
      (wordProd_redWord cs (cs.wordProd l)))

@[simp] theorem Tw_one : Tw cs q (1 : W) = 1 := by
  have h := Tw_wordProd cs q (l := []) (by simp [CoxeterSystem.IsReduced])
  simpa using h

theorem Tw_simple (i : B) : Tw cs q (cs.simple i) = T R q (fun a b => M a b) i := by
  have hred : cs.IsReduced [i] := by
    simp [CoxeterSystem.IsReduced, cs.length_simple]
  have h := Tw_wordProd cs q hred
  simpa using h

/-- **Ascent**: `T_w T_i = T_{w s_i}` when `ℓ(w s_i) = ℓ(w) + 1`. -/
theorem Tw_mul_T_of_lt (w : W) (i : B) (h : cs.length (w * cs.simple i) = cs.length w + 1) :
    Tw cs q w * T R q (fun a b => M a b) i = Tw cs q (w * cs.simple i) := by
  have hred : cs.IsReduced (redWord cs w ++ [i]) := by
    have hw := redWord_isReduced cs w
    rw [CoxeterSystem.IsReduced] at hw ⊢
    rw [cs.wordProd_append, cs.wordProd_singleton, wordProd_redWord, h, List.length_append,
      List.length_singleton]
    rw [wordProd_redWord] at hw
    omega
  have hprod : cs.wordProd (redWord cs w ++ [i]) = w * cs.simple i := by
    rw [cs.wordProd_append, cs.wordProd_singleton, wordProd_redWord]
  rw [← hprod, Tw_wordProd cs q hred, heckeWord_append, heckeWord_singleton, Tw]

/-- The quadratic relation in the form `T_i² = (q − 1) T_i + q`. -/
theorem T_mul_T (i : B) :
    T R q (fun a b => M a b) i * T R q (fun a b => M a b) i
      = (q - 1) • T R q (fun a b => M a b) i + q • (1 : H (M := M) q) := by
  have h := T_quadratic (R := R) (q := q) (M := fun a b => M a b) i
  have hc := Algebra.commutes (A := H (M := M) q) q (T R q (fun a b => M a b) i)
  rw [Algebra.smul_def, Algebra.smul_def, map_sub, map_one, mul_one]
  have key : (T R q (fun a b => M a b) i - algebraMap R (H (M := M) q) q)
      * (T R q (fun a b => M a b) i + 1)
      = T R q (fun a b => M a b) i * T R q (fun a b => M a b) i
        - ((algebraMap R (H (M := M) q) q - 1) * T R q (fun a b => M a b) i
          + algebraMap R (H (M := M) q) q) := by
    simp only [sub_mul, mul_add, mul_one, one_mul]
    rw [hc]
    abel
  rw [key] at h
  exact sub_eq_zero.mp h

/-- **Descent**: `T_w T_i = (q − 1) T_w + q T_{w s_i}` when `ℓ(w s_i) + 1 = ℓ(w)`. -/
theorem Tw_mul_T_of_gt (w : W) (i : B) (h : cs.length (w * cs.simple i) + 1 = cs.length w) :
    Tw cs q w * T R q (fun a b => M a b) i
      = (q - 1) • Tw cs q w + q • Tw cs q (w * cs.simple i) := by
  have hinv : w * cs.simple i * cs.simple i = w := by
    rw [mul_assoc, cs.simple_mul_simple_self, mul_one]
  have hup : Tw cs q (w * cs.simple i) * T R q (fun a b => M a b) i = Tw cs q w := by
    rw [Tw_mul_T_of_lt cs q _ i (by rw [hinv]; omega), hinv]
  rw [← hup, mul_assoc, T_mul_T, mul_add, mul_smul_comm, mul_smul_comm, mul_one, hup]

/-! ## Spanning -/

/-- The `R`-span of the `T_w`. -/
noncomputable def spanTw : Submodule R (H (M := M) q) := Submodule.span R (Set.range (Tw cs q))

theorem Tw_mul_T_mem (w : W) (i : B) :
    Tw cs q w * T R q (fun a b => M a b) i ∈ spanTw cs q := by
  rcases cs.length_mul_simple w i with h | h
  · rw [Tw_mul_T_of_lt cs q w i h]
    exact Submodule.subset_span ⟨_, rfl⟩
  · rw [Tw_mul_T_of_gt cs q w i h]
    exact Submodule.add_mem _ (Submodule.smul_mem _ _ (Submodule.subset_span ⟨_, rfl⟩))
      (Submodule.smul_mem _ _ (Submodule.subset_span ⟨_, rfl⟩))

/-- The span is closed under right multiplication by every generator. -/
theorem mul_T_mem {x : H (M := M) q} (hx : x ∈ spanTw cs q) (i : B) :
    x * T R q (fun a b => M a b) i ∈ spanTw cs q := by
  induction hx using Submodule.span_induction with
  | mem y hy =>
      obtain ⟨w, rfl⟩ := hy
      exact Tw_mul_T_mem cs q w i
  | zero => simp
  | add a b _ _ ha hb => rw [add_mul]; exact Submodule.add_mem _ ha hb
  | smul c a _ ha => rw [smul_mul_assoc]; exact Submodule.smul_mem _ _ ha

/-- The generators generate the Hecke algebra as an `R`-algebra. -/
theorem adjoin_range_T :
    Algebra.adjoin R (Set.range (T R q (fun a b => M a b))) = ⊤ := by
  let mkH : FreeAlgebra R B →ₐ[R] H (M := M) q := RingQuot.mkAlgHom R (Rel R q (fun a b => M a b))
  have hrange : Set.range (T R q (fun a b => M a b)) = mkH '' Set.range (FreeAlgebra.ι R) := by
    rw [← Set.range_comp]; rfl
  rw [hrange, ← AlgHom.map_adjoin, FreeAlgebra.adjoin_range_ι, Algebra.map_top,
    AlgHom.range_eq_top]
  exact RingQuot.mkAlgHom_surjective R _

/-- The elements that keep the span stable under right multiplication form a subalgebra. -/
noncomputable def stab : Subalgebra R (H (M := M) q) where
  carrier := {a | ∀ x ∈ spanTw cs q, x * a ∈ spanTw cs q}
  mul_mem' {a b} ha hb x hx := by rw [← mul_assoc]; exact hb _ (ha x hx)
  add_mem' {a b} ha hb x hx := by rw [mul_add]; exact Submodule.add_mem _ (ha x hx) (hb x hx)
  algebraMap_mem' c x hx := by
    rw [← Algebra.commutes, ← Algebra.smul_def]; exact Submodule.smul_mem _ _ hx

/-- **The `T_w` span the Hecke algebra of any Coxeter system, over any commutative ring.** -/
theorem span_Tw_eq_top : spanTw cs q = ⊤ := by
  have hle : Algebra.adjoin R (Set.range (T R q (fun a b => M a b))) ≤ stab cs q := by
    rw [Algebra.adjoin_le_iff]
    rintro _ ⟨i, rfl⟩ x hx
    exact mul_T_mem cs q hx i
  rw [adjoin_range_T] at hle
  rw [eq_top_iff]
  intro a _
  have h1 : (1 : H (M := M) q) ∈ spanTw cs q := by
    rw [← Tw_one cs q]; exact Submodule.subset_span ⟨_, rfl⟩
  simpa using hle Algebra.mem_top 1 h1

/-! ## Independence, given the braid relations of the regular representation -/

open QOU.Hecke.TwBasis (Rs Rs_sq applyWord applyWord_one)

/-- **The open input, as a named hypothesis**: the right-multiplication operators `Rs i` on
`W →₀ R` satisfy the braid relations of `M`. Proved in type `A` (`QOU.Hecke.TwBasis.Rs_braid`);
open for a general Coxeter system. -/
def RsBraid : Prop :=
  ∀ i j : B, altProd (Rs cs q i) (Rs cs q j) (M i j) = altProd (Rs cs q j) (Rs cs q i) (M j i)

theorem Rs_quadratic (i : B) :
    (Rs cs q i - algebraMap R (Module.End R (W →₀ R)) q) * (Rs cs q i + 1) = 0 := by
  have h := Rs_sq cs q i
  have e : (Rs cs q i - algebraMap R (Module.End R (W →₀ R)) q) * (Rs cs q i + 1)
      = (Rs cs q i) ∘ₗ (Rs cs q i) - ((q - 1) • Rs cs q i + q • LinearMap.id) := by
    rw [Module.End.mul_eq_comp]
    refine LinearMap.ext fun x => ?_
    simp only [LinearMap.sub_apply, LinearMap.comp_apply, LinearMap.add_apply, map_add,
      Module.algebraMap_end_apply, LinearMap.smul_apply, LinearMap.id_apply,
      Module.End.one_apply]
    module
  rw [e, h]; first | abel | module

/-- The regular representation `H(W, q) → End_R (W →₀ R)`, `T_i ↦ Rs i`, given `RsBraid`. -/
noncomputable def regRep (hb : RsBraid cs q) : H (M := M) q →ₐ[R] Module.End R (W →₀ R) :=
  lift R q (fun a b => M a b) (Rs cs q) (Rs_quadratic cs q) hb

theorem regRep_heckeWord (hb : RsBraid cs q) (l : List B) (x : W →₀ R) :
    regRep cs q hb (heckeWord q (fun a b => M a b) l) x = applyWord cs q l.reverse x := by
  induction l generalizing x with
  | nil => rw [heckeWord_nil, map_one]; rfl
  | cons i l ih =>
      rw [heckeWord_cons, map_mul, Module.End.mul_apply, ih, regRep, lift_T, List.reverse_cons]
      simp [applyWord, List.foldl_append]

/-- `T_w` acts on `T_1` to give the basis vector at `w⁻¹`. -/
theorem regRep_Tw_one (hb : RsBraid cs q) (w : W) :
    regRep cs q hb (Tw cs q w) (Finsupp.single 1 1) = Finsupp.single w⁻¹ 1 := by
  rw [Tw, regRep_heckeWord, applyWord_one cs q _ ((redWord_isReduced cs w).reverse),
    cs.wordProd_reverse, wordProd_redWord]

/-- **The `T_w` are linearly independent**, given `RsBraid`. -/
theorem linearIndependent_Tw_of_braid (hb : RsBraid cs q) : LinearIndependent R (Tw cs q) := by
  let φ : H (M := M) q →ₗ[R] (W →₀ R) :=
    (LinearMap.applyₗ (Finsupp.single (1 : W) (1 : R))).comp (regRep cs q hb).toLinearMap
  refine LinearIndependent.of_comp φ ?_
  have hcomp : φ ∘ Tw cs q = (fun w : W => Finsupp.single w (1 : R)) ∘ (fun w => w⁻¹) := by
    funext w; exact regRep_Tw_one cs q hb w
  rw [hcomp]
  exact (Finsupp.linearIndependent_single_one R W).comp _ inv_injective

/-- **The `T_w` basis of the Hecke algebra of a Coxeter system**, given `RsBraid`. -/
noncomputable def basisTw_of_braid (hb : RsBraid cs q) : Module.Basis W R (H (M := M) q) :=
  Module.Basis.mk (linearIndependent_Tw_of_braid cs q hb) (by rw [← spanTw, span_Tw_eq_top])

@[simp] theorem basisTw_of_braid_apply (hb : RsBraid cs q) (w : W) :
    basisTw_of_braid cs q hb w = Tw cs q w := by
  simp [basisTw_of_braid]

end QOU.IwahoriHecke.TwGeneral
