import HeckeTemperleyLieb.TLInfinitePath

/-!
# Elements that act by zero on the infinite paths of a graph

* `revOp`: the anti-automorphism of the Temperley–Lieb algebra that fixes the generators; it fixes
  the Jones–Wenzl projectors (`revOp_jw`);
* `act_eq`: the value of `act x z` at an infinite path `p` is computed on the finite paths, with
  the tail of `p` fixed;
* `act_eq_zero_of_negl`: if `p_k` acts by zero on the finite paths, every negligible element acts
  by zero on the infinite paths.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.TemperleyLiebPath

open Finset QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov MulOpposite
open QOU.HeckeTemperleyLieb.TLNegligible

variable {K : Type*} [CommRing K] {δ : K}

/-! ### The reversal -/

variable (δ) in
/-- The anti-automorphism with `e_i ↦ e_i`, as a map to the opposite algebra. -/
noncomputable def revOp (n : ℕ) : TLFin K δ n →ₐ[K] (TLFin K δ n)ᵐᵒᵖ :=
  lift K δ adjFin (fun i => op (e K δ adjFin i))
    (fun i => by rw [← op_mul, e_sq' δ, op_smul, Algebra.smul_def])
    (fun i j h => by
      rw [← op_mul, ← op_mul, ← mul_assoc, e_adjacent h])
    (fun i j h => by rw [← op_mul, ← op_mul, e_farCommute h])

@[simp] theorem revOp_e (n : ℕ) (i : Fin n) : revOp δ n (e K δ adjFin i) = op (e K δ adjFin i) :=
  lift_e ..

theorem revOp_incl (n : ℕ) (x : TLFin K δ n) :
    revOp δ (n + 1) (incl δ n x) = op (incl δ n (unop (revOp δ n x))) := by
  have h : (revOp δ (n + 1)).comp (incl δ n) =
      (AlgHom.op (incl δ n)).comp (revOp δ n) :=
    hom_ext K δ adjFin _ _ fun i => by
      rw [AlgHom.comp_apply, AlgHom.comp_apply, incl_e, revOp_e, revOp_e]
      simp [incl_e]
  exact AlgHom.congr_fun h x

/-- The reversal fixes the Jones–Wenzl projectors. -/
theorem revOp_jw : ∀ n, revOp δ n (jw δ n) = op (jw δ n)
  | 0 => by rw [jw, map_one, op_one]
  | n + 1 => by
    rw [jw_succ_inverse, map_sub, map_smul, map_mul, map_mul, revOp_incl, revOp_jw n, revOp_e,
      unop_op, ← op_mul, ← op_mul, ← op_smul, ← op_sub, mul_assoc]

/-! ### Finite and infinite paths -/

variable {V : Type*} {A : V → V → Prop} {n : ℕ}

/-- The first `n + 2` vertices. -/
def tr (n : ℕ) (p : IPath A) : Path A n := ⟨fun t => p.1 t.val, fun s t h => by
  have := p.2 s.val; rwa [h] at this⟩

/-- Continue `h` as `p`. -/
def glue (h : Path A n) (p : IPath A) (hl : h.1 (Fin.last _) = p.1 (n + 1)) : IPath A :=
  ⟨fun t => if ht : t < n + 2 then h.1 ⟨t, ht⟩ else p.1 t, fun t => by
    dsimp only
    split_ifs with h1 h2 h2
    · exact h.2 _ _ rfl
    · obtain rfl : t = n + 1 := by omega
      rw [show (⟨n + 1, h1⟩ : Fin (n + 2)) = Fin.last _ from rfl, hl]
      exact p.2 (n + 1)
    · omega
    · exact p.2 t⟩

theorem tr_glue (h : Path A n) (p : IPath A) (hl : h.1 (Fin.last _) = p.1 (n + 1)) :
    tr n (glue h p hl) = h :=
  Subtype.ext (funext fun t => dif_pos t.2)

theorem glue_last (h : Path A n) (p : IPath A) (hl : h.1 (Fin.last _) = p.1 (n + 1)) :
    (glue h p hl).1 (n + 1) = p.1 (n + 1) := by
  rw [← hl]; exact dif_pos (by omega)

theorem glue_glue (h h' : Path A n) (p : IPath A) (hl : h.1 (Fin.last _) = p.1 (n + 1))
    (hl' : h'.1 (Fin.last _) = (glue h p hl).1 (n + 1)) :
    glue h' (glue h p hl) hl' = glue h' p (hl'.trans (glue_last h p hl)) := by
  apply Subtype.ext; funext t
  simp only [glue]
  split_ifs <;> rfl

theorem glue_tr (p : IPath A) : glue (tr n p) p rfl = p := by
  apply Subtype.ext; funext t
  simp only [glue, tr]
  split_ifs <;> rfl

variable [DecidableEq V]

/-- The function of a finite path with the tail of `p` fixed. -/
def tail (n : ℕ) (p : IPath A) (z : IPath A → K) : Path A n → K :=
  fun h => if hl : h.1 (Fin.last _) = p.1 (n + 1) then z (glue h p hl) else 0

theorem tail_glue (h : Path A n) (p : IPath A) (hl : h.1 (Fin.last _) = p.1 (n + 1))
    (z : IPath A → K) : tail n (glue h p hl) z = tail n p z := by
  funext h'
  unfold tail
  by_cases h1 : h'.1 (Fin.last _) = p.1 (n + 1)
  · rw [dif_pos h1, dif_pos (h1.trans (glue_last h p hl).symm), glue_glue]
  · rw [dif_neg h1, dif_neg fun h2 => h1 (h2.trans (glue_last h p hl))]

variable [Fintype V] [DecidableRel A] {w : V → V → K} (hA : ∀ a b, A a b → A b a)
  (hw : ∀ a x, A a x → w a x * w x a = 1) (hδ : ∀ a, ∑ x ∈ univ.filter (A a), w a x = δ)

/-- **The action on infinite paths is computed on finite paths.** -/
theorem act_eq (x : TLFin K δ n) : ∀ (z : IPath A → K) (p : IPath A),
    act hA hw hδ n x z p = wRepE hA hw hδ n (unop (revOp δ n x)) (tail n p z) (tr n p) := by
  induction mem_adjoin_e x using Algebra.adjoin_induction with
  | mem y hy =>
    obtain ⟨i, rfl⟩ := hy
    intro z p
    rw [act_e, revOp_e, unop_op, wRepE_e, cc_apply, cup_apply, wOp_apply]
    have ha : (tr n p).1 (pa i) = p.1 i.val := rfl
    have hc : (tr n p).1 (pc i) = p.1 (i.val + 2) := rfl
    by_cases h : p.1 i.val = p.1 (i.val + 2)
    · rw [dif_pos h, if_pos (by rw [ha, hc]; exact h), cap_apply, sum_filter]
      have e : (del i.val p h).1 i.val = p.1 i.val := del_le _ le_rfl
      refine sum_congr rfl fun x _ => ?_
      by_cases hx : A (p.1 i.val) x
      · have hx' : A ((del i.val p h).1 i.val) x := by rw [e]; exact hx
        have hC : Cnd (tr n p) i x := cnd_of hA _ i h hx
        have hl : (upd (tr n p) i x).1 (Fin.last _) = p.1 (n + 1) :=
          upd_apply_ne _ _ _ (last_ne_pb i)
        rw [dif_pos hx', if_pos (show A ((tr n p).1 (pa i)) x from hx), e, ha]
        unfold tail
        rw [dif_pos hl]
        congr 2
        apply Subtype.ext; funext t
        simp only [glue, upd_val _ _ hC, ins, del]
        by_cases ht : t < n + 2
        · rw [dif_pos ht]
          by_cases h1 : t = i.val + 1
          · rw [if_neg (by omega), if_pos h1, show (⟨t, ht⟩ : Fin (n + 2)) = pb i from Fin.ext h1,
              Function.update_self]
          · rw [Function.update_of_ne fun h2 => h1 (congrArg Fin.val h2)]
            show _ = p.1 t
            split_ifs <;> first | omega | rfl | exact congrArg p.1 (by omega) |
              (obtain rfl : t = i.val + 2 := by omega
               exact h)
        · rw [dif_neg ht]
          have := i.2
          split_ifs <;> first | omega | rfl | exact congrArg p.1 (by omega) |
              (obtain rfl : t = i.val + 2 := by omega
               exact h)
      · rw [dif_neg (by rw [e]; exact hx), if_neg (show ¬ A ((tr n p).1 (pa i)) x from hx)]
    · rw [dif_neg h, if_neg (by rw [ha, hc]; exact h)]
  | algebraMap r =>
    intro z p
    have h1 : act hA hw hδ n (algebraMap K _ r) z p = r * z p := by
      unfold act; rw [AlgHom.commutes]; rfl
    rw [h1, AlgHom.commutes, MulOpposite.algebraMap_apply, unop_op, AlgHom.commutes]
    show _ = r * tail n p z (tr n p)
    unfold tail
    rw [dif_pos (show (tr n p).1 (Fin.last _) = p.1 (n + 1) from rfl), glue_tr]
  | add y y' _ _ hy hz =>
    intro z p
    rw [act_add, Pi.add_apply, hy, hz, map_add, unop_add, map_add]; rfl
  | mul y y' _ _ hy hz =>
    intro z p
    rw [act_mul, hz, map_mul, unop_mul, map_mul, Module.End.mul_apply]
    refine wRepE_loc hA hw hδ _ _ _ _ fun h hh => ?_
    have hl : h.1 (Fin.last _) = p.1 (n + 1) := hh
    conv_lhs => unfold tail
    rw [dif_pos hl, hy, tail_glue, tr_glue]

/-- **Negligible elements act by zero on the infinite paths**, when `p_k` acts by zero on the finite
paths. -/
theorem act_eq_zero_of_negl {ε : K} (T : MarkovTower δ ε) (hε : δ * ε = 1) {k : ℕ}
    (hS : ∀ m ≤ k, JWSpec δ m) (hτ : ∀ m < k, IsUnit (T.τ m (jw δ m)))
    (hk : wRepE (A := A) hA hw hδ k (jw δ k) = 0) (N : ℕ) (x : TLFin K δ N) (hx : Negl T N x) :
    act (A := A) hA hw hδ N x = 0 := by
  have h := eq_zero_of_negl T (fun n => actOp (A := A) hA hw hδ n)
    (fun n x h => unop_injective ((act_incl hA hw hδ n x).trans (congrArg unop h))) hε hS hτ
    (unop_injective (LinearMap.ext fun z => funext fun p => by
      refine (act_eq hA hw hδ (jw δ k) z p).trans ?_
      rw [revOp_jw, unop_op, hk]; rfl)) N x hx
  exact congrArg unop h

end QOU.MathlibExt.TemperleyLiebPath
