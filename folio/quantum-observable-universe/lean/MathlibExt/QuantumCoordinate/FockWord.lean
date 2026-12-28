import MathlibExt.QuantumCoordinate.FockRankOne
import MathlibExt.QuantumCoordinate.TensorModule
import MathlibExt.QuantumCoordinate.HighestWeight

/-!
# The Fock representation of a word

For a word `w = i₁ ⋯ i_r` the Fock space has the basis `|a⟩`, `a ∈ ℕ^r`. The matrix coefficient `c_{φ,v}(u) = φ(u v)` of an integrable module acts by
`|b⟩ ↦ ∑_a φ(X_{ab} v)|a⟩`, `X_{ab} = X^{i₁}_{a₁b₁} ⋯ X^{i_r}_{a_r b_r}` (`IntMod.act`). This is the tensor product of the representations of the
letters, taken along the coproduct of the quantized function algebra.

* `IntMod.act_mul`: products of matrix coefficients act by composition;
* `IntMod.XX_vac`: **the vacuum column**: `X_{a0} v = q^{(μ,μ)/2} K_μ F_{i₁}^{(n₁)} T_{i₁} F_{i₂}^{(n₂)} T_{i₂} ⋯ v` for the data `a = (n₁, n₂, …)`, where `−μ` is the
  weight of the product;
* `PBWFam`: a basis `F^a` of `U_q^-` by weight vectors such that `F_{i₁}^{(n₁)} T_{i₁} F_{i₂}^{(n₂)} T_{i₂} ⋯ = F^a T_w` on every integrable module. Then
  `X_{a0} v = q^{(μ,μ)/2} K_μ F^a T_w v` (`PBWFam.XX_vac`);
* `PBWFam.laced`: the PBW basis of Lusztig's automorphisms, for the types `A` to `F`.

*Idea.* For one letter `X_{n0} = q_i^{n²} K_i^n F_i^{(n)} T_i`. Since `T_i K_ν = K_{s_i ν} T_i`, the factors `K` can be collected on the left, and the formula follows by
induction on the word.

*Ring.* `K` is a commutative ring and `q` a unit of `K` such that `q − q⁻¹` and the quantum integers `[n]`, `n ≥ 1`, are units (`Gen q`). No
field and no analysis are used.

-- Ref: [kuniba-okado-yamada2013] §4.1; [lusztig1993] 40.2.1
-/

set_option autoImplicit false

universe u v

namespace MathlibExt.QuantumCoordinate

open QuantumWeight QuantumWeight.QWt QuantumWeight.PBWCrystal UqSl2Mod Finset TensorProduct
open QuantumWeight.PBWCrystal.Lusztig (Gens IsUq Laced Good Wt UqG Lab wtl braidData)
open QuantumWeight.PBWCrystal.Weyl (PosDef s form Long Red)
open scoped QuantumWeight.PBWCrystal.Weyl

variable {I : Type u} [DecidableEq I] {C : SymmCartan I} {K : Type v} [CommRing K] {q : Kˣ}

omit [DecidableEq I] in
/-- Labels of `i w`. -/
def lcons (i : I) {w : List I} (p : ℕ × Lab w) : Lab (i :: w) := ⟨(i, p.1) :: p.2.1, by rw [List.map_cons, p.2.2]⟩

omit [DecidableEq I] in
theorem lcons_inj (i : I) {w : List I} : Function.Injective (lcons i (w := w)) := fun p p' h => by
  have h1 := congrArg Subtype.val h
  simp only [lcons, List.cons.injEq, Prod.mk.injEq, true_and] at h1
  exact Prod.ext h1.1 (Subtype.ext h1.2)

omit [DecidableEq I] in
theorem lcons_surj (i : I) {w : List I} (a : Lab (i :: w)) : ∃ p, lcons i p = a := by
  obtain ⟨x, hx⟩ := a
  obtain ⟨p, t, rfl, h3, h4⟩ := List.map_eq_cons_iff.1 hx
  obtain ⟨j, n⟩ := p
  simp only at h3; subst h3
  exact ⟨(n, ⟨t, h4⟩), rfl⟩

/-- The label with all data zero. -/
def lzero (w : List I) : Lab w := ⟨w.map fun i => (i, 0), by rw [List.map_map]; exact List.map_id w⟩

namespace IntMod

variable {V W : Type*} [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W] (M : IntMod C q V) (M' : IntMod C q W) (G : Gen q)

/-- `X_{ab} = X^{i₁}_{n₁m₁} ⋯ X^{i_r}_{n_r m_r}`. -/
noncomputable def XX : List (I × ℕ) → List (I × ℕ) → Module.End K V
  | [], [] => 1
  | (i, n) :: a, (_, m) :: b => (M.sl G i).X (G.i i) n m * XX a b
  | [], _ :: _ => 0
  | _ :: _, [] => 0

theorem XX_nil (a b : Lab ([] : List I)) : M.XX G a.1 b.1 = 1 := by
  rw [List.map_eq_nil_iff.1 a.2, List.map_eq_nil_iff.1 b.2]; rfl

theorem XX_cons (i : I) {w : List I} (p r : ℕ × Lab w) :
    M.XX G (lcons i p).1 (lcons i r).1 = (M.sl G i).X (G.i i) p.1 r.1 * M.XX G p.2.1 r.2.1 := rfl

/-- The columns of `X` are finite. -/
theorem XX_fin {w : List I} (b : Lab w) (v : V) : (Function.support fun a : Lab w => M.XX G a.1 b.1 v).Finite := by
  induction w with
  | nil => exact (Set.finite_singleton (lzero [])).subset fun a _ => Subtype.ext ((List.map_eq_nil_iff.1 a.2).trans (List.map_eq_nil_iff.1 (lzero []).2).symm)
  | cons i w ih =>
    obtain ⟨⟨m, b⟩, rfl⟩ := lcons_surj i b
    choose N hN using fun a : Lab w => (M.sl G i).X_nil (G.i i) m (M.XX G a.1 b.1 v)
    refine (((ih b).toFinset.sigma fun a => range (N a)).image fun p => lcons i (p.2, p.1)).finite_toSet.subset fun a ha => ?_
    obtain ⟨⟨n, a⟩, rfl⟩ := lcons_surj i a
    rw [Function.mem_support, XX_cons, Module.End.mul_apply] at ha
    simp only [Finset.coe_image, Set.mem_image, Finset.mem_coe, Finset.mem_sigma, Set.Finite.mem_toFinset, Function.mem_support, mem_range]
    refine ⟨⟨a, n⟩, ⟨fun h => ha (by simp only; rw [h, map_zero]), ?_⟩, rfl⟩
    by_contra h
    exact ha (hN a n (not_lt.1 h))

/-- **`X_{ab}` on a tensor product**: `X_{ab}(v ⊗ v') = ∑_c X_{ac} v ⊗ X_{cb} v'`. -/
theorem XX_tens {w : List I} (a b : Lab w) (v : V) (v' : W) {s : Finset (Lab w)} (hs : ∀ c, M'.XX G c.1 b.1 v' ≠ 0 → c ∈ s) :
    (M.tens M' G).XX G a.1 b.1 (v ⊗ₜ v') = ∑ c ∈ s, M.XX G a.1 c.1 v ⊗ₜ[K] M'.XX G c.1 b.1 v' := by
  -- the sum does not depend on `s`
  have key : ∀ {w : List I} (a b : Lab w) (s t : Finset (Lab w)), (∀ c, M'.XX G c.1 b.1 v' ≠ 0 → c ∈ s) → (∀ c, M'.XX G c.1 b.1 v' ≠ 0 → c ∈ t) →
      ∑ c ∈ s, M.XX G a.1 c.1 v ⊗ₜ[K] M'.XX G c.1 b.1 v' = ∑ c ∈ t, M.XX G a.1 c.1 v ⊗ₜ[K] M'.XX G c.1 b.1 v' := by
    have h : ∀ {w : List I} (a b : Lab w) (s t : Finset (Lab w)), (∀ c, M'.XX G c.1 b.1 v' ≠ 0 → c ∈ s) →
        ∑ c ∈ s, M.XX G a.1 c.1 v ⊗ₜ[K] M'.XX G c.1 b.1 v' = ∑ c ∈ s ∪ t, M.XX G a.1 c.1 v ⊗ₜ[K] M'.XX G c.1 b.1 v' := fun a b s t hs =>
      sum_subset subset_union_left fun c _ hc => by
        rw [show M'.XX G c.1 b.1 v' = 0 by by_contra h; exact hc (hs c h), tmul_zero]
    intro w a b s t hs ht
    rw [h a b s t hs, h a b t s ht, union_comm]
  induction w with
  | nil =>
    rw [key a b s {b} hs fun c _ => by rw [mem_singleton]; exact Subtype.ext ((List.map_eq_nil_iff.1 c.2).trans (List.map_eq_nil_iff.1 b.2).symm), sum_singleton]
    simp only [XX_nil]; rfl
  | cons i w ih =>
    obtain ⟨⟨n, a⟩, rfl⟩ := lcons_surj i a
    obtain ⟨⟨m, b⟩, rfl⟩ := lcons_surj i b
    choose N hN using fun c : Lab w => (M'.sl G i).X_nil (G.i i) m (M'.XX G c.1 b.1 v')
    set s₀ := (M'.XX_fin G b v').toFinset with hs₀
    rw [key _ _ s ((s₀.sigma fun c => range (N c)).image fun p => lcons i (p.2, p.1)) hs]
    · rw [sum_image fun p _ p' _ h => by
        have := lcons_inj i h; simp only [Prod.mk.injEq] at this; exact Sigma.ext this.2 (heq_of_eq this.1), sum_sigma, XX_cons, Module.End.mul_apply,
        ih a b (s := s₀) fun c hc => by rw [hs₀]; simpa using hc, map_sum]
      refine sum_congr rfl fun c _ => ?_
      rw [tens_sl, IntSl2.X_tens _ _ (G.i i) n m _ _ (hN c)]
      rfl
    · intro c hc
      obtain ⟨⟨l, c⟩, rfl⟩ := lcons_surj i c
      rw [XX_cons, Module.End.mul_apply] at hc
      simp only [Finset.mem_image, Finset.mem_sigma, mem_range]
      refine ⟨⟨c, l⟩, ⟨?_, ?_⟩, rfl⟩
      · rw [hs₀, Set.Finite.mem_toFinset, Function.mem_support]; intro h; exact hc (by simp only; rw [h, map_zero])
      · by_contra h; exact hc (hN c l (not_lt.1 h))

/-! ### The Fock representation -/

/-- **The action of the matrix coefficient `c_{φ,v}` on the Fock space of the word `w`**: `|b⟩ ↦ ∑_a φ(X_{ab} v) |a⟩`. -/
noncomputable def act (w : List I) (φ : V →ₗ[K] K) (v : V) : Module.End K (Lab w →₀ K) :=
  Finsupp.linearCombination K fun b => Finsupp.ofSupportFinite (fun a : Lab w => φ (M.XX G a.1 b.1 v))
    ((M.XX_fin G b v).subset fun a ha h => ha (by simp only at h ⊢; rw [h, map_zero]))

theorem act_single (w : List I) (φ : V →ₗ[K] K) (v : V) (a b : Lab w) : M.act G w φ v (Finsupp.single b 1) a = φ (M.XX G a.1 b.1 v) := by
  rw [act, Finsupp.linearCombination_single, one_smul]; rfl

/-- `φ ⊗ φ'`. -/
noncomputable def ft (φ : V →ₗ[K] K) (φ' : W →ₗ[K] K) : V ⊗[K] W →ₗ[K] K := LinearMap.mul' K K ∘ₗ TensorProduct.map φ φ'

theorem ft_tmul (φ : V →ₗ[K] K) (φ' : W →ₗ[K] K) (v : V) (v' : W) : ft φ φ' (v ⊗ₜ v') = φ v * φ' v' := rfl

/-- **The Fock representation is multiplicative**: products of matrix coefficients act by composition. -/
theorem act_mul (w : List I) (φ : V →ₗ[K] K) (φ' : W →ₗ[K] K) (v : V) (v' : W) :
    (M.tens M' G).act G w (ft φ φ') (v ⊗ₜ v') = M.act G w φ v * M'.act G w φ' v' := by
  refine Finsupp.lhom_ext' fun b => LinearMap.ext_ring (Finsupp.ext fun a => ?_)
  change (M.tens M' G).act G w (ft φ φ') (v ⊗ₜ v') (Finsupp.single b 1) a = M.act G w φ v (M'.act G w φ' v' (Finsupp.single b 1)) a
  have h1 : M'.act G w φ' v' (Finsupp.single b 1) = ∑ c ∈ (M'.XX_fin G b v').toFinset, φ' (M'.XX G c.1 b.1 v') • Finsupp.single c 1 := by
    refine Finsupp.ext fun c => ?_
    rw [act_single, Finsupp.finset_sum_apply]
    simp only [Finsupp.smul_apply, Finsupp.single_apply, smul_eq_mul, mul_ite, mul_one, mul_zero, sum_ite_eq']
    split_ifs with h
    · rfl
    · rw [show M'.XX G c.1 b.1 v' = 0 by simpa using h, map_zero]
  rw [act_single, M.XX_tens M' G a b v v' (s := (M'.XX_fin G b v').toFinset) (fun c hc => by simpa using hc), map_sum, h1, map_sum, Finsupp.finset_sum_apply]
  refine sum_congr rfl fun c _ => ?_
  rw [ft_tmul, map_smul, Finsupp.smul_apply, act_single, smul_eq_mul, mul_comm]

/-! ### The vacuum column -/

section Vac
variable [Fintype I]

variable (C q) in
/-- `q^{(μ,μ)/2}`. -/
def cw (μ : I → ℤ) : K := pz q (μ ⬝[C] μ / 2)

theorem half_norm (μ : I → ℤ) : 2 * (μ ⬝[C] μ / 2) = μ ⬝[C] μ :=
  Int.mul_ediv_cancel' (by simpa using PosDef.even (C := C) (d := 1) μ fun j => by simp)

/-- `K_ν` on a module. -/
noncomputable abbrev KM (ν : I → ℤ) : (Module.End K V)ˣ := Kt M.g M.rel.kk ν

theorem kz (i : I) (n : ℤ) : M.g.k i ^ n = Kt M.g M.rel.kk (n • Weyl.e i) := by
  induction n with
  | zero => rw [zero_smul, Kt_zero, zpow_zero]
  | succ n ih => rw [add_smul, one_smul, Kt_add, zpow_add_one, ih, Kt_e]
  | pred n ih => rw [zpow_sub_one, ih, sub_smul, one_smul, sub_eq_add_neg, Kt_add, Kt_neg, Kt_e]

/-- **`T_i K_ν = K_{s_i ν} T_i`**. -/
theorem T_KM (i : I) (ν : I → ℤ) (v : V) : M.T G i ((M.KM ν : Module.End K V) v) = (M.KM (s C i ν) : Module.End K V) (M.T G i v) := by
  induction ν using lat_ind generalizing v with
  | h0 => rw [map_zero, KM, Kt_zero]; rfl
  | ha μ ν h1 h2 =>
    rw [map_add, KM, KM, Kt_add, Kt_add, Units.val_mul, Units.val_mul, Module.End.mul_apply, Module.End.mul_apply, h1, h2]
  | hn ν h1 =>
    have h2 := h1 ((M.KM (-ν) : Module.End K V) v)
    have h3 : (M.KM ν : Module.End K V) ((M.KM (-ν) : Module.End K V) v) = v := by
      rw [← Module.End.mul_apply, KM, KM, Kt_neg, Units.mul_inv]; rfl
    rw [h3] at h2
    have h4 : ∀ x, (M.KM (s C i (-ν)) : Module.End K V) ((M.KM (s C i ν) : Module.End K V) x) = x := fun x => by
      rw [map_neg, ← Module.End.mul_apply, KM, KM, Kt_neg, Units.inv_mul]; rfl
    conv_rhs => rw [h2, h4]
  | he j =>
    rw [KM, Kt_e, M.T_k G, KM, PosDef.s_ne, sub_eq_add_neg, Kt_add, Kt_e, kz, neg_smul]

/-- The product `F_{i₁}^{(n₁)} T_{i₁} F_{i₂}^{(n₂)} T_{i₂} ⋯`. -/
noncomputable def FT : List (I × ℕ) → Module.End K V
  | [] => 1
  | (i, n) :: a => dp (q ^ C.d i) (M.g.f i) n * (M.T G i * FT a)

theorem KM_dp (ν : I → ℤ) (i : I) (n : ℕ) (v : V) : (M.KM ν : Module.End K V) (dp (q ^ C.d i) (M.g.f i) n v) =
    pz q (-(ν ⬝[C] Weyl.e i) * n) • dp (q ^ C.d i) (M.g.f i) n ((M.KM ν : Module.End K V) v) := by
  have h1 : Lusztig.Wt (M.KM ν) ((q ^ (-(ν ⬝[C] Weyl.e i))) ^ n) (dp (q ^ C.d i) (M.g.f i) n) := by
    refine Lusztig.Wt.smul _ ?_
    induction n with
    | zero => simp [Lusztig.Wt]
    | succ n ih => rw [pow_succ, pow_succ]; exact ih.mul (Kt_f M.rel ν i)
  rw [← zpow_natCast, ← zpow_mul] at h1
  exact LinearMap.congr_fun h1 v

/-- **The vacuum column of the Fock representation**: `X_{a0} v = q^{(μ_a,μ_a)/2} K_{μ_a} F_{i₁}^{(a₁)} T_{i₁} F_{i₂}^{(a₂)} T_{i₂} ⋯ v`. -/
theorem XX_vac {w : List I} (a : Lab w) (v : V) :
    M.XX G a.1 (lzero w).1 v = cw C q (wtl C a.1) • (M.KM (wtl C a.1) : Module.End K V) (M.FT G a.1 v) := by
  induction w with
  | nil =>
    rw [XX_nil, List.map_eq_nil_iff.1 a.2]
    change v = cw C q 0 • (M.KM 0 : Module.End K V) v
    rw [KM, Kt_zero]; simp [cw]
  | cons i w ih =>
    obtain ⟨⟨n, a⟩, rfl⟩ := lcons_surj i a
    have h0 : lzero (i :: w) = lcons i (0, lzero w) := rfl
    rw [h0, XX_cons, Module.End.mul_apply, ih, IntSl2.X_zero, IntSl2.dp_y0]
    set μ := wtl C a.1 with hμ
    have h5 : wtl C ((i, n) :: a.1) = (n : ℤ) • Weyl.e i + s C i μ := rfl
    change (pz (q ^ C.d i) (-(n * n)) • (dp (q ^ C.d i) (M.g.f i) n * (M.g.k i : Module.End K V) ^ n)) (M.T G i _) =
      cw C q (wtl C ((i, n) :: a.1)) • (M.KM (wtl C ((i, n) :: a.1)) : Module.End K V) (dp (q ^ C.d i) (M.g.f i) n (M.T G i (M.FT G a.1 v)))
    have h3 : (M.g.k i : Module.End K V) ^ n = M.KM ((n : ℤ) • Weyl.e i) := by
      rw [KM, Kt_nsmul, Kt_e, Units.val_pow_eq_pow_val]
    rw [LinearMap.smul_apply, Module.End.mul_apply, map_smul, T_KM, map_smul, map_smul, KM_dp, h3, ← Module.End.mul_apply (M.KM _ : Module.End K V),
      ← Units.val_mul, ← Kt_add, ← h5, smul_smul, smul_smul]
    congr 1
    rw [pz_pow, cw, cw, ← pz_add, ← pz_add]
    congr 1
    have h8 := half_norm (C := C) μ
    have h9 := half_norm (C := C) (wtl C ((i, n) :: a.1))
    have h10 : s C i μ ⬝[C] s C i μ = μ ⬝[C] μ := PosDef.s_form i _ _
    have h11 : wtl C ((i, n) :: a.1) ⬝[C] wtl C ((i, n) :: a.1) = 2 * (C.d i * (n * n)) + 2 * ((s C i μ ⬝[C] Weyl.e i) * n) + μ ⬝[C] μ := by
      rw [h5, map_add, map_add, LinearMap.add_apply, LinearMap.add_apply, h10, PosDef.comm (s C i μ) ((n : ℤ) • Weyl.e i)]
      have h13 : ((n : ℤ) • Weyl.e i) ⬝[C] ((n : ℤ) • Weyl.e i) = 2 * (C.d i * (n * n)) := by
        simp only [map_smul, LinearMap.smul_apply, PosDef.e_dot, PosDef.mul_e, C.diag, smul_eq_mul]; ring
      have h14 : ((n : ℤ) • Weyl.e i) ⬝[C] s C i μ = (s C i μ ⬝[C] Weyl.e i) * n := by
        rw [PosDef.comm, map_smul, smul_eq_mul, mul_comm]
      rw [h13, h14]; ring
    have h12 : wtl C ((i, n) :: a.1) ⬝[C] Weyl.e i = 2 * (C.d i * n) + s C i μ ⬝[C] Weyl.e i := by
      rw [h5, map_add, LinearMap.add_apply]
      congr 1
      simp only [map_smul, LinearMap.smul_apply, PosDef.e_dot, PosDef.mul_e, C.diag, smul_eq_mul]; ring
    rw [h12]
    have h15 : (C.d i : ℤ) * -(n * n) = -(C.d i * (n * n)) := by ring
    have h16 : -(2 * (C.d i * n) + s C i μ ⬝[C] Weyl.e i) * (n : ℤ) = -(2 * (C.d i * (n * n))) - (s C i μ ⬝[C] Weyl.e i) * n := by ring
    omega
end Vac

end IntMod

/-! ### PBW bases as products of Lusztig's operators -/

/-- **A PBW basis of `U_q^-` for the word `w = i₁ ⋯ i_r`**: a basis `b_a`, `a ∈ ℕ^r`, of weight vectors with
`b_a T_w = F_{i₁}^{(a₁)} T_{i₁} F_{i₂}^{(a₂)} T_{i₂} ⋯` on every integrable module. -/
structure PBWFam [Fintype I] (C : SymmCartan I) (q : Kˣ) (G : Gen q) (w : List I) where
  b : Module.Basis (Lab w) K (UqMinus C q)
  zero : b (lzero w) = 1
  wt : ∀ a, HasWt C q (wtl C a.1) (b a)
  act : ∀ (V : Type (max u v)) [AddCommGroup V] [Module K V] (M : IntMod C q V) (a : Lab w) (x : V),
    M.FT G a.1 x = M.ρ (Lusztig.ι C q (rr C q) (b a)) (M.TT G w x)

namespace PBWFam
variable [Fintype I] {G : Gen q} {w : List I} (B : PBWFam.{u, v} C q G w)

/-- The vacuum column in terms of a PBW basis. -/
theorem XX_vac {V : Type (max u v)} [AddCommGroup V] [Module K V] (M : IntMod C q V) (a : Lab w) (x : V) :
    M.XX G a.1 (lzero w).1 x = IntMod.cw C q (wtl C a.1) • (M.KM (wtl C a.1) : Module.End K V) (M.ρ (Lusztig.ι C q (rr C q) (B.b a)) (M.TT G w x)) := by
  rw [M.XX_vac G, B.act]

/-- The PBW basis of Lusztig's automorphisms, for the types `A` to `F`. -/
noncomputable def laced (hC : Laced C) (G : Gen q) (H : PosDef C) {w : List I} (hw : Long C w) : PBWFam.{u, v} C q G w where
  b := ppBasis hC G H hw
  zero := by
    rw [ppBasis_apply]
    exact Lusztig.PP_zero H _ (by rw [(lzero w).2]; exact hw.1) fun p hp => by
      obtain ⟨i, -, rfl⟩ := List.mem_map.1 hp; rfl
  wt a := by rw [ppBasis_apply]; exact PP_wt G H hC (by rw [a.2]; exact hw.1)
  act V _ _ M a x := by
    rw [ppBasis_apply, Lusztig.ι_PP hC G.good H (by rw [a.2]; exact hw.1)]
    obtain ⟨a, ha⟩ := a
    clear hw
    induction a generalizing w x with
    | nil => obtain rfl : w = [] := ha.symm; change x = M.ρ 1 x; rw [map_one]; rfl
    | cons p a ih =>
      obtain ⟨i, n⟩ := p
      obtain rfl : i :: a.map Prod.fst = w := ha
      change dp (q ^ C.d i) (M.g.f i) n (M.T G i (M.FT G a x)) =
        M.ρ (dp (q ^ C.d i) ((UqG.gen C q (rr C q)).f i) n * Lusztig.T hC G.good i ((braidData hC G.good).mon a)) (M.T G i (M.TT G (a.map Prod.fst) x))
      rw [map_mul, Module.End.mul_apply, ← M.T_ρ G hC, dp_map, IntMod.ρ_f, ih x rfl]

end PBWFam

end MathlibExt.QuantumCoordinate
