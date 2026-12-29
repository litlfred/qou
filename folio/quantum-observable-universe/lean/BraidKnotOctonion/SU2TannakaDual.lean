import BraidKnotOctonion.SU2PeterWeylDecomposition
import BraidKnotOctonion.SU2FrobeniusPairing
import MathlibExt.TannakaFamilies
import Mathlib.LinearAlgebra.Dual.Lemmas

/-!
# The Tannaka dual of the representations of `SU(2)`

`q : G → SL₂(ℂ)` is a group homomorphism onto `SU(2)`. `Pc q` is the class of the complex representations of `G` of finite dimension whose
matrix coefficients are polynomials in the matrix entries of `q` and their conjugates.

`tannaka_items`: a monoidal natural family on `Pc q` is determined by its value on `V = ℂ²`; that value has determinant one, and every
element of `SL₂(ℂ)` occurs; the value is unitary exactly for the families `ρ ↦ ρ(x)` with `x ∈ G`.
-/

set_option autoImplicit false

open TensorProduct

namespace QOU.BraidKnot.SU2Tannaka

open SL2Coordinate SU2PeterWeyl MathlibExt.TannakaFamilies

variable {G : Type} [Group G] (q : G →* SL2 ℂ)

/-- The representation `V = ℂ²`. -/
noncomputable def V : Representation ℂ G (Fin 2 → ℂ) := (SL2.repV 1).comp q

/-- Finite dimension, with coefficients in the coordinate algebra. -/
def Pc (W : Type) [AddCommGroup W] [Module ℂ W] (ρ : Representation ℂ G W) : Prop :=
  FiniteDimensional ℂ W ∧ ∀ l w, co ρ l w ∈ coord q

/-- Functionals that separate the vectors span the dual. -/
theorem eq_top_of_separating {F : Type*} [AddCommGroup F] [Module ℂ F] [FiniteDimensional ℂ F] (K : Submodule ℂ (Module.Dual ℂ F))
    (h : ∀ f : F, (∀ l ∈ K, l f = 0) → f = 0) : K = ⊤ := by
  have e : K.dualCoannihilator = ⊥ := (Submodule.eq_bot_iff _).2 fun f hf => h f fun l hl => (Submodule.mem_dualCoannihilator f).1 hf l hl
  rw [← Subspace.dualCoannihilator_dualAnnihilator_eq (W := K), e, Submodule.dualAnnihilator_bot]

/-- The functionals whose coefficients are in the coordinate algebra. -/
def good {W : Type} [AddCommGroup W] [Module ℂ W] (ρ : Representation ℂ G W) : Submodule ℂ (Module.Dual ℂ W) where
  carrier := {l | ∀ w, co ρ l w ∈ coord q}
  add_mem' := fun ha hb w => add_mem (ha w) (hb w)
  zero_mem' := fun _ => zero_mem (coord q)
  smul_mem' := fun c _ ha w => Subalgebra.smul_mem _ (ha w) c

theorem Pc_of_separating {W : Type} [AddCommGroup W] [Module ℂ W] [FiniteDimensional ℂ W] (ρ : Representation ℂ G W)
    (h : ∀ f : W, (∀ l ∈ good q ρ, l f = 0) → f = 0) : Pc q W ρ := by
  refine ⟨inferInstance, fun l => ?_⟩
  have k : l ∈ good q ρ := by rw [eq_top_of_separating _ h]; trivial
  exact k

variable {q}

/-- If the images of the maps `V(n) → W` span `W`, then `W` has its coefficients in the coordinate algebra. -/
theorem Pc_of_spanned (hq : ∀ g, q g ∈ SL2.unitary ℂ) {W : Type} [AddCommGroup W] [Module ℂ W] [FiniteDimensional ℂ W]
    (ρ : Representation ℂ G W)
    (h : ∀ φ : Module.Dual ℂ W, (∀ n, ∀ T : (Fin (n + 1) → ℂ) →ₗ[ℂ] W, (∀ x v, T (SL2.repV n (q x) v) = ρ x (T v)) → φ ∘ₗ T = 0) →
      φ = 0) : Pc q W ρ := by
  refine ⟨inferInstance, fun l => ?_⟩
  let K : Submodule ℂ W :=
    { carrier := {w | co ρ l w ∈ coord q}
      add_mem' := fun {a b} ha hb => by
        have e : co ρ l (a + b) = co ρ l a + co ρ l b := funext fun x => by
          change l (ρ x (a + b)) = l (ρ x a) + l (ρ x b)
          rw [map_add, map_add]
        change co ρ l (a + b) ∈ coord q
        rw [e]; exact add_mem ha hb
      zero_mem' := by
        have e : co ρ l 0 = 0 := funext fun x => by
          change l (ρ x 0) = 0
          rw [map_zero, map_zero]
        change co ρ l 0 ∈ coord q
        rw [e]; exact zero_mem _
      smul_mem' := fun c a ha => by
        have e : co ρ l (c • a) = c • co ρ l a := funext fun x => by
          change l (ρ x (c • a)) = c • l (ρ x a)
          rw [map_smul, map_smul]
        change co ρ l (c • a) ∈ coord q
        rw [e]; exact Subalgebra.smul_mem _ ha c }
  have k : K = ⊤ := by
    by_contra hK
    obtain ⟨φ, h0, h1⟩ := K.exists_le_ker_of_lt_top (lt_top_iff_ne_top.2 hK)
    refine h0 (h φ fun n T hT => LinearMap.ext fun v => h1 ?_)
    have e : co ρ l (T v) = ∑ i, l (T (Pi.single i 1)) • fun g => SL2.repV n (q g) v i := funext fun g => by
      change l (ρ g (T v)) = _
      have s := LinearMap.pi_apply_eq_sum_univ (l ∘ₗ T) (SL2.repV n (q g) v)
      rw [← hT, Finset.sum_apply]
      refine s.trans (Finset.sum_congr rfl fun i _ => ?_)
      rw [show (fun j => if i = j then (1 : ℂ) else 0) = Pi.single i 1 from funext fun j => by simp [Pi.single_apply, eq_comm]]
      exact mul_comm _ _
    change co ρ l (T v) ∈ coord q
    rw [e]
    exact sum_mem fun i _ => Subalgebra.smul_mem _ (fil_le q n (repV_mem q hq n v i)) _
  exact fun w => by
    have : w ∈ K := by rw [k]; trivial
    exact this

theorem V_apply (x : G) (v : Fin 2 → ℂ) : V q x v = ![(q x).a * v 0 + (q x).b * v 1, (q x).c * v 0 + (q x).d * v 1] := repV_one _ _

theorem co_V (hq : ∀ g, q g ∈ SL2.unitary ℂ) (i : Fin 2) (v : Fin 2 → ℂ) :
    co (V q) (LinearMap.proj i) v = ![v 0 • al q + v 1 • be q, v 0 • (-star (be q)) + v 1 • star (al q)] i := funext fun x => by
  change V q x v i = _
  rw [V_apply, (hq x).1, (hq x).2]
  fin_cases i <;> simp [al, be, mul_comm]

theorem Pc_V (hq : ∀ g, q g ∈ SL2.unitary ℂ) : Pc q _ (V q) := by
  refine Pc_of_separating q _ fun f h => funext fun i => h (LinearMap.proj i) fun w => ?_
  rw [co_V hq]
  fin_cases i
  · exact add_mem (Subalgebra.smul_mem _ (al_mem q) _) (Subalgebra.smul_mem _ (be_mem q) _)
  · exact add_mem (Subalgebra.smul_mem _ (neg_mem (sbe_mem q)) _) (Subalgebra.smul_mem _ (sal_mem q) _)

theorem Pc_triv : Pc q ℂ (Representation.trivial ℂ G ℂ) := ⟨inferInstance, fun l w => (coord q).algebraMap_mem (l w)⟩

theorem coord_le (hq : ∀ g, q g ∈ SL2.unitary ℂ) : coord q ≤ Algebra.adjoin ℂ {f | ∃ l v, f = co (V q) l v} := by
  have m : ∀ i v, co (V q) (LinearMap.proj i) v ∈ Algebra.adjoin ℂ {f | ∃ l v, f = co (V q) l v} := fun i v =>
    Algebra.subset_adjoin ⟨_, v, rfl⟩
  refine Algebra.adjoin_le ?_
  rintro _ (rfl | rfl | rfl | rfl)
  · have h := m 0 ![1, 0]; rw [co_V hq] at h; simpa using h
  · have h := m 0 ![0, 1]; rw [co_V hq] at h; simpa using h
  · have h := m 1 ![0, 1]; rw [co_V hq] at h; simpa using h
  · have h := m 1 ![1, 0]; rw [co_V hq] at h; simpa using neg_mem h

theorem E_le (hq : ∀ g, q g ∈ SL2.unitary ℂ) (n : ℕ) : E (V q) ^ n ≤ Subalgebra.toSubmodule (coord q) := by
  have h : E (V q) ≤ Subalgebra.toSubmodule (coord q) := by
    refine Submodule.span_le.2 ?_
    rintro _ (rfl | ⟨l, v, rfl⟩)
    · exact one_mem (coord q)
    · exact (Pc_V hq).2 l v
  induction n with
  | zero => rw [pow_zero, Submodule.one_le]; exact one_mem (coord q)
  | succ n ih => rw [pow_succ]; exact Submodule.mul_le.2 fun a ha b hb => mul_mem (S := Subalgebra ℂ (G → ℂ)) (ih ha) (h hb)

theorem left_mem (hq : ∀ g, q g ∈ SL2.unitary ℂ) (y : G) {f : G → ℂ} (hf : f ∈ coord q) : (fun x => f (y * x)) ∈ coord q := by
  let T : (G → ℂ) →ₐ[ℂ] (G → ℂ) := Pi.algHom ℂ _ fun x => Pi.evalAlgHom ℂ _ (y * x)
  have h : coord q ≤ (coord q).comap T := by
    refine Algebra.adjoin_le ?_
    have ca : T (al q) = (q y).a • al q - (q y).b • star (be q) := funext fun x => by
      change (q (y * x)).a = (q y).a * (q x).a - (q y).b * star (q x).b
      rw [map_mul, SL2.mul_a, (hq x).2]; ring
    have cb : T (be q) = (q y).a • be q + (q y).b • star (al q) := funext fun x => by
      change (q (y * x)).b = (q y).a * (q x).b + (q y).b * star (q x).a
      rw [map_mul, SL2.mul_b, (hq x).1]
    have ha : T (al q) ∈ coord q := by
      rw [ca]; exact sub_mem (Subalgebra.smul_mem _ (al_mem q) _) (Subalgebra.smul_mem _ (sbe_mem q) _)
    have hb : T (be q) ∈ coord q := by
      rw [cb]; exact add_mem (Subalgebra.smul_mem _ (be_mem q) _) (Subalgebra.smul_mem _ (sal_mem q) _)
    rintro _ (rfl | rfl | rfl | rfl)
    exacts [ha, hb, star_mem q ha, star_mem q hb]
  exact h hf

theorem E_finite (n : ℕ) : FiniteDimensional ℂ (E (V q) ^ n : Submodule ℂ (G → ℂ)) := by
  have h : (E (V q)).FG := by
    let T : Module.Dual ℂ (Fin 2 → ℂ) ⊗[ℂ] (Fin 2 → ℂ) →ₗ[ℂ] (G → ℂ) := LinearMap.pi fun x =>
      TensorProduct.lift (LinearMap.lcomp ℂ ℂ (V q x) ∘ₗ LinearMap.id)
    have hT : ∀ l v, T (l ⊗ₜ v) = co (V q) l v := fun l v => rfl
    have e : E (V q) = Submodule.span ℂ {1} ⊔ LinearMap.range T := by
      apply le_antisymm
      · refine Submodule.span_le.2 ?_
        rintro _ (rfl | ⟨l, v, rfl⟩)
        · exact Submodule.mem_sup_left (Submodule.mem_span_singleton_self _)
        · exact Submodule.mem_sup_right ⟨l ⊗ₜ v, hT l v⟩
      · refine sup_le ((Submodule.span_singleton_le_iff_mem _ _).2 (one_mem_E _)) ?_
        rintro _ ⟨z, rfl⟩
        induction z using TensorProduct.induction_on with
        | zero => rw [map_zero]; exact zero_mem _
        | tmul l v => exact co_mem_E _ l v
        | add a b ha hb => rw [map_add]; exact add_mem ha hb
    rw [e]
    exact (Submodule.fg_span_singleton _).sup (Module.Finite.iff_fg.1 inferInstance)
  exact Module.Finite.iff_fg.2 (h.pow n)

theorem Pc_poly (hq : ∀ g, q g ∈ SL2.unitary ℂ) (n : ℕ) : Pc q _ (polyRep (V q) n) := by
  haveI := E_finite (q := q) n
  refine Pc_of_separating q _ fun f h => Subtype.ext (funext fun y => ?_)
  exact h (LinearMap.proj (R := ℂ) (φ := fun _ : G => ℂ) y ∘ₗ Submodule.subtype _) fun w => left_mem hq y (E_le hq n w.2)

theorem Pc_tensor {W W' : Type} [AddCommGroup W] [Module ℂ W] [AddCommGroup W'] [Module ℂ W'] {ρ : Representation ℂ G W}
    {ρ' : Representation ℂ G W'} (h : Pc q W ρ) (h' : Pc q W' ρ') : Pc q (W ⊗[ℂ] W') (ρ.tprod ρ') := by
  haveI := h.1
  haveI := h'.1
  refine Pc_of_separating q _ fun f hf => ?_
  let b := Module.finBasis ℂ W
  let b' := Module.finBasis ℂ W'
  refine (b.tensorProduct b').ext_elem fun ij => ?_
  let L : Module.Dual ℂ (W ⊗[ℂ] W') := (TensorProduct.lid ℂ ℂ).toLinearMap ∘ₗ TensorProduct.map (b.coord ij.1) (b'.coord ij.2)
  have hL : ∀ z, (b.tensorProduct b').repr z ij = L z := fun z => by
    induction z using TensorProduct.induction_on with
    | zero => simp
    | tmul x y =>
      refine (Module.Basis.tensorProduct_repr_tmul_apply _ _ x y ij.1 ij.2).trans ?_
      rw [smul_eq_mul, mul_comm]; rfl
    | add x y hx hy => rw [map_add, map_add, Finsupp.add_apply, hx, hy]
  rw [hL, hL, map_zero]
  refine hf L fun z => ?_
  induction z using TensorProduct.induction_on with
  | zero => rw [map_zero]; exact zero_mem _
  | tmul x y => exact mul_mem (h.2 (b.coord ij.1) x) (h'.2 (b'.coord ij.2) y)
  | add x y hx hy => rw [map_add]; exact add_mem hx hy

/-- The family of an element of the group. -/
def ofElement (P : ∀ (W : Type) [AddCommGroup W] [Module ℂ W], Representation ℂ G W → Prop) (x : G) : Family P where
  app ρ _ := ρ x
  nat _ _ _ _ _ hf := hf x
  tens _ _ _ _ _ := rfl
  unit _ := rfl

/-- **The Tannaka dual of the representations of `SU(2)`.** -/
theorem tannaka_items (hq : ∀ g, q g ∈ SL2.unitary ℂ) (hs : ∀ u ∈ SL2.unitary ℂ, ∃ g, q g = u) (h1 : Function.Injective (toFun q))
    (h2 : (toFun q).range = coord q) :
    -- determined by the value on `V`
    (∀ γ γ' : Family (Pc q), γ.app (V q) (Pc_V hq) = γ'.app (V q) (Pc_V hq) →
      ∀ (W : Type) [AddCommGroup W] [Module ℂ W] (ρ : Representation ℂ G W) (h : Pc q W ρ), γ.app ρ h = γ'.app ρ h) ∧
    -- the values on `V` are the elements of `SL₂(ℂ)`
    (∀ γ : Family (Pc q), ∃ g : SL2 ℂ, γ.app (V q) (Pc_V hq) = SL2.repV 1 g) ∧
    (∀ g : SL2 ℂ, ∃ γ : Family (Pc q), γ.app (V q) (Pc_V hq) = SL2.repV 1 g) ∧
    -- the unitary ones are the elements of `SU(2)`
    (∀ x : G, ∃ γ : Family (Pc q), ∀ (W : Type) [AddCommGroup W] [Module ℂ W] (ρ : Representation ℂ G W) (h : Pc q W ρ), γ.app ρ h = ρ x) ∧
    ∀ γ : Family (Pc q), (∀ v w : Fin 2 → ℂ, ∑ i, star (γ.app (V q) (Pc_V hq) v i) * γ.app (V q) (Pc_V hq) w i = ∑ i, star (v i) * w i) ↔
      ∃ x : G, ∀ (W : Type) [AddCommGroup W] [Module ℂ W] (ρ : Representation ℂ G W) (h : Pc q W ρ), γ.app ρ h = ρ x := by
  have A : ∀ γ γ' : Family (Pc q), γ.app (V q) (Pc_V hq) = γ'.app (V q) (Pc_V hq) →
      ∀ (W : Type) [AddCommGroup W] [Module ℂ W] (ρ : Representation ℂ G W) (h : Pc q W ρ), γ.app ρ h = γ'.app ρ h :=
    fun γ γ' e W _ _ ρ h => by
      haveI := h.1
      exact family_ext (V q) Pc_triv (Pc_V hq) (Pc_poly hq) (fun m n => Pc_tensor (Pc_poly hq m) (Pc_poly hq n)) γ γ' e ρ h
        (fun l w => coord_le hq (h.2 l w)) fun w hw => (Module.forall_dual_apply_eq_zero_iff ℂ w).1 hw
  let B : (Fin 2 → ℂ) →ₗ[ℂ] (Fin 2 → ℂ) →ₗ[ℂ] ℂ := LinearMap.mk₂ ℂ (fun v w => v 0 * w 1 - v 1 * w 0)
    (fun _ _ _ => by simp only [Pi.add_apply]; ring) (fun _ _ _ => by simp only [Pi.smul_apply, smul_eq_mul]; ring)
    (fun _ _ _ => by simp only [Pi.add_apply]; ring) fun _ _ _ => by simp only [Pi.smul_apply, smul_eq_mul]; ring
  have hB : ∀ g v w, B (V q g v) (V q g w) = B v w := fun g v w => by
    have d := (q g).det
    change V q g v 0 * V q g w 1 - V q g v 1 * V q g w 0 = v 0 * w 1 - v 1 * w 0
    rw [V_apply, V_apply]
    simp only [Matrix.cons_val]
    linear_combination (v 0 * w 1 - v 1 * w 0) * d
  have D : ∀ γ : Family (Pc q), ∃ g : SL2 ℂ, γ.app (V q) (Pc_V hq) = SL2.repV 1 g := fun γ => by
    let M := γ.app (V q) (Pc_V hq)
    have k := family_form (V q) Pc_triv (Pc_V hq) (Pc_tensor (Pc_V hq) (Pc_V hq)) γ B hB ![1, 0] ![0, 1]
    have k' : M ![1, 0] 0 * M ![0, 1] 1 - M ![0, 1] 0 * M ![1, 0] 1 = 1 := by
      have k2 : M ![1, 0] 0 * M ![0, 1] 1 - M ![1, 0] 1 * M ![0, 1] 0 = 1 * 1 - 0 * 0 := k
      linear_combination k2
    refine ⟨⟨M ![1, 0] 0, M ![0, 1] 0, M ![1, 0] 1, M ![0, 1] 1, k'⟩, LinearMap.ext fun v => ?_⟩
    have e : v = v 0 • ![1, 0] + v 1 • ![0, 1] := funext fun i => by fin_cases i <;> simp
    change M v = _
    rw [repV_one]
    conv_lhs => rw [e]
    rw [map_add, map_smul, map_smul]
    funext i
    fin_cases i <;> simp [mul_comm]
  refine ⟨A, D, fun g => ?_, fun x => ⟨ofElement _ x, fun W _ _ ρ h => rfl⟩, fun γ => ⟨fun hu => ?_, ?_⟩⟩
  · let E : O ℂ ≃ₐ[ℂ] coord q := (AlgEquiv.ofInjective (toFun q) h1).trans (Subalgebra.equivOfEq _ _ h2)
    let p : coord q →ₐ[ℂ] ℂ := (ev g).comp E.symm.toAlgHom
    have hp : ∀ f (hf : toFun q f ∈ coord q), p ⟨_, hf⟩ = ev g f := fun f hf => by
      change ev g (E.symm ⟨_, hf⟩) = _
      rw [show (⟨_, hf⟩ : coord q) = E f from Subtype.ext rfl, AlgEquiv.symm_apply_apply]
    obtain ⟨γ, hγ⟩ := exists_ofPoint (P := Pc q) p fun W _ _ ρ h => ⟨Module.Free.of_divisionRing ℂ W, h.1, h.2⟩
    refine ⟨γ, LinearMap.ext fun v => funext fun i => ?_⟩
    refine (hγ _ (V q) (Pc_V hq) (LinearMap.proj i) v).trans ?_
    obtain ⟨t0, t1, t2, t3⟩ := toFun_x hq
    obtain ⟨g0, g1, g2, g3⟩ := ev_x g
    have c : co (V q) (LinearMap.proj i) v = toFun q (![v 0 • x 0 + v 1 • x 1, v 0 • x 2 + v 1 • x 3] i) := by
      have t2' : toFun q (x 2) = -star (be q) := by rw [← t2, map_neg, neg_neg]
      rw [co_V hq]
      fin_cases i
      · simp only [Fin.zero_eta, Matrix.cons_val, map_add, map_smul, t0, t1]
      · simp only [Fin.mk_one, Matrix.cons_val, map_add, map_smul, t2', t3]
    have m : toFun q (![v 0 • x 0 + v 1 • x 1, v 0 • x 2 + v 1 • x 3] i) ∈ coord q := h2 ▸ ⟨_, rfl⟩
    rw [show (⟨_, (Pc_V hq).2 (LinearMap.proj i) v⟩ : coord q) = ⟨_, m⟩ from Subtype.ext c, hp, repV_one]
    fin_cases i
    · simp only [Fin.zero_eta, Matrix.cons_val, map_add, map_smul, g0, g1, smul_eq_mul, mul_comm]
    · simp only [Fin.mk_one, Matrix.cons_val, map_add, map_smul, g2, g3, smul_eq_mul, mul_comm]
  · obtain ⟨g, hg⟩ := D γ
    rw [hg] at hu
    have d := g.det
    have u1 := hu ![1, 0] ![1, 0]
    have u2 := hu ![1, 0] ![0, 1]
    simp only [repV_one, Fin.sum_univ_two, Matrix.cons_val, mul_one, mul_zero, add_zero, zero_add, star_zero, star_one] at u1 u2
    have m : g ∈ SL2.unitary ℂ := by
      have k1 : g.d = star g.a := by linear_combination -g.d * u1 + star g.a * d + g.c * u2
      have k2 : star g.c = -g.b := by linear_combination -star g.c * d + g.a * u2 - g.b * u1
      exact ⟨k1, by rw [← star_star g.c, k2, star_neg]⟩
    obtain ⟨x, rfl⟩ := hs g m
    exact ⟨x, fun W _ _ ρ h => A γ (ofElement _ x) hg W ρ h⟩
  · rintro ⟨x, hx⟩ v w
    rw [hx _ (V q), V_apply, V_apply]
    obtain ⟨m1, m2⟩ := hq x
    have d := (q x).det
    have s1 : star (q x).a = (q x).d := m1.symm
    have s2 : star (q x).b = -(q x).c := by rw [m2, neg_neg]
    have s3 : star (q x).c = -(q x).b := by rw [m2, star_neg, star_star]
    have s4 : star (q x).d = (q x).a := by rw [m1, star_star]
    simp only [Fin.sum_univ_two, Matrix.cons_val, star_add, star_mul', s1, s2, s3, s4]
    linear_combination (star (v 0) * w 0 + star (v 1) * w 1) * d

/-- The same for any description of the class `Pc q`. -/
theorem tannaka_of_eq (P : ∀ (W : Type) [AddCommGroup W] [Module ℂ W], Representation ℂ G W → Prop)
    (hP : @P = @Pc G _ q) (hV : P _ (V q)) 
    (hq : ∀ g, q g ∈ SL2.unitary ℂ) (hs : ∀ u ∈ SL2.unitary ℂ, ∃ g, q g = u) (h1 : Function.Injective (toFun q))
    (h2 : (toFun q).range = coord q) :
    -- determined by the value on `V`
    (∀ γ γ' : Family P, γ.app (V q) (hV) = γ'.app (V q) (hV) →
      ∀ (W : Type) [AddCommGroup W] [Module ℂ W] (ρ : Representation ℂ G W) (h : P W ρ), γ.app ρ h = γ'.app ρ h) ∧
    -- the values on `V` are the elements of `SL₂(ℂ)`
    (∀ γ : Family P, ∃ g : SL2 ℂ, γ.app (V q) (hV) = SL2.repV 1 g) ∧
    (∀ g : SL2 ℂ, ∃ γ : Family P, γ.app (V q) (hV) = SL2.repV 1 g) ∧
    -- the unitary ones are the elements of `SU(2)`
    (∀ x : G, ∃ γ : Family P, ∀ (W : Type) [AddCommGroup W] [Module ℂ W] (ρ : Representation ℂ G W) (h : P W ρ), γ.app ρ h = ρ x) ∧
    ∀ γ : Family P, (∀ v w : Fin 2 → ℂ, ∑ i, star (γ.app (V q) (hV) v i) * γ.app (V q) (hV) w i = ∑ i, star (v i) * w i) ↔
      ∃ x : G, ∀ (W : Type) [AddCommGroup W] [Module ℂ W] (ρ : Representation ℂ G W) (h : P W ρ), γ.app ρ h = ρ x := by
  subst hP
  exact tannaka_items hq hs h1 h2

end QOU.BraidKnot.SU2Tannaka
