import QOU.MassTheory.UniversalGluingRing

/-!
# The universal extended Bloch class of a system of gluing equations

Let `ρ : L → ExpVec ι` be a system of gluing equations, and let `univ ρ` be the universal solution over
`GluingRing ρ`.

* `LogGroup ρ = (ℤ^ι × ℤ^ι) / ρ(L)`: the lattice of the symbols `log z_i` and `log (1 − z_i)`, modulo the
  equations. With `log z_i ↦ z_i` it is the logarithm data `univLog ρ` of the universal ring. These
  logarithms are symbols, and no function is evaluated.
* `FlatSolution D ρ`: a solution over `R` with logarithms in `E` that satisfy the equations.
* `extClass`, `extUniv`: the extended class `∑_i [z_i; log z_i, log (1 − z_i)]`.
* `map_extUniv`: **the extended class of every flattened solution is the image of the universal one.**
* `smul_extClass_mem`: when `ρ` is isotropic and `m` is a common denominator of `ρ`, then `m` times the
  class is in the extended Bloch group. So this holds for the universal class, before any logarithm is
  chosen.
* `forget_extClass`: the plain class is the image of the extended class.

-- Ref: [neumann-zagier1985] Neumann, Zagier, Volumes of hyperbolic three-manifolds, Topology 24 (1985) 307-332.
-- Ref: [neumann2004] Neumann, Extended Bloch group and the Cheeger-Chern-Simons class, Geom. Topol. 8 (2004) 413-474, §4.
-- Ref: [zickert2015] Zickert, The extended Bloch group and algebraic K-theory, J. Reine Angew. Math. 704 (2015) 21-54, §3.
-/

set_option autoImplicit false

namespace QOU.Archimedean.UniversalGluingRing

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.TriangulationBlochClass
  QOU.Archimedean.PreBlochRingHom QOU.Core.ExtendedBlochRing QOU.Core.GluingLattice

noncomputable section

variable {ι L : Type*} [Fintype ι] [AddCommGroup L] {ρ : L →+ ExpVec ι}
variable {R E : Type*} [CommRing R] [AddCommGroup E]

/-! ### Flattened solutions -/

/-- **A flattened solution**: a solution of the gluing equations with logarithms of `z_i` and `1 − z_i`
that satisfy the equations additively. -/
structure FlatSolution (D : LogData R E) (ρ : L →+ ExpVec ι) where
  /-- The shapes. -/
  sol : Solution R ρ
  /-- The logarithms of the shapes. -/
  e : ι → E
  /-- The logarithms of the complements. -/
  f : ι → E
  he : ∀ i, D.IsLog (e i) (sol.w i : R)
  hf : ∀ i, D.IsLog (f i) (sol.w' i : R)
  rows : ∀ x, combo e f (ρ x) = 0

variable {D : LogData R E}

/-- The flattening of the tetrahedron `i`. -/
def FlatSolution.flat (s : FlatSolution D ρ) (i : ι) : Flat D :=
  ⟨s.sol.w i, s.e i, s.f i, s.he i, (s.hf i).congr (s.sol.hw' i)⟩

/-- **The extended class** `∑_i [z_i; log z_i, log (1 − z_i)]`. -/
def extClass (s : FlatSolution D ρ) : ExtPre D := ∑ i, ExtPre.of (s.flat i)

theorem forget_extClass [Nontrivial R] [DecidableEq R] (s : FlatSolution D ρ) :
    forget (extClass s) = s.sol.blochClass := by
  rw [extClass, map_sum, Solution.blochClass, shapeClass]
  exact Finset.sum_congr rfl fun i _ => forget_of _

/-- **A common denominator times the extended class is in the extended Bloch group.** -/
theorem smul_extClass_mem [DecidableEq ι] (hI : Isotropic ρ) {m : ℤ} (hm : Clears ρ m)
    (s : FlatSolution D ρ) : m • extClass s ∈ ExtBloch D := by
  rw [ExtBloch, AddMonoidHom.mem_ker, map_zsmul, extClass, map_sum]
  simp only [dehn_of]
  exact smul_sum_eq_zero _ QOU.Core.AlternatingSquare.wedge_self hI hm s.rows

/-! ### The universal logarithms -/

variable (ρ) in
/-- **The universal logarithms**: the lattice of the symbols `log z_i`, `log (1 − z_i)`, modulo the
equations. -/
abbrev LogGroup : Type _ := ExpVec ι ⧸ ρ.range

/-- The homomorphism of a pair of families that satisfies the equations. -/
def logLift {G : Type*} [AddCommGroup G] (e f : ι → G) (h : ∀ x, combo e f (ρ x) = 0) :
    LogGroup ρ →+ G :=
  QuotientAddGroup.lift _ (combo e f) <| by
    rintro _ ⟨x, rfl⟩
    exact h x

theorem logLift_mk {G : Type*} [AddCommGroup G] (e f : ι → G) (h : ∀ x, combo e f (ρ x) = 0)
    (v : ExpVec ι) : logLift e f h (QuotientAddGroup.mk v) = combo e f v := rfl

variable [DecidableEq ι]

variable (ρ) in
/-- The symbol `log z_i`. -/
def logZ (i : ι) : LogGroup ρ := QuotientAddGroup.mk (Pi.single i 1, 0)

variable (ρ) in
/-- The symbol `log (1 − z_i)`. -/
def logZ' (i : ι) : LogGroup ρ := QuotientAddGroup.mk (0, Pi.single i 1)

@[simp] theorem logLift_logZ {G : Type*} [AddCommGroup G] (e f : ι → G)
    (h : ∀ x, combo e f (ρ x) = 0) (i : ι) : logLift e f h (logZ ρ i) = e i := by
  rw [logZ, logLift_mk, combo_apply, Finset.sum_eq_single i]
  · simp
  · intro j _ hj; simp [hj]
  · simp

@[simp] theorem logLift_logZ' {G : Type*} [AddCommGroup G] (e f : ι → G)
    (h : ∀ x, combo e f (ρ x) = 0) (i : ι) : logLift e f h (logZ' ρ i) = f i := by
  rw [logZ', logLift_mk, combo_apply, Finset.sum_eq_single i]
  · simp
  · intro j _ hj; simp [hj]
  · simp

/-- Each exponent vector is the same combination of the symbols. -/
theorem combo_log (v : ExpVec ι) :
    combo (logZ ρ) (logZ' ρ) v = (QuotientAddGroup.mk v : LogGroup ρ) := by
  rw [combo_apply]
  simp only [logZ, logZ', ← QuotientAddGroup.mk_zsmul, ← QuotientAddGroup.mk_add]
  rw [← QuotientAddGroup.mk_sum]
  congr 1
  refine Prod.ext ?_ ?_ <;> funext i <;>
    simp [Prod.fst_sum, Prod.snd_sum, Finset.sum_apply, Pi.single_apply]

/-- The symbols satisfy the equations. -/
theorem log_rows (x : L) : combo (logZ ρ) (logZ' ρ) (ρ x) = 0 := by
  rw [combo_log]
  exact (QuotientAddGroup.eq_zero_iff _).2 ⟨x, rfl⟩

variable (ρ) in
/-- **The logarithm data of the universal ring**: `log z_i ↦ z_i` and `log (1 − z_i) ↦ 1 − z_i`. -/
def univLog : LogData (GluingRing ρ) (LogGroup ρ) where
  ex := logLift (G := Additive (GluingRing ρ)ˣ) (fun j => Additive.ofMul ((univ ρ).w j))
    (fun j => Additive.ofMul ((univ ρ).w' j)) (univ ρ).combo_eq_zero
  sgn := ⊥

variable (ρ) in
/-- **The universal flattened solution.** -/
def flatUniv : FlatSolution (univLog ρ) ρ where
  sol := univ ρ
  e := logZ ρ
  f := logZ' ρ
  he i := ⟨1, one_mem _, by rw [univLog, logLift_logZ, one_mul]; rfl⟩
  hf i := ⟨1, one_mem _, by rw [univLog, logLift_logZ', one_mul]; rfl⟩
  rows := log_rows

variable (ρ) in
/-- **The universal extended class.** -/
def extUniv : ExtPre (univLog ρ) := extClass (flatUniv ρ)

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
def flatLift (s : FlatSolution D ρ) : Hom (univLog ρ) D where
  ring := lift s.sol
  log := logLift s.e s.f s.rows
  ex_log v := by
    obtain ⟨v, rfl⟩ := QuotientAddGroup.mk_surjective v
    have h := (isLog_sum D s.he v.1 Finset.univ).add (isLog_sum D s.hf v.2 Finset.univ)
    rw [logLift_mk, combo_apply, Finset.sum_add_distrib]
    refine h.congr ?_
    have e1 : ∀ i, Units.map (lift s.sol : GluingRing ρ →* R) ((univ ρ).w i) = s.sol.w i :=
      fun i => Units.ext (lift_univ_w s.sol i)
    have e2 : ∀ i, Units.map (lift s.sol : GluingRing ρ →* R) ((univ ρ).w' i) = s.sol.w' i :=
      fun i => congrArg (fun t => t.w' i) (univ_map_lift s.sol)
    have e3 : ((univLog ρ).ex (QuotientAddGroup.mk v)).toMul =
        (∏ i, (univ ρ).w i ^ v.1 i) * ∏ i, (univ ρ).w' i ^ v.2 i := by
      rw [univLog, logLift_mk, combo_apply]
      exact (Finset.prod_mul_distrib (f := fun i => (univ ρ).w i ^ v.1 i)
        (g := fun i => (univ ρ).w' i ^ v.2 i))
    rw [e3, ← Units.val_mul]
    change _ = ((Units.map (lift s.sol : GluingRing ρ →* R) _ : Rˣ) : R)
    rw [map_mul, map_prod, map_prod]
    simp only [map_zpow, e1, e2]
  sgn_le t ht := by
    have ht' : t = 1 := ht
    rw [ht', map_one]
    exact one_mem _

/-- **The extended class of every flattened solution is the image of the universal extended class.** -/
theorem map_extUniv (s : FlatSolution D ρ) : map (flatLift s) (extUniv ρ) = extClass s := by
  rw [extUniv, extClass, extClass, map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [map_of]
  refine congrArg _ (Flat.ext (lift_univ_w s.sol i) (logLift_logZ s.e s.f s.rows i)
    (logLift_logZ' s.e s.f s.rows i))

/-- **A common denominator times the universal extended class is in the extended Bloch group**, over the
universal ring and with the universal logarithms. -/
theorem smul_extUniv_mem (hI : Isotropic ρ) {m : ℤ} (hm : Clears ρ m) :
    m • extUniv ρ ∈ ExtBloch (univLog ρ) :=
  smul_extClass_mem hI hm _

end

end QOU.Archimedean.UniversalGluingRing
