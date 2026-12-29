import BraidKnotOctonion.BMWVectorKernel

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The kernel theorem over a larger ring

The kernel theorem for the `R`-matrix representation (`BMWVectorKernel`) uses an order on the
coefficients. Here it is carried to a ring `L` that is free over the ordered ring `K`, such as `ℂ`
over `ℝ`, for parameters that come from `K`.

* `exists_expansion`: an element of the BMW algebra over `L` is a combination, with coefficients
  a basis of `L` over `K`, of elements of the BMW algebra over `K`.
* `baseMap`: the semilinear map `V^{⊗n} → V'^{⊗n}` induced by `V → V'`. It intertwines the strand
  operators and its image spans.
* `so_ker_le_baseChange`, `sp_ker_le_baseChange`: the kernel theorem over `L`.
-/

namespace QOU.KohnoBCD.BMWTensor

open TensorProduct HeckeTemperleyLieb.YangBaxterBraidAction PairExtension RMatrixBraid

universe u v

/-! ### The algebra -/

section Algebra

variable {K L : Type*} [CommRing K] [CommRing L] [Algebra K L] {m : ℕ} {z r r' δ : K}

/-- Relations over `L` with parameters from `K` are relations over `K`. -/
lemma _root_.QOU.KohnoBCD.IsBMWRep.restrict {A : Type*} [Ring A] [Algebra K A] [Algebra L A]
    [IsScalarTower K L A] {Z R R' D : L} (hz : Z = algebraMap K L z) (hr : R = algebraMap K L r)
    (hr' : R' = algebraMap K L r') (hδ : D = algebraMap K L δ) {t e : Fin m → A}
    (H : IsBMWRep m Z R R' D t e) : IsBMWRep m z r r' δ t e := by
  subst hz hr hr' hδ
  exact {
    tt_far := H.tt_far, te_far := H.te_far, et_far := H.et_far, ee_far := H.ee_far
    braid := H.braid, eee := H.eee, eee' := H.eee', tte := H.tte, tte' := H.tte'
    ett := H.ett, ett' := H.ett'
    skein := fun i => by
      rw [H.skein, ← map_mul, algebraMap_smul, algebraMap_smul]
    te := fun i => by rw [H.te, algebraMap_smul]
    et := fun i => by rw [H.et, algebraMap_smul]
    ee := fun i => by rw [H.ee, algebraMap_smul]
    ete := fun i j h => by rw [H.ete i j h, algebraMap_smul]
    ete' := fun i j h => by rw [H.ete' i j h, algebraMap_smul] }

/-- An element of `S_k` over `L` is an `L`-combination of images of elements of `S_k` over `K`. -/
lemma exists_expansion {B A : Type*} [Ring B] [Algebra K B] [Ring A] [Algebra K A] [Algebra L A]
    [IsScalarTower K L A] {κ : Type*} [Fintype κ] (l : Module.Basis κ K L) (φ : B →ₐ[K] A)
    {t e : Fin m → B} {k : ℕ} {x : A}
    (hx : x ∈ tower L (fun i => φ (t i)) (fun i => φ (e i)) k) :
    ∃ y : κ → B, (∀ j, y j ∈ tower K t e k) ∧ x = ∑ j, l j • φ (y j) := by
  let P := Submodule.span L (φ '' (tower K t e k : Set B))
  have hP : x ∈ P := by
    refine Algebra.adjoin_induction (p := fun x _ => x ∈ P) ?_ (fun c => ?_)
      (fun x y _ _ hx hy => P.add_mem hx hy) (fun x y _ _ hx hy => ?_) hx
    · rintro x ⟨i, hi, rfl | rfl⟩
      · exact Submodule.subset_span ⟨_, Algebra.subset_adjoin ⟨i, hi, Or.inl rfl⟩, rfl⟩
      · exact Submodule.subset_span ⟨_, Algebra.subset_adjoin ⟨i, hi, Or.inr rfl⟩, rfl⟩
    · change _ ∈ P
      rw [Algebra.algebraMap_eq_smul_one]
      exact P.smul_mem c (Submodule.subset_span ⟨1, (tower K t e k).one_mem, map_one φ⟩)
    · have h := Submodule.mul_mem_mul hx hy
      rw [Submodule.span_mul_span] at h
      refine Submodule.span_mono ?_ h
      rintro _ ⟨_, ⟨a, ha, rfl⟩, _, ⟨b, hb, rfl⟩, rfl⟩
      exact ⟨a * b, (tower K t e k).mul_mem ha hb, map_mul φ a b⟩
  refine Submodule.span_induction (p := fun x _ => ∃ y : κ → B, (∀ j, y j ∈ tower K t e k) ∧
    x = ∑ j, l j • φ (y j)) ?_ ?_ ?_ ?_ hP
  · rintro _ ⟨a, ha, rfl⟩
    refine ⟨fun j => l.repr 1 j • a, fun j => Subalgebra.smul_mem _ ha _, ?_⟩
    conv_lhs => rw [← one_smul L (φ a), ← l.sum_repr 1, Finset.sum_smul]
    exact Finset.sum_congr rfl fun j _ => by rw [map_smul, smul_assoc, smul_comm]
  · exact ⟨0, fun _ => zero_mem _, by simp only [Pi.zero_apply, map_zero, smul_zero,
      Finset.sum_const_zero]⟩
  · rintro _ _ _ _ ⟨y, hy, rfl⟩ ⟨y', hy', rfl⟩
    exact ⟨y + y', fun j => add_mem (hy j) (hy' j), by
      simp only [Pi.add_apply, map_add, smul_add, Finset.sum_add_distrib]⟩
  · rintro c _ _ ⟨y, hy, rfl⟩
    refine ⟨fun j => ∑ i, l.repr (c * l i) j • y i,
      fun j => Subalgebra.sum_mem _ fun i _ => Subalgebra.smul_mem _ (hy i) _, ?_⟩
    simp only [map_sum, map_smul, Finset.smul_sum]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun i _ => ?_
    conv_lhs => rw [smul_smul, ← l.sum_repr (c * l i), Finset.sum_smul]
    exact Finset.sum_congr rfl fun j _ => by rw [smul_assoc, smul_comm]

end Algebra

/-! ### Tensor powers -/

section Powers

variable {K V : Type u} {L V' : Type v} [CommRing K] [CommRing L] {σ : K →+* L} [AddCommGroup V] [Module K V]
  [AddCommGroup V'] [Module L V'] (j : V →ₛₗ[σ] V')

/-- `V^{⊗n} → V'^{⊗n}`, semilinear. -/
noncomputable def baseMap : (n : ℕ) → (TPow K V n →ₛₗ[σ] TPow L V' n)
  | 0 => σ.toSemilinearMap
  | n + 1 => TensorProduct.map (baseMap n) j

variable {j}

lemma span_map {W V : Type u} [AddCommGroup W] [Module K W] [AddCommGroup V] [Module K V]
    {W' V' : Type v} [AddCommGroup W'] [Module L W'] [AddCommGroup V'] [Module L V']
    {f : W →ₛₗ[σ] W'} {g : V →ₛₗ[σ] V'} (hf : Submodule.span L (Set.range f) = ⊤)
    (hg : Submodule.span L (Set.range g) = ⊤) :
    Submodule.span L (Set.range (TensorProduct.map f g)) = ⊤ := by
  rw [eq_top_iff, ← TensorProduct.span_tmul_eq_top, Submodule.span_le]
  rintro _ ⟨w, v, rfl⟩
  have hw : w ∈ Submodule.span L (Set.range f) := hf ▸ Submodule.mem_top
  have hv : v ∈ Submodule.span L (Set.range g) := hg ▸ Submodule.mem_top
  have h := Submodule.apply_mem_map₂ (TensorProduct.mk L W' V') hw hv
  rw [Submodule.map₂_span_span] at h
  refine Submodule.span_mono ?_ h
  rintro _ ⟨_, ⟨a, rfl⟩, _, ⟨b, rfl⟩, rfl⟩
  exact ⟨a ⊗ₜ b, TensorProduct.map_tmul _ _ _ _⟩

lemma span_baseMap (hj : Submodule.span L (Set.range j) = ⊤) :
    ∀ n, Submodule.span L (Set.range (baseMap j n)) = ⊤
  | 0 => (Ideal.eq_top_iff_one _).mpr (Submodule.subset_span ⟨(1 : K), map_one σ⟩)
  | n + 1 => span_map (span_baseMap hj n) hj

lemma last_map {W : Type u} {W' : Type v} [AddCommGroup W] [Module K W] [AddCommGroup W'] [Module L W']
    (f : W →ₛₗ[σ] W') {c : Module.End K (V ⊗[K] V)} {c' : Module.End L (V' ⊗[L] V')}
    (h : ∀ p, c' (TensorProduct.map j j p) = TensorProduct.map j j (c p)) (u) :
    last W' c' (TensorProduct.map (TensorProduct.map f j) j u) =
      TensorProduct.map (TensorProduct.map f j) j (last W c u) := by
  have key (w : W) (p : V ⊗[K] V) :
      TensorProduct.map (TensorProduct.map f j) j ((TensorProduct.assoc K W V V).symm (w ⊗ₜ p)) =
        (TensorProduct.assoc L W' V' V').symm (f w ⊗ₜ TensorProduct.map j j p) := by
    induction p using TensorProduct.induction_on with
    | zero => simp only [tmul_zero, map_zero]
    | add x y hx hy => simp only [tmul_add, map_add, hx, hy]
    | tmul x y => rfl
  obtain ⟨u, rfl⟩ := (TensorProduct.assoc K W V V).symm.surjective u
  induction u using TensorProduct.induction_on with
  | zero => simp only [map_zero]
  | add x y hx hy => simp only [map_add, hx, hy]
  | tmul w p => rw [last_assoc_symm, key, key, last_assoc_symm, h]

lemma ext1_map {W : Type u} {W' : Type v} [AddCommGroup W] [Module K W] [AddCommGroup W'] [Module L W']
    (f : W →ₛₗ[σ] W') {a : Module.End K W} {a' : Module.End L W'} (h : ∀ w, a' (f w) = f (a w))
    (u : W ⊗[K] V) :
    ext1 V' W' a' (TensorProduct.map f j u) = TensorProduct.map f j (ext1 V W a u) := by
  induction u using TensorProduct.induction_on with
  | zero => simp only [map_zero]
  | add x y hx hy => simp only [map_add, hx, hy]
  | tmul w v => rw [ext1_tmul, map_tmul, map_tmul, ext1_tmul, h]

lemma strand_baseMap {c : Module.End K (V ⊗[K] V)} {c' : Module.End L (V' ⊗[L] V')}
    (h : ∀ p, c' (TensorProduct.map j j p) = TensorProduct.map j j (c p)) :
    ∀ (n i : ℕ) (u), strand c' n i (baseMap j (n + 2) u) = baseMap j (n + 2) (strand c n i u)
  | 0, _, u => last_map (baseMap j 0) h u
  | n + 1, i, u => by
    rw [strand, strand]; split_ifs
    · exact last_map (baseMap j (n + 1)) h u
    · exact ext1_map (baseMap j (n + 2)) (strand_baseMap h n i) u

end Powers

/-! ### The vector representations -/

section Vector

variable {K : Type u} {L : Type v} [CommRing K] [CommRing L] {σ : K →+* L} {N : ℕ}

variable (σ N) in
/-- `K^N → L^N`, coordinatewise. -/
noncomputable def vecMap : (Fin N → K) →ₛₗ[σ] (Fin N → L) where
  toFun v i := σ (v i)
  map_add' _ _ := funext fun _ => map_add σ _ _
  map_smul' _ _ := funext fun _ => map_mul σ _ _

lemma vecMap_e (i : Fin N) : vecMap σ N (e i) = e i := by
  refine funext fun l => ?_
  change σ (Pi.basisFun K (Fin N) i l) = Pi.basisFun L (Fin N) i l
  rw [Pi.basisFun_apply, Pi.basisFun_apply, Pi.single_apply, Pi.single_apply]
  split_ifs
  exacts [map_one σ, map_zero σ]

lemma span_vecMap : Submodule.span L (Set.range (vecMap σ N)) = ⊤ := by
  rw [eq_top_iff, ← (Pi.basisFun L (Fin N)).span_eq]
  refine Submodule.span_mono ?_
  rintro _ ⟨i, rfl⟩
  exact ⟨e i, vecMap_e i⟩

variable {d : Fin N → Kˣ} {d' : Fin N → Lˣ}

lemma cupT_map (hd : ∀ i, (d' i : L) = σ (d i)) :
    TensorProduct.map (vecMap σ N) (vecMap σ N) (cupT d) = cupT d' := by
  simp only [cupT, map_sum, map_smulₛₗ, map_tmul, vecMap_e, hd]

lemma weight_inv (hd : ∀ i, (d' i : L) = σ (d i)) (i : Fin N) :
    (((d' i)⁻¹ : Lˣ) : L) = σ ((d i)⁻¹ : Kˣ) := by
  have : d' i = Units.map σ.toMonoidHom (d i) := Units.ext (hd i)
  rw [this, ← map_inv]; rfl

lemma capT_map (hd : ∀ i, (d' i : L) = σ (d i)) (p : (Fin N → K) ⊗[K] (Fin N → K)) :
    capT d' (TensorProduct.map (vecMap σ N) (vecMap σ N) p) = σ (capT d p) := by
  refine LinearMap.congr_fun (f := (capT d').comp (TensorProduct.map (vecMap σ N) (vecMap σ N)))
    (g := σ.toSemilinearMap.comp (capT d))
    (((Pi.basisFun K (Fin N)).tensorProduct (Pi.basisFun K (Fin N))).ext fun i => ?_) p
  rw [Module.Basis.tensorProduct_apply]
  change capT d' (TensorProduct.map _ _ (e i.1 ⊗ₜ e i.2)) = σ (capT d (e i.1 ⊗ₜ e i.2))
  rw [map_tmul, vecMap_e, vecMap_e, capT_apply, capT_apply, apply_ite σ, map_zero, weight_inv hd]

lemma capCup_map (hd : ∀ i, (d' i : L) = σ (d i)) (p : (Fin N → K) ⊗[K] (Fin N → K)) :
    capCup (cupT d') (capT d') (TensorProduct.map (vecMap σ N) (vecMap σ N) p) =
      TensorProduct.map (vecMap σ N) (vecMap σ N) (capCup (cupT d) (capT d) p) := by
  change capT d' _ • cupT d' = TensorProduct.map _ _ (capT d p • cupT d)
  rw [map_smulₛₗ, cupT_map hd, capT_map hd]

lemma rMat_map (hd : ∀ i, (d' i : L) = σ (d i)) (q q' : K) (p : (Fin N → K) ⊗[K] (Fin N → K)) :
    rMat (σ q) (σ q') d' (TensorProduct.map (vecMap σ N) (vecMap σ N) p) =
      TensorProduct.map (vecMap σ N) (vecMap σ N) (rMat q q' d p) := by
  refine LinearMap.congr_fun
    (f := (rMat (σ q) (σ q') d').comp (TensorProduct.map (vecMap σ N) (vecMap σ N)))
    (g := (TensorProduct.map (vecMap σ N) (vecMap σ N)).comp (rMat q q' d))
    (((Pi.basisFun K (Fin N)).tensorProduct (Pi.basisFun K (Fin N))).ext fun i => ?_) p
  rw [Module.Basis.tensorProduct_apply]
  change rMat _ _ d' (TensorProduct.map _ _ (e i.1 ⊗ₜ e i.2)) =
    TensorProduct.map _ _ (rMat q q' d (e i.1 ⊗ₜ e i.2))
  rw [map_tmul, vecMap_e, vecMap_e, rMat_apply, rMat_apply, rVal, rVal]
  simp only [apply_ite (TensorProduct.map (vecMap σ N) (vecMap σ N)), map_add, map_sub, map_sum,
    map_smulₛₗ, map_tmul, vecMap_e, map_zero, apply_ite σ, map_one, Units.val_mul, map_mul, hd,
    weight_inv hd]

end Vector

section Kernel

variable {K L : Type u} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [CommRing L]
  [Algebra K L] {N : ℕ} {d : Fin N → Kˣ} {d' : Fin N → Lˣ} {ε : Kˣ}

/-- **The kernel theorem over `L`**, for parameters that come from the ordered ring `K`. -/
theorem vector_ker_le_baseChange {κ : Type*} [Fintype κ] (l : Module.Basis κ K L)
    {q q' r r' : K} {Q Q' R R' : L} (hQ : Q = algebraMap K L q) (hQ' : Q' = algebraMap K L q')
    (hR : R = algebraMap K L r) (hR' : R' = algebraMap K L r')
    (hd' : ∀ i, (d' i : L) = algebraMap K L (d i)) (hd : ∀ i, d i * d i.rev = ε)
    (h : IsBMW q q' r r' (rMat q q' d) (cupT d) (capT d))
    (h' : IsBMW Q Q' R R' (rMat Q Q' d') (cupT d') (capT d')) {n k : ℕ} (hk : 2 * k < n)
    {A : Type*} [Ring A] [Algebra L A]
    (θ : BMW (n + 1) (Q - Q') R R' (capT d' (cupT d')) →ₐ[L] A)
    (hθ : ∀ c : L, c • cups (fun i => θ (BMW.E i)) k = 0 → c = 0)
    {x : BMW (n + 1) (Q - Q') R R' (capT d' (cupT d'))} (hx : x ∈ tower L BMW.T BMW.E k)
    (h0 : θ x = 0) : tensorRep h' n x = 0 := by
  subst hQ hQ' hR hR'
  letI : Algebra K A := Algebra.compHom A (algebraMap K L)
  haveI : IsScalarTower K L A := IsScalarTower.of_algebraMap_eq fun _ => rfl
  letI : Algebra K (BMW (n + 1) (algebraMap K L q - algebraMap K L q') (algebraMap K L r)
    (algebraMap K L r') (capT d' (cupT d'))) := Algebra.compHom _ (algebraMap K L)
  haveI : IsScalarTower K L (BMW (n + 1) (algebraMap K L q - algebraMap K L q') (algebraMap K L r)
    (algebraMap K L r') (capT d' (cupT d'))) := IsScalarTower.of_algebraMap_eq fun _ => rfl
  have hδ : capT d' (cupT d') = algebraMap K L (capT d (cupT d)) := by
    rw [← cupT_map hd', capT_map hd']
  let φ := BMW.lift ((BMW.isBMWRep (K := L) (m := n + 1)
    (z := algebraMap K L q - algebraMap K L q') (r := algebraMap K L r) (r' := algebraMap K L r')
    (δ := capT d' (cupT d'))).restrict (K := K) (z := q - q') (map_sub _ _ _).symm rfl rfl hδ)
  have hT (i) : φ (BMW.T i) = BMW.T i := BMW.lift_T _ i
  have hE (i) : φ (BMW.E i) = BMW.E i := BMW.lift_E _ i
  have hx' : x ∈ tower L (fun i => φ (BMW.T i)) (fun i => φ (BMW.E i)) k := by
    simp only [hT, hE]; exact hx
  obtain ⟨y, hy, rfl⟩ := exists_expansion l φ hx'
  have hzero (j) : tensorRep h n (y j) = 0 := by
    cases N with
    | zero =>
      have := subsingleton_TPow_zero (K := K) n
      exact LinearMap.ext fun _ => Subsingleton.elim _ _
    | succ N =>
      refine (posRep h hasON_stdForm (adj_rMat q q' hd) (adj_capCup hd)
        (e 0 ⊗ₜ e (Fin.rev 0)) ?_ n).eq_zero_of_sum (by omega) ((θ.restrictScalars K).comp φ)
          (L := L) ?_ l.linearIndependent hy ?_ j
      · rw [capCup_apply, if_pos ⟨rfl, Fin.rev_rev 0⟩]
        exact Units.ne_zero _
      · intro c hc
        refine hθ c ?_
        simpa only [AlgHom.comp_apply, hE, AlgHom.restrictScalars_apply] using hc
      · simp only [map_sum, map_smul] at h0
        exact h0
  let J := baseMap (vecMap (algebraMap K L) N) (n + 2)
  have hJ (b) (hb : b ∈ tower K (BMW.T : Fin (n + 1) → BMW (n + 1) (q - q') r r' _) BMW.E k) :
      ∀ u, tensorRep h' n (φ b) (J u) = J (tensorRep h n b u) := by
    refine Algebra.adjoin_induction (p := fun b _ => ∀ u, tensorRep h' n (φ b) (J u) =
      J (tensorRep h n b u)) ?_ (fun c u => ?_) (fun a b _ _ ha hb u => ?_)
      (fun a b _ _ ha hb u => ?_) hb
    · rintro _ ⟨i, hi, rfl | rfl⟩ u
      · rw [hT, tensorRep_T, tensorRep_T]
        exact strand_baseMap (rMat_map hd' q q') n i u
      · rw [hE, tensorRep_E, tensorRep_E]
        exact strand_baseMap (capCup_map hd') n i u
    · have h1 : φ (algebraMap K _ c) = algebraMap L _ (algebraMap K L c) := φ.commutes c
      simp only [h1, AlgHom.commutes, Module.algebraMap_end_apply]
      exact (map_smulₛₗ J c u).symm
    · simp only [map_add, LinearMap.add_apply, ha, hb]
    · simp only [map_mul, Module.End.mul_apply, ha, hb]
  refine LinearMap.ext_on_range (v := J) (span_baseMap span_vecMap _) fun u => ?_
  rw [map_sum, LinearMap.sum_apply, LinearMap.zero_apply]
  refine Finset.sum_eq_zero fun j _ => ?_
  rw [map_smul, LinearMap.smul_apply, hJ _ (hy j), hzero, LinearMap.zero_apply, map_zero, smul_zero]

/-- **`so(N)` over `L`**, for example `K = ℝ`, `L = ℂ`: with a parameter `s ∈ Kˣ`, every
representation of the BMW algebra of `so(N)` over `L` in which `e_0 e_2 ⋯ e_{2k}` is torsion-free
has its kernel, on the first `k + 1` strands, inside that of the `R`-matrix representation. -/
theorem so_ker_le_baseChange {κ : Type*} [Fintype κ] (l : Module.Basis κ K L) (s : Kˣ) (N : ℕ)
    {n k : ℕ} (hk : 2 * k < n) {A : Type*} [Ring A] [Algebra L A]
    (θ : BMW (n + 1) _ _ _ _ →ₐ[L] A)
    (hθ : ∀ c : L, c • cups (fun i => θ (BMW.E i)) k = 0 → c = 0)
    {x : BMW (n + 1) _ _ _ _} (hx : x ∈ tower L BMW.T BMW.E k) (h0 : θ x = 0) :
    soRep (Units.map (algebraMap K L).toMonoidHom s) N n x = 0 := by
  have hw (i : Fin N) : soWeight (Units.map (algebraMap K L).toMonoidHom s) i =
      Units.map (algebraMap K L).toMonoidHom (soWeight s i) := by
    unfold soWeight; split_ifs <;> simp only [map_zpow, map_one]
  refine vector_ker_le_baseChange l (q := (s ^ 2 : Kˣ).1) (q' := ((s ^ 2)⁻¹ : Kˣ).1) ?_ ?_ ?_ ?_
    (fun i => by rw [hw]; rfl) (soWeight_mul_rev s) (so_isBMW s N) (so_isBMW _ N) hk θ hθ hx h0
  · rw [← map_pow]; rfl
  · rw [← map_pow, ← map_inv]; rfl
  · rw [map_mul, map_pow, ← map_pow, ← map_inv]; rfl
  · rw [map_mul, map_pow, ← map_pow, ← map_inv]; rfl

/-- **`sp(N)` over `L`**, `N` even: the same statement. -/
theorem sp_ker_le_baseChange {κ : Type*} [Fintype κ] (l : Module.Basis κ K L) (s : Kˣ) {N : ℕ}
    (hN : Even N) {n k : ℕ} (hk : 2 * k < n) {A : Type*} [Ring A] [Algebra L A]
    (θ : BMW (n + 1) _ _ _ _ →ₐ[L] A)
    (hθ : ∀ c : L, c • cups (fun i => θ (BMW.E i)) k = 0 → c = 0)
    {x : BMW (n + 1) _ _ _ _} (hx : x ∈ tower L BMW.T BMW.E k) (h0 : θ x = 0) :
    spRep (Units.map (algebraMap K L).toMonoidHom s) hN n x = 0 := by
  have hw (i : Fin N) : ((spWeight (Units.map (algebraMap K L).toMonoidHom s) i : Lˣ) : L) =
      algebraMap K L (spWeight s i) := by
    unfold spWeight
    split_ifs <;> simp only [Units.val_neg, map_neg, ← map_zpow] <;> rfl
  refine vector_ker_le_baseChange l (q := (s ^ 2 : Kˣ).1) (q' := ((s ^ 2)⁻¹ : Kˣ).1) ?_ ?_ ?_ ?_
    hw (spWeight_mul_rev s hN) (sp_isBMW s hN) (sp_isBMW _ hN) hk θ hθ hx h0
  · rw [← map_pow]; rfl
  · rw [← map_pow, ← map_inv]; rfl
  · rw [map_mul, map_pow, ← map_pow, ← map_inv, Units.val_neg, Units.val_neg, map_neg]; rfl
  · rw [map_mul, map_pow, ← map_pow, Units.val_neg, Units.val_neg, map_neg]; rfl

end Kernel

end QOU.KohnoBCD.BMWTensor
