import BraidKnotOctonion.SchurWeylUniform.CommutantLarge

/-!
# The commutant of the Hecke algebra on `(R^d)^{⊗n}`, for every `d`

`R` is a commutative ring, `q` a unit, and `1 + q² + ⋯ + q^{2(k-1)}` a unit for `k ≤ n = m + 1`. An
operator on `(R^d)^{⊗n}` commutes with the braidings `Ř_a` exactly when it is in the image of
`U_q(gl_d)` (`mem_uAlg_iff`).

For `n ≤ d` this is `mem_uAlg_of_commute`. For `d < n` choose `D ≥ n` and put `R^d` in `R^D` as the
span of the first `d` vectors, with inclusion `up` and projection `down` on the tensor powers. They
commute with the braidings, so `T ↦ up ∘ T ∘ down` sends an operator that commutes with the
braidings of `(R^d)^{⊗n}` to one that commutes with those of `(R^D)^{⊗n}`, which is in the image of
`U_q(gl_D)`. It remains to see that `down ∘ X ∘ up` is in the image of `U_q(gl_d)` for `X` in the
image of `U_q(gl_D)` (`down_comp_up_mem`). By the relations of `U_q(gl_D)`, `X ∘ up` is a sum of
products `E_{i_1} ⋯ E_{i_k} ∘ up ∘ b` with `b` in the image of `U_q(gl_d)` (`Tri`): an `F_i` moves
through the `E`'s and then acts on `up`, as `F_i` of `U_q(gl_d)` if `i + 1 < d`, and as `0`
otherwise. And `down ∘ E_i` is `E_i ∘ down` if `i + 1 < d`, and `0` otherwise.

-- Ref: [jimbo1986] M. Jimbo, Lett. Math. Phys. 11 (1986) 247–252.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.UniformDuality

open Finset QOU.IwahoriHecke.TensorEmbedGLEnd QOU.SchurWeyl.QuantumGLEnd
open QOU.SchurWeyl.UniformSplitting QOU.BraidKnot.SeminormalGeneral
open QOU.SchurWeyl.QuantumGL (content)
open QOU.SchurWeyl.QuantumGLRing (Tensor weightEnd)

noncomputable section

variable {R : Type*} [CommRing R] {d D n m : ℕ} {q : Rˣ} (hD : d ≤ D)

/-! ### The inclusion and the projection -/

variable (R n) in
/-- The inclusion of `(R^d)^{⊗n}` in `(R^D)^{⊗n}`. -/
def up : Tensor R d n →ₗ[R] Tensor R D n :=
  (Pi.basisFun R _).constr R fun c => δ (Fin.castLE hD ∘ c)

variable (R n) in
/-- The projection of `(R^D)^{⊗n}` onto `(R^d)^{⊗n}`. -/
def down : Tensor R D n →ₗ[R] Tensor R d n := LinearMap.funLeft R R fun c => Fin.castLE hD ∘ c

theorem up_δ (c : Fin n → Fin d) : up R n hD (δ c) = δ (Fin.castLE hD ∘ c) := by
  rw [up, show (δ c : _ → R) = Pi.basisFun R _ c from (Pi.basisFun_apply R _ c).symm,
    Module.Basis.constr_basis]

theorem castLE_comp_inj {c c' : Fin n → Fin d} (h : Fin.castLE hD ∘ c = Fin.castLE hD ∘ c') :
    c = c' :=
  funext fun k => Fin.castLE_injective hD (congrFun h k)

theorem down_δ (c : Fin n → Fin d) : down R n hD (δ (Fin.castLE hD ∘ c)) = δ c := by
  funext x
  change (δ (Fin.castLE hD ∘ c) : Tensor R D n) (Fin.castLE hD ∘ x) = _
  by_cases h : x = c
  · rw [h, δ, δ, Pi.single_eq_same, Pi.single_eq_same]
  · rw [δ, δ, Pi.single_eq_of_ne h, Pi.single_eq_of_ne fun e => h (castLE_comp_inj hD e)]

theorem down_δ_of_le {c : Fin n → Fin D} {k : Fin n} (hk : d ≤ c k) : down R n hD (δ c) = 0 := by
  funext x
  change (δ c : Tensor R D n) (Fin.castLE hD ∘ x) = 0
  rw [δ, Pi.single_eq_of_ne]
  intro e
  have := congrArg Fin.val (congrFun e k)
  rw [Function.comp_apply, Fin.coe_castLE] at this
  have := (x k).isLt
  omega

theorem word_cases (c : Fin n → Fin D) : (∃ c' : Fin n → Fin d, c = Fin.castLE hD ∘ c') ∨
    ∃ k, d ≤ c k := by
  by_cases h : ∃ k, d ≤ c k
  · exact Or.inr h
  · push_neg at h
    exact Or.inl ⟨fun k => ⟨c k, h k⟩, funext fun k => Fin.ext rfl⟩

theorem down_comp_up : down R n hD ∘ₗ up R n hD = LinearMap.id :=
  (Pi.basisFun R _).ext fun c => by
    rw [Pi.basisFun_apply]
    change down R n hD (up R n hD (δ c)) = δ c
    rw [up_δ, down_δ]

/-! ### Compatibility with the operators -/

theorem update_castLE (c : Fin n → Fin d) (s : Fin n) (v : Fin d) :
    Function.update (Fin.castLE hD ∘ c) s (Fin.castLE hD v)
      = Fin.castLE hD ∘ Function.update c s v :=
  (Function.comp_update _ _ _ _).symm

theorem siteOpE_up {u v : Fin d} {w : Fin d → R} {w' : Fin D → R}
    (hw : ∀ x, w' (Fin.castLE hD x) = w x) :
    siteOpE (Fin.castLE hD u) (Fin.castLE hD v) w' ∘ₗ up R n hD = up R n hD ∘ₗ siteOpE u v w := by
  refine (Pi.basisFun R _).ext fun c => ?_
  rw [Pi.basisFun_apply]
  change siteOpE _ _ w' (up R n hD (δ c)) = up R n hD (siteOpE u v w (δ c))
  rw [up_δ, siteOpE, siteOpE, LinearMap.sum_apply, LinearMap.sum_apply, map_sum]
  refine sum_congr rfl fun s _ => ?_
  rw [siteTermE_δ, siteTermE_δ]
  by_cases h : c s = u
  · rw [if_pos h, if_pos (by rw [Function.comp_apply, h]), map_smul, up_δ, update_castLE]
    simp only [Function.comp_apply, hw]
  · have h' : ¬ (Fin.castLE hD ∘ c) s = Fin.castLE hD u := fun e => h (Fin.castLE_injective hD e)
    rw [if_neg h, if_neg h', map_zero]

theorem down_siteOpE {u v : Fin d} {w : Fin d → R} {w' : Fin D → R}
    (hw : ∀ x, w' (Fin.castLE hD x) = w x) :
    down R n hD ∘ₗ siteOpE (Fin.castLE hD u) (Fin.castLE hD v) w'
      = siteOpE u v w ∘ₗ down R n hD := by
  refine (Pi.basisFun R _).ext fun c => ?_
  rw [Pi.basisFun_apply]
  change down R n hD (siteOpE _ _ w' (δ c)) = siteOpE u v w (down R n hD (δ c))
  rcases word_cases hD c with ⟨c, rfl⟩ | ⟨k, hk⟩
  · have h := LinearMap.congr_fun (siteOpE_up (n := n) hD (u := u) (v := v) hw) (δ c)
    rw [LinearMap.comp_apply, LinearMap.comp_apply, up_δ] at h
    rw [h, down_δ]
    exact LinearMap.congr_fun (down_comp_up hD) _
  · rw [down_δ_of_le hD hk, map_zero, siteOpE, LinearMap.sum_apply, map_sum]
    refine sum_eq_zero fun s _ => ?_
    rw [siteTermE_δ]
    split_ifs with h
    · rw [map_smul, down_δ_of_le hD (k := k), smul_zero]
      rw [Function.update_of_ne]
      · exact hk
      · rintro rfl
        rw [h, Fin.coe_castLE] at hk
        have := u.isLt
        omega
    · rw [map_zero]

/-- A move to a letter outside `R^d` is killed by the projection. -/
theorem down_siteOpE_of_le {u v : Fin D} (hv : d ≤ v) (w : Fin D → R) :
    down R n hD ∘ₗ siteOpE u v w = 0 := by
  refine (Pi.basisFun R _).ext fun c => ?_
  rw [Pi.basisFun_apply]
  change down R n hD (siteOpE u v w (δ c)) = 0
  rw [siteOpE, LinearMap.sum_apply, map_sum]
  refine sum_eq_zero fun s _ => ?_
  rw [siteTermE_δ]
  split_ifs
  · rw [map_smul, down_δ_of_le hD (k := s), smul_zero]
    rwa [Function.update_self]
  · rw [map_zero]

/-- A move from a letter outside `R^d` kills the inclusion. -/
theorem siteOpE_up_of_le {u v : Fin D} (hu : d ≤ u) (w : Fin D → R) :
    siteOpE u v w ∘ₗ up R n hD = 0 := by
  refine (Pi.basisFun R _).ext fun c => ?_
  rw [Pi.basisFun_apply]
  change siteOpE u v w (up R n hD (δ c)) = 0
  rw [up_δ]
  refine siteOpE_eq_zero ?_
  rw [content, card_eq_zero, filter_eq_empty_iff]
  intro k _ e
  have := congrArg Fin.val e
  rw [Function.comp_apply, Fin.coe_castLE] at this
  have := (c k).isLt
  omega

theorem diagE_up (f : (Fin n → Fin D) → R) :
    diagE f ∘ₗ up R n hD = up R n hD ∘ₗ diagE fun c => f (Fin.castLE hD ∘ c) := by
  refine (Pi.basisFun R _).ext fun c => ?_
  rw [Pi.basisFun_apply]
  change diagE f (up R n hD (δ c)) = up R n hD (diagE _ (δ c))
  rw [up_δ, diagE_δ, diagE_δ, map_smul, up_δ]

theorem kap_castLE (a b : R) (i j x : Fin d) :
    kap a b (Fin.castLE hD i) (Fin.castLE hD j) (Fin.castLE hD x) = kap a b i j x := by
  simp only [kap, (Fin.castLE_injective hD).eq_iff]

/-- The content of a word in the first `d` letters. -/
theorem content_castLE (c : Fin n → Fin d) (x : Fin D) :
    content (Fin.castLE hD ∘ c) x = if h : (x : ℕ) < d then content c ⟨x, h⟩ else 0 := by
  split_ifs with h
  · rw [content, content]
    congr 1
    ext k
    rw [mem_filter, mem_filter, Fin.ext_iff, Fin.ext_iff]; rfl
  · rw [content, card_eq_zero, filter_eq_empty_iff]
    intro k _ e
    have := congrArg Fin.val e
    rw [Function.comp_apply, Fin.coe_castLE] at this
    have := (c k).isLt
    omega

/-! ### The braidings -/

theorem bE_up (a : Fin m) : bE q a ∘ₗ up R (m + 1) hD = up R (m + 1) hD ∘ₗ bE q a := by
  refine (Pi.basisFun R _).ext fun c => ?_
  rw [Pi.basisFun_apply]
  change bE q a (up R _ hD (δ c)) = up R _ hD (bE q a (δ c))
  rw [up_δ, bE_δ, bE_δ, rVal, rVal]
  have h1 : (Fin.castLE hD ∘ c) a.castSucc = (Fin.castLE hD ∘ c) a.succ
      ↔ c a.castSucc = c a.succ := (Fin.castLE_injective hD).eq_iff
  have h2 : (Fin.castLE hD ∘ c) a.castSucc < (Fin.castLE hD ∘ c) a.succ
      ↔ c a.castSucc < c a.succ := Iff.rfl
  simp only [h1, h2]
  split_ifs <;> simp only [map_add, map_smul, up_δ, Function.comp_assoc]

theorem bE_down (a : Fin m) : bE q a ∘ₗ down R (m + 1) hD = down R (m + 1) hD ∘ₗ bE q a := by
  refine (Pi.basisFun R _).ext fun c => ?_
  rw [Pi.basisFun_apply]
  change bE q a (down R _ hD (δ c)) = down R _ hD (bE q a (δ c))
  rcases word_cases hD c with ⟨c, rfl⟩ | ⟨k, hk⟩
  · have h := LinearMap.congr_fun (bE_up (q := q) (R := R) hD a) (δ c)
    rw [LinearMap.comp_apply, LinearMap.comp_apply, up_δ] at h
    rw [h, down_δ]
    exact (LinearMap.congr_fun (down_comp_up hD) _).symm
  · have h1 : down R (m + 1) hD (δ (c ∘ Equiv.swap a.castSucc a.succ)) = 0 :=
      down_δ_of_le hD (k := Equiv.swap a.castSucc a.succ k) (by
        rwa [Function.comp_apply, Equiv.swap_apply_self])
    rw [down_δ_of_le hD hk, map_zero, bE_δ, rVal]
    split_ifs <;> simp only [map_add, map_smul, h1, down_δ_of_le hD hk, smul_zero, add_zero]

/-! ### The triangular form of `X ∘ up` -/

/-- The operators `(R^d)^{⊗n} → (R^D)^{⊗n}` that are sums of products `E ⋯ E ∘ up ∘ b`, `b` in the
image of `U_q(gl_d)`. -/
inductive Tri (q : Rˣ) (m : ℕ) : (Tensor R d (m + 1) →ₗ[R] Tensor R D (m + 1)) → Prop
  | base (b : Module.End R (Tensor R d (m + 1))) (hb : b ∈ uAlg (R := R) d m q) :
      Tri q m (up R (m + 1) hD ∘ₗ b)
  | raise (i j : Fin D) (hij : (j : ℕ) = i + 1) (x : Tensor R d (m + 1) →ₗ[R] Tensor R D (m + 1)) :
      Tri q m x → Tri q m (rE q (m + 1) i j ∘ₗ x)
  | add (x y : Tensor R d (m + 1) →ₗ[R] Tensor R D (m + 1)) :
      Tri q m x → Tri q m y → Tri q m (x + y)
  | smul (r : R) (x : Tensor R d (m + 1) →ₗ[R] Tensor R D (m + 1)) : Tri q m x → Tri q m (r • x)

variable {hD}

theorem Tri.diag {x : Tensor R d (m + 1) →ₗ[R] Tensor R D (m + 1)} (hx : Tri hD q m x) :
    ∀ f : (Fin D → ℕ) → R, Tri hD q m (diagE (fun c => f (content c)) ∘ₗ x) := by
  induction hx with
  | base b hb =>
    intro f
    rw [← LinearMap.comp_assoc, diagE_up, LinearMap.comp_assoc]
    refine .base _ (Subalgebra.mul_mem _ ?_ hb)
    have h := diag_mem (R := R) (q := q) (m := m) (d := d) fun μ =>
      f fun x => if h : (x : ℕ) < d then μ ⟨x, h⟩ else 0
    refine (congrArg (· ∈ uAlg (R := R) d m q) (congrArg diagE (funext fun c => ?_))).mp h
    exact congrArg f (funext fun x => (content_castLE hD c x).symm)
  | raise i j hij x _ ih =>
    intro f
    have h := siteOpE_mul_diag (n := m + 1) (Adj.ne (Or.inl hij : Adj i j))
      (kap (q : R) ((q⁻¹ : Rˣ) : R) i j) f
    have h' : diagE (fun c => f (content c)) ∘ₗ (rE q (m + 1) i j ∘ₗ x)
        = rE q (m + 1) i j ∘ₗ (diagE (fun c => f (move (content c) i j)) ∘ₗ x) := by
      rw [← LinearMap.comp_assoc, ← LinearMap.comp_assoc]
      exact congrArg (· ∘ₗ x) h
    rw [h']
    exact .raise i j hij _ (ih fun μ => f (move μ i j))
  | add x y _ _ h1 h2 =>
    intro f
    rw [LinearMap.comp_add]; exact .add _ _ (h1 f) (h2 f)
  | smul r x _ h =>
    intro f
    rw [LinearMap.comp_smul]; exact .smul _ _ (h f)

theorem Tri.lower {x : Tensor R d (m + 1) →ₗ[R] Tensor R D (m + 1)} (hx : Tri hD q m x)
    {i j : Fin D} (hij : (j : ℕ) = i + 1) : Tri hD q m (lE q (m + 1) i j ∘ₗ x) := by
  induction hx with
  | base b hb =>
    rw [← LinearMap.comp_assoc]
    by_cases hj : (j : ℕ) < d
    · have h := siteOpE_up (R := R) (n := m + 1) hD (u := ⟨j, hj⟩) (v := ⟨i, by omega⟩)
        (kap_castLE hD (q : R) ((q⁻¹ : Rˣ) : R) ⟨i, by omega⟩ ⟨j, hj⟩)
      have h' : lE q (m + 1) i j ∘ₗ up R (m + 1) hD
          = up R (m + 1) hD ∘ₗ lE q (m + 1) (⟨i, by omega⟩ : Fin d) ⟨j, hj⟩ := h
      rw [h', LinearMap.comp_assoc]
      exact .base _ (Subalgebra.mul_mem _ (lE_mem hij) hb)
    · have h' : lE q (m + 1) i j ∘ₗ up R (m + 1) hD = 0 :=
        siteOpE_up_of_le hD (not_lt.1 hj) _
      have h0 := Tri.base (R := R) (hD := hD) (q := q) (m := m) 0 (zero_mem _)
      rw [LinearMap.comp_zero] at h0
      rwa [h', LinearMap.zero_comp]
  | raise k l hkl x hx ih =>
    by_cases hk : k = i
    · subst hk
      obtain rfl : l = j := Fin.ext (hkl.trans hij.symm)
      have h := raise_lower_same (R := R) (q := q) hkl (m + 1)
      have h' : lE q (m + 1) k l ∘ₗ (rE q (m + 1) k l ∘ₗ x)
          = ((q : R) * q) • (rE q (m + 1) k l ∘ₗ (lE q (m + 1) k l ∘ₗ x))
            + (-((q : R) * q)) • (balE q k l ∘ₗ x) := by
        have h1 := congrArg (· ∘ₗ x) h
        simp only [LinearMap.add_comp, LinearMap.smul_comp] at h1
        rw [← LinearMap.comp_assoc, ← LinearMap.comp_assoc]
        refine (add_neg_cancel_right _ (((q : R) * q) • (balE q k l ∘ₗ x))).symm.trans ?_
        have h2 : (-((q : R) * q)) • (balE q k l ∘ₗ x) = -(((q : R) * q) • (balE q k l ∘ₗ x)) :=
          LinearMap.ext fun _ => funext fun _ => neg_mul _ _
        rw [h2]
        exact congrArg (· + -(((q : R) * q) • (balE q k l ∘ₗ x))) h1.symm
      rw [h']
      exact .add _ _ (.smul _ _ (.raise _ _ hkl _ ih))
        (.smul _ _ (hx.diag fun μ => qz q ((μ l : ℤ) - μ k)))
    · obtain ⟨u, hu⟩ := raise_lower_of_ne (R := R) (q := q) hkl hij hk
      have h' : lE q (m + 1) i j ∘ₗ (rE q (m + 1) k l ∘ₗ x)
          = ((u⁻¹ : Rˣ) : R) • (rE q (m + 1) k l ∘ₗ (lE q (m + 1) i j ∘ₗ x)) := by
        rw [← LinearMap.comp_assoc, ← LinearMap.comp_assoc, hu, LinearMap.smul_comp, smul_smul,
          Units.inv_mul, one_smul]
      rw [h']
      exact .smul _ _ (.raise _ _ hkl _ ih)
  | add x y _ _ h1 h2 => rw [LinearMap.comp_add]; exact .add _ _ h1 h2
  | smul r x _ h => rw [LinearMap.comp_smul]; exact .smul _ _ h

theorem Tri.comp {X : Module.End R (Tensor R D (m + 1))} (hX : X ∈ uAlg (R := R) D m q) :
    ∀ x : Tensor R d (m + 1) →ₗ[R] Tensor R D (m + 1), Tri hD q m x → Tri hD q m (X ∘ₗ x) := by
  induction hX using Algebra.adjoin_induction with
  | mem X h =>
    intro x hx
    rcases h with ⟨i, j, hij, rfl | rfl⟩ | ⟨c, rfl⟩ | ⟨μ, rfl⟩
    · rw [QuantumGLRing.raiseEnd_eq_raiseE]; exact .raise i j hij x hx
    · rw [QuantumGLRing.lowerEnd_eq_lowerE]; exact hx.lower hij
    · rw [cartanEnd_eq_diagE]; exact hx.diag fun μ => ∏ y, c y ^ μ y
    · rw [weightEnd_eq_diagE]; exact hx.diag fun ν => if ν = μ then 1 else 0
  | algebraMap r => exact fun x hx => .smul r x hx
  | add X Y _ _ h1 h2 =>
    intro x hx
    rw [LinearMap.add_comp]; exact .add _ _ (h1 x hx) (h2 x hx)
  | mul X Y _ _ h1 h2 => exact fun x hx => h1 _ (h2 x hx)

theorem Tri.down_mem {x : Tensor R d (m + 1) →ₗ[R] Tensor R D (m + 1)} (hx : Tri hD q m x) :
    down R (m + 1) hD ∘ₗ x ∈ uAlg (R := R) d m q := by
  induction hx with
  | base b hb => rwa [← LinearMap.comp_assoc, down_comp_up, LinearMap.id_comp]
  | raise i j hij x _ ih =>
    rw [← LinearMap.comp_assoc]
    by_cases hj : (j : ℕ) < d
    · have h' : down R (m + 1) hD ∘ₗ rE q (m + 1) i j
          = rE q (m + 1) (⟨i, by omega⟩ : Fin d) ⟨j, hj⟩ ∘ₗ down R (m + 1) hD :=
        down_siteOpE (R := R) (n := m + 1) hD (u := ⟨i, by omega⟩) (v := ⟨j, hj⟩)
          (kap_castLE hD (q : R) ((q⁻¹ : Rˣ) : R) ⟨i, by omega⟩ ⟨j, hj⟩)
      rw [h', LinearMap.comp_assoc]
      exact Subalgebra.mul_mem _ (rE_mem hij) ih
    · have h' : down R (m + 1) hD ∘ₗ rE q (m + 1) i j = 0 := down_siteOpE_of_le hD (not_lt.1 hj) _
      rw [h', LinearMap.zero_comp]
      exact zero_mem _
  | add x y _ _ h1 h2 => rw [LinearMap.comp_add]; exact Subalgebra.add_mem _ h1 h2
  | smul r x _ h => rw [LinearMap.comp_smul]; exact Subalgebra.smul_mem _ h r

variable (hD)

/-- **Truncation**: the compression to `(R^d)^{⊗n}` of an operator in the image of `U_q(gl_D)` is
in the image of `U_q(gl_d)`. -/
theorem down_comp_up_mem {X : Module.End R (Tensor R D (m + 1))} (hX : X ∈ uAlg (R := R) D m q) :
    down R (m + 1) hD ∘ₗ (X ∘ₗ up R (m + 1) hD) ∈ uAlg (R := R) d m q := by
  refine (Tri.comp hX (up R (m + 1) hD) ?_).down_mem
  have h := Tri.base (R := R) (hD := hD) (q := q) (m := m) 1 (one_mem _)
  rwa [Module.End.one_eq_id, LinearMap.comp_id] at h

/-- **The commutant of the Hecke algebra is the image of `U_q(gl_d)`**, for every `d`. -/
theorem mem_uAlg_iff (h : QIntUnits (R := R) q (m + 1)) {T : Module.End R (Tensor R d (m + 1))} :
    T ∈ uAlg (R := R) d m q ↔ ∀ a, bE q a * T = T * bE q a := by
  refine ⟨uAlg_commute, fun hT => ?_⟩
  have hD : d ≤ d + (m + 1) := Nat.le_add_right _ _
  have h1 : up R (m + 1) hD ∘ₗ T ∘ₗ down R (m + 1) hD ∈ uAlg (R := R) (d + (m + 1)) m q := by
    refine mem_uAlg_of_commute h (Nat.le_add_left _ _) fun a => ?_
    have h2 : bE q a ∘ₗ T = T ∘ₗ bE q a := hT a
    change bE q a ∘ₗ (up R (m + 1) hD ∘ₗ T ∘ₗ down R (m + 1) hD)
      = (up R (m + 1) hD ∘ₗ T ∘ₗ down R (m + 1) hD) ∘ₗ bE q a
    rw [← LinearMap.comp_assoc, bE_up, LinearMap.comp_assoc, ← LinearMap.comp_assoc _ T, h2]
    simp only [LinearMap.comp_assoc, bE_down]
  have h3 := down_comp_up_mem hD h1
  have h4 : down R (m + 1) hD ∘ₗ ((up R (m + 1) hD ∘ₗ T ∘ₗ down R (m + 1) hD) ∘ₗ up R (m + 1) hD)
      = T := by
    simp only [LinearMap.comp_assoc, down_comp_up, LinearMap.comp_id]
    rw [← LinearMap.comp_assoc, down_comp_up, LinearMap.id_comp]
  rwa [h4] at h3

end

end QOU.SchurWeyl.UniformDuality
