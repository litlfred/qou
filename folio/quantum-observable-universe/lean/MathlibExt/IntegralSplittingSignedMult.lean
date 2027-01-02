/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.IntegralSplittingSigned
import MathlibExt.IntegralSplittingInvariants

set_option autoImplicit false

/-!
# Representations of `G × {1, -1}` and their restrictions to `G`

Let `c` be the action of `(1, -1)` on a module `E` with a linear action of `G × {1, -1}`.

* `signed_mult_iff`: the module `M_r^ε` of `S.signed` consists of the elements of `M_r` for `G` on which `c` is `1` or `-1`.
* `multRes`: if `2` is a unit, `M_r` is the direct sum of `M_r⁺` and `M_r⁻`.
* `rank_prod_top`, `rank_prod_bot`: the ranks of the fixed vectors of `H × {1, -1}` and `H × 1`.
-/

namespace MathlibExt.IntegralSplitting

variable {G : Type*} [Group G] [Fintype G] {ι : Type*} [Fintype ι] [DecidableEq ι] (S : IntegralSplitting G ι)
variable {R : Type*} [CommRing R] {E : Type*} [AddCommGroup E] [Module R E] (ρ : Representation R (G × ℤˣ) E)

/-- The restriction to `G`. -/
def res : Representation R G E := ρ.comp (MonoidHom.inl G ℤˣ)

omit [Fintype G] in
theorem res_apply (g : G) : res ρ g = ρ (g, 1) := rfl

omit [Fintype G] in
theorem apply_mk (g : G) (s : ℤˣ) (a : E) : ρ (g, s) a = ρ (g, 1) (ρ (1, s) a) := by
  rw [← Module.End.mul_apply, ← map_mul, Prod.mk_mul_mk, mul_one, one_mul]

omit [Fintype G] in
theorem comm_mk (g : G) (s : ℤˣ) (a : E) : ρ (1, s) (ρ (g, 1) a) = ρ (g, 1) (ρ (1, s) a) := by
  rw [← apply_mk, ← Module.End.mul_apply, ← map_mul, Prod.mk_mul_mk, mul_one, one_mul]

omit [Fintype G] in
theorem neg_neg_apply (a : E) : ρ (1, -1) (ρ (1, -1) a) = a := by
  rw [← Module.End.mul_apply, ← map_mul, Prod.mk_mul_mk, mul_one, neg_mul_neg, mul_one]
  exact LinearMap.congr_fun (map_one ρ) a

theorem par_one (ε : Fin 2) : par ε 1 = 1 := by unfold par; simp

omit [DecidableEq ι] in
theorem signed_mult_iff (r : ι) (ε : Fin 2) (v : Fin (S.d r) → E) :
    v ∈ S.signed.Mult ρ (r, ε) ↔ v ∈ S.Mult (res ρ) r ∧ ∀ i, ρ (1, -1) (v i) = (par ε (-1) : R) • v i := by
  have hc : ∀ (g : G) (s : ℤˣ) (i : Fin (S.d r)), ∑ k, ((S.signed.c (r, ε) (g, s) k i : ℤ) : R) • v k =
      (par ε s : R) • ∑ k, (S.c r g k i : R) • v k := fun g s i => by
    rw [Finset.smul_sum]
    refine Finset.sum_congr rfl fun k _ => ?_
    change ((par ε s * S.c r g k i : ℤ) : R) • v k = _
    rw [Int.cast_mul, mul_smul]
  constructor
  · intro h
    refine ⟨fun g i => ?_, fun i => ?_⟩
    · have h1 := (h (g, 1) i).trans (hc g 1 i)
      rwa [par_one, Int.cast_one, one_smul] at h1
    · have h1 := (h (1, -1) i).trans (hc 1 (-1) i)
      rw [h1]
      congr 1
      simp [S.c_one]
  · rintro ⟨h1, h2⟩ ⟨g, s⟩ i
    refine Eq.trans ?_ (hc g s i).symm
    rw [apply_mk]
    have h3 : ρ (1, s) (v i) = (par ε s : R) • v i := by
      rcases Int.units_eq_one_or s with rfl | rfl
      · rw [par_one, Int.cast_one, one_smul]; exact LinearMap.congr_fun (map_one ρ) _
      · exact h2 i
    rw [h3, map_smul]
    exact congrArg _ (h1 g i)

/-- **Each type splits into two parities**: `M_r = M_r⁺ ⊕ M_r⁻`, if `2` has the inverse `w`. -/
def multRes (w : R) (hw : w * 2 = 1) (r : ι) : (S.signed.Mult ρ (r, 0) × S.signed.Mult ρ (r, 1)) ≃ₗ[R] S.Mult (res ρ) r where
  toFun p := ⟨fun i => (p.1.1 : Fin (S.d r) → E) i + (p.2.1 : Fin (S.d r) → E) i,
    Submodule.add_mem _ ((S.signed_mult_iff ρ r 0 _).1 p.1.2).1 ((S.signed_mult_iff ρ r 1 _).1 p.2.2).1⟩
  map_add' p q := Subtype.ext <| funext fun i => add_add_add_comm _ _ _ _
  map_smul' a p := Subtype.ext <| funext fun i => (smul_add a _ _).symm
  invFun v := by
    have hc : (fun i => ρ (1, -1) ((v : Fin (S.d r) → E) i)) ∈ S.Mult (res ρ) r := fun g i => by
      rw [res_apply, ← comm_mk]
      have := v.2 g i
      rw [res_apply] at this
      rw [this, map_sum]
      simp only [map_smul]
    refine (⟨fun i => w • ((v : Fin (S.d r) → E) i + ρ (1, -1) ((v : Fin (S.d r) → E) i)), ?_⟩,
      ⟨fun i => w • ((v : Fin (S.d r) → E) i - ρ (1, -1) ((v : Fin (S.d r) → E) i)), ?_⟩)
    · refine (S.signed_mult_iff ρ r 0 _).2 ⟨Submodule.smul_mem _ w (Submodule.add_mem _ v.2 hc), fun i => ?_⟩
      rw [map_smul, map_add, neg_neg_apply, show par 0 (-1) = 1 from rfl, Int.cast_one, one_smul, add_comm]
    · refine (S.signed_mult_iff ρ r 1 _).2 ⟨Submodule.smul_mem _ w (Submodule.sub_mem _ v.2 hc), fun i => ?_⟩
      rw [map_smul, map_sub, neg_neg_apply, show par 1 (-1) = -1 from rfl, Int.cast_neg, Int.cast_one, neg_smul, one_smul, ← smul_neg,
        neg_sub]
  left_inv p := by
    have h1 := ((S.signed_mult_iff ρ r 0 _).1 p.1.2).2
    have h2 := ((S.signed_mult_iff ρ r 1 _).1 p.2.2).2
    refine Prod.ext (Subtype.ext <| funext fun i => ?_) (Subtype.ext <| funext fun i => ?_)
    · have a1 := h1 i; have a2 := h2 i
      rw [show par 0 (-1) = 1 from rfl, Int.cast_one, one_smul] at a1
      rw [show par 1 (-1) = -1 from rfl, Int.cast_neg, Int.cast_one, neg_smul, one_smul] at a2
      change w • ((p.1.1 : Fin (S.d r) → E) i + (p.2.1 : Fin (S.d r) → E) i +
        ρ (1, -1) ((p.1.1 : Fin (S.d r) → E) i + (p.2.1 : Fin (S.d r) → E) i)) = (p.1.1 : Fin (S.d r) → E) i
      rw [map_add, a1, a2, show ∀ x y : E, x + y + (x + -y) = (2 : R) • x from fun x y => by rw [two_smul]; abel, smul_smul, hw, one_smul]
    · have a1 := h1 i; have a2 := h2 i
      rw [show par 0 (-1) = 1 from rfl, Int.cast_one, one_smul] at a1
      rw [show par 1 (-1) = -1 from rfl, Int.cast_neg, Int.cast_one, neg_smul, one_smul] at a2
      change w • ((p.1.1 : Fin (S.d r) → E) i + (p.2.1 : Fin (S.d r) → E) i -
        ρ (1, -1) ((p.1.1 : Fin (S.d r) → E) i + (p.2.1 : Fin (S.d r) → E) i)) = (p.2.1 : Fin (S.d r) → E) i
      rw [map_add, a1, a2, show ∀ x y : E, x + y - (x + -y) = (2 : R) • y from fun x y => by rw [two_smul]; abel, smul_smul, hw, one_smul]
  right_inv v := Subtype.ext <| funext fun i => by
    change w • ((v : Fin (S.d r) → E) i + ρ (1, -1) ((v : Fin (S.d r) → E) i)) +
      w • ((v : Fin (S.d r) → E) i - ρ (1, -1) ((v : Fin (S.d r) → E) i)) = (v : Fin (S.d r) → E) i
    rw [← smul_add, show ∀ x y : E, x + y + (x - y) = (2 : R) • x from fun x y => by rw [two_smul]; abel, smul_smul, hw, one_smul]

/-- The representation of `G × {1, -1}` in which `(1, -1)` acts by a given involution `c` that commutes with `G`. -/
def withInvolution (ρ : Representation R G E) (c : E →ₗ[R] E) (h2 : ∀ a, c (c a) = a) (hc : ∀ g a, c (ρ g a) = ρ g (c a)) :
    Representation R (G × ℤˣ) E where
  toFun p := if p.2 = 1 then ρ p.1 else ρ p.1 ∘ₗ c
  map_one' := by rw [if_pos (show (1 : G × ℤˣ).2 = 1 from rfl)]; exact map_one ρ
  map_mul' := by
    rintro ⟨g, s⟩ ⟨h, t⟩
    have hn : (-1 : ℤˣ) ≠ 1 := by decide
    ext a
    rcases Int.units_eq_one_or s with rfl | rfl <;> rcases Int.units_eq_one_or t with rfl | rfl <;>
      simp [hn, map_mul, hc, h2]

/-! ## The subgroups `H × 1` and `H × {1, -1}` -/

variable (H : Subgroup G)

omit [Fintype G] in
theorem fixed_prod_bot : fixed ρ (H.prod ⊥) = fixed (res ρ) H := by
  ext a
  constructor
  · exact fun h g hg => h (g, 1) ⟨hg, rfl⟩
  · rintro h ⟨g, s⟩ ⟨hg, hs⟩
    obtain rfl : s = 1 := hs
    exact h g hg

omit [DecidableEq ι] in
theorem signed_sum (r : ι) (ε : Fin 2) (g : G) (s : ℤˣ) (v : Fin (S.d r) → ℤ) (k : Fin (S.d r)) :
    ∑ i, S.signed.c (r, ε) (g, s) k i * v i = par ε s * ∑ i, S.c r g k i * v i := by
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun _ _ => mul_assoc _ _ _

omit [DecidableEq ι] in
theorem rank_prod_bot (r : ι) (ε : Fin 2) :
    Module.finrank ℤ (S.signed.fixedInt (H.prod ⊥) (r, ε)) = Module.finrank ℤ (S.fixedInt H r) := by
  have h : S.signed.fixedInt (H.prod ⊥) (r, ε) = S.fixedInt H r := by
    ext v
    constructor
    · intro h g hg k
      have h1 := (S.signed_sum r ε g 1 v k).symm.trans (h (g, 1) ⟨hg, rfl⟩ k)
      rwa [par_one, one_mul] at h1
    · rintro h ⟨g, s⟩ ⟨hg, hs⟩ k
      obtain rfl : s = 1 := hs
      refine (S.signed_sum r ε g 1 v k).trans ?_
      rw [par_one, one_mul]
      exact h g hg k
  rw [h]; rfl

omit [DecidableEq ι] in
theorem rank_prod_top (r : ι) (ε : Fin 2) :
    Module.finrank ℤ (S.signed.fixedInt (H.prod ⊤) (r, ε)) = if ε = 0 then Module.finrank ℤ (S.fixedInt H r) else 0 := by
  split_ifs with hε
  · subst hε
    have h : S.signed.fixedInt (H.prod ⊤) (r, 0) = S.fixedInt H r := by
      ext v
      constructor
      · intro h g hg k
        have h1 := (S.signed_sum r 0 g 1 v k).symm.trans (h (g, 1) ⟨hg, trivial⟩ k)
        rwa [par_one, one_mul] at h1
      · rintro h ⟨g, s⟩ ⟨hg, -⟩ k
        refine (S.signed_sum r 0 g s v k).trans ?_
        rw [show par 0 s = 1 from rfl, one_mul]
        exact h g hg k
    rw [h]; rfl
  · have h : S.signed.fixedInt (H.prod ⊤) (r, ε) = ⊥ := by
      rw [eq_bot_iff]
      intro v hv
      refine (Submodule.mem_bot ℤ).2 (funext fun k => ?_)
      have h1 := (S.signed_sum r ε 1 (-1) v k).symm.trans (hv (1, -1) ⟨H.one_mem, trivial⟩ k)
      have h2 : ∑ i, S.c r 1 k i * v i = v k := by
        have hk : ∀ k' i : Fin (S.d r), S.c r 1 k' i = if k' = i then 1 else 0 := S.c_one r
        simp only [hk k, ite_mul, one_mul, zero_mul]
        exact (Finset.sum_ite_eq Finset.univ (k : Fin (S.d r)) (fun x => v x)).trans (if_pos (Finset.mem_univ _))
      rw [h2, show par ε (-1) = -1 by unfold par; rw [if_neg hε]; rfl] at h1
      change v k = 0
      linarith
    rw [h, finrank_bot]

end MathlibExt.IntegralSplitting
