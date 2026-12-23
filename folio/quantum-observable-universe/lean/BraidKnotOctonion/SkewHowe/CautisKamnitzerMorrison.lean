import BraidKnotOctonion.SkewHowe.Decomposition
import BraidKnotOctonion.SkewHowe.Weights
import MathlibExt.QuantumExterior.Specialization

/-!
# Quantum skew Howe duality (Cautis–Kamnitzer–Morrison, Theorem 4.2.2)

`QExt q n m` is the quantum exterior algebra of `R^n ⊗ R^m` on the generators `z_{ij}`. `U_q(sl_n)`
acts on the row index by `rowOp`, `rowK` and `U_q(gl_m)` on the column index by `colOp`, `colK`.
`theorem_4_2_2` collects the four parts of the theorem:

1. for a ring map that sends the parameter to `1`, the base change is the exterior algebra of
   `S^n ⊗ S^m`, with `z_{ij} ↦ e_i ⊗ e_j`, and the Chevalley operators become the derivations and the
   Cartan operators the group elements of `U(sl_n)` and `U(gl_m)` (`specialization`);
2. on each degree `K` the images of `U_q(sl_n)` and `U_q(gl_m)` are each other's commutants;
3. the degree `K = r + 1` is `⨁_λ V_n(λ) ⊗ V_m(λ')` over the partitions `λ` of `K`, where `V_d(μ)` is
   the simple module with the character `s_μ`, and is `0` exactly when `μ` has more than `d` rows
   (`IsWeyl`); the degree `0` is spanned by `1`;
4. the algebra is the `m`-fold tensor power of the quantum exterior algebra of `R^n`, as a module of
   `U_q(sl_n)`, and the weight space `k` of `U_q(gl_m)` is the tensor product of the parts of degrees
   `k_1, …, k_m`.

**Base ring (§7c).** Part (1) and the isomorphism of part (4) hold over every commutative ring, and the
decomposition of part (3) wherever `q + q⁻¹` and the `1 - q^k` are units (`degDecomp`). Simplicity and
the commutants are statements over a field, for `q` not a root of unity; the source takes `ℂ(q)`.

## References

* S. Cautis, J. Kamnitzer, S. Morrison, *Webs and quantum skew Howe duality*, Math. Ann. 360 (2014),
  Theorem 4.2.2. [cautis-kamnitzer-morrison2014]
-/

namespace QOU.SkewHowe

open QOU.Mathlib QOU.SchurWeyl QOU.SchurWeyl.QuantumGLRing MathlibExt.QuantumExterior
open GenericParameter QOU.Mathlib.RSSYTSchur QOU.BraidKnot.CentralIdempotentInvolution
open scoped TensorProduct

/-! ## Part (1) -/

section One

variable {S : Type*} [CommRing S] {n m : ℕ}

/-- The operator `e_s ↦ e_t`, `e_x ↦ 0` for `x ≠ s`. -/
def unitMapEnd (S : Type*) [CommRing S] {d : ℕ} (μ : Move d) : Module.End S (Fin d → S) :=
  LinearMap.single S (fun _ => S) μ.t ∘ₗ LinearMap.proj μ.s

theorem unitMapEnd_single {d : ℕ} (μ : Move d) (x : Fin d) :
    unitMapEnd S μ (Pi.single x 1) = if x = μ.s then Pi.single μ.t 1 else 0 := by
  change (Pi.single μ.t ((Pi.single x (1 : S) : Fin d → S) μ.s) : Fin d → S) = _
  split_ifs with h
  · rw [h, Pi.single_eq_same]
  · rw [Pi.single_eq_of_ne (Ne.symm h), Pi.single_zero]

/-- The diagonal operator `e_x ↦ c_x e_x`. -/
def diagEnd {d : ℕ} (c : Fin d → S) : Module.End S (Fin d → S) :=
  LinearMap.pi fun x => c x • LinearMap.proj x

theorem diagEnd_single {d : ℕ} (c : Fin d → S) (x : Fin d) :
    diagEnd c (Pi.single x 1) = c x • Pi.single x 1 := by
  funext y
  change c y * (Pi.single x (1 : S) : Fin d → S) y = c x * (Pi.single x (1 : S) : Fin d → S) y
  by_cases h : y = x
  · rw [h]
  · rw [Pi.single_eq_of_ne h, mul_zero, mul_zero]

theorem wt_one {d : ℕ} (μ : Move d) : μ.wt (1 : Sˣ) = fun _ => 1 := by
  funext x; simp [Move.wt, wt]

theorem rowK_one (a : QExt (1 : Sˣ) n m) : rowK (fun _ => 1) a = a :=
  AlgHom.congr_fun (algHom_ext (g := AlgHom.id S _) fun i j => by simp) a

theorem colK_one (a : QExt (1 : Sˣ) n m) : colK 1 (fun _ => 1) a = a :=
  AlgHom.congr_fun (algHom_ext (g := AlgHom.id S _) fun i j => by simp) a

/-- At `q = 1` the Chevalley operators of the rows are the derivations of `e_s ↦ e_t`. -/
theorem classical_rowOp (μ : Move n) {K : ℕ} (v : Fin K → (Fin n → S) ⊗[S] (Fin m → S)) :
    classical S n m (rowOp μ ((classical S n m).symm (ExteriorAlgebra.ιMulti S K v)))
      = ∑ k, ExteriorAlgebra.ιMulti S K
          (Function.update v k (TensorProduct.map (unitMapEnd S μ) 1 (v k))) :=
  classical_derivation _ _ (rowOp_one μ)
    (fun a b => by rw [rowOp_mul, wt_one, rowK_one])
    (fun i j => by
      rw [rowOp_gen, TensorProduct.map_tmul, unitMapEnd_single]
      split_ifs
      · exact classical_gen _ _
      · rw [map_zero, TensorProduct.zero_tmul, map_zero]) v

/-- At `q = 1` the Chevalley operators of the columns are the derivations of `e_s ↦ e_t`. -/
theorem classical_colOp (μ : Move m) {K : ℕ} (v : Fin K → (Fin n → S) ⊗[S] (Fin m → S)) :
    classical S n m (colOp 1 μ ((classical S n m).symm (ExteriorAlgebra.ιMulti S K v)))
      = ∑ k, ExteriorAlgebra.ιMulti S K
          (Function.update v k (TensorProduct.map 1 (unitMapEnd S μ) (v k))) :=
  classical_derivation _ _ (colOp_one 1 μ)
    (fun a b => by rw [colOp_mul, wt_one, colK_one])
    (fun i j => by
      rw [colOp_gen, TensorProduct.map_tmul, unitMapEnd_single]
      split_ifs
      · exact classical_gen _ _
      · rw [map_zero, TensorProduct.tmul_zero, map_zero]) v

theorem classical_rowK (c : Fin n → S) (a : QExt (1 : Sˣ) n m) :
    classical S n m (rowK c a)
      = ExteriorAlgebra.map (TensorProduct.map (diagEnd c) 1) (classical S n m a) :=
  classical_map _ _ (fun i j => by
    rw [rowK_gen, map_smul, classical_gen, TensorProduct.map_tmul, diagEnd_single,
      ← TensorProduct.smul_tmul', map_smul]; rfl) a

theorem classical_colK (c : Fin m → S) (a : QExt (1 : Sˣ) n m) :
    classical S n m (colK 1 c a)
      = ExteriorAlgebra.map (TensorProduct.map 1 (diagEnd c)) (classical S n m a) :=
  classical_map _ _ (fun i j => by
    rw [colK_gen, map_smul, classical_gen, TensorProduct.map_tmul, diagEnd_single,
      TensorProduct.tmul_smul, map_smul]; rfl) a

variable {A : Type*} [CommRing A] [Algebra A S]

theorem baseChange_transpose (t : Aˣ) (a : QExt t n m) :
    transpose (unitMap S t) n m (baseChange n m S t (1 ⊗ₜ a))
      = baseChange m n S t (1 ⊗ₜ transpose t n m a) := by
  induction a using MathlibExt.QuantumExterior.induction with
  | hs r =>
    rw [Algebra.algebraMap_eq_smul_one, map_smul, map_one, baseChange_one_tmul_smul,
      baseChange_one_tmul_smul, ← Algebra.TensorProduct.one_def, ← Algebra.TensorProduct.one_def,
      map_one, map_one, map_smul, map_one]
  | hg i j =>
    rw [baseChange_gen, transpose_gen, transpose_gen, baseChange_gen]
  | hm a b ha hb =>
    rw [baseChange_one_tmul_mul, map_mul, map_mul, ha, hb, baseChange_one_tmul_mul]
  | ha a b ha hb =>
    rw [TensorProduct.tmul_add, map_add, map_add, map_add, ha, hb, TensorProduct.tmul_add, map_add]

theorem baseChange_colOp (t : Aˣ) (μ : Move m) (a : QExt t n m) :
    baseChange n m S t (1 ⊗ₜ colOp t μ a)
      = colOp (unitMap S t) μ (baseChange n m S t (1 ⊗ₜ a)) := by
  change baseChange n m S t (1 ⊗ₜ transpose t m n (rowOp μ (transpose t n m a)))
    = transpose _ m n (rowOp μ (transpose _ n m (baseChange n m S t (1 ⊗ₜ a))))
  rw [baseChange_transpose, ← baseChange_rowOp, baseChange_transpose]

theorem baseChange_colK (t : Aˣ) (c : Fin m → A) (a : QExt t n m) :
    baseChange n m S t (1 ⊗ₜ colK t c a)
      = colK (unitMap S t) (fun x => algebraMap A S (c x)) (baseChange n m S t (1 ⊗ₜ a)) := by
  change baseChange n m S t (1 ⊗ₜ transpose t m n (rowK c (transpose t n m a)))
    = transpose _ m n (rowK _ (transpose _ n m (baseChange n m S t (1 ⊗ₜ a))))
  rw [baseChange_transpose, ← baseChange_rowK, baseChange_transpose]

/-- `Ψ` identifies the base change along `A → S` with the exterior algebra of `S^n ⊗ S^m`, with the
classical action of `sl_n` and `gl_m`: a Chevalley operator `X` goes to
`v_1 ∧ ⋯ ∧ v_K ↦ ∑_k v_1 ∧ ⋯ ∧ X v_k ∧ ⋯ ∧ v_K`, and a diagonal operator acts on every factor. -/
structure IsClassical (t : Aˣ)
    (Ψ : S ⊗[A] QExt t n m ≃ₐ[S] ExteriorAlgebra S ((Fin n → S) ⊗[S] (Fin m → S))) : Prop where
  gen : ∀ i j, Ψ (1 ⊗ₜ gen t i j) = ExteriorAlgebra.ι S (Pi.single i 1 ⊗ₜ Pi.single j 1)
  row : ∀ (μ : Move n) (a : QExt t n m) (K : ℕ) (v : Fin K → (Fin n → S) ⊗[S] (Fin m → S)),
    Ψ (1 ⊗ₜ a) = ExteriorAlgebra.ιMulti S K v → Ψ (1 ⊗ₜ rowOp μ a)
      = ∑ k, ExteriorAlgebra.ιMulti S K
          (Function.update v k (TensorProduct.map (unitMapEnd S μ) 1 (v k)))
  col : ∀ (μ : Move m) (a : QExt t n m) (K : ℕ) (v : Fin K → (Fin n → S) ⊗[S] (Fin m → S)),
    Ψ (1 ⊗ₜ a) = ExteriorAlgebra.ιMulti S K v → Ψ (1 ⊗ₜ colOp t μ a)
      = ∑ k, ExteriorAlgebra.ιMulti S K
          (Function.update v k (TensorProduct.map 1 (unitMapEnd S μ) (v k)))
  rowK : ∀ (c : Fin n → A) (a : QExt t n m), Ψ (1 ⊗ₜ rowK c a) = ExteriorAlgebra.map
    (TensorProduct.map (diagEnd fun x => algebraMap A S (c x)) 1) (Ψ (1 ⊗ₜ a))
  colK : ∀ (c : Fin m → A) (a : QExt t n m), Ψ (1 ⊗ₜ colK t c a) = ExteriorAlgebra.map
    (TensorProduct.map 1 (diagEnd fun x => algebraMap A S (c x))) (Ψ (1 ⊗ₜ a))

/-- **Part (1)**, over every commutative ring: the specialization at `q = 1` is the exterior algebra
of `S^n ⊗ S^m`, with the classical actions. -/
theorem specialization (t : Aˣ) (ht : algebraMap A S t = 1) :
    ∃ Ψ : S ⊗[A] QExt t n m ≃ₐ[S] ExteriorAlgebra S ((Fin n → S) ⊗[S] (Fin m → S)),
      IsClassical t Ψ := by
  have h1 : unitMap S t = 1 := Units.ext ht
  obtain ⟨B, b1, b2, b3, b4, b5⟩ : ∃ B : S ⊗[A] QExt t n m ≃ₐ[S] QExt (unitMap S t) n m,
      (∀ i j, B (1 ⊗ₜ gen t i j) = gen (unitMap S t) i j) ∧
      (∀ μ a, B (1 ⊗ₜ rowOp μ a) = rowOp μ (B (1 ⊗ₜ a))) ∧
      (∀ μ a, B (1 ⊗ₜ colOp t μ a) = colOp (unitMap S t) μ (B (1 ⊗ₜ a))) ∧
      (∀ c a, B (1 ⊗ₜ rowK c a) = rowK (fun x => algebraMap A S (c x)) (B (1 ⊗ₜ a))) ∧
      ∀ c a, B (1 ⊗ₜ colK t c a)
        = colK (unitMap S t) (fun x => algebraMap A S (c x)) (B (1 ⊗ₜ a)) :=
    ⟨baseChange n m S t, baseChange_gen S t, baseChange_rowOp S t, baseChange_colOp t,
      baseChange_rowK S t, baseChange_colK t⟩
  generalize unitMap S t = u at h1 B b1 b2 b3 b4 b5
  subst h1
  refine ⟨B.trans (classical S n m), fun i j => ?_, fun μ a K v h => ?_, fun μ a K v h => ?_,
    fun c a => ?_, fun c a => ?_⟩
  · rw [AlgEquiv.trans_apply, b1, classical_gen]
  · rw [AlgEquiv.trans_apply] at h ⊢
    rw [b2, ← classical_rowOp, ← h, AlgEquiv.symm_apply_apply]
  · rw [AlgEquiv.trans_apply] at h ⊢
    rw [b3, ← classical_colOp, ← h, AlgEquiv.symm_apply_apply]
  · rw [AlgEquiv.trans_apply, AlgEquiv.trans_apply, b4, classical_rowK]
  · rw [AlgEquiv.trans_apply, AlgEquiv.trans_apply, b5, classical_colK]

end One

/-! ## The simple modules -/

section Weyl

variable {L : Type*} [CommRing L] (q : Lˣ) {d r : ℕ}

/-- The image on `(L^d)^{⊗(r+1)}` of the quantum group with the Chevalley operators of all moves and
the Cartan operators of the weights `G`: `U_q(sl_d)` for the weights of the `K_i`, and `U_q(gl_d)` for
those of the `L_p`. -/
noncomputable def uqTensor (r : ℕ) (G : Set (Fin d → L)) :
    Subalgebra L (Module.End L (Tensor L d (r + 1))) :=
  Algebra.adjoin L
    (Set.range (fun μ : Move d => moveEnd q μ (r + 1)) ∪ cartanEnd (n := r + 1) '' G)

/-- `M` is the module `V_d(D)` of the quantum group with the Cartan weights `G`: a submodule in which
every nonzero vector goes to every vector, `0` exactly when the diagram `D` has more than `d` rows,
with the Schur polynomial of `D` as character. -/
structure IsWeyl (G : Set (Fin d → L)) (D : YoungDiagram)
    (M : Submodule L (Tensor L d (r + 1))) : Prop where
  stable : ∀ u ∈ uqTensor q r G, ∀ x ∈ M, u x ∈ M
  simple : ∀ x ∈ M, x ≠ 0 → ∀ y ∈ M, ∃ u ∈ uqTensor q r G, u x = y
  eq_bot_iff : M = ⊥ ↔ d < D.colLen 0
  trace : ∀ (c : Fin d → L) (h : ∀ x ∈ M, cartanEnd c x ∈ M),
    LinearMap.trace L M ((cartanEnd c).restrict h) = bsum D d c

theorem uqTensor_le (G : Set (Fin d → L)) : uqTensor q r G ≤ braidComm q d r := by
  refine Algebra.adjoin_le ?_
  rintro _ (⟨μ, rfl⟩ | ⟨c, _, rfl⟩)
  · exact moveEnd_mem q μ
  · exact cartanEnd_mem q c

variable {q}

theorem tabIdem_mul_self (hq : GenericUnits ((q⁻¹ : Lˣ) : L)) {lam : Nat.Partition (r + 1)}
    (T : Tab lam) : tabIdem ((q⁻¹ : Lˣ) : L) q r T * tabIdem _ _ r T = tabIdem _ _ r T := by
  refine (heckeBlocks _ _ q.inv_mul hq r).injective ?_
  rw [map_mul, heckeBlocks_tabIdem, ← Pi.single_mul, coordUnit_mul]

theorem notRoot_inv (hq : ∀ k : ℕ, 0 < k → (q : L) ^ k ≠ 1) (k : ℕ) (hk : 0 < k) :
    ((q⁻¹ : Lˣ) : L) ^ k ≠ 1 := fun h => hq k hk (by
  have : ((q ^ k : Lˣ) : L) * ((q⁻¹ ^ k : Lˣ) : L) = 1 := by
    rw [← Units.val_mul, ← mul_pow, mul_inv_cancel, one_pow, Units.val_one]
  rwa [Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val, h, mul_one] at this)

/-- **The part of a tableau is the simple module of its shape.** -/
theorem isWeyl_tabPart (hL : IsField L) (hq : ∀ k : ℕ, 0 < k → (q : L) ^ k ≠ 1)
    {G : Set (Fin d → L)} (hG : ∀ c : Fin d → L,
      cartanEnd (n := r + 1) c ∈ Algebra.adjoin L (cartanEnd (n := r + 1) '' G))
    {lam : Nat.Partition (r + 1)} (T : Tab lam) :
    IsWeyl q G (partitionShape lam) (tabPart (rhoInv q d r) T) := by
  letI := hL.toField
  have hp : NotRootOfUnity ((q⁻¹ : Lˣ) : L) := fun k hk => notRoot_inv hq k hk
  have hg : GenericUnits ((q⁻¹ : Lˣ) : L) := notRootOfUnity_iff_genericUnits.1 hp
  have h0 : d = 0 → ∀ x : Tensor L d (r + 1), x = 0 := by
    rintro rfl x; exact funext fun c => (c 0).elim0
  refine ⟨fun u hu x hx => ?_, fun x hx hne y hy => ?_, ?_, fun c h => ?_⟩
  · exact (onPart q ⟨u, uqTensor_le q G hu⟩ T ⟨x, hx⟩).2
  · rcases Nat.eq_zero_or_pos d with hd | hd
    · exact absurd (h0 hd x) hne
    · haveI : NeZero d := ⟨hd.ne'⟩
      have key : ∀ (qi : L) (h : ((q⁻¹ : Lˣ) : L) * qi = 1),
          x ∈ tabPart (rhoGL (d := d) ((q⁻¹ : Lˣ) : L) qi h r) T →
          y ∈ tabPart (rhoGL (d := d) ((q⁻¹ : Lˣ) : L) qi h r) T →
          ∃ u ∈ Subalgebra.centralizer L
            (Set.range (rhoGL (d := d) ((q⁻¹ : Lˣ) : L) qi h r)), u x = y := by
        intro qi h hx hy
        obtain rfl : qi = (((q⁻¹ : Lˣ) : L))⁻¹ := (inv_eq_of_mul_eq_one_right h).symm
        obtain ⟨u, hu, e⟩ := exists_move _ (Units.ne_zero _) hp hx hy hne
        rw [QuantumGL.uqImage_eq_centralizer_notRoot _ (Units.ne_zero _) hp] at hu
        exact ⟨u, hu, e⟩
      obtain ⟨u, hu, e⟩ := key _ q.inv_mul hx hy
      exact ⟨u, braidComm_le hL hq hG hu, e⟩
  · rcases Nat.eq_zero_or_pos d with hd | hd
    · have h1 : tabPart (rhoInv q d r) T = ⊥ := (Submodule.eq_bot_iff _).2 fun x _ => h0 hd x
      refine iff_of_true h1 ?_
      rw [hd, ← YoungDiagram.mem_iff_lt_colLen]
      have hc : 0 < (partitionShape lam).cells.card := by
        rw [partitionShape_card_succ]; exact Nat.succ_pos r
      obtain ⟨⟨i, j⟩, hij⟩ := Finset.card_pos.1 hc
      exact (partitionShape lam).up_left_mem (Nat.zero_le i) (Nat.zero_le j) hij
    · haveI : NeZero d := ⟨hd.ne'⟩
      have key : ∀ (qi : L) (h : ((q⁻¹ : Lˣ) : L) * qi = 1),
          tabPart (rhoGL (d := d) ((q⁻¹ : Lˣ) : L) qi h r) T = ⊥
            ↔ d < (partitionShape lam).colLen 0 := by
        intro qi h
        obtain rfl : qi = (((q⁻¹ : Lˣ) : L))⁻¹ := (inv_eq_of_mul_eq_one_right h).symm
        exact tabPart_eq_bot_iff _ (Units.ne_zero _) hp T
      exact key _ q.inv_mul
  · refine (QuantumGL.trace_restrict_range_of_idempotent (rhoInv q d r (tabIdem _ _ r T))
      (cartanEnd c) ?_ ?_ h).trans (trace_cartan_tabIdem q.inv_mul hg T c)
    · rw [← map_mul, tabIdem_mul_self hg]
    · exact (mem_braidComm q).1 (cartanEnd_mem q c) _

end Weyl

/-! ## The theorem -/

/-- The part of degree `0` is spanned by `1`. -/
theorem degPart_zero {R : Type*} [CommRing R] (q : Rˣ) (n m : ℕ) :
    degPart q n m 0 = Submodule.span R {1} := by
  apply le_antisymm
  · rintro _ ⟨w, rfl⟩
    have hw : w ∈ Submodule.span R (Set.range (pairBasis (R := R) (n := n) (n' := m) 0)) := by
      rw [(pairBasis 0).span_eq]; trivial
    refine Submodule.span_le (p := (Submodule.span R {1}).comap (prodMap q n m 0)).2 ?_ hw
    rintro _ ⟨p, rfl⟩
    have := pairBasis_eq (R := R) fun k => (p.1 k, p.2 k)
    rw [SetLike.mem_coe, Submodule.mem_comap, this, prodMap_pairKet]
    simp
  · rw [Submodule.span_singleton_le_iff_mem]
    exact ⟨pairKet Fin.elim0, by rw [prodMap_pairKet]; simp⟩

/-- The weights of the Cartan operators `K_i` of `U_q(sl_d)`. -/
def slWeights {L : Type*} [CommRing L] (q : Lˣ) (d : ℕ) : Set (Fin d → L) :=
  Set.range fun μ : Move d => μ.wt q

/-- The weights of the Cartan operators `L_p` of `U_q(gl_d)`. -/
def glWeights {L : Type*} [CommRing L] (q : Lˣ) (d : ℕ) : Set (Fin d → L) := Set.range (glWt q)

/-- **Quantum skew Howe duality.** Let `L` be a field and `q ≠ 0` not a root of unity.

1. For every ring map `A → S` that sends a unit `t` to `1`, the base change of the algebra with the
   parameter `t` is the exterior algebra of `S^n ⊗ S^m`, with the classical actions of `sl_n` and
   `gl_m`.
2. For each `K` the images of `U_q(sl_n)` and `U_q(gl_m)` on `Λ_q^K(L^n ⊗ L^m)` are each other's
   commutants.
3. `Λ_q(L^n ⊗ L^m)` is the direct sum of the `Λ_q^K`. The degree `0` is spanned by `1`, and the degree
   `r + 1` is `⨁_λ V λ ⊗ W λ` over the partitions of `r + 1`, where `V λ` is the module of `U_q(sl_n)`
   for `λ` and `W λ` that of `U_q(gl_m)` for the transposed partition. The generators of `U_q(sl_n)`
   act on the first factor and those of `U_q(gl_m)` on the second.
4. `Λ_q(L^n ⊗ L^m)` is `Λ_q(L^n)^{⊗m}` as a module of `U_q(sl_n)`, and the weight space `k` of
   `U_q(gl_m)` is `Λ_q^{k_1}(L^n) ⊗ ⋯ ⊗ Λ_q^{k_m}(L^n)`.

Ref: [cautis-kamnitzer-morrison2014] Theorem 4.2.2.
Cited result: arxiv-1210.6437v4#theorem:4.2.2 -/
theorem theorem_4_2_2 {L A S : Type*} [CommRing L] [CommRing A] [CommRing S] [Algebra A S]
    (hL : IsField L) (q : Lˣ) (hq : ∀ k : ℕ, 0 < k → (q : L) ^ k ≠ 1) (n m : ℕ)
    (t : Aˣ) (ht : algebraMap A S t = 1) :
    (∃ Ψ : S ⊗[A] QExt t n m ≃ₐ[S] ExteriorAlgebra S ((Fin n → S) ⊗[S] (Fin m → S)),
      IsClassical t Ψ) ∧
    (∀ K, glCol q n m K = Subalgebra.centralizer L (slRow q n m K : Set _) ∧
      slRow q n m K = Subalgebra.centralizer L (glCol q n m K : Set _)) ∧
    (DirectSum.IsInternal (degPart q n m) ∧ degPart q n m 0 = Submodule.span L {1} ∧
      ∀ r, ∃ (V : Nat.Partition (r + 1) → Submodule L (Tensor L n (r + 1)))
        (W : Nat.Partition (r + 1) → Submodule L (Tensor L m (r + 1)))
        (Φ : degPart q n m (r + 1) ≃ₗ[L] ∀ lam, V lam ⊗[L] W lam),
        (∀ lam, IsWeyl q (slWeights q n) (partitionShape lam) (V lam)) ∧
        (∀ lam, IsWeyl q (glWeights q m) (partitionShape lam).transpose (W lam)) ∧
        ∀ (a b : degPart q n m (r + 1)) (lam : Nat.Partition (r + 1)),
          (∀ (μ : Move n) (h : ∀ x ∈ V lam, moveEnd q μ (r + 1) x ∈ V lam),
            (b : QExt q n m) = rowOp μ (a : QExt q n m) →
              Φ b lam = TensorProduct.map ((moveEnd q μ (r + 1)).restrict h) 1 (Φ a lam)) ∧
          (∀ (c : Fin n → L) (h : ∀ x ∈ V lam, cartanEnd c x ∈ V lam),
            (b : QExt q n m) = rowK c (a : QExt q n m) →
              Φ b lam = TensorProduct.map ((cartanEnd c).restrict h) 1 (Φ a lam)) ∧
          (∀ (μ : Move m) (h : ∀ x ∈ W lam, moveEnd q μ (r + 1) x ∈ W lam),
            (b : QExt q n m) = colOp q μ (a : QExt q n m) →
              Φ b lam = TensorProduct.map 1 ((moveEnd q μ (r + 1)).restrict h) (Φ a lam)) ∧
          ∀ (c : Fin m → L) (h : ∀ x ∈ W lam, cartanEnd c x ∈ W lam),
            (b : QExt q n m) = colK q c (a : QExt q n m) →
              Φ b lam = TensorProduct.map 1 ((cartanEnd c).restrict h) (Φ a lam)) ∧
    ∃ Θ : (⨂[L] _ : Fin m, QExt q n 1) ≃ₗ[L] QExt q n m,
      (∀ (μ : Move n) w, rowOp μ (Θ w) = Θ (coprodOp μ m w)) ∧
      (∀ (c : Fin n → L) w,
        rowK c (Θ w) = Θ (PiTensorProduct.map (fun _ => (rowK c).toLinearMap) w)) ∧
      ∀ (k : Fin m → ℕ) (a : QExt q n m),
        (∀ p, colK q (glWt q p) a = (q : L) ^ k p • a) ↔ a ∈ (colPart q n k).map Θ.toLinearMap := by
  have hg : GenericUnits ((q⁻¹ : Lˣ) : L) := by
    letI := hL.toField
    exact notRootOfUnity_iff_genericUnits.1 fun k hk => notRoot_inv hq k hk
  have h2 : IsUnit ((q : L) + ((q⁻¹ : Lˣ) : L)) := by
    letI := hL.toField
    refine isUnit_iff_ne_zero.2 fun h => sq_add_one_ne_zero (q := (q : L)) hq ?_
    have := congrArg (fun x => (q : L) * x) h
    simpa [mul_add, sq] using this
  have hu : ∀ i j : ℕ, i ≠ j → IsUnit ((q : L) ^ i - (q : L) ^ j) := by
    letI := hL.toField
    exact fun i j hij => isUnit_iff_ne_zero.2 (sub_ne_zero.2 fun h =>
      hij (GenericParameter.pow_left_injective (K := L) q.ne_zero hq h))
  refine ⟨specialization t ht, commutants hL hq, ⟨?_, degPart_zero q n m, fun r => ?_⟩,
    colEquiv q n m, rowOp_colEquiv, rowK_colEquiv, fun k a => ?_⟩
  · rw [show degPart q n m = part q n (fun _ => 1) from funext fun K => degPart_eq q K]
    exact isInternal_part q n _
  · let T : ∀ lam : Nat.Partition (r + 1), Tab lam := fun lam => QuantumGL.baseTab r lam
    refine ⟨fun lam => tabPart (rhoInv q n r) (T lam),
      fun lam => tabPart (rhoInv q m r) (tr r (T lam)), degDecomp q n m hg h2 T,
      fun lam => isWeyl_tabPart hL hq (cartanEnd_mem_sl q hL hq) _, fun lam => ?_,
      fun a b lam => ⟨fun μ h e => ?_, fun c h e => ?_, fun μ h e => ?_, fun c h e => ?_⟩⟩
    · rw [← partitionShape_conjPart]
      exact isWeyl_tabPart hL hq (cartanEnd_mem_gl q hL hq) _
    · exact degDecomp_row q hg h2 T a b lam μ e
    · exact degDecomp_rowK q hg h2 T a b lam c e
    · exact degDecomp_col q hg h2 T a b lam μ e
    · exact degDecomp_colK q hg h2 T a b lam c e
  · rw [weight_part_eq]
    exact (mem_part_iff_colK hu).symm

end QOU.SkewHowe
