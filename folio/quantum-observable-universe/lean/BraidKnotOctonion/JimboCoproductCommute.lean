import HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower

/-!
# On `n` strands the Jimbo braiding commutes with the `U_q(𝔤𝔩_d)` coproducts, over a commutative ring

Serves `prop:jimbo-braiding-commutes-with-coproducts` (bean `qou-o6n0`).

`GeneralNOcneanuMarkovTraceTower.jimboHeckeHom` makes `H_{n+1}(q)` act on
`V^{⊗(n+1)}`, `V = R^d`, through the Jimbo braiding `Ř_k` on the strands `k, k+1` (`jimboGen`),
in coordinates. Here the action is read as linear maps, `jimboEnd : H_{n+1}(q) →ₐ End_R(V^{⊗(n+1)})`
(skills/local/matrix-to-end.md): `jimboEnd` is `jimboHeckeHom` under Mathlib's coordinate
isomorphism `LinearMap.toMatrixAlgEquiv'` (`toMatrixAlgEquiv'_jimboEnd`), and it sends `σ_k` to the
linear map `braidOpₗ k` (`jimboEnd_σ`). Every statement below is about linear maps. This file proves that the action commutes with the `(n+1)`-fold coproducts of the generators of
`U_q(𝔤𝔩_d)`, for every `n` and `d`, over a commutative ring `R` with `q·qi = 1`.

**Conventions.** Vectors of `V^{⊗(n+1)}` are functions on colourings `c : Fin (n+1) → Fin d`.
`jimboGen` acts by `(Ř_k w)(c) = j(c_k, c_{k+1})·w(c) + [c_k ≠ c_{k+1}]·w(c ∘ (k k+1))`, with
`j(a, a) = q`, `j(a, b) = q − qi` for `a < b` and `0` for `a > b` (`braidOp`, `toMatrixAlgEquiv'_braidOpₗ`).
For colours `b, a = b + 1` the Chevalley generators act on `V` by `E = e_{a b}` (`e_b ↦ e_a`),
`F = e_{b a}`, `K = q^{e_{aa} − e_{bb}}`, with `ΔE = E ⊗ K + 1 ⊗ E`, `ΔF = F ⊗ 1 + K⁻¹ ⊗ F`, `ΔK = K ⊗ K`,
iterated coassociatively: `Δ^{(n)}E` puts `E` on one strand `m`, `K` on the strands after it and
`1` before it (`coprodE`), and `Δ^{(n)}F` puts `F` on `m`, `K⁻¹` before it and `1` after
(`coprodF`). These are Jimbo's conventions with the colours listed in the reverse order
(`x ↦ d − 1 − x`), which is the order in which `jimboGen` has its `q − qi` above the diagonal.

* `braidOp_coprodE`, `braidOp_coprodF`, `braidOp_diagOp` — `Ř_k` commutes with `Δ^{(n)}E`,
  `Δ^{(n)}F` and with every group-like diagonal `Δ^{(n)}h = h ⊗ ⋯ ⊗ h` (so with `K` and the `L_x`);
* `jimboEnd_commute` — hence every element of `H_{n+1}(q)` commutes with them;
* `jimboEnd_preserves_invariants` — so the Hecke action preserves the joint kernel of the
  `Δ^{(n)}E`, `Δ^{(n)}F`: the `U_q(𝔰𝔩_d)`-invariants (for `d = 3`, the colour singlets).

The proof: `Δ^{(n)}E` is a sum over the strand `m` carrying `E`. For `m ∉ {k, k+1}` the term is a
tensor factor away from the strands `Ř_k` acts on, and the tail products of `K` are invariant
under exchanging the strands `k, k+1`, so the term commutes with `Ř_k` as it stands. The two terms
`m = k, k+1` together are `1 ⊗ ⋯ ⊗ ΔE ⊗ K ⊗ ⋯ ⊗ K` with `ΔE` on `V ⊗ V`, and their commutation is
a two-strand identity (`LocalComm`), checked colour by colour (`localComm_E`, `localComm_F`).

-- Ref: [jimbo1986] A q-analogue of U(gl(N+1)), Hecke algebra, and the Yang–Baxter equation
-- Ref: [leitner2026] bean qou-o6n0
-/

set_option autoImplicit false

namespace QOU.Braiding.JimboCoproduct

open HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower QOU.SchurWeyl

variable {R : Type*} [CommRing R] {n d : ℕ}

/-- Vectors of `V^{⊗(n+1)}`, `V = R^d`. -/
abbrev Vec (R : Type*) (n d : ℕ) := ColorConfig n d → R

/-- Exchange the colours on the strands `k, k+1`. -/
def swapAt (k : Fin n) (c : ColorConfig n d) : ColorConfig n d :=
  c ∘ Equiv.swap k.castSucc k.succ

/-- The braiding `Ř_k` on the strands `k, k+1`, componentwise. -/
def braidOp (q qi : R) (k : Fin n) (w : Vec R n d) : Vec R n d := fun c =>
  jimboDiag q qi (c k.castSucc) (c k.succ) * w c
    + (if c k.castSucc = c k.succ then 0 else w (swapAt k c))

/-- The product of `f` over the strands before `m`. -/
def pre (f : Fin d → R) (c : ColorConfig n d) (m : Fin (n + 1)) : R :=
  ∏ m' ∈ Finset.univ.filter (fun m' => m' < m), f (c m')

/-- The product of `g` over the strands after `m`. -/
def post (g : Fin d → R) (c : ColorConfig n d) (m : Fin (n + 1)) : R :=
  ∏ m' ∈ Finset.univ.filter (fun m' => m < m'), g (c m')

/-- A one-strand operator `e_{s t}` iterated with the group-like `f` before it and `g` after it:
`Σ_m f ⊗ ⋯ ⊗ f ⊗ e_{s t} ⊗ g ⊗ ⋯ ⊗ g`. -/
def tailOp (f g : Fin d → R) (s t : Fin d) (w : Vec R n d) : Vec R n d := fun c =>
  ∑ m : Fin (n + 1),
    if c m = s then pre f c m * post g c m * w (Function.update c m t) else 0

/-- The group-like diagonal `h ⊗ ⋯ ⊗ h`. -/
def diagOp (h : Fin d → R) (w : Vec R n d) : Vec R n d := fun c =>
  (∏ m : Fin (n + 1), h (c m)) * w c

/-- The diagonal of `K` for the colour pair `b, a = b + 1`: `q` on `a`, `qi` on `b`. -/
def kE (q qi : R) (a b : Fin d) (x : Fin d) : R := if x = a then q else if x = b then qi else 1

/-- The diagonal of `K⁻¹`. -/
def kF (q qi : R) (a b : Fin d) (x : Fin d) : R := if x = a then qi else if x = b then q else 1

/-- `Δ^{(n)}E` for `E = e_{a b}`: `Σ_m 1 ⊗ ⋯ ⊗ 1 ⊗ E ⊗ K ⊗ ⋯ ⊗ K`. -/
def coprodE (q qi : R) (a b : Fin d) : Vec R n d → Vec R n d :=
  tailOp (fun _ => 1) (kE q qi a b) a b

/-- `Δ^{(n)}F` for `F = e_{b a}`: `Σ_m K⁻¹ ⊗ ⋯ ⊗ K⁻¹ ⊗ F ⊗ 1 ⊗ ⋯ ⊗ 1`. -/
def coprodF (q qi : R) (a b : Fin d) : Vec R n d → Vec R n d :=
  tailOp (kF q qi a b) (fun _ => 1) b a

/-- The braiding `Ř_k` as an element of `Module.End R (V^{⊗(n+1)})`. -/
def braidOpₗ (q qi : R) (k : Fin n) : Module.End R (Vec R n d) where
  toFun := braidOp q qi k
  map_add' w w' := by
    funext c
    simp only [braidOp, Pi.add_apply]
    split_ifs <;> ring
  map_smul' r w := by
    funext c
    simp only [braidOp, Pi.smul_apply, smul_eq_mul, RingHom.id_apply]
    split_ifs <;> ring

/-! ## 1. `jimboGen` acts by `braidOp` -/

section Gen

variable (k : Fin n)

theorem swapAt_apply (c : ColorConfig n d) (m : Fin (n + 1)) :
    swapAt k c m = c (Equiv.swap k.castSucc k.succ m) := rfl

theorem castSucc_ne_succ : k.castSucc ≠ k.succ := (Fin.castSucc_lt_succ k).ne

theorem swapAt_eq_updatePair (c : ColorConfig n d) :
    swapAt k c = updatePair k c (c k.succ, c k.castSucc) := by
  funext m
  simp only [swapAt_apply, updatePair, Equiv.swap_apply_def]
  split_ifs <;> simp_all

theorem agreeOffPair_swapAt (c : ColorConfig n d) : AgreeOffPair k c (swapAt k c) := by
  intro m h1 h2
  simp [swapAt_apply, Equiv.swap_apply_of_ne_of_ne h1 h2]

theorem jimboGen_apply (q qi : R) (c c' : ColorConfig n d) :
    jimboGen R q qi d n k c c'
      = (if c' = c then jimboDiag q qi (c k.castSucc) (c k.succ) else 0)
        + (if c' = swapAt k c then (if c k.castSucc = c k.succ then 0 else 1) else 0) := by
  unfold jimboGen liftLocal2AlgHom jimboLocal2
  classical
  simp only [AlgHom.coe_mk, RingHom.coe_mk, MonoidHom.coe_mk, OneHom.coe_mk]
  -- the entry of the lifted two-strand braiding, by definition
  change (if AgreeOffPair k c c' then
      (if (c' k.castSucc, c' k.succ) = (c k.castSucc, c k.succ) then
          jimboDiag q qi (c k.castSucc) (c k.succ)
        else if (c' k.castSucc, c' k.succ) = (c k.castSucc, c k.succ).swap then 1 else 0)
      else 0) = _
  have hne := castSucc_ne_succ k
  by_cases hcc : c' = c
  · subst hcc
    rw [if_pos (show AgreeOffPair k c' c' from fun _ _ _ => rfl), if_pos rfl, if_pos rfl]
    by_cases hs : c' = swapAt k c'
    · have heq : c' k.castSucc = c' k.succ := by
        conv_lhs => rw [hs]
        simp [swapAt_apply]
      rw [if_pos hs, if_pos heq]; ring
    · rw [if_neg hs]; ring
  · rw [if_neg hcc, zero_add]
    by_cases hoff : AgreeOffPair k c c'
    · rw [if_pos hoff]
      have hc' := eq_updatePair_of_agreeOffPair k hoff
      by_cases hp : (c' k.castSucc, c' k.succ) = (c k.castSucc, c k.succ)
      · exfalso; apply hcc; rw [← hc', hp]
        exact (eq_updatePair_of_agreeOffPair k (fun _ _ _ => rfl))
      · rw [if_neg hp]
        by_cases hsw : (c' k.castSucc, c' k.succ) = (c k.castSucc, c k.succ).swap
        · have hcs : c' = swapAt k c := by
            rw [← hc', hsw, swapAt_eq_updatePair]; rfl
          rw [if_pos hsw, if_pos hcs]
          have hneq : c k.castSucc ≠ c k.succ := by
            intro h; apply hp; rw [hsw]; simp [Prod.swap, h]
          rw [if_neg hneq]
        · rw [if_neg hsw]
          have hcs : c' ≠ swapAt k c := by
            intro h; apply hsw; rw [h]; simp [swapAt_apply, Prod.swap]
          rw [if_neg hcs]
    · rw [if_neg hoff]
      have hcs : c' ≠ swapAt k c := by
        intro h; exact hoff (h ▸ agreeOffPair_swapAt k c)
      rw [if_neg hcs]

/-- **The library's generator `jimboGen k` is the coordinate form of `Ř_k`**: under Mathlib's
coordinate isomorphism `Module.End R (R^C) ≃ₐ (C × C)-arrays` (`LinearMap.toMatrixAlgEquiv'`,
`C` the colourings), `braidOpₗ k` corresponds to `jimboGen k`. -/
theorem toMatrixAlgEquiv'_braidOpₗ (q qi : R) :
    LinearMap.toMatrixAlgEquiv' (braidOpₗ (d := d) q qi k) = jimboGen R q qi d n k := by
  ext c c'
  rw [LinearMap.toMatrixAlgEquiv'_apply, jimboGen_apply]
  simp only [braidOpₗ, LinearMap.coe_mk, AddHom.coe_mk, braidOp]
  by_cases h1 : c' = c
  · subst h1
    by_cases h2 : c' = swapAt k c'
    · have heq : c' k.castSucc = c' k.succ := by
        conv_lhs => rw [h2]
        simp [swapAt_apply]
      simp [← h2, heq]
    · simp [Ne.symm h2, h2]
  · by_cases h2 : c' = swapAt k c
    · subst h2
      simp [Ne.symm h1, h1]
    · simp [Ne.symm h1, h1, Ne.symm h2, h2]

end Gen

/-! ## 2. Bookkeeping for the tails -/

section Tails

variable (k : Fin n)

theorem val_castSucc : (k.castSucc : Fin (n + 1)).val = k.val := rfl
theorem val_succ : (k.succ : Fin (n + 1)).val = k.val + 1 := rfl

/-- The swap of `k, k+1` preserves the strands before (and after) any other strand. -/
theorem swap_lt_iff {m m' : Fin (n + 1)} (h1 : m ≠ k.castSucc) (h2 : m ≠ k.succ) :
    Equiv.swap k.castSucc k.succ m' < m ↔ m' < m := by
  have h1' : m.val ≠ k.val := fun h => h1 (Fin.ext h)
  have h2' : m.val ≠ k.val + 1 := fun h => h2 (Fin.ext h)
  rw [Equiv.swap_apply_def]
  split_ifs with ha hb
  · subst ha; simp only [Fin.lt_iff_val_lt_val, val_castSucc, val_succ]; omega
  · subst hb; simp only [Fin.lt_iff_val_lt_val, val_castSucc, val_succ]; omega
  · exact Iff.rfl

theorem lt_swap_iff {m m' : Fin (n + 1)} (h1 : m ≠ k.castSucc) (h2 : m ≠ k.succ) :
    m < Equiv.swap k.castSucc k.succ m' ↔ m < m' := by
  have h1' : m.val ≠ k.val := fun h => h1 (Fin.ext h)
  have h2' : m.val ≠ k.val + 1 := fun h => h2 (Fin.ext h)
  rw [Equiv.swap_apply_def]
  split_ifs with ha hb
  · subst ha; simp only [Fin.lt_iff_val_lt_val, val_castSucc, val_succ]; omega
  · subst hb; simp only [Fin.lt_iff_val_lt_val, val_castSucc, val_succ]; omega
  · exact Iff.rfl

theorem pre_swapAt (f : Fin d → R) (c : ColorConfig n d) {m : Fin (n + 1)}
    (h1 : m ≠ k.castSucc) (h2 : m ≠ k.succ) : pre f (swapAt k c) m = pre f c m := by
  unfold pre
  refine Finset.prod_equiv (Equiv.swap k.castSucc k.succ) (fun m' => ?_) (fun m' _ => rfl)
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  exact (swap_lt_iff k h1 h2).symm

theorem post_swapAt (g : Fin d → R) (c : ColorConfig n d) {m : Fin (n + 1)}
    (h1 : m ≠ k.castSucc) (h2 : m ≠ k.succ) : post g (swapAt k c) m = post g c m := by
  unfold post
  refine Finset.prod_equiv (Equiv.swap k.castSucc k.succ) (fun m' => ?_) (fun m' _ => rfl)
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  exact (lt_swap_iff k h1 h2).symm

theorem pre_succ (f : Fin d → R) (c : ColorConfig n d) :
    pre f c k.succ = pre f c k.castSucc * f (c k.castSucc) := by
  unfold pre
  have hset : Finset.univ.filter (fun m' : Fin (n + 1) => m' < k.succ)
      = insert k.castSucc (Finset.univ.filter (fun m' => m' < k.castSucc)) := by
    ext m'
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert,
      Fin.lt_iff_val_lt_val, val_castSucc, val_succ, Fin.ext_iff]
    omega
  rw [hset, Finset.prod_insert (by simp), mul_comm]

theorem post_castSucc (g : Fin d → R) (c : ColorConfig n d) :
    post g c k.castSucc = g (c k.succ) * post g c k.succ := by
  unfold post
  have hset : Finset.univ.filter (fun m' : Fin (n + 1) => k.castSucc < m')
      = insert k.succ (Finset.univ.filter (fun m' => k.succ < m')) := by
    ext m'
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert,
      Fin.lt_iff_val_lt_val, val_castSucc, val_succ, Fin.ext_iff]
    omega
  rw [hset, Finset.prod_insert (by simp)]

theorem pre_swapAt_castSucc (f : Fin d → R) (c : ColorConfig n d) :
    pre f (swapAt k c) k.castSucc = pre f c k.castSucc := by
  unfold pre
  refine Finset.prod_congr rfl fun m' hm' => ?_
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, Fin.lt_iff_val_lt_val,
    val_castSucc] at hm'
  rw [swapAt_apply, Equiv.swap_apply_of_ne_of_ne
    (fun h => by subst h; simp only [val_castSucc] at hm'; omega)
    (fun h => by subst h; simp only [val_succ] at hm'; omega)]

theorem post_swapAt_succ (g : Fin d → R) (c : ColorConfig n d) :
    post g (swapAt k c) k.succ = post g c k.succ := by
  unfold post
  refine Finset.prod_congr rfl fun m' hm' => ?_
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, Fin.lt_iff_val_lt_val,
    val_succ] at hm'
  rw [swapAt_apply, Equiv.swap_apply_of_ne_of_ne
    (fun h => by subst h; simp only [val_castSucc] at hm'; omega)
    (fun h => by subst h; simp only [val_succ] at hm'; omega)]

theorem swapAt_update_of_ne (c : ColorConfig n d) {m : Fin (n + 1)} (h1 : m ≠ k.castSucc)
    (h2 : m ≠ k.succ) (t : Fin d) :
    swapAt k (Function.update c m t) = Function.update (swapAt k c) m t := by
  funext m'
  simp only [swapAt_apply, Function.update_apply]
  by_cases hm : m' = m
  · subst hm; simp [Equiv.swap_apply_of_ne_of_ne h1 h2]
  · rw [if_neg hm, if_neg]
    intro h; apply hm
    have := congrArg (Equiv.swap k.castSucc k.succ) h
    rwa [Equiv.swap_apply_self, Equiv.swap_apply_of_ne_of_ne h1 h2] at this

theorem swapAt_update_castSucc (c : ColorConfig n d) (t : Fin d) :
    swapAt k (Function.update c k.castSucc t) = Function.update (swapAt k c) k.succ t := by
  funext m'
  simp only [swapAt_apply, Function.update_apply, Equiv.swap_apply_def]
  have hne := castSucc_ne_succ k
  split_ifs <;> simp_all

theorem swapAt_update_succ (c : ColorConfig n d) (t : Fin d) :
    swapAt k (Function.update c k.succ t) = Function.update (swapAt k c) k.castSucc t := by
  funext m'
  simp only [swapAt_apply, Function.update_apply, Equiv.swap_apply_def]
  have hne := castSucc_ne_succ k
  split_ifs <;> simp_all

theorem swapAt_of_eq (c : ColorConfig n d) (h : c k.castSucc = c k.succ) : swapAt k c = c := by
  funext m
  simp only [swapAt_apply, Equiv.swap_apply_def]
  split_ifs with h1 h2
  · subst h1; exact h.symm
  · subst h2; exact h
  · rfl

end Tails

/-! ## 3. The two-strand identity and the commutation -/

/-- **The two-strand identity**: `Ř` commutes with `f ⊗ e_{s t} + e_{s t} ⊗ g` on `V ⊗ V`, written
for the colours `(x, y)` of the two strands and a two-strand vector `v`. -/
def LocalComm (q qi : R) (f g : Fin d → R) (s t : Fin d) : Prop :=
  ∀ (x y : Fin d) (v : Fin d → Fin d → R),
    jimboDiag q qi x y * ((if x = s then g y * v t y else 0) + (if y = s then f x * v x t else 0))
      + (if x = y then 0 else (if y = s then g x * v t x else 0) + (if x = s then f y * v y t else 0))
    = (if x = s then g y * (jimboDiag q qi t y * v t y + (if t = y then 0 else v y t)) else 0)
      + (if y = s then f x * (jimboDiag q qi x t * v x t + (if x = t then 0 else v t x)) else 0)

/-- **`Ř_k` commutes with every tailed one-strand operator whose two-strand form commutes with
`Ř`.** -/
theorem braidOp_tailOp (q qi : R) (f g : Fin d → R) (s t : Fin d)
    (hloc : LocalComm q qi f g s t) (k : Fin n) (w : Vec R n d) :
    braidOp q qi k (tailOp f g s t w) = tailOp f g s t (braidOp q qi k w) := by
  funext c
  have hii : k.castSucc ≠ k.succ := castSucc_ne_succ k
  have hsplit : ∀ F : Fin (n + 1) → R, ∑ m, F m
      = F k.castSucc + F k.succ + ∑ m ∈ (Finset.univ.erase k.castSucc).erase k.succ, F m := by
    intro F
    rw [← Finset.add_sum_erase Finset.univ F (Finset.mem_univ k.castSucc),
      ← Finset.add_sum_erase (Finset.univ.erase k.castSucc) F
        (Finset.mem_erase.mpr ⟨hii.symm, Finset.mem_univ _⟩)]
    ring
  have hmem : ∀ m ∈ (Finset.univ.erase k.castSucc).erase k.succ,
      m ≠ k.castSucc ∧ m ≠ k.succ := by
    intro m hm
    rw [Finset.mem_erase, Finset.mem_erase] at hm
    exact ⟨hm.2.1, hm.1⟩
  have hc'i : swapAt k c k.castSucc = c k.succ := by simp [swapAt_apply]
  have hc'i' : swapAt k c k.succ = c k.castSucc := by simp [swapAt_apply]
  -- the terms away from the two strands
  have hrestEq : ∑ m ∈ (Finset.univ.erase k.castSucc).erase k.succ,
      (if c m = s then pre f c m * post g c m * braidOp q qi k w (Function.update c m t) else 0)
      = jimboDiag q qi (c k.castSucc) (c k.succ) * ∑ m ∈ (Finset.univ.erase k.castSucc).erase k.succ,
          (if c m = s then pre f c m * post g c m * w (Function.update c m t) else 0)
        + (if c k.castSucc = c k.succ then 0
          else ∑ m ∈ (Finset.univ.erase k.castSucc).erase k.succ,
            (if swapAt k c m = s then pre f (swapAt k c) m * post g (swapAt k c) m
              * w (Function.update (swapAt k c) m t) else 0)) := by
    rw [Finset.mul_sum]
    have hite : ∀ (P : Prop) [Decidable P] (S : Finset (Fin (n + 1))) (F : Fin (n + 1) → R),
        (if P then (0 : R) else ∑ m ∈ S, F m) = ∑ m ∈ S, (if P then (0 : R) else F m) := by
      intros; split_ifs <;> simp
    rw [hite, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun m hm => ?_
    obtain ⟨h1, h2⟩ := hmem m hm
    have hcm : swapAt k c m = c m := by
      rw [swapAt_apply, Equiv.swap_apply_of_ne_of_ne h1 h2]
    rw [hcm, pre_swapAt k f c h1 h2, post_swapAt k g c h1 h2]
    simp only [braidOp, Function.update_of_ne h1.symm, Function.update_of_ne h2.symm]
    rw [swapAt_update_of_ne k c h1 h2]
    split_ifs <;> ring
  -- the two strands: the four values of `w` that occur, as a two-strand vector
  set v : Fin d → Fin d → R := fun u u' =>
    w (Function.update (Function.update c k.castSucc u) k.succ u') with hv
  have hA1 : w (Function.update c k.castSucc t) = v t (c k.succ) := by
    simp only [hv]; congr 1; funext m
    simp only [Function.update_apply]; split_ifs <;> simp_all
  have hA2 : w (Function.update c k.succ t) = v (c k.castSucc) t := by
    simp only [hv]; congr 1; funext m
    simp only [Function.update_apply]; split_ifs <;> simp_all
  have hA3 : w (Function.update (swapAt k c) k.castSucc t) = v t (c k.castSucc) := by
    simp only [hv]; congr 1; funext m
    simp only [Function.update_apply, swapAt_apply, Equiv.swap_apply_def]
    split_ifs <;> simp_all
  have hA4 : w (Function.update (swapAt k c) k.succ t) = v (c k.succ) t := by
    simp only [hv]; congr 1; funext m
    simp only [Function.update_apply, swapAt_apply, Equiv.swap_apply_def]
    split_ifs <;> simp_all
  have hloc' := hloc (c k.castSucc) (c k.succ) v
  have hpre' : pre f c k.succ = pre f c k.castSucc * f (c k.castSucc) := pre_succ k f c
  have hpost : post g c k.castSucc = g (c k.succ) * post g c k.succ := post_castSucc k g c
  have hpre'c : pre f (swapAt k c) k.castSucc = pre f c k.castSucc := pre_swapAt_castSucc k f c
  have hpostc : post g (swapAt k c) k.succ = post g c k.succ := post_swapAt_succ k g c
  have hpre'c' : pre f (swapAt k c) k.succ = pre f c k.castSucc * f (c k.succ) := by
    rw [pre_succ k f (swapAt k c), hpre'c, hc'i]
  have hpostc' : post g (swapAt k c) k.castSucc = g (c k.castSucc) * post g c k.succ := by
    rw [post_castSucc k g (swapAt k c), hpostc, hc'i']
  have hbi : braidOp q qi k w (Function.update c k.castSucc t)
      = jimboDiag q qi t (c k.succ) * w (Function.update c k.castSucc t)
        + (if t = c k.succ then 0 else w (Function.update (swapAt k c) k.succ t)) := by
    simp only [braidOp, Function.update_self, Function.update_of_ne hii.symm]
    rw [swapAt_update_castSucc]
  have hbi' : braidOp q qi k w (Function.update c k.succ t)
      = jimboDiag q qi (c k.castSucc) t * w (Function.update c k.succ t)
        + (if c k.castSucc = t then 0 else w (Function.update (swapAt k c) k.castSucc t)) := by
    simp only [braidOp, Function.update_self, Function.update_of_ne hii]
    rw [swapAt_update_succ]
  have hL : braidOp q qi k (tailOp f g s t w) c
      = jimboDiag q qi (c k.castSucc) (c k.succ) * tailOp f g s t w c
        + (if c k.castSucc = c k.succ then 0 else tailOp f g s t w (swapAt k c)) := rfl
  have hT : ∀ c₀ : ColorConfig n d, tailOp f g s t w c₀ = ∑ m : Fin (n + 1),
      (if c₀ m = s then pre f c₀ m * post g c₀ m * w (Function.update c₀ m t) else 0) :=
    fun _ => rfl
  have hR : tailOp f g s t (braidOp q qi k w) c = ∑ m : Fin (n + 1),
      (if c m = s then pre f c m * post g c m * braidOp q qi k w (Function.update c m t)
        else 0) := rfl
  rw [hL, hR, hT, hT, hsplit, hsplit, hsplit, hrestEq, hc'i, hc'i', hpre'c, hpostc, hpre'c',
    hpostc', hpre', hpost, hbi, hbi', hA1, hA2, hA3, hA4]
  by_cases hp : c k.castSucc = c k.succ
  · simp only [hp, if_true] at hloc' ⊢
    split_ifs at hloc' ⊢ <;>
      linear_combination (pre f c k.castSucc * post g c k.succ) * hloc'
  · simp only [hp, if_false] at hloc' ⊢
    split_ifs at hloc' ⊢ <;>
      linear_combination (pre f c k.castSucc * post g c k.succ) * hloc'

/-! ## 4. The two-strand identities for `E` and `F` -/

section Local

variable {q qi : R}

set_option hygiene false in
/-- Close one colour case of a two-strand identity: exact, or up to a multiple of `q·qi = 1`. -/
local macro "lc_close" : tactic => `(tactic| first
  | ring1
  | linear_combination (v a a) * hqi | linear_combination (v a b) * hqi
  | linear_combination (v b a) * hqi | linear_combination (v b b) * hqi
  | linear_combination (-v a a) * hqi | linear_combination (-v a b) * hqi
  | linear_combination (-v b a) * hqi | linear_combination (-v b b) * hqi)

set_option hygiene false in
/-- Split a two-strand identity into colour cases: each strand colour is `a`, `b` or another. -/
local macro "lc_cases" : tactic => `(tactic| (
  have hba : b < a := by rw [Fin.lt_iff_val_lt_val]; omega
  have hab' : a ≠ b := ne_of_gt hba
  have hx : a = x ∨ b = x ∨ (x ≠ a ∧ x ≠ b) := by
    by_cases h1 : a = x
    · exact Or.inl h1
    · by_cases h2 : b = x
      · exact Or.inr (Or.inl h2)
      · exact Or.inr (Or.inr ⟨fun h => h1 h.symm, fun h => h2 h.symm⟩)
  have hy : a = y ∨ b = y ∨ (y ≠ a ∧ y ≠ b) := by
    by_cases h1 : a = y
    · exact Or.inl h1
    · by_cases h2 : b = y
      · exact Or.inr (Or.inl h2)
      · exact Or.inr (Or.inr ⟨fun h => h1 h.symm, fun h => h2 h.symm⟩)
  rcases hx with rfl | rfl | ⟨hxa, hxb⟩ <;> rcases hy with rfl | rfl | ⟨hya, hyb⟩ <;>
    simp only [jimboDiag, kE, kF] <;>
    split_ifs <;> simp only [Fin.ext_iff, Fin.lt_iff_val_lt_val] at * <;>
    first | omega | lc_close))

/-- `Ř` commutes with `ΔE = E ⊗ K + 1 ⊗ E` on `V ⊗ V`, `E = e_{a b}`, `a = b + 1`. -/
theorem localComm_E (hqi : q * qi = 1) {a b : Fin d} (hab : b.val + 1 = a.val) :
    LocalComm q qi (fun _ => 1) (kE q qi a b) a b := by
  intro x y v
  lc_cases

/-- `Ř` commutes with `ΔF = F ⊗ 1 + K⁻¹ ⊗ F` on `V ⊗ V`, `F = e_{b a}`, `a = b + 1`. -/
theorem localComm_F (hqi : q * qi = 1) {a b : Fin d} (hab : b.val + 1 = a.val) :
    LocalComm q qi (kF q qi a b) (fun _ => 1) b a := by
  intro x y v
  lc_cases

end Local

/-! ## 5. The commutation on `n` strands, and for every element of `H_{n+1}(q)` -/

section Commute

variable {q qi : R}

/-- **`Ř_k` commutes with `Δ^{(n)}E`.** -/
theorem braidOp_coprodE (hqi : q * qi = 1) {a b : Fin d} (hab : b.val + 1 = a.val) (k : Fin n)
    (w : Vec R n d) : braidOp q qi k (coprodE q qi a b w) = coprodE q qi a b (braidOp q qi k w) :=
  braidOp_tailOp q qi _ _ a b (localComm_E hqi hab) k w

/-- **`Ř_k` commutes with `Δ^{(n)}F`.** -/
theorem braidOp_coprodF (hqi : q * qi = 1) {a b : Fin d} (hab : b.val + 1 = a.val) (k : Fin n)
    (w : Vec R n d) : braidOp q qi k (coprodF q qi a b w) = coprodF q qi a b (braidOp q qi k w) :=
  braidOp_tailOp q qi _ _ b a (localComm_F hqi hab) k w

/-- **`Ř_k` commutes with every group-like diagonal `h ⊗ ⋯ ⊗ h`** (so with `Δ^{(n)}K` and the
`Δ^{(n)}L_x`): exchanging two strands does not change `∏_m h(c_m)`. -/
theorem braidOp_diagOp (h : Fin d → R) (k : Fin n) (w : Vec R n d) :
    braidOp q qi k (diagOp h w) = diagOp h (braidOp q qi k w) := by
  funext c
  have hprod : ∏ m : Fin (n + 1), h (swapAt k c m) = ∏ m : Fin (n + 1), h (c m) :=
    Equiv.prod_comp (Equiv.swap k.castSucc k.succ) (fun m => h (c m))
  simp only [braidOp, diagOp, hprod]
  split_ifs <;> ring

/-- `tailOp` as an `R`-linear map. -/
def tailOpₗ (f g : Fin d → R) (s t : Fin d) : Vec R n d →ₗ[R] Vec R n d where
  toFun := tailOp f g s t
  map_add' w w' := by
    funext c
    simp only [tailOp, Pi.add_apply]
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun m _ => ?_
    split_ifs <;> ring
  map_smul' r w := by
    funext c
    simp only [tailOp, Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
    refine Finset.sum_congr rfl fun m _ => ?_
    split_ifs <;> ring

/-- `diagOp` as an `R`-linear map. -/
def diagOpₗ (h : Fin d → R) : Vec R n d →ₗ[R] Vec R n d where
  toFun := diagOp h
  map_add' w w' := by funext c; simp only [diagOp, Pi.add_apply]; ring
  map_smul' r w := by funext c; simp only [diagOp, Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

/-- **The Jimbo action of `H_{n+1}(q)` on `V^{⊗(n+1)}` by linear maps.** The library's coordinate
action `jimboHeckeHom` read through Mathlib's coordinate isomorphism `LinearMap.toMatrixAlgEquiv'`
(`toMatrixAlgEquiv'_jimboEnd`); it sends `σ_k` to the braiding `Ř_k` (`jimboEnd_σ`). -/
noncomputable def jimboEnd (hqi : q * qi = 1) : Hecke R q qi n →ₐ[R] Module.End R (Vec R n d) :=
  AlgHom.comp (LinearMap.toMatrixAlgEquiv'.symm.toAlgHom) (jimboHeckeHom R hqi d n)

/-- `jimboEnd` is `jimboHeckeHom` in coordinates. -/
theorem toMatrixAlgEquiv'_jimboEnd (hqi : q * qi = 1) (x : Hecke R q qi n) :
    LinearMap.toMatrixAlgEquiv' (jimboEnd (d := d) hqi x) = jimboHeckeHom R hqi d n x :=
  AlgEquiv.apply_symm_apply _ _

/-- **`jimboEnd` sends `σ_k` to the braiding `Ř_k`.** -/
theorem jimboEnd_σ (hqi : q * qi = 1) (k : Fin n) :
    jimboEnd (d := d) hqi (Hecke.σ R q qi n k) = braidOpₗ q qi k := by
  apply LinearMap.toMatrixAlgEquiv'.injective
  rw [toMatrixAlgEquiv'_jimboEnd, jimboHeckeHom_σ, toMatrixAlgEquiv'_braidOpₗ]

/-- **Every element of `H_{n+1}(q)` commutes with a linear operator that commutes with each
`Ř_k`**, acting through `jimboEnd`: the elements commuting with `Φ` form a subalgebra, and it
contains the generators. -/
theorem jimboEnd_commute (hqi : q * qi = 1) (Φ : Module.End R (Vec R n d))
    (hΦ : ∀ k : Fin n, Commute (braidOpₗ q qi k) Φ) (x : Hecke R q qi n) :
    Commute (jimboEnd hqi x) Φ := by
  obtain ⟨y, rfl⟩ := RingQuot.mkAlgHom_surjective R (HeckeRel R q qi n) x
  induction y using FreeAlgebra.induction with
  | grade0 r =>
      have h : jimboEnd (d := d) hqi (algebraMap R (Hecke R q qi n) r) = algebraMap R _ r :=
        AlgHom.commutes _ r
      have h0 : RingQuot.mkAlgHom R (HeckeRel R q qi n) (algebraMap R _ r)
          = algebraMap R (Hecke R q qi n) r := AlgHom.commutes _ r
      rw [h0, h]
      exact Algebra.commute_algebraMap_left r Φ
  | grade1 i =>
      have h : RingQuot.mkAlgHom R (HeckeRel R q qi n) (FreeAlgebra.ι R i)
          = Hecke.σ R q qi n i := rfl
      rw [h, jimboEnd_σ]
      exact hΦ i
  | mul a b ha hb =>
      rw [map_mul, map_mul]
      exact ha.mul_left hb
  | add a b ha hb =>
      rw [map_add, map_add]
      exact ha.add_left hb

/-- **The Jimbo braiding on `n` strands commutes with the `U_q(𝔤𝔩_d)` coproducts**
(`prop:jimbo-braiding-commutes-with-coproducts`). Over a commutative ring with `q·qi = 1`, for every
`n`, `d`: the action `jimboEnd` of `H_{n+1}(q)` on `V^{⊗(n+1)}` by linear maps sends `σ_k` to the
braiding `Ř_k`, and for every pair of adjacent colours `b, a = b + 1` and every `x ∈ H_{n+1}(q)`,
`x` commutes with `Δ^{(n)}E`, `Δ^{(n)}F` and with every group-like diagonal `Δ^{(n)}h = h ⊗ ⋯ ⊗ h`
(in particular `Δ^{(n)}K` and `Δ^{(n)}L_x`). -/
theorem jimbo_braiding_commutes_with_coproducts (hqi : q * qi = 1) (x : Hecke R q qi n) :
    (∀ k : Fin n, jimboEnd (d := d) hqi (Hecke.σ R q qi n k) = braidOpₗ q qi k) ∧
    (∀ (a b : Fin d), b.val + 1 = a.val → ∀ w : Vec R n d,
        jimboEnd hqi x (coprodE q qi a b w) = coprodE q qi a b (jimboEnd hqi x w)) ∧
      (∀ (a b : Fin d), b.val + 1 = a.val → ∀ w : Vec R n d,
        jimboEnd hqi x (coprodF q qi a b w) = coprodF q qi a b (jimboEnd hqi x w)) ∧
      (∀ (h : Fin d → R) (w : Vec R n d),
        jimboEnd hqi x (diagOp h w) = diagOp h (jimboEnd hqi x w)) := by
  refine ⟨jimboEnd_σ hqi, fun a b hab w => ?_, fun a b hab w => ?_, fun h w => ?_⟩
  · exact LinearMap.congr_fun (jimboEnd_commute hqi (tailOpₗ _ _ a b)
      (fun k => LinearMap.ext fun w => braidOp_coprodE hqi hab k w) x).eq w
  · exact LinearMap.congr_fun (jimboEnd_commute hqi (tailOpₗ _ _ b a)
      (fun k => LinearMap.ext fun w => braidOp_coprodF hqi hab k w) x).eq w
  · exact LinearMap.congr_fun (jimboEnd_commute hqi (diagOpₗ h)
      (fun k => LinearMap.ext fun w => braidOp_diagOp h k w) x).eq w

/-- **The Hecke action preserves the invariants.** If `w` is killed by every `Δ^{(n)}E` and
`Δ^{(n)}F`, so is `x·w` for every `x ∈ H_{n+1}(q)`: the braid group acts on the colour singlets. -/
theorem jimboEnd_preserves_invariants (hqi : q * qi = 1) (w : Vec R n d)
    (hE : ∀ a b : Fin d, b.val + 1 = a.val → coprodE q qi a b w = 0)
    (hF : ∀ a b : Fin d, b.val + 1 = a.val → coprodF q qi a b w = 0) (x : Hecke R q qi n) :
    (∀ a b : Fin d, b.val + 1 = a.val → coprodE q qi a b (jimboEnd hqi x w) = 0) ∧
      (∀ a b : Fin d, b.val + 1 = a.val → coprodF q qi a b (jimboEnd hqi x w) = 0) := by
  obtain ⟨-, hcE, hcF, -⟩ := jimbo_braiding_commutes_with_coproducts hqi x
  refine ⟨fun a b hab => ?_, fun a b hab => ?_⟩
  · rw [← hcE a b hab w, hE a b hab, map_zero]
  · rw [← hcF a b hab w, hF a b hab, map_zero]

end Commute

end QOU.Braiding.JimboCoproduct
