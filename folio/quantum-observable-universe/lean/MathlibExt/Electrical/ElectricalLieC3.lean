import MathlibExt.Electrical.ElectricalLieRankTwo

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The electrical Lie algebra of type `C₃` (Lam–Pylyavskyy, Lemma 5.6)

The electrical Lie algebra of type `C₃` is free of rank `9` over every commutative ring in which `2`
and `3` are invertible (`ElectricalC3.basis`). It is identified with an explicit Lie algebra, given
by structure constants on the basis of iterated brackets that the paper uses.

## References

* T. Lam, P. Pylyavskyy, *Electrical networks and Lie theory*, Algebra Number Theory 9 (2015),
  Lemma 5.6. [lam-pylyavskyy2015]
-/

namespace MathlibExt.Electrical

noncomputable section

variable {R L : Type*} [CommRing R] [LieRing L] [LieAlgebra R L]

/-- The Cartan matrix of type `C₃`, for the generators `e, f, g`. -/
def cartanC3 : Fin 3 → Fin 3 → ℤ := ![![2, -2, 0], ![-1, 2, -1], ![0, -1, 2]]

theorem isElectricalCartan_cartanC3 (x : Fin 3 → L) :
    IsElectricalCartan cartanC3 x ↔
      ⁅x 0, ⁅x 0, ⁅x 0, x 1⁆⁆⁆ = 0 ∧ ⁅x 1, ⁅x 1, x 0⁆⁆ = (-2 : ℤ) • x 1 ∧
        ⁅x 1, ⁅x 1, x 2⁆⁆ = (-2 : ℤ) • x 1 ∧ ⁅x 2, ⁅x 2, x 1⁆⁆ = (-2 : ℤ) • x 2 ∧
          ⁅x 0, x 2⁆ = 0 := by
  constructor
  · exact fun h => ⟨(h 0 1 (by decide)).1 (by decide), (h 1 0 (by decide)).2 (by decide),
      (h 1 2 (by decide)).2 (by decide), (h 2 1 (by decide)).2 (by decide),
      (h 0 2 (by decide)).1 (by decide)⟩
  · rintro ⟨h1, h2, h3, h4, h5⟩ i j hij
    fin_cases i <;> fin_cases j
    · exact absurd rfl hij
    · exact ⟨fun _ => h1, fun h => absurd h (by decide)⟩
    · exact ⟨fun _ => h5, fun h => absurd h (by decide)⟩
    · exact ⟨fun h => absurd rfl h, fun _ => h2⟩
    · exact absurd rfl hij
    · exact ⟨fun h => absurd rfl h, fun _ => h3⟩
    · exact ⟨fun _ => (lie_skew _ _).symm.trans ((congrArg _ h5).trans neg_zero),
        fun h => absurd h (by decide)⟩
    · exact ⟨fun h => absurd rfl h, fun _ => h4⟩
    · exact absurd rfl hij

/-- The free module of rank `9`, with basis `e, f, g, [e,f], [e,[e,f]], [f,g], [e,[f,g]],
[e,[e,[f,g]]], [f,[e,[e,[f,g]]]]`. -/
def ModelC3 (R : Type*) : Type _ := Fin 9 → R

namespace ModelC3

instance : AddCommGroup (ModelC3 R) := inferInstanceAs (AddCommGroup (Fin 9 → R))

instance : Module R (ModelC3 R) := inferInstanceAs (Module R (Fin 9 → R))

omit [CommRing R] in
theorem ext {u v : ModelC3 R} (h : ∀ i, u i = v i) : u = v := funext h

theorem add_apply (u v : ModelC3 R) (i : Fin 9) : (u + v) i = u i + v i := rfl

theorem zero_apply (i : Fin 9) : (0 : ModelC3 R) i = 0 := rfl

theorem smul_apply (c : R) (u : ModelC3 R) (i : Fin 9) : (c • u) i = c * u i := rfl

theorem zsmul_apply (c : ℤ) (u : ModelC3 R) (i : Fin 9) : (c • u) i = c * u i :=
  zsmul_eq_mul _ _

/-- The coordinates of the bracket. -/
def br (u v : ModelC3 R) : ModelC3 R :=
  ![
    0,
    2 * (u 1 * v 3 - u 3 * v 1) - 2 * (u 1 * v 5 - u 5 * v 1),
    2 * (u 2 * v 5 - u 5 * v 2) - 2 * (u 5 * v 6 - u 6 * v 5),
    (u 0 * v 1 - u 1 * v 0) + 2 * (u 1 * v 4 - u 4 * v 1) - (u 1 * v 6 - u 6 * v 1) - (u 3 *
      v 5 - u 5 * v 3),
    (u 0 * v 3 - u 3 * v 0) + 2 * (u 3 * v 4 - u 4 * v 3) - (u 3 * v 6 - u 6 * v 3),
    (u 1 * v 2 - u 2 * v 1) + (u 1 * v 6 - u 6 * v 1) - (u 3 * v 5 - u 5 * v 3),
    (u 0 * v 5 - u 5 * v 0) - (u 2 * v 3 - u 3 * v 2) + (u 3 * v 6 - u 6 * v 3) - 2 * (u 4 *
      v 5 - u 5 * v 4) - (u 5 * v 6 - u 6 * v 5),
    (u 0 * v 6 - u 6 * v 0) + (u 0 * v 8 - u 8 * v 0) - (u 2 * v 4 - u 4 * v 2) + (u 2 * v 8
      - u 8 * v 2) + (u 3 * v 7 - u 7 * v 3) - (u 4 * v 6 - u 6 * v 4) - 2 * (u 4 * v 8 - u
      8 * v 4) - (u 5 * v 7 - u 7 * v 5) + 2 * (u 6 * v 8 - u 8 * v 6),
    (u 1 * v 7 - u 7 * v 1) - (u 3 * v 6 - u 6 * v 3) - (u 3 * v 8 - u 8 * v 3) + (u 4 * v 5
      - u 5 * v 4) + (u 5 * v 8 - u 8 * v 5)]

theorem br_0 (u v : ModelC3 R) : br u v 0 =
    0 := rfl

theorem br_1 (u v : ModelC3 R) : br u v 1 =
    2 * (u 1 * v 3 - u 3 * v 1) - 2 * (u 1 * v 5 - u 5 * v 1) := rfl

theorem br_2 (u v : ModelC3 R) : br u v 2 =
    2 * (u 2 * v 5 - u 5 * v 2) - 2 * (u 5 * v 6 - u 6 * v 5) := rfl

theorem br_3 (u v : ModelC3 R) : br u v 3 =
    (u 0 * v 1 - u 1 * v 0) + 2 * (u 1 * v 4 - u 4 * v 1) - (u 1 * v 6 - u 6 * v 1) - (u 3 *
      v 5 - u 5 * v 3) := rfl

theorem br_4 (u v : ModelC3 R) : br u v 4 =
    (u 0 * v 3 - u 3 * v 0) + 2 * (u 3 * v 4 - u 4 * v 3) - (u 3 * v 6 - u 6 * v 3) := rfl

theorem br_5 (u v : ModelC3 R) : br u v 5 =
    (u 1 * v 2 - u 2 * v 1) + (u 1 * v 6 - u 6 * v 1) - (u 3 * v 5 - u 5 * v 3) := rfl

theorem br_6 (u v : ModelC3 R) : br u v 6 =
    (u 0 * v 5 - u 5 * v 0) - (u 2 * v 3 - u 3 * v 2) + (u 3 * v 6 - u 6 * v 3) - 2 * (u 4 *
      v 5 - u 5 * v 4) - (u 5 * v 6 - u 6 * v 5) := rfl

theorem br_7 (u v : ModelC3 R) : br u v 7 =
    (u 0 * v 6 - u 6 * v 0) + (u 0 * v 8 - u 8 * v 0) - (u 2 * v 4 - u 4 * v 2) + (u 2 * v 8
      - u 8 * v 2) + (u 3 * v 7 - u 7 * v 3) - (u 4 * v 6 - u 6 * v 4) - 2 * (u 4 * v 8 - u
      8 * v 4) - (u 5 * v 7 - u 7 * v 5) + 2 * (u 6 * v 8 - u 8 * v 6) := rfl

theorem br_8 (u v : ModelC3 R) : br u v 8 =
    (u 1 * v 7 - u 7 * v 1) - (u 3 * v 6 - u 6 * v 3) - (u 3 * v 8 - u 8 * v 3) + (u 4 * v 5
      - u 5 * v 4) + (u 5 * v 8 - u 8 * v 5) := rfl

theorem jacobi_0 (u v w : ModelC3 R) :
    br u (br v w) 0 = br (br u v) w 0 + br v (br u w) 0 := by
  simp [br_0]

theorem jacobi_1 (u v w : ModelC3 R) :
    br u (br v w) 1 = br (br u v) w 1 + br v (br u w) 1 := by
  simp only [br_1, br_3, br_5]; ring

theorem jacobi_2 (u v w : ModelC3 R) :
    br u (br v w) 2 = br (br u v) w 2 + br v (br u w) 2 := by
  simp only [br_2, br_5, br_6]; ring

theorem jacobi_3 (u v w : ModelC3 R) :
    br u (br v w) 3 = br (br u v) w 3 + br v (br u w) 3 := by
  simp only [br_0, br_1, br_3, br_4, br_5, br_6]; ring

theorem jacobi_4 (u v w : ModelC3 R) :
    br u (br v w) 4 = br (br u v) w 4 + br v (br u w) 4 := by
  simp only [br_0, br_3, br_4, br_6]; ring

theorem jacobi_5 (u v w : ModelC3 R) :
    br u (br v w) 5 = br (br u v) w 5 + br v (br u w) 5 := by
  simp only [br_1, br_2, br_3, br_5, br_6]; ring

theorem jacobi_6 (u v w : ModelC3 R) :
    br u (br v w) 6 = br (br u v) w 6 + br v (br u w) 6 := by
  simp only [br_0, br_2, br_3, br_4, br_5, br_6]; ring

theorem jacobi_7 (u v w : ModelC3 R) :
    br u (br v w) 7 = br (br u v) w 7 + br v (br u w) 7 := by
  simp only [br_0, br_2, br_3, br_4, br_5, br_6, br_7, br_8]; ring

theorem jacobi_8 (u v w : ModelC3 R) :
    br u (br v w) 8 = br (br u v) w 8 + br v (br u w) 8 := by
  simp only [br_1, br_3, br_4, br_5, br_6, br_7, br_8]; ring

instance : LieRing (ModelC3 R) where
  bracket := br
  add_lie u v w := ext fun i => by fin_cases i <;> simp [br, add_apply] <;> ring
  lie_add u v w := ext fun i => by fin_cases i <;> simp [br, add_apply] <;> ring
  lie_self u := ext fun i => by fin_cases i <;> simp [br, zero_apply] <;> ring
  leibniz_lie u v w := ext fun i => by
    fin_cases i
    · exact jacobi_0 u v w
    · exact jacobi_1 u v w
    · exact jacobi_2 u v w
    · exact jacobi_3 u v w
    · exact jacobi_4 u v w
    · exact jacobi_5 u v w
    · exact jacobi_6 u v w
    · exact jacobi_7 u v w
    · exact jacobi_8 u v w

theorem lie_def (u v : ModelC3 R) : ⁅u, v⁆ = br u v := rfl

instance : LieAlgebra R (ModelC3 R) where
  lie_smul c u v := ext fun i => by
    fin_cases i <;> simp [lie_def, br, smul_apply] <;> ring

variable (R) in
/-- The standard basis. -/
def basis : Module.Basis (Fin 9) R (ModelC3 R) := Pi.basisFun R (Fin 9)

theorem basis_apply (i j : Fin 9) : basis R i j = if j = i then 1 else 0 :=
  (congrFun (Pi.basisFun_apply R (Fin 9) i) j).trans (Pi.single_apply _ _ _)

variable (R) in
theorem lie_0_1 : ⁅basis R 0, basis R 1⁆ = basis R 3 := ext fun i => by
  rw [lie_def]
  fin_cases i <;> simp [br, basis_apply]

variable (R) in
theorem lie_0_3 : ⁅basis R 0, basis R 3⁆ = basis R 4 := ext fun i => by
  rw [lie_def]
  fin_cases i <;> simp [br, basis_apply]

variable (R) in
theorem lie_0_4 : ⁅basis R 0, basis R 4⁆ = 0 := ext fun i => by
  rw [lie_def]
  fin_cases i <;> simp [br, basis_apply, zero_apply]

variable (R) in
theorem lie_0_2 : ⁅basis R 0, basis R 2⁆ = 0 := ext fun i => by
  rw [lie_def]
  fin_cases i <;> simp [br, basis_apply, zero_apply]

variable (R) in
theorem lie_0_5 : ⁅basis R 0, basis R 5⁆ = basis R 6 := ext fun i => by
  rw [lie_def]
  fin_cases i <;> simp [br, basis_apply]

variable (R) in
theorem lie_0_6 : ⁅basis R 0, basis R 6⁆ = basis R 7 := ext fun i => by
  rw [lie_def]
  fin_cases i <;> simp [br, basis_apply]

variable (R) in
theorem lie_1_2 : ⁅basis R 1, basis R 2⁆ = basis R 5 := ext fun i => by
  rw [lie_def]
  fin_cases i <;> simp [br, basis_apply]

variable (R) in
theorem lie_1_3 : ⁅basis R 1, basis R 3⁆ = (2 : ℤ) • basis R 1 := ext fun i => by
  rw [lie_def]
  fin_cases i <;> simp [br, basis_apply, zsmul_apply]

variable (R) in
theorem lie_1_5 : ⁅basis R 1, basis R 5⁆ = (-2 : ℤ) • basis R 1 := ext fun i => by
  rw [lie_def]
  fin_cases i <;> simp [br, basis_apply, zsmul_apply]

variable (R) in
theorem lie_1_7 : ⁅basis R 1, basis R 7⁆ = basis R 8 := ext fun i => by
  rw [lie_def]
  fin_cases i <;> simp [br, basis_apply]

variable (R) in
theorem lie_2_5 : ⁅basis R 2, basis R 5⁆ = (2 : ℤ) • basis R 2 := ext fun i => by
  rw [lie_def]
  fin_cases i <;> simp [br, basis_apply, zsmul_apply]

variable (R) in
/-- The images of the generators. -/
def gen : Fin 3 → ModelC3 R := ![basis R 0, basis R 1, basis R 2]

variable (R) in
theorem isElectricalCartan_gen : IsElectricalCartan cartanC3 (gen R) := by
  rw [isElectricalCartan_cartanC3]
  change ⁅basis R 0, ⁅basis R 0, ⁅basis R 0, basis R 1⁆⁆⁆ = 0 ∧
    ⁅basis R 1, ⁅basis R 1, basis R 0⁆⁆ = (-2 : ℤ) • basis R 1 ∧
      ⁅basis R 1, ⁅basis R 1, basis R 2⁆⁆ = (-2 : ℤ) • basis R 1 ∧
        ⁅basis R 2, ⁅basis R 2, basis R 1⁆⁆ = (-2 : ℤ) • basis R 2 ∧ ⁅basis R 0, basis R 2⁆ = 0
  rw [← lie_skew (basis R 1) (basis R 0), ← lie_skew (basis R 2) (basis R 1), lie_neg, lie_neg,
    lie_0_1, lie_0_3, lie_0_4, lie_1_2, lie_1_3, lie_1_5, lie_2_5, lie_0_2]
  exact ⟨rfl, by module, rfl, by module, rfl⟩

end ModelC3

/-! ## The brackets of the generators with the words -/

section Brackets

variable {e f g h p q r s t : L} (h1 : ⁅e, p⁆ = 0) (h2 : ⁅f, ⁅f, e⁆⁆ = (-2 : ℤ) • f)
  (h3 : ⁅f, q⁆ = (-2 : ℤ) • f) (h4 : ⁅g, ⁅g, f⁆⁆ = (-2 : ℤ) • g) (h5 : ⁅e, g⁆ = 0)
  (hh : ⁅e, f⁆ = h) (hp : ⁅e, h⁆ = p) (hq : ⁅f, g⁆ = q) (hr : ⁅e, q⁆ = r) (hs : ⁅e, r⁆ = s)
  (ht : ⁅f, s⁆ = t)

include h2 hh in
theorem c3_fh : ⁅f, h⁆ = (2 : ℤ) • f := by
  rw [← hh, ← lie_skew e, lie_neg, h2]; module

include h2 hh hp in
theorem c3_fp : ⁅f, p⁆ = (2 : ℤ) • h := by
  rw [← hp, leibniz_lie, ← lie_skew f e, hh, neg_lie, lie_self, c3_fh h2 hh, lie_zsmul, hh]; module

include h5 hh hq hr in
theorem c3_gh : ⁅g, h⁆ = -r := by
  rw [← hh, leibniz_lie, ← lie_skew g e, h5, neg_zero, zero_lie, ← lie_skew g f, hq, lie_neg, hr,
    zero_add]

include h5 hh hp hq hr hs in
theorem c3_gp : ⁅g, p⁆ = -s := by
  rw [← hp, leibniz_lie, ← lie_skew g e, h5, neg_zero, zero_lie, c3_gh h5 hh hq hr, lie_neg, hs,
    zero_add]

include h4 hq in
theorem c3_gq : ⁅g, q⁆ = (2 : ℤ) • g := by
  rw [← hq, ← lie_skew f, lie_neg, h4]; module

include h4 h5 hq hr in
theorem c3_gr : ⁅g, r⁆ = 0 := by
  rw [← hr, leibniz_lie, ← lie_skew g e, h5, neg_zero, zero_lie, c3_gq h4 hq, lie_zsmul, h5,
    smul_zero, zero_add]

include h4 h5 hq hr hs in
theorem c3_gs : ⁅g, s⁆ = 0 := by
  rw [← hs, leibniz_lie, ← lie_skew g e, h5, neg_zero, zero_lie, c3_gr h4 h5 hq hr, lie_zero,
    zero_add]

include h3 hh hr in
theorem c3_hq : ⁅h, q⁆ = (-2 : ℤ) • h - ⁅f, r⁆ := by
  rw [← hr, leibniz_lie f, ← lie_skew f e, hh, h3, lie_zsmul, hh, neg_lie]; module

include h2 h3 h5 hh hq hr in
theorem c3_two_fr : (2 : ℤ) • ⁅f, r⁆ = (2 : ℤ) • (q - h) := by
  have a1 := c3_hq h3 hh hr
  have a2 : ⁅h, q⁆ = (-2 : ℤ) • q + ⁅f, r⁆ := by
    rw [← hq, leibniz_lie h, ← lie_skew h f, c3_fh h2 hh, neg_lie, zsmul_lie, hq, ← lie_skew h g,
      c3_gh h5 hh hq hr, neg_neg]
    module
  have a3 : ⁅f, r⁆ = (2 : ℤ) • q + ⁅h, q⁆ := by rw [a2]; module
  rw [two_zsmul]
  nth_rewrite 1 [a3]
  rw [a1]; module

variable (h6 : ⁅f, r⁆ = q - h)

include h3 hh hr h6 in
theorem c3_hq' : ⁅h, q⁆ = -h - q := by rw [c3_hq h3 hh hr, h6]; module

include hh hp hr hs ht h6 in
theorem c3_hr : ⁅h, r⁆ = r - p - t := by
  rw [← ht, ← hs, leibniz_lie f, ← lie_skew f e, hh, h6, lie_sub, hr, hp, neg_lie]; module

include h2 h3 hh hp hr hs ht h6 in
theorem c3_ft : ⁅f, t⁆ = 0 := by
  have a1 : t = r - p - ⁅h, r⁆ := by rw [c3_hr hh hp hr hs ht h6]; module
  rw [a1, lie_sub, lie_sub, h6, c3_fp h2 hh hp, leibniz_lie f h, c3_fh h2 hh, zsmul_lie, h6, lie_sub,
    lie_self, c3_hq' h3 hh hr h6]
  module

include h1 h3 hh hp hr hs ht h6 in
theorem c3_three_et (h7 : ⁅e, s⁆ = 0) : (3 : ℤ) • ⁅e, t⁆ = (3 : ℤ) • s := by
  have a1 := c3_hr hh hp hr hs ht h6
  have a2 : ⁅h, s⁆ = ⁅e, t⁆ := by rw [← ht, leibniz_lie e, hh, h7, lie_zero, add_zero]
  have a3 : ⁅p, q⁆ = t - (2 : ℤ) • r := by
    have b := leibniz_lie e h q
    rw [c3_hq' h3 hh hr h6, hp, hr, a1, lie_sub, lie_neg, hp, hr] at b
    rw [← sub_eq_iff_eq_add.mpr b]; module
  have a4 : ⁅p, r⁆ = ⁅e, t⁆ - (2 : ℤ) • s := by
    have b := leibniz_lie e p q
    rw [a3, h1, zero_lie, zero_add, hr, lie_sub, lie_zsmul, hs] at b
    exact b.symm
  have a5 : ⁅e, t⁆ = -(⁅e, t⁆ - (2 : ℤ) • s) + (s - ⁅e, t⁆) := by
    have b := leibniz_lie h e r
    rw [hs, a2, ← lie_skew h e, hp, neg_lie, a4, a1, lie_sub, lie_sub, hs, h1, sub_zero] at b
    exact b
  have a6 : (3 : ℤ) • ⁅e, t⁆ = ⁅e, t⁆ + (2 : ℤ) • ⁅e, t⁆ := by module
  rw [a6]
  nth_rewrite 1 [a5]
  module

include h4 h5 hh hq hr hs ht h6 in
theorem c3_gt : ⁅g, t⁆ = s := by
  have a0 : ⁅g, f⁆ = -q := by rw [← lie_skew, hq]
  have a1 : ⁅q, r⁆ = (-2 : ℤ) • g - r := by
    have b := leibniz_lie g f r
    rw [h6, a0, c3_gr h4 h5 hq hr, lie_zero, add_zero, lie_sub, c3_gq h4 hq, c3_gh h5 hh hq hr,
      neg_lie] at b
    rw [← neg_neg ⁅q, r⁆, ← b]; module
  have a2 : ⁅q, s⁆ = -s := by
    rw [← hs, leibniz_lie q, ← lie_skew q e, hr, neg_lie, lie_self, a1, lie_sub, lie_zsmul, h5, hs]
    module
  rw [← ht, leibniz_lie, a0, c3_gs h4 h5 hq hr hs, lie_zero, neg_lie, a2]; module

include h1 h5 hh hp hq hr hs in
theorem c3_es : ⁅e, s⁆ = 0 := by
  have a1 : ∀ z : L, ⁅e, ⁅g, z⁆⁆ = ⁅g, ⁅e, z⁆⁆ := fun z => by
    rw [leibniz_lie e, h5, zero_lie, zero_add]
  have a2 : s = -⁅g, p⁆ := by rw [c3_gp h5 hh hp hq hr hs, neg_neg]
  rw [a2, lie_neg, a1, h1, lie_zero, neg_zero]

end Brackets

/-! ## Rank nine -/

variable (R) in
/-- The electrical Lie algebra of type `C₃`. -/
abbrev ElectricalC3 : Type _ := ElectricalLieCartan R cartanC3

namespace ElectricalC3

/-- The words `e, f, g, [e,f], [e,[e,f]], [f,g], [e,[f,g]], [e,[e,[f,g]]], [f,[e,[e,[f,g]]]]`. -/
def words (x : Fin 3 → L) : Fin 9 → L :=
  ![x 0, x 1, x 2, ⁅x 0, x 1⁆, ⁅x 0, ⁅x 0, x 1⁆⁆, ⁅x 1, x 2⁆, ⁅x 0, ⁅x 1, x 2⁆⁆,
    ⁅x 0, ⁅x 0, ⁅x 1, x 2⁆⁆⁆, ⁅x 1, ⁅x 0, ⁅x 0, ⁅x 1, x 2⁆⁆⁆⁆]

theorem lie_words_mem (hu2 : IsUnit (2 : R)) (hu3 : IsUnit (3 : R)) {x : Fin 3 → L}
    (H : IsElectricalCartan cartanC3 x) (i : Fin 3) (j : Fin 9) :
    ⁅x i, words x j⁆ ∈ Submodule.span R (Set.range (words x)) := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := (isElectricalCartan_cartanC3 x).mp H
  have w : ∀ j, words x j ∈ Submodule.span R (Set.range (words x)) := fun j =>
    Submodule.subset_span ⟨j, rfl⟩
  have h6 : ⁅x 1, words x 6⁆ = words x 5 - words x 3 :=
    zsmul_cancel (R := R) (n := 2) (by exact_mod_cast hu2) (c3_two_fr h2 h3 h5 rfl rfl rfl)
  have h7 : ⁅x 0, words x 7⁆ = 0 := c3_es h1 h5 rfl rfl rfl rfl rfl
  have h8 : ⁅x 0, words x 8⁆ = words x 7 :=
    zsmul_cancel (R := R) (n := 3) (by exact_mod_cast hu3)
      (c3_three_et h1 h3 rfl rfl rfl rfl rfl h6 h7)
  have sk : ∀ a b : L, ⁅a, b⁆ = -⁅b, a⁆ := fun a b => (lie_skew a b).symm
  fin_cases i <;> fin_cases j
  · change ⁅x 0, x 0⁆ ∈ _; rw [lie_self]; exact zero_mem _
  · exact w 3
  · change ⁅x 0, x 2⁆ ∈ _; rw [h5]; exact zero_mem _
  · exact w 4
  · change ⁅x 0, words x 4⁆ ∈ _; rw [show ⁅x 0, words x 4⁆ = 0 from h1]; exact zero_mem _
  · exact w 6
  · exact w 7
  · change ⁅x 0, words x 7⁆ ∈ _; rw [h7]; exact zero_mem _
  · change ⁅x 0, words x 8⁆ ∈ _; rw [h8]; exact w 7
  · change ⁅x 1, x 0⁆ ∈ _; rw [sk]; exact neg_mem (w 3)
  · change ⁅x 1, x 1⁆ ∈ _; rw [lie_self]; exact zero_mem _
  · exact w 5
  · change ⁅x 1, words x 3⁆ ∈ _
    rw [c3_fh (h := words x 3) h2 rfl]; exact zsmul_mem (w 1) _
  · change ⁅x 1, words x 4⁆ ∈ _
    rw [c3_fp (h := words x 3) (p := words x 4) h2 rfl rfl]; exact zsmul_mem (w 3) _
  · change ⁅x 1, words x 5⁆ ∈ _
    rw [show ⁅x 1, words x 5⁆ = _ from h3]; exact zsmul_mem (w 1) _
  · change ⁅x 1, words x 6⁆ ∈ _; rw [h6]; exact sub_mem (w 5) (w 3)
  · exact w 8
  · change ⁅x 1, words x 8⁆ ∈ _
    rw [c3_ft (h := words x 3) (p := words x 4) (q := words x 5) (r := words x 6) (s := words x 7)
      (t := words x 8) h2 h3 rfl rfl rfl rfl rfl h6]
    exact zero_mem _
  · change ⁅x 2, x 0⁆ ∈ _; rw [sk, h5, neg_zero]; exact zero_mem _
  · change ⁅x 2, x 1⁆ ∈ _; rw [sk]; exact neg_mem (w 5)
  · change ⁅x 2, x 2⁆ ∈ _; rw [lie_self]; exact zero_mem _
  · change ⁅x 2, words x 3⁆ ∈ _
    rw [c3_gh (h := words x 3) (q := words x 5) (r := words x 6) h5 rfl rfl rfl]
    exact neg_mem (w 6)
  · change ⁅x 2, words x 4⁆ ∈ _
    rw [c3_gp (h := words x 3) (p := words x 4) (q := words x 5) (r := words x 6) (s := words x 7)
      h5 rfl rfl rfl rfl rfl]
    exact neg_mem (w 7)
  · change ⁅x 2, words x 5⁆ ∈ _
    rw [c3_gq (q := words x 5) h4 rfl]; exact zsmul_mem (w 2) _
  · change ⁅x 2, words x 6⁆ ∈ _
    rw [c3_gr (q := words x 5) (r := words x 6) h4 h5 rfl rfl]; exact zero_mem _
  · change ⁅x 2, words x 7⁆ ∈ _
    rw [c3_gs (q := words x 5) (r := words x 6) (s := words x 7) h4 h5 rfl rfl rfl]
    exact zero_mem _
  · change ⁅x 2, words x 8⁆ ∈ _
    rw [c3_gt (h := words x 3) (q := words x 5) (r := words x 6) (s := words x 7)
      (t := words x 8) h4 h5 rfl rfl rfl rfl rfl h6]
    exact w 7

theorem lift_words (j : Fin 9) : ElectricalLieCartan.lift (ModelC3.isElectricalCartan_gen R)
    (words (ElectricalLieCartan.gen R cartanC3) j) = ModelC3.basis R j := by
  have h : ∀ i, ElectricalLieCartan.lift (ModelC3.isElectricalCartan_gen R)
    (ElectricalLieCartan.gen R cartanC3 i) = ModelC3.gen R i := ElectricalLieCartan.lift_gen _
  have h0 : ModelC3.gen R 0 = ModelC3.basis R 0 := rfl
  have h1 : ModelC3.gen R 1 = ModelC3.basis R 1 := rfl
  have h2 : ModelC3.gen R 2 = ModelC3.basis R 2 := rfl
  fin_cases j <;> simp only [words, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val,
    LieHom.map_lie, h, h0, h1, h2, ModelC3.lie_0_1, ModelC3.lie_0_3, ModelC3.lie_0_5,
    ModelC3.lie_0_6, ModelC3.lie_1_2, ModelC3.lie_1_7]

/-- The electrical Lie algebra of type `C₃` is the explicit one, when `2` and `3` are invertible. -/
def equivModel (hu2 : IsUnit (2 : R)) (hu3 : IsUnit (3 : R)) : ElectricalC3 R ≃ₗ⁅R⁆ ModelC3 R :=
  LieEquiv.ofBijective (ElectricalLieCartan.lift (ModelC3.isElectricalCartan_gen R))
    (bijective_of_words (ElectricalLieCartan.lieSpan_gen R cartanC3)
      (words (ElectricalLieCartan.gen R cartanC3))
      (fun i => by
        fin_cases i
        · exact Submodule.subset_span ⟨0, rfl⟩
        · exact Submodule.subset_span ⟨1, rfl⟩
        · exact Submodule.subset_span ⟨2, rfl⟩)
      (lie_words_mem hu2 hu3 (ElectricalLieCartan.isElectricalCartan R cartanC3)) _
      (ModelC3.basis R) lift_words)

/-- The electrical Lie algebra of type `C₃` is free of rank `9`. -/
def basis (hu2 : IsUnit (2 : R)) (hu3 : IsUnit (3 : R)) :
    Module.Basis (Fin 9) R (ElectricalC3 R) :=
  (ModelC3.basis R).map (equivModel hu2 hu3).toLinearEquiv.symm

/-- **Lam–Pylyavskyy, Lemma 5.6.** The electrical Lie algebra of type `C₃` has rank nine.
Ref: [lam-pylyavskyy2015] Lemma 5.6. Cited result: arxiv-1103.3475v3#lemma:5.6 -/
theorem finrank_eq [Nontrivial R] (hu2 : IsUnit (2 : R)) (hu3 : IsUnit (3 : R)) :
    Module.finrank R (ElectricalC3 R) = 9 := by
  rw [Module.finrank_eq_card_basis (basis hu2 hu3), Fintype.card_fin]

end ElectricalC3

end

end MathlibExt.Electrical
