import MathlibExt.FibredChains

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# From chains on configurations to fibred chains

Let `op : V → V → W` be a map, for example `(v, w) ↦ v + w` for lines `v`, `w` in a module, with values in the planes.
The map `x_0 ∧ … ∧ x_n ↦ ∑ (-1)ⁱ x_i ⊗ (op x_i x_0 ∧ … ∧ op x_i x_n)`, with the point `x_i` omitted in the product,
anticommutes with the boundary maps.

* `AlternatingChains.contract`: this map, with `contract_wedge` and `bdF_contract`.
* `AlternatingChains.Contraction`: compatible configurations on `V` and over `V`, with the maps
  `Contraction.C` and `Contraction.Z` on chains and cycles.
-/

open CategoryTheory groupHomology Finsupp ExteriorAlgebra

universe u

namespace AlternatingChains

variable (k : Type u) {G V W : Type u} [CommRing k] (op : V → V → W)

noncomputable section

section Definition

/-- Multiplication by the image of a chain on points in each component. -/
def mulF (m : V →₀ k) : (V →₀ Chains k W) →ₗ[k] (V →₀ Chains k W) :=
  lsum k fun v => lsingle v ∘ₗ LinearMap.mulLeft k (ι k (m.mapDomain (op v)))

theorem mulF_single (m : V →₀ k) (v : V) (z : Chains k W) :
    mulF k op m (single v z) = single v (ι k (m.mapDomain (op v)) * z) := by
  change lsum k _ (single v z) = _
  rw [lsum_single]
  rfl

theorem mulF_apply (m : V →₀ k) (z : V →₀ Chains k W) (v : V) :
    mulF k op m z v = ι k (m.mapDomain (op v)) * z v := by
  induction z using Finsupp.induction_linear with
  | zero => rw [map_zero, Finsupp.zero_apply, mul_zero]
  | add x y hx hy => rw [map_add, Finsupp.add_apply, Finsupp.add_apply, hx, hy, mul_add]
  | single w z =>
    rw [mulF_single]
    by_cases h : v = w
    · subst h; rw [single_eq_same, single_eq_same]
    · rw [single_eq_of_ne h, single_eq_of_ne h, mul_zero]

/-- The sum of the images of a chain, over the points of a chain. -/
def putF : (V →₀ k) →ₗ[k] Chains k V →ₗ[k] (V →₀ Chains k W) :=
  lsum k fun v => LinearMap.toSpanSingleton k _ (lsingle v ∘ₗ (mapHom k (op v)).toLinearMap)

theorem putF_apply (m : V →₀ k) (z : Chains k V) (v : V) : putF k op m z v = m v • mapHom k (op v) z := by
  induction m using Finsupp.induction_linear with
  | zero => rw [map_zero, LinearMap.zero_apply, Finsupp.zero_apply, Finsupp.zero_apply, zero_smul]
  | add x y hx hy => rw [map_add, LinearMap.add_apply, Finsupp.add_apply, hx, hy, Finsupp.add_apply, add_smul]
  | single w c =>
    have e : putF k op (single w c) z = single w (c • mapHom k (op w) z) := by
      have e₁ : putF k op (single w c) = c • (lsingle w ∘ₗ (mapHom k (op w)).toLinearMap) := by
        change lsum k _ (single w c) = _
        rw [lsum_single, LinearMap.toSpanSingleton_apply]
      rw [e₁, LinearMap.smul_apply]
      exact smul_single _ _ _
    rw [e]
    by_cases h : v = w
    · subst h; rw [single_eq_same, single_eq_same]
    · rw [single_eq_of_ne h, single_eq_of_ne h, zero_smul]

/-- The recursion for the contraction. -/
def contractAux : (V →₀ k) →ₗ[k] Chains k V × (V →₀ Chains k W) →ₗ[k] (V →₀ Chains k W) :=
  LinearMap.mk₂ k (fun m x => putF k op m x.1 - mulF k op m x.2)
    (fun m m' x => Finsupp.ext fun v => by
      simp only [Finsupp.sub_apply, Finsupp.add_apply, LinearMap.add_apply, putF_apply, mulF_apply,
        mapDomain_add, map_add, add_mul]
      abel)
    (fun c m x => Finsupp.ext fun v => by
      simp only [Finsupp.sub_apply, Finsupp.smul_apply, LinearMap.smul_apply, putF_apply, mulF_apply,
        mapDomain_smul, map_smul, smul_mul_assoc, smul_sub])
    (fun m x y => by
      beta_reduce
      rw [Prod.fst_add, Prod.snd_add, map_add, map_add]; abel)
    (fun c m x => by
      beta_reduce
      rw [Prod.smul_fst, Prod.smul_snd, map_smul, map_smul, smul_sub])

theorem contractAux_apply (m : V →₀ k) (x : Chains k V × (V →₀ Chains k W)) (v : V) :
    contractAux k op m x v = m v • mapHom k (op v) x.1 - ι k (m.mapDomain (op v)) * x.2 v := by
  change (putF k op m x.1 - mulF k op m x.2) v = _
  rw [Finsupp.sub_apply, putF_apply, mulF_apply]

theorem contractAux_contractAux (m : V →₀ k) (x : Chains k V) (y : V →₀ Chains k W) :
    contractAux k op m (ι k m * x, contractAux k op m (x, y)) = (0 : QuadraticForm k (V →₀ k)) m • y := by
  refine Finsupp.ext fun v => ?_
  change _ = ((0 : k) • y) v
  rw [zero_smul, contractAux_apply, contractAux_apply, map_mul, mapHom_ι, mul_sub, mul_smul_comm, sub_sub_cancel,
    ← mul_assoc]
  exact (congrArg (· * y v) (ι_sq_zero _)).trans (zero_mul _)

/-- **The contraction.** -/
def contract : Chains k V →ₗ[k] (V →₀ Chains k W) :=
  CliffordAlgebra.foldr' 0 (contractAux k op) (contractAux_contractAux k op) 0

theorem contract_one : contract k op (1 : Chains k V) = 0 := by
  have h := CliffordAlgebra.foldr'_algebraMap (Q := (0 : QuadraticForm k (V →₀ k))) (contractAux k op)
    (contractAux_contractAux k op) 0 1
  rw [map_one, smul_zero] at h
  exact h

theorem contract_ι_mul (m : V →₀ k) (z : Chains k V) (v : V) :
    contract k op (ι k m * z) v = m v • mapHom k (op v) z - ι k (m.mapDomain (op v)) * contract k op z v :=
  (DFunLike.congr_fun (CliffordAlgebra.foldr'_ι_mul _ _ _ _ m z) v).trans (contractAux_apply k op _ _ _)

/-- **The contraction anticommutes with the boundary maps.** -/
theorem bdF_contract (z : Chains k V) : Fibred.bdF k (contract k op z) = -contract k op (bd k z) := by
  refine Finsupp.ext fun v => ?_
  rw [Fibred.bdF_apply, Finsupp.neg_apply]
  induction z using CliffordAlgebra.left_induction with
  | algebraMap r => rw [Algebra.algebraMap_eq_smul_one, map_smul, map_smul, contract_one, bd_one, smul_zero, smul_zero,
      map_zero, Finsupp.zero_apply, map_zero, neg_zero]
  | add x y hx hy => rw [map_add, Finsupp.add_apply, map_add, hx, hy, map_add, map_add, Finsupp.add_apply, neg_add]
  | ι_mul x m hx =>
    change bd k (contract k op (ι k m * x) v) = -contract k op (bd k (ι k m * x)) v
    have h : aug k (m.mapDomain (op v)) = aug k m := by
      rw [aug, linearCombination_mapDomain]; rfl
    rw [contract_ι_mul, bd_ι_mul, map_sub, map_sub, map_smul, map_smul, bd_mapHom, bd_ι_mul,
      Finsupp.sub_apply, Finsupp.smul_apply,
      contract_ι_mul, hx, h, mul_neg]
    abel

/-- **The contraction of the chain of `n + 1` points.** -/
theorem contract_wedge : ∀ {n : ℕ} (x : Fin (n + 1) → V), contract k op (wedge k x) =
    ∑ i : Fin (n + 1), (-1 : k) ^ (i : ℕ) • single (x i) (wedge k (op (x i) ∘ x ∘ i.succAbove))
  | 0, x => by
    refine Finsupp.ext fun v => ?_
    rw [← Fin.cons_self_tail x, wedge_cons, pt, contract_ι_mul, wedge_zero, contract_one, Finsupp.zero_apply, mul_zero, sub_zero,
      Fin.sum_univ_one, wedge_zero, Fin.val_zero, pow_zero, one_smul, map_one, Fin.cons_zero]
    by_cases h : v = x 0
    · subst h; rw [single_eq_same, single_eq_same, one_smul]
    · rw [single_eq_of_ne h, single_eq_of_ne h, zero_smul]
  | n + 1, x => by
    refine Finsupp.ext fun v => ?_
    have h₀ : x ∘ (0 : Fin (n + 2)).succAbove = Fin.tail x := funext fun i => rfl
    have h (i : Fin (n + 1)) : x ∘ i.succ.succAbove =
        (Fin.cons (x 0) (Fin.tail x ∘ i.succAbove) : Fin (n + 1) → V) := funext fun j =>
      Fin.cases (congrArg x (Fin.succ_succAbove_zero i)) (fun j => by
        rw [Fin.cons_succ, Function.comp_apply, Fin.succ_succAbove_succ]; rfl) j
    conv_lhs => rw [← Fin.cons_self_tail x, wedge_cons, pt, contract_ι_mul, contract_wedge (Fin.tail x)]
    conv_rhs => rw [Fin.sum_univ_succ, Finsupp.add_apply, h₀, Fin.val_zero, pow_zero, one_smul]
    rw [sub_eq_add_neg, finset_sum_apply, finset_sum_apply, Finset.mul_sum, ← Finset.sum_neg_distrib, mapDomain_single, mapHom_wedge]
    refine congrArg₂ (· + ·) ?_ (Finset.sum_congr rfl fun i _ => ?_)
    · by_cases h : v = x 0
      · subst h; rw [single_eq_same, single_eq_same, one_smul]
      · rw [single_eq_of_ne h, single_eq_of_ne h, zero_smul]
    · rw [Fin.val_succ, pow_succ, mul_neg_one, neg_smul, Finsupp.neg_apply, Finsupp.smul_apply, Finsupp.smul_apply, mul_smul_comm]
      refine congrArg (fun y => -(_ • y)) ?_
      change _ * single (x i.succ) _ v = _
      by_cases h' : v = x i.succ
      · subst h'
        rw [single_eq_same, single_eq_same, h, ← Fin.cons_self_tail (op (x i.succ) ∘ _), wedge_cons]
        rfl
      · rw [single_eq_of_ne h', single_eq_of_ne h', mul_zero]

variable [Group G] [MulAction G V] [MulAction G W]

theorem contract_rep (hop : ∀ (g : G) (v w : V), op (g • v) (g • w) = g • op v w) (g : G) (z : Chains k V) :
    contract k op (rep k G V g z) = Fibred.rep k G V W g (contract k op z) := by
  refine Finsupp.ext fun v => ?_
  obtain ⟨v, rfl⟩ := MulAction.surjective g v
  beta_reduce
  rw [Fibred.rep_apply]
  have hf : op (g • v) ∘ (g • · : V → V) = (g • · : W → W) ∘ op v := funext fun w => hop g v w
  induction z using CliffordAlgebra.left_induction with
  | algebraMap r =>
    have h (r : k) : contract k op (algebraMap k (Chains k V) r) = 0 := by
      rw [Algebra.algebraMap_eq_smul_one, LinearMap.map_smul, contract_one, smul_zero]
    have e : rep k G V g (algebraMap k (Chains k V) r) = algebraMap k (Chains k V) r := AlgHom.commutes (mapHom k (g • ·)) r
    refine Eq.trans ?_ (congrArg (rep k G W g) (DFunLike.congr_fun (h r) v).symm)
    refine (DFunLike.congr_fun ((congrArg (contract k op) e).trans (h r)) (g • v)).trans ?_
    rw [Finsupp.zero_apply, Finsupp.zero_apply, map_zero]
  | add x y hx hy => rw [map_add, map_add, map_add, Finsupp.add_apply, Finsupp.add_apply, map_add, hx, hy]
  | ι_mul x m hx =>
    have e : rep k G V g (ι k m * x) = ι k (m.mapDomain (g • ·)) * rep k G V g x :=
      (map_mul (mapHom k (g • ·)) _ _).trans (congrArg (· * _) (mapHom_ι k _ m))
    have e' (m : W →₀ k) (x : Chains k W) : rep k G W g (ι k m * x) = ι k (m.mapDomain (g • ·)) * rep k G W g x :=
      (map_mul (mapHom k (g • ·)) _ _).trans (congrArg (· * _) (mapHom_ι k _ m))
    have e₁ : mapHom k (op (g • v)) (rep k G V g x) = rep k G W g (mapHom k (op v) x) :=
      (DFunLike.congr_fun (mapHom_comp k (op (g • v)) (g • · : V → V)) x).symm.trans
        ((congrArg (fun f => mapHom k f x) hf).trans (DFunLike.congr_fun (mapHom_comp k (g • · : W → W) (op v)) x))
    change contract k op (rep k G V g (ι k m * x)) (g • v) = rep k G W g (contract k op (ι k m * x) v)
    rw [e, contract_ι_mul, contract_ι_mul, map_sub, LinearMap.map_smul, e', hx, e₁, ← mapDomain_comp, ← mapDomain_comp, hf,
      mapDomain_apply_of_injective (MulAction.injective g)]

end Definition

variable [Group G] [MulAction G V] [MulAction G W]

/-- Configurations on `V` and over `V` that are compatible with a map `V → V → W`. -/
structure Contraction (X : Config G V) (Y : Fibred G V W) where
  /-- The map. -/
  op : V → V → W
  op_smul (g : G) (v w : V) : op (g • v) (g • w) = g • op v w
  mem {n : ℕ} {x : Fin (n + 1) → V} (hx : x ∈ X.S (n + 1)) (i : Fin (n + 1)) :
    op (x i) ∘ x ∘ i.succAbove ∈ Y.S (x i) n

namespace Contraction

variable {X : Config G V} {Y : Fibred G V W} (c : Contraction X Y)

theorem contract_mem (n : ℕ) : ∀ z ∈ X.chains k (n + 1), contract k c.op z ∈ Y.chains k n := by
  change X.chains k (n + 1) ≤ (Y.chains k n).comap (contract k c.op)
  refine Submodule.span_le.2 ?_
  rintro _ ⟨x, hx, rfl⟩
  change contract k c.op (wedge k x) ∈ Y.chains k n
  rw [contract_wedge]
  exact Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ (Fibred.single_mem (Fibred.wedge_mem k (c.mem hx i)))

theorem contract_mem_cycles (n : ℕ) : ∀ z ∈ X.cycles k (n + 1), contract k c.op z ∈ Y.cycles k n := fun z hz v =>
  ⟨c.contract_mem k n z hz.1 v, by
    have h := DFunLike.congr_fun (bdF_contract k c.op z) v
    rw [LinearMap.mem_ker.1 hz.2, map_zero, neg_zero] at h
    exact h⟩

/-- The contraction, with a sign, on chains. -/
def C (n : ℕ) : X.C k (n + 1) ⟶ Y.C k n :=
  Rep.ofHom ⟨((-1 : k) ^ n • contract k c.op).restrict fun z hz =>
    Submodule.smul_mem _ _ (c.contract_mem k n z hz), fun g => LinearMap.ext fun z => Subtype.ext (by
    change (-1 : k) ^ n • contract k c.op (rep k G V g z.1) = Fibred.rep k G V W g ((-1 : k) ^ n • contract k c.op z.1)
    rw [contract_rep k c.op c.op_smul, map_smul])⟩

/-- The contraction, with a sign, on cycles. -/
def Z (n : ℕ) : X.Z k (n + 1) ⟶ Y.Z k n :=
  Rep.ofHom ⟨((-1 : k) ^ n • contract k c.op).restrict fun z hz =>
    Submodule.smul_mem _ _ (c.contract_mem_cycles k n z hz), fun g => LinearMap.ext fun z => Subtype.ext (by
    change (-1 : k) ^ n • contract k c.op (rep k G V g z.1) = Fibred.rep k G V W g ((-1 : k) ^ n • contract k c.op z.1)
    rw [contract_rep k c.op c.op_smul, map_smul])⟩

theorem toZ_Z (n : ℕ) : X.toZ k (n + 1) ≫ c.Z k n = c.C k (n + 1) ≫ Y.toZ k n :=
  Rep.hom_ext (Representation.IntertwiningMap.ext (LinearMap.ext fun z => Subtype.ext (by
    change (-1 : k) ^ n • contract k c.op (bd k z.1) = Fibred.bdF k ((-1 : k) ^ (n + 1) • contract k c.op z.1)
    rw [map_smul, bdF_contract, pow_succ, mul_neg_one, neg_smul, smul_neg, neg_neg])))

theorem con_Z (h : X.GeneralPosition) (h' : ∀ v, (Y.fib v).GeneralPosition) (n q : ℕ) (y) :
    hmap (c.Z k (n + 1)) q (Config.con k h (n + 1) q y) = Fibred.con k h' n q (hmap (c.Z k n) (q + 1) y) :=
  congrArg (fun F => F.hom y) (map_δ (MonoidHom.id G) (Config.sequence_shortExact k h (n + 1))
    (Fibred.sequence_shortExact k h' n) (c.Z k (n + 1)) (c.C k (n + 1)) (c.Z k n) rfl (c.toZ_Z k n).symm (q + 1) q rfl)

end Contraction

end

end AlternatingChains
