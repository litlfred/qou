import MathlibExt.BinaryIcosahedral
import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.Matrix.ToLin

/-!
# The binary icosahedral group is `SL(2, 𝔽₅)`

Let `R` be a commutative ring with `ι² = -1` and one half. The quaternions over `R` are the
endomorphisms of `R²` (`quatEnd`), and the norm is the determinant (`det_quatEnd`).

Over `𝔽₅` the golden ratio is `3` and `2² = -1`. There are 120 quaternions of norm 1, so they are
all in the binary icosahedral group `2I`, which has 120 elements (`twoI_golden5`). Since `2I` is the
same group over every ring, it is `SL(2, 𝔽₅)`, the group of automorphisms of `𝔽₅²` of determinant 1
(`twoIEquivSL`).

-- Ref: J. H. Conway, D. A. Smith, On Quaternions and Octonions, chapter 3
-/

set_option autoImplicit false

namespace BinaryIcosahedral

section Embedding

variable {R : Type*} [CommRing R] {ι h : R}

/-- Quaternions as endomorphisms of `R²`: `i` is `(x, y) ↦ (ι x, -ι y)` and `j` is
`(x, y) ↦ (y, -x)`. -/
def quatEndHom (hι : ι * ι = -1) : Quaternion R →* Module.End R (Fin 2 → R) where
  toFun p :=
    { toFun := fun v => ![(p.re + ι * p.imI) * v 0 + (p.imJ + ι * p.imK) * v 1,
        (-p.imJ + ι * p.imK) * v 0 + (p.re - ι * p.imI) * v 1]
      map_add' := fun v w => by
        ext a; fin_cases a <;> simp <;> ring
      map_smul' := fun r v => by
        ext a; fin_cases a <;> simp <;> ring }
  map_one' := by
    ext v a; fin_cases v <;> fin_cases a <;> simp
  map_mul' p q := by
    refine LinearMap.ext fun v => ?_
    ext a
    fin_cases a
    · simp
      linear_combination (-(p.imI * q.imI + p.imK * q.imK) * v 0 +
        (-(p.imI * q.imK) + p.imK * q.imI) * v 1) * hι
    · simp
      linear_combination ((p.imI * q.imK - p.imK * q.imI) * v 0 -
        (p.imI * q.imI + p.imK * q.imK) * v 1) * hι

/-- **The determinant is the norm.** -/
theorem det_quatEndHom (hι : ι * ι = -1) (p : Quaternion R) :
    LinearMap.det (quatEndHom hι p) = Quaternion.normSq p := by
  rw [← LinearMap.det_toMatrix', (LinearMap.toMatrix' _).det_fin_two, Quaternion.normSq_def']
  simp [LinearMap.toMatrix'_apply, quatEndHom]
  linear_combination (-(p.imI ^ 2 + p.imK ^ 2)) * hι

theorem quatEndHom_bijective (hι : ι * ι = -1) (hh : 2 * h = 1) :
    Function.Bijective (quatEndHom hι) := by
  constructor
  · intro p q e
    have e0 := LinearMap.congr_fun e ![1, 0]
    have e1 := LinearMap.congr_fun e ![0, 1]
    have a := congrFun e0 0
    have c := congrFun e0 1
    have b := congrFun e1 0
    have d := congrFun e1 1
    simp [quatEndHom] at a b c d
    ext
    · linear_combination h * a + h * d - (p.re - q.re) * hh
    · linear_combination (-(h * ι)) * a + h * ι * d - (p.imI - q.imI) * hh +
        2 * h * (p.imI - q.imI) * hι
    · linear_combination h * b - h * c - (p.imJ - q.imJ) * hh
    · linear_combination (-(h * ι)) * b - h * ι * c - (p.imK - q.imK) * hh +
        2 * h * (p.imK - q.imK) * hι
  · intro f
    refine ⟨⟨h * (f ![1, 0] 0 + f ![0, 1] 1), h * ι * (f ![0, 1] 1 - f ![1, 0] 0),
      h * (f ![0, 1] 0 - f ![1, 0] 1), -(h * ι * (f ![0, 1] 0 + f ![1, 0] 1))⟩, ?_⟩
    refine LinearMap.ext fun v => ?_
    have hv : v = v 0 • ![1, 0] + v 1 • ![0, 1] := by
      ext a; fin_cases a <;> simp
    have hf : f v = v 0 • f ![1, 0] + v 1 • f ![0, 1] := by
      conv_lhs => rw [hv]
      rw [map_add, map_smul, map_smul]
    rw [hf]
    ext a
    fin_cases a
    · simp [quatEndHom]
      linear_combination (v 0 * f ![1, 0] 0 + v 1 * f ![0, 1] 0) * hh +
        (h * v 0 * (f ![0, 1] 1 - f ![1, 0] 0) -
          h * v 1 * (f ![0, 1] 0 + f ![1, 0] 1)) * hι
    · simp [quatEndHom]
      linear_combination (v 0 * f ![1, 0] 1 + v 1 * f ![0, 1] 1) * hh +
        (-(h * v 0 * (f ![0, 1] 0 + f ![1, 0] 1)) -
          h * v 1 * (f ![0, 1] 1 - f ![1, 0] 0)) * hι

/-- **The quaternions are the endomorphisms of `R²`** when `-1` is a square and 2 is a unit. -/
noncomputable def quatEnd (hι : ι * ι = -1) (hh : 2 * h = 1) :
    Quaternion R ≃* Module.End R (Fin 2 → R) :=
  MulEquiv.ofBijective (quatEndHom hι) (quatEndHom_bijective hι hh)

end Embedding

/-- The unit quaternions: the kernel of the norm. -/
def normOne (R : Type*) [CommRing R] : Subgroup (Quaternion R)ˣ :=
  (Units.map ((Quaternion.normSq : Quaternion R →*₀ R) : Quaternion R →* R)).ker

theorem mem_normOne {R : Type*} [CommRing R] {g : (Quaternion R)ˣ} :
    g ∈ normOne R ↔ Quaternion.normSq (g : Quaternion R) = 1 := by
  rw [normOne, MonoidHom.mem_ker, Units.ext_iff]; rfl

/-- The special linear group: the automorphisms of determinant 1. -/
noncomputable def specialLinear (R M : Type*) [CommRing R] [AddCommGroup M] [Module R M] :
    Subgroup (Module.End R M)ˣ :=
  (Units.map (LinearMap.det : Module.End R M →* R)).ker

theorem mem_specialLinear {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
    {g : (Module.End R M)ˣ} : g ∈ specialLinear R M ↔ LinearMap.det (g : Module.End R M) = 1 := by
  rw [specialLinear, MonoidHom.mem_ker, Units.ext_iff]; rfl

/-- The unit quaternions are `SL(2, R)` when `-1` is a square and 2 is a unit. -/
noncomputable def normOneEquiv {R : Type*} [CommRing R] {ι h : R} (hι : ι * ι = -1)
    (hh : 2 * h = 1) : normOne R ≃* specialLinear R (Fin 2 → R) :=
  ((Units.mapEquiv (quatEnd hι hh)).subgroupMap (normOne R)).trans <|
    MulEquiv.subgroupCongr <| by
      ext g
      refine (Subgroup.mem_map_equiv (f := Units.mapEquiv (quatEnd hι hh))).trans ?_
      rw [mem_normOne, mem_specialLinear, ← det_quatEndHom hι]
      have e : quatEndHom hι (((Units.mapEquiv (quatEnd hι hh)).symm g : (Quaternion R)ˣ) :
          Quaternion R) = g := (quatEnd hι hh).apply_symm_apply _
      rw [e]

/-- `2I` consists of unit quaternions. -/
theorem Golden.twoI_le_normOne {R : Type*} [CommRing R] (d : Golden R) : d.twoI ≤ normOne R := by
  rw [d.twoI_eq_closure, Subgroup.closure_le]
  rintro _ ⟨b, rfl⟩
  have h1 := (Quaternion.self_mul_star (d.val (gen b))).symm.trans (d.genUnit b).val_inv
  exact mem_normOne.mpr (congrArg QuaternionAlgebra.re h1)

/-- One half and the golden ratio modulo 5. -/
def golden5 : Golden (ZMod 5) := ⟨3, 3, by decide, by decide⟩

/-- The unit quaternions inject into the solutions of `a² + b² + c² + d² = 1`. -/
theorem normOne_injects (R : Type*) [CommRing R] : ∃ f : normOne R →
    {p : R × R × R × R // p.1 ^ 2 + p.2.1 ^ 2 + p.2.2.1 ^ 2 + p.2.2.2 ^ 2 = 1},
    Function.Injective f := by
  refine ⟨fun g => ⟨(g.1.val.re, g.1.val.imI, g.1.val.imJ, g.1.val.imK),
    (Quaternion.normSq_def' _).symm.trans (mem_normOne.mp g.2)⟩, fun g g' e => ?_⟩
  have e' := congrArg Subtype.val e
  exact Subtype.ext (Units.ext (QuaternionAlgebra.ext (congrArg Prod.fst e')
    (congrArg (·.2.1) e') (congrArg (·.2.2.1) e') (congrArg (·.2.2.2) e')))

theorem card_sum_sq : Fintype.card {p : ZMod 5 × ZMod 5 × ZMod 5 × ZMod 5 //
    p.1 ^ 2 + p.2.1 ^ 2 + p.2.2.1 ^ 2 + p.2.2.2 ^ 2 = 1} = 120 := by
  decide +kernel

/-- A golden ring with at most 120 solutions of `a² + b² + c² + d² = 1` has no unit quaternions
outside `2I`. -/
theorem Golden.twoI_eq_normOne {R : Type*} [CommRing R] [Nontrivial R] [Fintype R] [DecidableEq R]
    (d : Golden R) (hc : Fintype.card {p : R × R × R × R //
      p.1 ^ 2 + p.2.1 ^ 2 + p.2.2.1 ^ 2 + p.2.2.2 ^ 2 = 1} ≤ 120) : d.twoI = normOne R := by
  obtain ⟨f, hf⟩ := normOne_injects R
  haveI : Finite (normOne R) := Finite.of_injective f hf
  refine Subgroup.eq_of_le_of_card_ge d.twoI_le_normOne ?_
  rw [d.card_twoI]
  exact (Nat.card_le_card_of_injective f hf).trans (Nat.card_eq_fintype_card.trans_le hc)

/-- **Over `𝔽₅` every unit quaternion is in `2I`.** -/
theorem twoI_golden5 : golden5.twoI = normOne (ZMod 5) := by
  haveI : Nontrivial (ZMod 5) := ⟨0, 1, by decide⟩
  exact golden5.twoI_eq_normOne card_sum_sq.le

/-- **The binary icosahedral group is `SL(2, 𝔽₅)`**, over every commutative ring `R ≠ 0` with one
half and a golden ratio. -/
noncomputable def twoIEquivSL {R : Type*} [CommRing R] [Nontrivial R] (d : Golden R) :
    d.twoI ≃* specialLinear (ZMod 5) (Fin 2 → ZMod 5) :=
  haveI : Nontrivial (ZMod 5) := ⟨0, 1, by decide⟩
  (d.twoIEquiv golden5).trans <| (MulEquiv.subgroupCongr twoI_golden5).trans <|
    normOneEquiv (ι := 2) (h := 3) (by decide) (by decide)

end BinaryIcosahedral
