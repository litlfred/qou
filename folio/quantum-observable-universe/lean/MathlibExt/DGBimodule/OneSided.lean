import MathlibExt.DGBimodule.Central
import MathlibExt.DGBimodule.FiniteLift
import MathlibExt.DGBimodule.InjectiveHom
import MathlibExt.DGBimodule.ReesSetup

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Complexes with one action

A complex of graded `S`-modules is a complex with a second action of the polynomial ring `R[X]`, in which `X` acts as `s`.
So the constructions for two actions apply. The polynomial ring is taken as the Rees algebra of the filtration of `R` with
all steps equal to `R`, and as an opposite algebra, so that its action is not mixed up with the action of `R`.

* `mkS`: a complex of graded `S`-modules, as a complex with two actions.
* `overR`: a complex of `A`-modules, as a complex with a second action of `R`.
* `toY`: the comparison of `(X_s)_0` with `Y`, for `Y` the complex `X` at `s = 1`, `t = 1`. It is a quasi-isomorphism if `s`
  and `t` act in the same way on the cohomology of `X`.
-/

set_option autoImplicit false

open DirectSum Polynomial MulOpposite

noncomputable section

namespace MathlibExt.DGBimodule

universe u

open RigidDual

variable {R S T A B : Type u} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [Ring A] [Algebra R A]
  [Ring B] [Algebra R B] {𝒮 : ℤ → Submodule R S} {𝒯 : ℤ → Submodule R T} {𝒜 : Unit → Submodule R A}
  {ℬ : Unit → Submodule R B} {s : S} {t : T} {πS : S →ₐ[R] A} {πT : T →ₐ[R] B}

section Poly

variable (R)

/-- The filtration of `R` with all steps equal to `R`. -/
def polyF : RingFiltration R R where
  F _ := ⊤
  mono _ _ _ := le_rfl
  one_mem := trivial
  mul_mem _ _ := trivial

/-- The polynomial ring. -/
abbrev P₁ : Type u := (polyF R).Reesᵐᵒᵖ
/-- Its grading. -/
abbrev gr₁ : ℤ → Submodule R (P₁ R) := opGr (polyF R).reesGr
/-- The variable. -/
abbrev t₁ : P₁ R := op (polyF R).T
/-- Evaluation at `1`. -/
abbrev π₁ : P₁ R →ₐ[R] Rᵐᵒᵖ := AlgHom.op ((polyF R).evalAt 1)

theorem pt₁ : IsPointOne (gr₁ R) (t₁ R) (π₁ R) := (RingFiltration.rees_pointOne fun a =>
  ⟨0, show a ∈ (⊤ : Submodule R R) from trivial⟩).op

variable {R}

/-- Evaluation at `s`. -/
def aev (s : S) : P₁ R →ₐ[R] S := AlgHom.fromOpposite ((aeval s).comp (polyF R).poly) fun x y => by
  change aeval s ((polyF R).poly x) * aeval s ((polyF R).poly y) = aeval s ((polyF R).poly y) * aeval s ((polyF R).poly x)
  exact (map_mul (aeval s) _ _).symm.trans ((congrArg _ (mul_comm _ _)).trans (map_mul _ _ _))

theorem aev_apply (s : S) (b : P₁ R) : aev s b = aeval s ((polyF R).poly (unop b)) := rfl

theorem aev_t (s : S) : aev s (t₁ R) = s := by
  rw [aev_apply]; exact aeval_X s

theorem aev_comm (hs : ∀ x, s * x = x * s) (b : P₁ R) (x : S) : aev s b * x = x * aev s b := by
  rw [aev_apply, aeval_eq_sum_range, Finset.sum_mul, Finset.mul_sum]
  refine Finset.sum_congr rfl fun n _ => ?_
  rw [smul_mul_assoc, mul_smul_comm, (Commute.pow_left (show Commute s x from hs x) n).eq]

theorem aev_mem (hS : IsPointOne 𝒮 s πS) {n : ℤ} {b : P₁ R} (hb : b ∈ gr₁ R n) : aev s b ∈ 𝒮 n := by
  obtain ⟨m, rfl⟩ | hn := (le_or_gt 0 n).imp_left Int.eq_ofNat_of_zero_le
  · obtain ⟨a, ha⟩ := RingFiltration.mem_reesGr_iff.1 (show unop b ∈ _ from hb)
    rw [aev_apply, ha, RingFiltration.poly_mon, aeval_monomial, ← Algebra.smul_def]
    exact Submodule.smul_mem _ _ (hS.pow_mem m)
  · have : unop b = 0 := by
      have hb : unop b ∈ (polyF R).reesGr n := hb
      rwa [RingFiltration.reesGr_neg hn, Submodule.mem_bot] at hb
    rw [aev_apply, this, map_zero, map_zero]; exact zero_mem _

end Poly

section MkS

/-- A complex of graded `S`-modules, as a complex with two actions. -/
def mkS (hS : IsPointOne 𝒮 s πS) (M : Type u) [AddCommGroup M] [Module R M] [Module S M] [IsScalarTower R S M]
    (gr : ℤ × ℤ → Submodule R M) (internal : IsInternal gr)
    (left_mem : ∀ {p : ℤ} {g h : ℤ} {a : S} {x : M}, a ∈ 𝒮 g → x ∈ gr (p, h) → a • x ∈ gr (p, g + h))
    (d : M →ₗ[R] M) (d_left : ∀ (a : S) (x : M), d (a • x) = a • d x)
    (d_mem : ∀ {p : ℤ} {g : ℤ} {x : M}, x ∈ gr (p, g) → d x ∈ gr (p + 1, g)) (d_d : ∀ x : M, d (d x) = 0) :
    BiCpx 𝒮 (gr₁ R) :=
  letI : Module (P₁ R) M := Module.compHom M (aev (R := R) s).toRingHom
  haveI : IsScalarTower R (P₁ R) M := ⟨fun r a x => by
    change aev s (r • a) • x = r • aev s a • x
    rw [map_smul, smul_assoc]⟩
  haveI : SMulCommClass S (P₁ R) M := ⟨fun a b x => by
    change a • aev s b • x = aev s b • a • x
    rw [smul_smul, smul_smul, aev_comm hS.central]⟩
  { X := M, gr := gr, internal := internal, left_mem := left_mem
    right_mem := fun hb hx => left_mem (aev_mem hS hb) hx
    d := d, d_left := d_left, d_right := fun b x => d_left (aev s b) x, d_mem := d_mem, d_d := d_d }

/-- The complex `X` with its left action only. -/
def BiCpx.viaS (X : BiCpx 𝒮 𝒯) (hS : IsPointOne 𝒮 s πS) : BiCpx 𝒮 (gr₁ R) :=
  mkS hS X.X X.gr X.internal X.left_mem X.d X.d_left X.d_mem X.d_d

/-- `R` with the trivial grading. -/
abbrev grR (R : Type u) [CommRing R] : Unit → Submodule R Rᵐᵒᵖ := fun _ => ⊤

/-- The complex `Y` with its left action and the action of `R`. -/
def BiCpx.overR (Y : BiCpx 𝒜 ℬ) : BiCpx 𝒜 (grR R) :=
  let f : Rᵐᵒᵖ →ₐ[R] Module.End R Y.X := AlgHom.fromOpposite (Algebra.ofId R _) fun x y => by
    rw [Commute, SemiconjBy, ← map_mul, ← map_mul, mul_comm]
  have hf : ∀ (r : Rᵐᵒᵖ) (x : Y.X), f r x = unop r • x := fun r x => rfl
  letI : Module Rᵐᵒᵖ Y.X := Module.compHom Y.X f.toRingHom
  haveI : IsScalarTower R Rᵐᵒᵖ Y.X := ⟨fun r a x => by
    change f (r • a) x = r • f a x
    rw [map_smul]; rfl⟩
  haveI : SMulCommClass A Rᵐᵒᵖ Y.X := ⟨fun a b x => by
    change a • f b x = f b (a • x)
    rw [hf, hf, smul_comm]⟩
  { X := Y.X, gr := Y.gr, internal := Y.internal, left_mem := Y.left_mem
    right_mem := fun {_ _ _ b _} _ hx => Submodule.smul_mem _ (unop b) hx
    d := Y.d, d_left := Y.d_left, d_right := fun b x => map_smul Y.d (unop b) x, d_mem := Y.d_mem, d_d := Y.d_d }

theorem overR_smul (Y : BiCpx 𝒜 ℬ) (r : Rᵐᵒᵖ) (x : Y.X) : (r • (show Y.overR.X from x) : Y.overR.X) = unop r • x := rfl

end MkS

namespace IsDehom

variable {hS : IsPointOne 𝒮 s πS} {hT : IsPointOne 𝒯 t πT} {X : BiCpx 𝒮 𝒯} {Y : BiCpx 𝒜 ℬ} {δ : X.X →ₗ[R] Y.X}

variable (h : IsDehom hS hT X Y δ)
include h

theorem st_eq (k : ℕ) (x : X.X) : δ (s ^ k • t ^ k • x) = δ x := by
  have := h.st_pow 0 0 k x
  rwa [zero_add, pow_zero, pow_zero, one_smul, one_smul] at this

/-- A homogeneous cocycle of `Y` is the image of a homogeneous cocycle. -/
theorem rep_cocycle {p : ℤ} {y : Y.X} (hy : y ∈ Y.gr (p, ())) (hd : Y.d y = 0) :
    ∃ N : ℤ, ∀ n ≥ N, ∃ x ∈ X.gr (p, 2 * n), X.d x = 0 ∧ δ x = y := by
  obtain ⟨N, hN⟩ := h.rep p y hy
  obtain ⟨x, hx, rfl⟩ := hN N le_rfl
  rw [h.d] at hd
  obtain ⟨k, hk⟩ := h.zero _ _ _ (X.d_mem hx) hd
  refine ⟨N + k, fun n hn => ⟨s ^ (n - N).toNat • t ^ (n - N).toNat • x, ?_, ?_, h.st_eq _ _⟩⟩
  · have := X.left_mem (hS.pow_mem (n - N).toNat) (X.right_mem (hT.pow_mem (n - N).toNat) hx)
    rwa [show (((n - N).toNat : ℕ) : ℤ) + (((n - N).toNat : ℕ) + 2 * N) = 2 * n by omega] at this
  · rw [X.d_left, X.d_right]; exact st_mono (by omega) hk

/-- If the image of a homogeneous element is a coboundary, then a power of `s t` makes the element a coboundary. -/
theorem of_coboundary {p n : ℤ} {x : X.X} (hx : x ∈ X.gr (p, 2 * n)) {y : Y.X} (hy : δ x = Y.d y) :
    ∃ k : ℕ, ∃ w, s ^ k • t ^ k • x = X.d w := by
  obtain ⟨y, hy', hxy⟩ := BiCpx.exists_homogeneous (h.mem _ _ _ hx) ⟨y, hy⟩
  obtain ⟨N, hN⟩ := h.rep _ y hy'
  obtain ⟨w, hw, rfl⟩ := hN (max N n) (le_max_left _ _)
  set j := (max N n - n).toNat with hj
  have hnm : n ≤ max N n := le_max_right _ _
  have h1 := X.left_mem (hS.pow_mem j) (X.right_mem (hT.pow_mem j) hx)
  rw [show (j : ℤ) + (j + 2 * n) = 2 * max N n by omega] at h1
  have h2 := X.d_mem' (sub_add_cancel p 1) hw
  obtain ⟨k, hk⟩ := h.zero _ _ _ (sub_mem h1 h2) (by rw [map_sub, h.st_eq, hxy, h.d, sub_self])
  refine ⟨k + j, s ^ k • t ^ k • w, ?_⟩
  rw [smul_sub, smul_sub, sub_eq_zero] at hk
  rw [X.d_left, X.d_right, ← hk, pow_add, pow_add, mul_smul, mul_smul, smul_comm (s ^ j) (t ^ k)]

end IsDehom

theorem Same.pow {X : BiCpx 𝒮 𝒯} (h : Same X s t) (n : ℕ) : Same X (s ^ n) (t ^ n) := by
  induction n with
  | zero => intro x _; exact ⟨0, by rw [diff_apply, pow_zero, pow_zero, one_smul, one_smul, sub_self, map_zero]⟩
  | succ n ih =>
    intro x hx
    obtain ⟨w, hw⟩ := ih x hx
    obtain ⟨w', hw'⟩ := h (t ^ n • x) (by rw [X.d_right, hx, smul_zero])
    refine ⟨s • w + w', ?_⟩
    rw [map_add, X.d_left, ← hw, ← hw', diff_apply, diff_apply, diff_apply, pow_succ', pow_succ', mul_smul, mul_smul, smul_sub]
    abel

section ToY

variable {hS : IsPointOne 𝒮 s πS} {hT : IsPointOne 𝒯 t πT} {X : BiCpx 𝒮 𝒯} {Y : BiCpx 𝒜 ℬ} {δ : X.X →ₗ[R] Y.X}

/-- The part of even internal degree. -/
def evn (X : BiCpx 𝒮 𝒯) : X.X →ₗ[R] X.X := diag X.internal fun i => if i.2 % 2 = 0 then 1 else 0

theorem evn_apply {i : ℤ × ℤ} {x : X.X} (hx : x ∈ X.gr i) : evn X x = if i.2 % 2 = 0 then x else 0 := by
  rw [evn, diag_apply _ _ hx]; split_ifs
  · exact one_smul _ _
  · exact zero_smul _ _

/-- The complex `(X_s)_0`. -/
def BiCpx.atOne (C : BiCpx 𝒮 (gr₁ R)) (hS : IsPointOne 𝒮 s πS) : BiCpx 𝒜 (grR R) := dehom C hS (pt₁ R)

variable (𝒜) in
/-- The class of an element in `(X_s)_0`. -/
def dc (C : BiCpx 𝒮 (gr₁ R)) (hS : IsPointOne 𝒮 s πS) : C.X →ₗ[R] (C.atOne (𝒜 := 𝒜) hS).X := dcls 𝒜 (grR R) hS (pt₁ R)

theorem isDehom_dc (C : BiCpx 𝒮 (gr₁ R)) (hS : IsPointOne 𝒮 s πS) :
    IsDehom hS (pt₁ R) C (C.atOne (𝒜 := 𝒜) hS) (dc 𝒜 C hS) := isDehom_dehom hS (pt₁ R) C

/-- The map `(X_s)_0 → Y`, `x ↦ s^(-n) x`. -/
def IsDehom.toY (h : IsDehom hS hT X Y δ) : BiCpx.Hom ((X.viaS hS).atOne (𝒜 := 𝒜) hS) Y.overR := by
  have h1 : πS s = 1 := by
    have := (hS.ker (s - 1)).2 ⟨1, by rw [mul_one]⟩
    rwa [map_sub, map_one, sub_eq_zero] at this
  have hev : ∀ x, evn X (s • s • x) = s • s • evn X x := fun x => by
    refine LinearMap.congr_fun (hom_ext X.internal (f := evn X ∘ₗ Algebra.lsmul R R X.X s ∘ₗ Algebra.lsmul R R X.X s)
      (g := (Algebra.lsmul R R X.X s ∘ₗ Algebra.lsmul R R X.X s) ∘ₗ evn X) fun i x hx => ?_) x
    change evn X (s • s • x) = s • s • evn X x
    rw [evn_apply hx, evn_apply (i := (i.1, 1 + (1 + i.2))) (X.left_mem hS.mem (X.left_mem hS.mem hx))]
    by_cases hi : i.2 % 2 = 0
    · rw [if_pos hi, if_pos (by change (1 + (1 + i.2)) % 2 = 0; omega)]
    · rw [if_neg hi, if_neg (by change ¬ (1 + (1 + i.2)) % 2 = 0; omega), smul_zero, smul_zero]
  let k : X.X →ₗ[R] Y.X := IsDehom.kap s t δ 0 ∘ₗ evn X
  have hk : Dehom.rel (X.viaS hS) s (t₁ R) ≤ LinearMap.ker k := Dehom.rel_le (X := X.viaS hS) (fun x => by
      change k (s • aev s (t₁ R) • (show X.X from x) - (show X.X from x)) = 0
      rw [aev_t, map_sub, sub_eq_zero]
      change IsDehom.kap s t δ 0 (evn X (s • s • x)) = IsDehom.kap s t δ 0 (evn X x)
      rw [hev, h.kap_left, h.kap_left, h1, one_smul, one_smul])
    fun p n (x : X.X) (hx : x ∈ X.gr (p, 2 * n + 1)) => by
      change IsDehom.kap s t δ 0 (evn X x) = 0
      rw [evn_apply hx, if_neg (by change ¬ (2 * n + 1) % 2 = 0; omega), map_zero]
  let f : ((X.viaS hS).atOne (𝒜 := 𝒜) hS).X →ₗ[R] Y.X := (Dehom.rel (X.viaS hS) s (t₁ R)).liftQ k hk
  have hf : ∀ {i : ℤ × ℤ} (x : X.X), x ∈ X.gr i → i.2 % 2 = 0 → f (dc 𝒜 (X.viaS hS) hS x) = IsDehom.kap s t δ 0 x :=
    fun x hx hi => by
      change IsDehom.kap s t δ 0 (evn X x) = _
      rw [evn_apply hx, if_pos hi]
  have hrep : ∀ {p : ((X.viaS hS).atOne (𝒜 := 𝒜) hS).X → Prop}, p 0 → (∀ x y, p x → p y → p (x + y)) →
      (∀ (q n : ℤ) (x : X.X), x ∈ X.gr (q, 2 * n) → p (dc 𝒜 (X.viaS hS) hS x)) → ∀ z, p z := fun {p} p0 pa ph z => by
    refine induction (BiCpx.internal _) p0 pa (fun i z hz => ?_) z
    obtain ⟨N, hN⟩ := (isDehom_dc (𝒜 := 𝒜) (X.viaS hS) hS).rep i.1 z hz
    obtain ⟨x, hx, rfl⟩ := hN N le_rfl
    exact ph _ _ x hx
  exact
  { f := f
    left := fun a z => by
      refine hrep (p := fun z => f (a • z) = a • f z) (by simp only [smul_zero, map_zero])
        (fun x y hx hy => by simp only [smul_add, map_add, hx, hy]) (fun q n x hx => ?_) z
      obtain ⟨u, rfl⟩ := hS.surjective a
      refine Dehom.hom_induction hS (p := fun u => f (πS u • dc 𝒜 (X.viaS hS) hS x) = πS u • f (dc 𝒜 (X.viaS hS) hS x))
        (by simp only [map_zero, zero_smul]) (fun a b ha hb => by simp only [map_add, add_smul, ha, hb])
        (fun m u hu => ?_) u
      change f (πS u • dc 𝒜 (X.viaS hS) hS x) = πS u • f (dc 𝒜 (X.viaS hS) hS x)
      rw [(isDehom_dc (𝒜 := 𝒜) (X.viaS hS) hS).left m u hu]
      change f (dc 𝒜 (X.viaS hS) hS (u • aev s ((t₁ R) ^ m) • x)) = _
      rw [map_pow, aev_t, hf (i := (q, m + (m + 2 * n))) _ (X.left_mem hu (X.left_mem (hS.pow_mem m) hx))
        (by change ((m : ℤ) + (m + 2 * n)) % 2 = 0; omega), hf (i := (q, 2 * n)) _ hx (by change (2 * n) % 2 = 0; omega),
        h.kap_left, h.kap_left, map_pow, h1, one_pow, one_smul]
    right := fun r z => by
      obtain ⟨r, rfl⟩ := op_surjective r
      have e : ∀ (M : Type u) [AddCommGroup M] [Module R M] [Module Rᵐᵒᵖ M] [IsScalarTower R Rᵐᵒᵖ M] (z : M),
          op r • z = r • z := fun M _ _ _ _ z => by
        have := smul_assoc r (1 : Rᵐᵒᵖ) z
        rwa [one_smul, ← op_one, ← op_smul, smul_eq_mul, mul_one] at this
      rw [e, map_smul, e]
    mem := fun {i z} hz => by
      obtain ⟨N, hN⟩ := (isDehom_dc (𝒜 := 𝒜) (X.viaS hS) hS).rep i.1 z hz
      obtain ⟨x, hx, rfl⟩ := hN N le_rfl
      have := h.kap_mem (e := 0) (i := (i.1, 2 * N)) hx
      rw [← hf (i := (i.1, 2 * N)) x hx (by change (2 * N) % 2 = 0; omega)] at this
      exact this
    comm := fun z => by
      refine hrep (p := fun z => f (BiCpx.d _ z) = Y.d (f z)) (by simp only [map_zero])
        (fun x y hx hy => by simp only [map_add, hx, hy]) (fun q n x hx => ?_) z
      change f (BiCpx.d _ (dc 𝒜 (X.viaS hS) hS x)) = Y.d (f (dc 𝒜 (X.viaS hS) hS x))
      rw [(isDehom_dc (𝒜 := 𝒜) (X.viaS hS) hS).d]
      change f (dc 𝒜 (X.viaS hS) hS (X.d x)) = _
      rw [hf (i := (q + 1, 2 * n)) _ (X.d_mem hx) (by change (2 * n) % 2 = 0; omega),
        hf (i := (q, 2 * n)) _ hx (by change (2 * n) % 2 = 0; omega), h.kap_d] }

theorem IsDehom.toY_dc (h : IsDehom hS hT X Y δ) {p n : ℤ} {x : X.X} (hx : x ∈ X.gr (p, 2 * n)) :
    h.toY.f (dc 𝒜 (X.viaS hS) hS x) = IsDehom.kap s t δ 0 x := by
  change IsDehom.kap s t δ 0 (evn X x) = _
  rw [evn_apply hx, if_pos (by change (2 * n) % 2 = 0; omega)]

/-- **`(X_s)_0 → Y` is a quasi-isomorphism**, if `s` and `t` act in the same way on the cohomology of `X`. -/
theorem IsDehom.toY_isQuasiIso (h : IsDehom hS hT X Y δ) (hst : Same X s t) : h.toY.IsQuasiIso := by
  have key : ∀ (a : ℕ) (x : X.X), X.d x = 0 → ∃ w, s ^ a • x = t ^ a • x + X.d w := fun a x hx => by
    obtain ⟨w, hw⟩ := hst.pow a x hx
    exact ⟨w, by rw [← hw, diff_apply]; abel⟩
  refine BiCpx.Hom.isQuasiIso_of_homogeneous _ (fun i y hy hd => ?_) fun i z hz hd hz' => ?_
  · obtain ⟨N, hN⟩ := h.rep_cocycle (p := i.1) hy hd
    obtain ⟨x, hx, hx', rfl⟩ := hN (max N 0) (le_max_left _ _)
    obtain ⟨n, hn⟩ := Int.eq_ofNat_of_zero_le (le_max_right N 0)
    rw [hn] at hx
    obtain ⟨w, hw⟩ := key n (t ^ n • x) (by rw [X.d_right, hx', smul_zero])
    refine ⟨dc 𝒜 (X.viaS hS) hS x, ?_, δ w, ?_⟩
    · rw [(isDehom_dc (𝒜 := 𝒜) (X.viaS hS) hS).d]
      exact (congrArg _ hx').trans (map_zero _)
    · rw [h.toY_dc hx, h.kap_eq hx (a := 0) (b := 2 * n) (by push_cast; ring), pow_zero, one_smul]
      change δ x = δ (t ^ (2 * n) • x) + Y.d (δ w)
      rw [h.d, ← h.st_eq n x, hw, map_add, smul_smul, ← pow_add, two_mul]
  · obtain ⟨N, hN⟩ := (isDehom_dc (𝒜 := 𝒜) (X.viaS hS) hS).rep_cocycle (p := i.1) hz hd
    obtain ⟨(x : X.X), hx, hx', rfl⟩ := hN (max N 0) (le_max_left _ _)
    obtain ⟨n, hn⟩ := Int.eq_ofNat_of_zero_le (le_max_right N 0)
    have hx : x ∈ X.gr (i.1, 2 * max N 0) := hx
    have hx' : X.d x = 0 := hx'
    rw [hn] at hx
    obtain ⟨y, hy⟩ := hz'
    rw [h.toY_dc hx, h.kap_eq hx (a := 0) (b := 2 * n) (by push_cast; ring), pow_zero, one_smul] at hy
    have h2 := X.right_mem (hT.pow_mem (2 * n)) hx
    rw [show ((2 * n : ℕ) : ℤ) + 2 * n = 2 * (2 * n) by push_cast; ring] at h2
    obtain ⟨k, w, hw⟩ := h.of_coboundary h2 (y := y) hy
    rw [smul_smul, ← pow_add] at hw
    obtain ⟨w', hw'⟩ := key (k + 2 * n) (s ^ k • x) (by rw [X.d_left, hx', smul_zero])
    have h3 : s ^ (k + n) • aev s ((t₁ R) ^ (k + n)) • x = X.d (w + w') := by
      rw [map_pow, aev_t, map_add, ← hw, smul_comm (s ^ k) (t ^ (k + 2 * n)) x, ← hw', smul_smul, smul_smul, ← pow_add, ← pow_add]
      congr 2; omega
    refine ⟨dc 𝒜 (X.viaS hS) hS (w + w'), ?_⟩
    rw [(isDehom_dc (𝒜 := 𝒜) (X.viaS hS) hS).d, ← (isDehom_dc (𝒜 := 𝒜) (X.viaS hS) hS).st_eq (k + n) x]
    exact congrArg _ h3

end ToY

end MathlibExt.DGBimodule
