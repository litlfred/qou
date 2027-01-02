import BraidKnotOctonion.BMWPermutation
import BraidKnotOctonion.BMWClosure
import BraidKnotOctonion.BrauerRestrict

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The first tensor factors among more factors

* `exists_incl`: operators on `V^{⊗(n+2)}` act on the first factors of `V^{⊗(m+2)}`, `m ≥ n`. This
  is injective if some linear form takes the value `1`, and it carries strand operators to strand
  operators.
* `cups_strand_ne_zero`: for an operator `c` on `V ⊗ V` such that a linear form takes the value `1`
  on the image of `c`, the product `c_{01} c_{23} ⋯` on disjoint pairs of factors is not zero.
-/

set_option autoImplicit false

namespace QOU.KohnoBCD.BMWTensor

open TensorProduct HeckeTemperleyLieb.YangBaxterBraidAction PairExtension RMatrixBraid Equiv

universe u

section

variable {K V : Type u} [CommRing K] [AddCommGroup V] [Module K V]

lemma tmul_ne_zero_of_form {U W : Type u} [AddCommGroup U] [Module K U] [AddCommGroup W]
    [Module K W] {w : W} {v : U} (hw : w ≠ 0) (φ : U →ₗ[K] K) (hφ : φ v = 1) :
    w ⊗ₜ[K] v ≠ 0 := by
  intro h
  have := congrArg (TensorProduct.rid K W ∘ φ.lTensor W) h
  simp only [Function.comp_apply, LinearMap.lTensor_tmul, TensorProduct.rid_tmul, map_zero, hφ,
    one_smul] at this
  exact hw this

/-- **Operators on the first factors.** -/
theorem exists_incl (φ : V →ₗ[K] K) {v : V} (hφ : φ v = 1) {n m : ℕ} (h : n ≤ m) :
    ∃ f : Module.End K (TPow K V (n + 2)) →ₐ[K] Module.End K (TPow K V (m + 2)),
      Function.Injective f ∧ ∀ (c : Module.End K (V ⊗[K] V)) (i : ℕ), i ≤ n →
        f (strand c n i) = strand c m i := by
  induction m, h using Nat.le_induction with
  | base => exact ⟨AlgHom.id K _, Function.injective_id, fun _ _ _ => rfl⟩
  | succ m hm ih =>
    obtain ⟨f, hf, hs⟩ := ih
    refine ⟨(ext1 V (TPow K V (m + 2))).comp f, ?_, fun c i hi => ?_⟩
    · refine Function.Injective.comp (g := ext1 V (TPow K V (m + 2))) ?_ hf
      refine (injective_iff_map_eq_zero _).2 fun a ha => LinearMap.ext fun w => ?_
      by_contra hw
      exact tmul_ne_zero_of_form hw φ hφ (LinearMap.congr_fun ha (w ⊗ₜ v))
    · exact (congrArg (ext1 V (TPow K V (m + 2))) (hs c i hi)).trans
        (strand_succ c (hi.trans hm)).symm

lemma map_cups_le {A B : Type*} [Ring A] [Ring B] [Algebra K A] [Algebra K B] (φ : A →ₐ[K] B)
    {a b : ℕ} {e : Fin a → A} {e' : Fin b → B} : ∀ k : ℕ,
      (∀ i ≤ 2 * k, φ (eN e i) = eN e' i) → φ (cups e k) = cups e' k
  | 0, h => h 0 le_rfl
  | k + 1, h => by
    rw [cups, cups, map_mul, map_cups_le φ k fun i hi => h i (by omega), h _ (by omega)]

lemma eN_strand (c : Module.End K (V ⊗[K] V)) {n i : ℕ} (h : i ≤ n) :
    eN (fun i : Fin (n + 1) => strand c n i) i = strand c n i := by
  rw [eN, dif_pos (Nat.lt_succ_of_le h)]

/-- **Products over disjoint pairs of factors do not vanish.** -/
theorem cups_strand_ne_zero [Nontrivial K] (φ : V →ₗ[K] K) {v : V} (hφ : φ v = 1)
    {c : Module.End K (V ⊗[K] V)} (ψ : V ⊗[K] V →ₗ[K] K) {x y : V} (hc : ψ (c (x ⊗ₜ y)) = 1)
    {k n : ℕ} (hk : 2 * k ≤ n) :
      cups (fun i : Fin (n + 1) => strand c n i) k ≠ 0 := by
  -- the case without further factors
  have base (k : ℕ) : ∃ w, cups (fun i : Fin (2 * k + 1) => strand c (2 * k) i) k w ≠ 0 := by
    have top (W : Type u) [AddCommGroup W] [Module K W] (w : W) (hw : w ≠ 0)
        (a : Module.End K W) (ha : a w ≠ 0) :
        ext1 V (W ⊗[K] V) (ext1 V W a) (last W c ((w ⊗ₜ x) ⊗ₜ y)) ≠ 0 := by
      have e : ext1 V (W ⊗[K] V) (ext1 V W a) (last W c ((w ⊗ₜ x) ⊗ₜ y)) =
          (TensorProduct.assoc K W V V).symm (a w ⊗ₜ c (x ⊗ₜ y)) := by
        rw [last_tmul]
        induction c (x ⊗ₜ y) using TensorProduct.induction_on with
        | zero => simp only [tmul_zero, map_zero]
        | tmul a b => rfl
        | add p q hp hq => simp only [tmul_add, map_add, hp, hq]
      rw [e]
      exact (LinearEquiv.map_ne_zero_iff _).2 (tmul_ne_zero_of_form ha ψ hc)
    induction k with
    | zero =>
      refine ⟨((1 : K) ⊗ₜ x) ⊗ₜ y, ?_⟩
      have h1 : (1 : K) ⊗ₜ[K] c (x ⊗ₜ y) ≠ 0 := tmul_ne_zero_of_form one_ne_zero ψ hc
      exact fun h => h1 ((LinearEquiv.map_eq_zero_iff (TensorProduct.assoc K K V V).symm).1 h)
    | succ k ih =>
      obtain ⟨w, hw⟩ := ih
      have hw0 : w ≠ 0 := fun h => hw (by rw [h, map_zero])
      refine ⟨(w ⊗ₜ x) ⊗ₜ y, ?_⟩
      have e := map_cups_le (A := Module.End K (TPow K V (2 * k + 2)))
        (B := Module.End K (TPow K V (2 * k + 4)))
        ((ext1 V (TPow K V (2 * k + 3))).comp (ext1 V (TPow K V (2 * k + 2))))
        (e := fun i : Fin (2 * k + 1) => strand c (2 * k) i)
        (e' := fun i : Fin (2 * k + 3) => strand c (2 * k + 2) i) k fun i hi => by
          rw [eN_strand c hi, eN_strand c (by omega)]
          exact (congrArg (ext1 V (TPow K V (2 * k + 3))) (strand_succ c hi).symm).trans
            (strand_succ c (by omega)).symm
      change cups (fun i : Fin (2 * k + 3) => strand c (2 * k + 2) i) (k + 1) _ ≠ 0
      rw [cups, ← e, eN_strand c le_rfl, strand_top]
      exact top _ w hw0 _ hw
  obtain ⟨w, hw⟩ := base k
  obtain ⟨f, hf, hs⟩ := exists_incl φ hφ hk
  have e := map_cups_le f (e := fun i : Fin (2 * k + 1) => strand c (2 * k) i)
    (e' := fun i : Fin (n + 1) => strand c n i) k fun i hi => by
      rw [eN_strand c hi, eN_strand c (hi.trans hk), hs c i hi]
  rw [← e]
  exact fun h => hw (by rw [(injective_iff_map_eq_zero f).1 hf _ h]; rfl)

/-- Two actions of the symmetric group that agree on adjacent transpositions are equal. -/
theorem monoidHom_ext_adjSwap {M : Type*} [Monoid M] {n : ℕ} {P Q : Perm (Fin (n + 1)) →* M}
    (h : ∀ j, P (KZHolonomy.adjSwap j) = Q (KZHolonomy.adjSwap j)) : P = Q := by
  refine MonoidHom.eq_of_eqOn_denseM (Perm.mclosure_swap_castSucc_succ n) ?_
  rintro _ ⟨j, rfl⟩
  exact h j

end

end QOU.KohnoBCD.BMWTensor
