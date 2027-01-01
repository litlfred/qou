import QOU.MassTheory.UniversalGluingRing

/-!
# The universal extended Bloch class of a system of gluing equations

Let `(A | B)` be integer gluing rows, and let `univ A B` be the universal solution over `GluingRing A B`.

* `LogGroup A B`: the free group on symbols `log z_i`, `log (1 − z_i)`, modulo the rows
  `∑_j (A_kj log z_j + B_kj log (1 − z_j)) = 0`. With `log z_i ↦ z_i` it is the logarithm data
  `univLog A B` of the universal ring. These logarithms are symbols, and no function is evaluated.
* `FlatSolution D A B`: a solution over `R` with logarithms in `E` that satisfy the rows.
* `extClass`, `extUniv`: the extended class `∑_i [z_i; log z_i, log (1 − z_i)]`.
* `map_extUniv`: **the extended class of every flattened solution is the image of the universal one.**
* `det_smul_extClass_mem`: when `A Bᵀ` is symmetric, `det B` times the class is in the extended Bloch
  group. So this holds for the universal class, before any logarithm is chosen.
* `forget_extClass`: the plain class is the image of the extended class.

-- Ref: [neumann-zagier1985] Neumann, Zagier, Volumes of hyperbolic three-manifolds, Topology 24 (1985) 307-332.
-- Ref: [neumann2004] Neumann, Extended Bloch group and the Cheeger-Chern-Simons class, Geom. Topol. 8 (2004) 413-474, §4.
-- Ref: [zickert2015] Zickert, The extended Bloch group and algebraic K-theory, J. Reine Angew. Math. 704 (2015) 21-54, §3.
-/

set_option autoImplicit false

namespace QOU.Archimedean.UniversalGluingRing

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.TriangulationBlochClass
  QOU.Archimedean.NeumannZagierBloch QOU.Archimedean.NahmBlochBridge QOU.Archimedean.PreBlochRingHom
  QOU.Core.ExtendedBlochRing Matrix

noncomputable section

variable {ι : Type*} [Fintype ι] {A B : Matrix ι ι ℤ}
variable {R E : Type*} [CommRing R] [AddCommGroup E]

/-! ### Flattened solutions -/

variable (A B) in
/-- **A flattened solution**: a solution of the gluing equations with logarithms of `z_i` and `1 − z_i`
that satisfy the rows additively. -/
structure FlatSolution (D : LogData R E) where
  /-- The shapes. -/
  sol : NZSolution R ι A B
  /-- The logarithms of the shapes. -/
  e : ι → E
  /-- The logarithms of the complements. -/
  f : ι → E
  he : ∀ i, D.IsLog (e i) (sol.w i : R)
  hf : ∀ i, D.IsLog (f i) (sol.w' i : R)
  rows : ∀ k, ∑ j, (A k j • e j + B k j • f j) = 0

variable {D : LogData R E}

/-- The flattening of the tetrahedron `i`. -/
def FlatSolution.flat (s : FlatSolution A B D) (i : ι) : Flat D :=
  ⟨s.sol.w i, s.e i, s.f i, s.he i, (s.hf i).congr (s.sol.hw' i)⟩

/-- **The extended class** `∑_i [z_i; log z_i, log (1 − z_i)]`. -/
def extClass (s : FlatSolution A B D) : ExtPre D := ∑ i, ExtPre.of (s.flat i)

theorem forget_extClass [DecidableEq ι] [Nontrivial R] [DecidableEq R] (s : FlatSolution A B D) :
    forget (extClass s) = nzClass s.sol := by
  rw [extClass, map_sum, nzClass_eq_sum]
  exact Finset.sum_congr rfl fun i _ => forget_of _

/-! ### The extended Dehn invariant -/

/-- **The Neumann–Zagier relation for an alternating form**: if the rows hold for `e` and `f` and `A Bᵀ`
is symmetric, then `det B · ∑_i β(e_i, f_i) = 0`. -/
theorem det_smul_sum_eq_zero [DecidableEq ι] {T : Type*} [AddCommGroup T] (β : E →+ E →+ T)
    (hβ : ∀ a, β a a = 0) (hS : (A * Bᵀ).IsSymm) {e f : ι → E}
    (h : ∀ k, ∑ j, (A k j • e j + B k j • f j) = 0) : B.det • ∑ i, β (e i) (f i) = 0 := by
  by_cases hd : B.det = 0
  · rw [hd, zero_smul]
  have hM := adjugate_mul_isSymm hS hd
  have comb : ∀ i, ∑ j, (B.adjugate * A) i j • e j + B.det • f i = 0 := fun i => by
    have h1 : ∑ k, B.adjugate i k • ∑ j, (A k j • e j + B k j • f j) = 0 := by simp [h]
    have h2 : ∀ j, (B.adjugate * B) i j = if i = j then B.det else 0 := fun j => by
      rw [adjugate_mul, Matrix.smul_apply, Matrix.one_apply]
      split_ifs <;> simp
    have h3 : ∑ k, B.adjugate i k • ∑ j, (A k j • e j + B k j • f j) =
        ∑ j, (B.adjugate * A) i j • e j + ∑ j, (B.adjugate * B) i j • f j := by
      simp only [Matrix.mul_apply, zsmul_sum', zsmul_add, Finset.sum_add_distrib, sum_zsmul',
        zsmul_zsmul']
      congr 1 <;> exact Finset.sum_comm
    rw [h3] at h1
    simpa [h2] using h1
  have step : ∀ i, B.det • β (e i) (f i) = -∑ j, (B.adjugate * A) i j • β (e i) (e j) := fun i => by
    rw [← map_zsmul, eq_neg_of_add_eq_zero_right (comb i), map_neg, map_sum]
    simp only [map_zsmul]
  rw [Finset.smul_sum]
  simp only [step, Finset.sum_neg_distrib, neg_eq_zero]
  refine sum_sum_eq_zero_of_antisymm _ (fun i j => ?_) (fun i => ?_)
  · rw [antisymm_of_alternating hβ (e i) (e j), smul_neg,
      show (B.adjugate * A) j i = (B.adjugate * A) i j from hM.apply i j]
  · rw [hβ, smul_zero]

/-- **`det B` times the extended class is in the extended Bloch group.** -/
theorem det_smul_extClass_mem [DecidableEq ι] (hS : (A * Bᵀ).IsSymm) (s : FlatSolution A B D) :
    B.det • extClass s ∈ ExtBloch D := by
  rw [ExtBloch, AddMonoidHom.mem_ker, map_zsmul, extClass, map_sum]
  simp only [dehn_of]
  exact det_smul_sum_eq_zero _ exteriorPower.wedge_self hS s.rows

/-! ### The universal logarithms -/

variable (A B)

/-- The rows, in the free group on the symbols `log z_i` and `log (1 − z_i)`. -/
def logRows : Set ((ι → ℤ) × (ι → ℤ)) := Set.range fun k => (A k, B k)

/-- **The universal logarithms**: symbols `log z_i`, `log (1 − z_i)` modulo the rows. -/
abbrev LogGroup : Type _ := ((ι → ℤ) × (ι → ℤ)) ⧸ AddSubgroup.closure (logRows A B)

variable {A B}

/-- The homomorphism of a pair of families that satisfies the rows. -/
def logLift {G : Type*} [AddCommGroup G] (e f : ι → G)
    (h : ∀ k, ∑ j, (A k j • e j + B k j • f j) = 0) : LogGroup A B →+ G :=
  QuotientAddGroup.lift _
    (AddMonoidHom.mk' (fun v => ∑ j, (v.1 j • e j + v.2 j • f j)) fun v w => by
      rw [← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [Prod.fst_add, Prod.snd_add, Pi.add_apply, Pi.add_apply, add_zsmul, add_zsmul]
      abel) <| by
    refine (AddSubgroup.closure_le _).2 ?_
    rintro _ ⟨k, rfl⟩
    exact h k

theorem logLift_mk {G : Type*} [AddCommGroup G] (e f : ι → G)
    (h : ∀ k, ∑ j, (A k j • e j + B k j • f j) = 0) (v : (ι → ℤ) × (ι → ℤ)) :
    logLift e f h (QuotientAddGroup.mk v) = ∑ j, (v.1 j • e j + v.2 j • f j) := rfl

variable [DecidableEq ι]

variable (A B) in
/-- The symbol `log z_i`. -/
def logZ (i : ι) : LogGroup A B := QuotientAddGroup.mk (Pi.single i 1, 0)

variable (A B) in
/-- The symbol `log (1 − z_i)`. -/
def logZ' (i : ι) : LogGroup A B := QuotientAddGroup.mk (0, Pi.single i 1)

@[simp] theorem logLift_logZ {G : Type*} [AddCommGroup G] (e f : ι → G)
    (h : ∀ k, ∑ j, (A k j • e j + B k j • f j) = 0) (i : ι) : logLift e f h (logZ A B i) = e i := by
  rw [logZ, logLift_mk, Finset.sum_eq_single i]
  · simp
  · intro j _ hj; simp [hj]
  · simp

@[simp] theorem logLift_logZ' {G : Type*} [AddCommGroup G] (e f : ι → G)
    (h : ∀ k, ∑ j, (A k j • e j + B k j • f j) = 0) (i : ι) : logLift e f h (logZ' A B i) = f i := by
  rw [logZ', logLift_mk, Finset.sum_eq_single i]
  · simp
  · intro j _ hj; simp [hj]
  · simp

/-- The symbols satisfy the rows. -/
theorem log_rows (k : ι) : ∑ j, (A k j • logZ A B j + B k j • logZ' A B j) = 0 := by
  have h : ∑ j, (A k j • logZ A B j + B k j • logZ' A B j) =
      (QuotientAddGroup.mk (A k, B k) : LogGroup A B) := by
    simp only [logZ, logZ', ← QuotientAddGroup.mk_zsmul, ← QuotientAddGroup.mk_add]
    rw [← QuotientAddGroup.mk_sum]
    congr 1
    refine Prod.ext ?_ ?_ <;> funext i <;>
      simp [Prod.fst_sum, Prod.snd_sum, Finset.sum_apply, Pi.single_apply]
  rw [h]
  exact (QuotientAddGroup.eq_zero_iff _).2 (AddSubgroup.subset_closure ⟨k, rfl⟩)

omit [DecidableEq ι] in
/-- The rows of a solution, written additively. -/
theorem sol_rows_additive (s : NZSolution R ι A B) (k : ι) :
    ∑ j, (A k j • Additive.ofMul (s.w j) + B k j • Additive.ofMul (s.w' j)) = 0 := by
  have h := congrArg Additive.ofMul (s.rows k)
  simpa [ofMul_prod, ofMul_mul, ofMul_zpow] using h

variable (A B) in
/-- **The logarithm data of the universal ring**: `log z_i ↦ z_i` and `log (1 − z_i) ↦ 1 − z_i`. -/
def univLog : LogData (GluingRing A B) (LogGroup A B) where
  ex := logLift (G := Additive (GluingRing A B)ˣ) (fun j => Additive.ofMul ((univ A B).w j))
    (fun j => Additive.ofMul ((univ A B).w' j)) (sol_rows_additive (univ A B))
  sgn := ⊥

variable (A B) in
/-- **The universal flattened solution.** -/
def flatUniv : FlatSolution A B (univLog A B) where
  sol := univ A B
  e := logZ A B
  f := logZ' A B
  he i := ⟨1, one_mem _, by rw [univLog, logLift_logZ, one_mul]; rfl⟩
  hf i := ⟨1, one_mem _, by rw [univLog, logLift_logZ', one_mul]; rfl⟩
  rows := log_rows

variable (A B) in
/-- **The universal extended class.** -/
def extUniv : ExtPre (univLog A B) := extClass (flatUniv A B)

omit [Fintype ι] in
/-- A logarithm of a product of powers. -/
theorem isLog_sum (D : LogData R E) {e : ι → E} {v : ι → Rˣ} (h : ∀ i, D.IsLog (e i) (v i : R))
    (n : ι → ℤ) (S : Finset ι) : D.IsLog (∑ i ∈ S, n i • e i) ((∏ i ∈ S, v i ^ n i : Rˣ) : R) := by
  have hz : ∀ (i : ι) (m : ℤ), D.IsLog (m • e i) ((v i ^ m : Rˣ) : R) := fun i m => by
    obtain ⟨s, hs, hv⟩ := h i
    refine ⟨s ^ m, zpow_mem hs m, ?_⟩
    rw [map_zsmul, toMul_zsmul, ← mul_zpow, show s * (D.ex (e i)).toMul = v i from Units.ext hv]
  induction S using Finset.induction_on with
  | empty => exact ⟨1, one_mem _, by simp⟩
  | insert i S hi ih =>
    rw [Finset.sum_insert hi, Finset.prod_insert hi, Units.val_mul]
    exact (hz i _).add ih

/-- **The map of rings with logarithms of a flattened solution.** -/
def flatLift (s : FlatSolution A B D) : Hom (univLog A B) D where
  ring := lift s.sol
  log := logLift s.e s.f s.rows
  ex_log v := by
    obtain ⟨v, rfl⟩ := QuotientAddGroup.mk_surjective v
    have h := (isLog_sum D s.he v.1 Finset.univ).add (isLog_sum D s.hf v.2 Finset.univ)
    rw [logLift_mk, Finset.sum_add_distrib]
    refine h.congr ?_
    have e1 : ∀ i, Units.map (lift s.sol : GluingRing A B →* R) ((univ A B).w i) = s.sol.w i :=
      fun i => Units.ext (lift_univ_w s.sol i)
    have e2 : ∀ i, Units.map (lift s.sol : GluingRing A B →* R) ((univ A B).w' i) = s.sol.w' i :=
      fun i => congrArg (fun t => t.w' i) (univ_map_lift s.sol)
    have e3 : ((univLog A B).ex (QuotientAddGroup.mk v)).toMul =
        (∏ i, (univ A B).w i ^ v.1 i) * ∏ i, (univ A B).w' i ^ v.2 i := by
      rw [univLog, logLift_mk]
      exact (Finset.prod_mul_distrib (f := fun i => (univ A B).w i ^ v.1 i)
        (g := fun i => (univ A B).w' i ^ v.2 i))
    rw [e3, ← Units.val_mul]
    change _ = ((Units.map (lift s.sol : GluingRing A B →* R) _ : Rˣ) : R)
    rw [map_mul, map_prod, map_prod]
    simp only [map_zpow, e1, e2]
  sgn_le t ht := by
    have ht' : t = 1 := ht
    rw [ht', map_one]
    exact one_mem _

/-- **The extended class of every flattened solution is the image of the universal extended class.** -/
theorem map_extUniv (s : FlatSolution A B D) : map (flatLift s) (extUniv A B) = extClass s := by
  rw [extUniv, extClass, extClass, map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [map_of]
  refine congrArg _ (Flat.ext (lift_univ_w s.sol i) (logLift_logZ s.e s.f s.rows i)
    (logLift_logZ' s.e s.f s.rows i))

/-- **`det B` times the universal extended class is in the extended Bloch group**, over the universal
ring and with the universal logarithms. -/
theorem det_smul_extUniv_mem (hS : (A * Bᵀ).IsSymm) : B.det • extUniv A B ∈ ExtBloch (univLog A B) :=
  det_smul_extClass_mem hS _

end

end QOU.Archimedean.UniversalGluingRing
