/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import BraidKnotOctonion.QuantumGLActionEnd
import BraidKnotOctonion.JimboGL

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The `gl_d` Jimbo action on operators: Markov trace and kernel

The operator form of `JimboGL`, over a commutative ring with `q · qi = 1`, with no coordinate
matrices. `V^{⊗N}` is the free module on words `Fin N → Fin d`; `K = diag(1, q², …,
q^{2(d−1)})` acts on each site.

## Main results

* `jimboE`: the action `H_{m+1}(q) → End(V^{⊗(m+1)})`, through the native Hecke action
  `heckeActionGLE`.
* `qtrE`: the weighted trace `Tr(K^{⊗N} f)`; `qtrE_eq_trace` identifies it with
  `LinearMap.trace (K^{⊗N} ∘ f)`, and `qtrE_jimboE_comm` gives cyclicity on the image.
* `extLastE`: `X ↦ X ⊗ 1`, appending a site; `qtrE_extLastE` and the partial-trace identity
  `qtrE_extLastE_mul_last`, `Tr(K (X ⊗ 1) Ř_{N,N+1}) = qi q^{2d} Tr(K X)`, which is the curl
  identity summed over the new letter.
* `jimboMarkovE`: the weighted trace is a Markov trace family with Wenzl's level-`d`
  parameter `z_d = (q²)^d (q [d]_{q²})⁻¹` when `[d]_{q²}` is a unit; `jimboTraceE_eq_wenzl`:
  it is the level-`d` Wenzl trace when every `1 − q^m`, `m ≠ 0`, is a unit.
* `transposeE_braidAtE`: `Ř` is symmetric, so the image is closed under transpose; with
  positivity of `X ↦ Tr(K X Xᵀ)`, `ker_jimboE_eq_traceRadicalIdeal` and
  `jimboE_eq_zero_iff_wenzl`: the kernel is the radical of the trace form, over any linearly
  ordered commutative ring with `q ≠ 0`.

The block and dimension statements of `JimboGL` use the seminormal representation over a
field and stay there.

-- Ref: [jimbo1986] M. Jimbo, Lett. Math. Phys. 11 (1986) 247–252.
-- Ref: [wenzl1988] https://doi.org/10.1007/BF01404457
-/

namespace QOU.SchurWeyl.JimboGLEnd

open QOU.IwahoriHecke.TensorEmbedGLEnd QOU.SchurWeyl.QuantumGLEnd
open QOU.SchurWeyl QOU.SchurWeyl.HeckeInclusion
open QOU.SchurWeyl.JimboActionKernel (skeinCoxAEquivOf skeinCoxAEquivOf_σ)

variable {K : Type*} [CommRing K] {d : ℕ}

/-! ### The action -/

/-- **The `gl_d` Jimbo action** of `H_{m+1}(q)` on `V^{⊗(m+1)}` as operators. -/
noncomputable def jimboE (d : ℕ) (q qi : K) (hqi : q * qi = 1) (m : ℕ) :
    Hecke K q qi m →ₐ[K] Module.End K ((Fin (m + 1) → Fin d) → K) :=
  (heckeActionGLE q qi hqi).comp (skeinCoxAEquivOf q qi hqi m).toAlgHom

@[simp] theorem jimboE_σ (q qi : K) (hqi : q * qi = 1) (m : ℕ) (i : Fin m) :
    jimboE d q qi hqi m (Hecke.σ K q qi m i) = strandBraidE q qi i := by
  simp [jimboE]

/-- Everything in the image lies in any subalgebra containing the strand braidings. -/
theorem jimboE_mem (q qi : K) (hqi : q * qi = 1) (m : ℕ)
    (S : Subalgebra K (Module.End K ((Fin (m + 1) → Fin d) → K)))
    (h : ∀ i, strandBraidE q qi i ∈ S) (x : Hecke K q qi m) : jimboE d q qi hqi m x ∈ S := by
  have hx : x ∈ Algebra.adjoin K (Set.range (Hecke.σ K q qi m)) := by
    rw [adjoin_range_σ_eq_top K q qi m]; trivial
  have h2 : jimboE d q qi hqi m x
      ∈ (Algebra.adjoin K (Set.range (Hecke.σ K q qi m))).map (jimboE d q qi hqi m) :=
    Subalgebra.mem_map.mpr ⟨x, hx, rfl⟩
  rw [AlgHom.map_adjoin] at h2
  refine Algebra.adjoin_le ?_ h2
  rintro _ ⟨_, ⟨i, rfl⟩, rfl⟩
  simpa using h i

/-- An operator commuting with every strand braiding commutes with the whole image. -/
theorem jimboE_commute_of (q qi : K) (hqi : q * qi = 1) (m : ℕ)
    (Y : Module.End K ((Fin (m + 1) → Fin d) → K))
    (hY : ∀ i : Fin m, strandBraidE q qi i * Y = Y * strandBraidE q qi i) (x : Hecke K q qi m) :
    jimboE d q qi hqi m x * Y = Y * jimboE d q qi hqi m x := by
  have := jimboE_mem q qi hqi m (Subalgebra.centralizer K {Y})
    (fun i => by
      rw [Subalgebra.mem_centralizer_iff]
      rintro g rfl
      exact (hY i).symm) x
  rw [Subalgebra.mem_centralizer_iff] at this
  exact (this Y rfl).symm

/-! ### The weighted trace -/

/-- **The weighted trace** `Tr(K^{⊗N} f)`, `K = diag(1, q², …, q^{2(d−1)})`. -/
noncomputable def qtrE (q : K) (N : ℕ) : Module.End K ((Fin N → Fin d) → K) →ₗ[K] K where
  toFun f := ∑ a, JimboGL.dWeight q a * f (δ a) a
  map_add' f g := by simp only [LinearMap.add_apply, Pi.add_apply, mul_add, Finset.sum_add_distrib]
  map_smul' c f := by
    simp only [LinearMap.smul_apply, Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
    exact Finset.sum_congr rfl fun _ _ => by ring

theorem qtrE_apply (q : K) {N : ℕ} (f : Module.End K ((Fin N → Fin d) → K)) :
    qtrE q N f = ∑ a, JimboGL.dWeight q a * f (δ a) a := rfl

/-- The weighted trace is the trace of `K^{⊗N} ∘ f`. -/
theorem qtrE_eq_trace (q : K) {N : ℕ} (f : Module.End K ((Fin N → Fin d) → K)) :
    qtrE q N f = LinearMap.trace K _ (cartanE (JimboGL.wt q) * f) := by
  rw [LinearMap.trace_eq_matrix_trace K (Pi.basisFun K (Fin N → Fin d))]
  change _ = ∑ a, LinearMap.toMatrix (Pi.basisFun K _) (Pi.basisFun K _) _ a a
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [LinearMap.toMatrix_apply, Pi.basisFun_repr, Pi.basisFun_apply, Module.End.mul_apply,
    cartanE_apply]
  rfl

theorem qtrE_one (q : K) (N : ℕ) :
    qtrE q N (1 : Module.End K ((Fin N → Fin d) → K)) = levelBracket d (q ^ 2) ^ N := by
  simp [qtrE_apply, δ, JimboGL.sum_dWeight]

theorem cartanE_commute_jimboE (q qi : K) (hqi : q * qi = 1) (m : ℕ) (x : Hecke K q qi m) :
    cartanE (JimboGL.wt q) * jimboE d q qi hqi m x = jimboE d q qi hqi m x * cartanE (JimboGL.wt q) :=
  (jimboE_commute_of q qi hqi m _ (fun i => strandBraidE_commute_cartanE q qi i _) x).symm

theorem qtrE_jimboE_comm (q qi : K) (hqi : q * qi = 1) (m : ℕ) (x y : Hecke K q qi m) :
    qtrE q (m + 1) (jimboE d q qi hqi m (x * y)) = qtrE q (m + 1) (jimboE d q qi hqi m (y * x)) := by
  rw [map_mul (jimboE d q qi hqi m) x y, map_mul (jimboE d q qi hqi m) y x, qtrE_eq_trace, qtrE_eq_trace, ← mul_assoc, LinearMap.trace_mul_comm,
    ← mul_assoc, ← cartanE_commute_jimboE, mul_assoc]

/-! ### Appending a site -/

/-- `X ↦ X ⊗ 1`, a new last site, as an algebra map. -/
noncomputable def extLastE (N : ℕ) :
    Module.End K ((Fin N → Fin d) → K) →ₐ[K] Module.End K ((Fin (N + 1) → Fin d) → K) where
  toFun X :=
    { toFun := fun v b => X (fun a => v (Fin.snoc (α := fun _ => Fin d) a (b (Fin.last N))))
        (Fin.init b)
      map_add' := fun v w => by
        funext b
        simp only [Pi.add_apply]
        rw [show (fun a => v (Fin.snoc (α := fun _ => Fin d) a (b (Fin.last N)))
            + w (Fin.snoc (α := fun _ => Fin d) a (b (Fin.last N))))
          = (fun a => v (Fin.snoc (α := fun _ => Fin d) a (b (Fin.last N))))
            + (fun a => w (Fin.snoc (α := fun _ => Fin d) a (b (Fin.last N)))) from rfl,
          map_add, Pi.add_apply]
      map_smul' := fun c v => by
        funext b
        simp only [Pi.smul_apply, RingHom.id_apply]
        rw [show (fun a => c • v (Fin.snoc (α := fun _ => Fin d) a (b (Fin.last N))))
          = c • (fun a => v (Fin.snoc (α := fun _ => Fin d) a (b (Fin.last N)))) from rfl,
          map_smul, Pi.smul_apply] }
  map_one' := by
    refine LinearMap.ext fun v => funext fun b => ?_
    simp only [Module.End.one_apply, LinearMap.coe_mk, AddHom.coe_mk]
    conv_rhs => rw [← Fin.snoc_init_self b]
  map_mul' X Y := by
    refine LinearMap.ext fun v => funext fun b => ?_
    simp only [Module.End.mul_apply, LinearMap.coe_mk, AddHom.coe_mk, Fin.init_snoc,
      Fin.snoc_last]
  map_zero' := by
    refine LinearMap.ext fun v => funext fun b => ?_
    simp
  map_add' X Y := by
    refine LinearMap.ext fun v => funext fun b => ?_
    simp
  commutes' c := by
    refine LinearMap.ext fun v => funext fun b => ?_
    simp only [Algebra.algebraMap_eq_smul_one, LinearMap.coe_mk, AddHom.coe_mk,
      LinearMap.smul_apply, Module.End.one_apply, Pi.smul_apply]
    conv_rhs => rw [← Fin.snoc_init_self b]

theorem extLastE_apply {N : ℕ} (X : Module.End K ((Fin N → Fin d) → K))
    (v : (Fin (N + 1) → Fin d) → K) (b : Fin (N + 1) → Fin d) :
    extLastE N X v b
      = X (fun a => v (Fin.snoc (α := fun _ => Fin d) a (b (Fin.last N)))) (Fin.init b) := rfl

theorem extLastE_δ_snoc {N : ℕ} (X : Module.End K ((Fin N → Fin d) → K))
    (a c : Fin N → Fin d) (x y : Fin d) :
    extLastE N X (δ (Fin.snoc (α := fun _ => Fin d) a x)) (Fin.snoc (α := fun _ => Fin d) c y)
      = if x = y then X (δ a) c else 0 := by
  rw [extLastE_apply, Fin.init_snoc, Fin.snoc_last]
  by_cases h : x = y
  · subst h
    rw [if_pos rfl]
    refine congrArg (fun v => X v c) (funext fun a' => ?_)
    simp only [δ, Pi.single_apply]
    by_cases h' : a' = a
    · subst h'; simp
    · rw [if_neg h', if_neg]
      intro he
      exact h' (by simpa using congrArg Fin.init he)
  · rw [if_neg h]
    rw [show (fun a' => (δ (Fin.snoc (α := fun _ => Fin d) a x) : _ → K)
        (Fin.snoc (α := fun _ => Fin d) a' y)) = 0 from by
      funext a'
      simp only [δ, Pi.single_apply, Pi.zero_apply]
      rw [if_neg]
      intro he
      exact h (by simpa using (congrArg (fun f => f (Fin.last N)) he).symm), map_zero]
    rfl

theorem qtrE_extLastE (q : K) {N : ℕ} (X : Module.End K ((Fin N → Fin d) → K)) :
    qtrE q (N + 1) (extLastE N X) = levelBracket d (q ^ 2) * qtrE q N X := by
  rw [qtrE_apply, JimboGL.sum_snoc]
  simp only [extLastE_δ_snoc, if_true, JimboGL.dWeight_snoc, qtrE_apply, Finset.mul_sum]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [← JimboGL.sum_wt q, Finset.sum_mul]
  exact Finset.sum_congr rfl fun x _ => by ring

/-- A vector on `N` sites placed at letter `x` of a new last site. -/
def liftLast {N : ℕ} (v : (Fin N → Fin d) → K) (x : Fin d) : (Fin (N + 1) → Fin d) → K :=
  fun b => if b (Fin.last N) = x then v (Fin.init b) else 0

theorem liftLast_add {N : ℕ} (v w : (Fin N → Fin d) → K) (x : Fin d) :
    liftLast (v + w) x = liftLast v x + liftLast w x := by
  funext b; simp only [liftLast, Pi.add_apply]; split_ifs <;> simp

theorem liftLast_smul {N : ℕ} (c : K) (v : (Fin N → Fin d) → K) (x : Fin d) :
    liftLast (c • v) x = c • liftLast v x := by
  funext b; simp only [liftLast, Pi.smul_apply, smul_eq_mul]; split_ifs <;> simp

theorem liftLast_δ {N : ℕ} (a : Fin N → Fin d) (x : Fin d) :
    liftLast (δ a : (Fin N → Fin d) → K) x = δ (Fin.snoc (α := fun _ => Fin d) a x) := by
  funext b
  simp only [liftLast, δ, Pi.single_apply]
  by_cases hb : b = Fin.snoc (α := fun _ => Fin d) a x
  · subst hb; simp
  · rw [if_neg hb]
    split_ifs with h1 h2
    · exact absurd (by rw [← h2, ← h1, Fin.snoc_init_self]) hb
    · rfl
    · rfl

theorem extLastE_δ {N : ℕ} (X : Module.End K ((Fin N → Fin d) → K)) (a : Fin N → Fin d)
    (x : Fin d) :
    extLastE N X (δ (Fin.snoc (α := fun _ => Fin d) a x)) = liftLast (X (δ a)) x := by
  funext b
  rw [← Fin.snoc_init_self b, extLastE_δ_snoc]
  simp only [liftLast, Fin.snoc_last, Fin.init_snoc, eq_comm]

theorem snoc_comp_swap {N : ℕ} (c : Fin N → Fin d) (y : Fin d) (i j : Fin N) :
    Fin.snoc (α := fun _ => Fin d) c y ∘ Equiv.swap i.castSucc j.castSucc
      = Fin.snoc (α := fun _ => Fin d) (c ∘ Equiv.swap i j) y := by
  funext k
  induction k using Fin.lastCases with
  | last =>
      simp only [Function.comp_apply, Fin.snoc_last]
      rw [Equiv.swap_apply_of_ne_of_ne (Fin.castSucc_lt_last i).ne' (Fin.castSucc_lt_last j).ne',
        Fin.snoc_last]
  | cast k =>
      have hk : Equiv.swap i.castSucc j.castSucc k.castSucc = (Equiv.swap i j k).castSucc := by
        simp only [Equiv.swap_apply_def, Fin.castSucc_inj]; split_ifs <;> rfl
      simp only [Function.comp_apply, hk, Fin.snoc_castSucc]

/-- A braiding at two old sites is the extension of the same braiding. -/
theorem extLastE_braidAtE (q qi : K) {N : ℕ} (i j : Fin N) :
    extLastE N (braidAtE (d := d) q qi i j) = braidAtE q qi i.castSucc j.castSucc := by
  apply ext_δ
  intro b
  rw [← Fin.snoc_init_self b, extLastE_δ, braidAtE_δ, braidAtE_δ, Fin.snoc_castSucc,
    Fin.snoc_castSucc, snoc_comp_swap]
  unfold rVal
  split_ifs <;> simp only [liftLast_add, liftLast_smul, liftLast_δ]

/-! ### The Markov property -/

section Trace

theorem jimboE_heckeIncl (q qi : K) (hqi : q * qi = 1) (m : ℕ) (x : Hecke K q qi m) :
    jimboE d q qi hqi (m + 1) (heckeIncl K q qi m x) = extLastE (m + 1) (jimboE d q qi hqi m x) := by
  have h : (jimboE d q qi hqi (m + 1)).comp (heckeIncl K q qi m)
      = (extLastE (m + 1)).comp (jimboE d q qi hqi m) := by
    apply Hecke.hom_ext
    intro i
    simp only [AlgHom.comp_apply, heckeIncl_σ, jimboE_σ, strandBraidE]
    rw [Fin.succ_castSucc, extLastE_braidAtE]
  exact AlgHom.congr_fun h x

theorem jimboE_last (q qi : K) (hqi : q * qi = 1) (m : ℕ) :
    jimboE d q qi hqi (m + 1) (Hecke.σ K q qi (m + 1) (Fin.last m))
      = braidAtE q qi (Fin.last m).castSucc (Fin.last (m + 1)) := by
  rw [jimboE_σ, strandBraidE, Fin.succ_last]

/-- The `K`-weighted sum of the diagonal coefficients of `Ř` over the second letter. -/
theorem sum_wt_coef (q qi : K) (hqi : q * qi = 1) (u : Fin d) :
    ∑ x : Fin d, JimboGL.wt q x * (if u = x then q else if u < x then q - qi else 0)
      = qi * (q ^ 2) ^ d := by
  rw [← JimboGL.curl q qi hqi u, ← mul_assoc, mul_comm qi q, hqi, one_mul]

/-- **The partial trace over the appended site.** -/
theorem qtrE_extLastE_mul_last (q qi : K) (hqi : q * qi = 1) {N : ℕ}
    (X : Module.End K ((Fin (N + 1) → Fin d) → K)) :
    qtrE q (N + 2) (extLastE (N + 1) X * braidAtE q qi (Fin.last N).castSucc (Fin.last (N + 1)))
      = qi * (q ^ 2) ^ d * qtrE q (N + 1) X := by
  have hdiag : ∀ (c : Fin (N + 1) → Fin d) (x : Fin d),
      (extLastE (N + 1) X * braidAtE q qi (Fin.last N).castSucc (Fin.last (N + 1)) :
          Module.End K ((Fin (N + 2) → Fin d) → K))
          (δ (Fin.snoc (α := fun _ => Fin d) c x)) (Fin.snoc (α := fun _ => Fin d) c x)
        = (if c (Fin.last N) = x then q else if c (Fin.last N) < x then q - qi else 0)
          * X (δ c) c := by
    intro c x
    have hsw : Fin.snoc (α := fun _ => Fin d) c x ∘
        Equiv.swap (Fin.last N).castSucc (Fin.last (N + 1))
        = Fin.snoc (α := fun _ => Fin d) (Function.update c (Fin.last N) x) (c (Fin.last N)) := by
      funext k
      induction k using Fin.lastCases with
      | last =>
          simp only [Function.comp_apply, Equiv.swap_apply_right, Fin.snoc_castSucc,
            Fin.snoc_last]
      | cast k =>
          by_cases hk : k = Fin.last N
          · subst hk
            simp only [Function.comp_apply, Equiv.swap_apply_left, Fin.snoc_last,
              Fin.snoc_castSucc, Function.update_self]
          · have h1 : k.castSucc ≠ (Fin.last N).castSucc := fun e => hk (Fin.castSucc_injective _ e)
            have h2 : k.castSucc ≠ Fin.last (N + 1) := (Fin.castSucc_lt_last k).ne
            simp only [Function.comp_apply, Equiv.swap_apply_of_ne_of_ne h1 h2,
              Fin.snoc_castSucc, Function.update_of_ne hk]
    rw [Module.End.mul_apply, braidAtE_δ, Fin.snoc_castSucc, Fin.snoc_last, hsw]
    unfold rVal
    by_cases hux : c (Fin.last N) = x
    · subst hux
      simp only [if_true, map_smul, extLastE_δ, Pi.smul_apply, liftLast, Fin.snoc_last,
        Fin.init_snoc, smul_eq_mul]
    · simp only [hux, if_false]
      split_ifs with hlt
      · simp only [map_add, map_smul, extLastE_δ, Pi.add_apply, Pi.smul_apply, liftLast,
          Fin.snoc_last, Fin.init_snoc, smul_eq_mul, Ne.symm hux, if_false, if_true]
        ring
      · simp only [extLastE_δ, liftLast, Fin.snoc_last, Ne.symm hux, if_false, zero_mul]
  rw [qtrE_apply, JimboGL.sum_snoc]
  simp only [JimboGL.dWeight_snoc, hdiag, qtrE_apply, Finset.mul_sum]
  refine Finset.sum_congr rfl fun c _ => ?_
  rw [← sum_wt_coef q qi hqi (c (Fin.last N)), Finset.sum_mul]
  exact Finset.sum_congr rfl fun x _ => by ring

/-- **The normalised weighted trace of the `gl_d` Jimbo action** on operators,
`x ↦ Tr(K^{⊗(n+1)} ρ(x)) / [d]_{q²}^{n+1}`. -/
noncomputable def jimboTraceE (d : ℕ) (q qi : K) (hqi : q * qi = 1) (n : ℕ) :
    Hecke K q qi n →ₗ[K] K :=
  Ring.inverse (levelBracket d (q ^ 2)) ^ (n + 1) •
    ((qtrE q (n + 1)).comp (jimboE d q qi hqi n).toLinearMap)

theorem jimboTraceE_apply (q qi : K) (hqi : q * qi = 1) (n : ℕ) (x : Hecke K q qi n) :
    jimboTraceE d q qi hqi n x
      = Ring.inverse (levelBracket d (q ^ 2)) ^ (n + 1) * qtrE q (n + 1) (jimboE d q qi hqi n x) :=
  rfl

/-- **The weighted trace of the operator Jimbo action is a Markov trace** with Wenzl's
level-`d` parameter `z_d = (q²)^d (q [d]_{q²})⁻¹`, whenever `[d]_{q²}` is a unit. -/
noncomputable def jimboMarkovE (q qi : K) (hqi : q * qi = 1)
    (hL : IsUnit (levelBracket d (q ^ 2))) :
    HeckeCoset.MarkovTraceFamily K q qi (wenzlZR q d) where
  tr := jimboTraceE d q qi hqi
  tr_one n := by
    rw [jimboTraceE_apply, map_one, qtrE_one, ← mul_pow, Ring.inverse_mul_cancel _ hL, one_pow]
  tr_cyclic n x y := by rw [jimboTraceE_apply, jimboTraceE_apply, qtrE_jimboE_comm]
  tr_incl n x := by
    rw [jimboTraceE_apply, jimboTraceE_apply, jimboE_heckeIncl, qtrE_extLastE]
    linear_combination (Ring.inverse (levelBracket d (q ^ 2)) ^ (n + 1)
      * qtrE q (n + 1) (jimboE d q qi hqi n x)) * Ring.inverse_mul_cancel _ hL
  tr_markov n x := by
    have hq : Ring.inverse q = qi := GenericParameter.inverse_eq_of_mul_eq_one hqi
    rw [jimboTraceE_apply, jimboTraceE_apply, map_mul, jimboE_heckeIncl, jimboE_last,
      qtrE_extLastE_mul_last q qi hqi, wenzlZR, Ring.mul_inverse_rev, hq]
    ring

/-- **The operator Jimbo trace is the level-`d` Wenzl trace** when every `1 − q^m`, `m ≠ 0`,
is a unit, by uniqueness of the Markov trace. -/
theorem jimboTraceE_eq_wenzl [NeZero d] (q qi : K) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ) (x : Hecke K q qi n) :
    jimboTraceE d q qi hqi n x
      = WenzlRingTransfer.SeminormalRep.wtraceWOf q qi hqi hq2 (wenzlWeightR d (q ^ 2)) n x :=
  WenzlRingTransfer.SeminormalRep.eq_wenzlWtraceOf_of_markov q qi hqi hq2 (NeZero.ne d)
    (jimboMarkovE q qi hqi (WenzlRingTransfer.isUnit_levelBracket hq2 (NeZero.ne d))) n x

end Trace

/-! ### Transpose and positivity -/

section Transpose

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- Every operator is determined by its values on the basis. -/
theorem end_apply_eq_sum (f : Module.End K (ι → K)) (v : ι → K) (b : ι) :
    f v b = ∑ c, v c * f (δ c) b := by
  conv_lhs => rw [show v = ∑ c, v c • δ c from by
    funext x; simp [δ, Pi.single_apply, Finset.sum_apply]]
  simp only [map_sum, map_smul, Finset.sum_apply, Pi.smul_apply, smul_eq_mul]

/-- The transpose of an operator in the basis `δ`. -/
noncomputable def transposeE (f : Module.End K (ι → K)) : Module.End K (ι → K) :=
  (Pi.basisFun K ι).constr K fun b => fun a => f (δ a) b

theorem transposeE_δ_apply (f : Module.End K (ι → K)) (b a : ι) :
    transposeE f (δ b) a = f (δ a) b := by
  rw [transposeE, show (δ b : _ → K) = Pi.basisFun K _ b from (Pi.basisFun_apply K _ b).symm,
    Module.Basis.constr_basis]

theorem transposeE_mul (f g : Module.End K (ι → K)) :
    transposeE (f * g) = transposeE g * transposeE f := by
  apply ext_δ
  intro b
  funext a
  rw [transposeE_δ_apply, Module.End.mul_apply, Module.End.mul_apply, end_apply_eq_sum f,
    end_apply_eq_sum (transposeE g)]
  refine Finset.sum_congr rfl fun c _ => ?_
  rw [transposeE_δ_apply, transposeE_δ_apply, mul_comm]

theorem transposeE_add (f g : Module.End K (ι → K)) :
    transposeE (f + g) = transposeE f + transposeE g := by
  apply ext_δ
  intro b
  funext a
  simp only [LinearMap.add_apply, Pi.add_apply, transposeE_δ_apply]

theorem transposeE_algebraMap (c : K) :
    transposeE (algebraMap K (Module.End K (ι → K)) c) = algebraMap K _ c := by
  apply ext_δ
  intro b
  funext a
  simp only [transposeE_δ_apply, Algebra.algebraMap_eq_smul_one, LinearMap.smul_apply,
    Module.End.one_apply, Pi.smul_apply, δ, Pi.single_apply, eq_comm]

/-- The operators whose transpose lies in a subalgebra form a subalgebra. -/
noncomputable def transposeSubE (A : Subalgebra K (Module.End K (ι → K))) :
    Subalgebra K (Module.End K (ι → K)) where
  carrier := {f | transposeE f ∈ A}
  mul_mem' {f g} hf hg := by
    simp only [Set.mem_setOf_eq, transposeE_mul]; exact A.mul_mem hg hf
  add_mem' {f g} hf hg := by
    simp only [Set.mem_setOf_eq, transposeE_add]; exact A.add_mem hf hg
  algebraMap_mem' c := by
    simp only [Set.mem_setOf_eq, transposeE_algebraMap]; exact A.algebraMap_mem c

theorem mem_transposeSubE (A : Subalgebra K (Module.End K (ι → K))) (f : Module.End K (ι → K)) :
    f ∈ transposeSubE A ↔ transposeE f ∈ A := Iff.rfl

end Transpose

section Symmetric

variable {n : ℕ}

theorem comp_swap_eq_self {a : Fin n → Fin d} {i j : Fin n} (h : a i = a j) :
    a ∘ Equiv.swap i j = a := by
  funext k
  simp only [Function.comp_apply]
  by_cases hi : k = i
  · subst hi; rw [Equiv.swap_apply_left, h]
  by_cases hj : k = j
  · subst hj; rw [Equiv.swap_apply_right, h]
  · rw [Equiv.swap_apply_of_ne_of_ne hi hj]

/-- **`Ř` is symmetric** in the word basis. -/
theorem transposeE_braidAtE (q qi : K) (i j : Fin n) :
    transposeE (braidAtE (d := d) q qi i j) = braidAtE q qi i j := by
  apply ext_δ
  intro a
  funext b
  have hss : ∀ c : Fin n → Fin d, (c ∘ Equiv.swap i j) ∘ Equiv.swap i j = c := fun c => by
    funext x; simp
  rw [transposeE_δ_apply, braidAtE_δ, braidAtE_δ]
  by_cases hab : b = a
  · subst hab; rfl
  by_cases hsw : b = a ∘ Equiv.swap i j
  · subst hsw
    have hne : a i ≠ a j := fun h => hab (comp_swap_eq_self h)
    simp only [Function.comp_apply, Equiv.swap_apply_left, Equiv.swap_apply_right, hss]
    unfold rVal
    rw [if_neg hne, if_neg (Ne.symm hne)]
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · rw [if_pos hlt, if_neg (not_lt.mpr hlt.le)]
      simp [δ, Pi.single_apply, hab, Ne.symm hab]
    · rw [if_neg (not_lt.mpr hlt.le), if_pos hlt]
      simp [δ, Pi.single_apply, hab, Ne.symm hab]
  · have hsw' : a ≠ b ∘ Equiv.swap i j := fun h =>
      hsw (by rw [h, hss])
    unfold rVal
    split_ifs <;> simp [δ, Pi.single_apply, hab, Ne.symm hab, hsw, hsw', Ne.symm hsw']

theorem transpose_jimboE_mem_range (q qi : K) (hqi : q * qi = 1) (m : ℕ) (x : Hecke K q qi m) :
    ∃ y, jimboE d q qi hqi m y = transposeE (jimboE d q qi hqi m x) := by
  have h := jimboE_mem q qi hqi m (transposeSubE (jimboE d q qi hqi m).range)
    (fun i => by
      rw [mem_transposeSubE, strandBraidE, transposeE_braidAtE]
      exact ⟨Hecke.σ K q qi m i, jimboE_σ q qi hqi m i⟩) x
  rw [mem_transposeSubE] at h
  exact h

end Symmetric

section Kernel

open QOU.QBeta.MarkovTraceQuotient

variable {L : Type*} [CommRing L] [LinearOrder L] [IsStrictOrderedRing L]

theorem dWeight_pos (q : L) (hq : q ≠ 0) {N : ℕ} (a : Fin N → Fin d) :
    0 < JimboGL.dWeight q a :=
  Finset.prod_pos fun s _ => by unfold JimboGL.wt; positivity

/-- **The weighted trace form is positive definite on `X ↦ X Xᵀ`.** -/
theorem eq_zero_of_qtrE_mul_transposeE (q : L) (hq : q ≠ 0) {N : ℕ}
    (X : Module.End L ((Fin N → Fin d) → L)) (h : qtrE q N (X * transposeE X) = 0) : X = 0 := by
  have hdiag : ∀ a, (X * transposeE X) (δ a) a = ∑ c, X (δ c) a * X (δ c) a := fun a => by
    rw [Module.End.mul_apply, end_apply_eq_sum X]
    exact Finset.sum_congr rfl fun c _ => by rw [transposeE_δ_apply]
  have hnn : ∀ a ∈ (Finset.univ : Finset (Fin N → Fin d)),
      0 ≤ JimboGL.dWeight q a * (X * transposeE X) (δ a) a := fun a _ => by
    rw [hdiag]
    exact mul_nonneg (dWeight_pos q hq a).le (Finset.sum_nonneg fun c _ => mul_self_nonneg _)
  have hterm := (Finset.sum_eq_zero_iff_of_nonneg hnn).mp h
  apply ext_δ
  intro c
  funext a
  have h1 := hterm a (Finset.mem_univ _)
  rw [hdiag] at h1
  have h2 : ∑ c, X (δ c) a * X (δ c) a = 0 :=
    (mul_eq_zero.mp h1).resolve_left (dWeight_pos q hq a).ne'
  have h3 := (Finset.sum_eq_zero_iff_of_nonneg (fun c _ => mul_self_nonneg (X (δ c) a))).mp h2 c
    (Finset.mem_univ _)
  simpa using mul_self_eq_zero.mp h3

/-- `x` acts by zero iff it lies in the radical of the weighted trace form, over any linearly
ordered commutative ring with `q ≠ 0`. -/
theorem jimboE_eq_zero_iff_qtrE (q qi : L) (hqi : q * qi = 1) (hq : q ≠ 0) (m : ℕ)
    (x : Hecke L q qi m) :
    jimboE d q qi hqi m x = 0 ↔ ∀ y, qtrE q (m + 1) (jimboE d q qi hqi m (x * y)) = 0 := by
  constructor
  · intro h y; rw [map_mul, h, zero_mul, map_zero]
  · intro h
    obtain ⟨y, hy⟩ := transpose_jimboE_mem_range q qi hqi m x
    apply eq_zero_of_qtrE_mul_transposeE q hq
    rw [← hy, ← map_mul]
    exact h y

/-- **The kernel of the operator Jimbo action is the trace-radical ideal of its weighted
trace**, over any linearly ordered commutative ring in which `[d]_{q²}` is a unit. -/
theorem ker_jimboE_eq_traceRadicalIdeal (q qi : L) (hqi : q * qi = 1) (hq : q ≠ 0)
    (hL : IsUnit (levelBracket d (q ^ 2))) (m : ℕ) :
    TwoSidedIdeal.ker (jimboE d q qi hqi m)
      = traceRadicalIdeal (jimboTraceE d q qi hqi m) ((jimboMarkovE q qi hqi hL).tr_cyclic m) := by
  ext x
  rw [TwoSidedIdeal.mem_ker, mem_traceRadicalIdeal, jimboE_eq_zero_iff_qtrE q qi hqi hq]
  refine forall_congr' fun y => ?_
  rw [jimboTraceE_apply, IsUnit.mul_right_eq_zero ((hL.ringInverse).pow _)]

/-- **Kernel of the operator Jimbo action = radical of the level-`d` Wenzl trace form**, when
every `1 − q^m`, `m ≠ 0`, is a unit. -/
theorem jimboE_eq_zero_iff_wenzl [NeZero d] (q qi : L) (hqi : q * qi = 1) (hq : q ≠ 0)
    (hq2 : GenericParameter.GenericUnits q) (m : ℕ) (x : Hecke L q qi m) :
    jimboE d q qi hqi m x = 0
      ↔ ∀ y, WenzlRingTransfer.SeminormalRep.wtraceWOf q qi hqi hq2
          (wenzlWeightR d (q ^ 2)) m (x * y) = 0 := by
  have hL := WenzlRingTransfer.isUnit_levelBracket hq2 (NeZero.ne d)
  rw [jimboE_eq_zero_iff_qtrE q qi hqi hq]
  refine forall_congr' fun y => ?_
  rw [← jimboTraceE_eq_wenzl q qi hqi hq2, jimboTraceE_apply,
    IsUnit.mul_right_eq_zero ((hL.ringInverse).pow _)]

end Kernel

end QOU.SchurWeyl.JimboGLEnd
