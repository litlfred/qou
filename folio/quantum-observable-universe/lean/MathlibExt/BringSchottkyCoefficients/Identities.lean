import MathlibExt.BringSchottkyCoefficients.Lists

/-!
# Coefficients of polynomials in theta constants

The identities `E(τ) (v² + 10 u v + 5 u²) = E(5τ) (v² + 250 u v + 3125 u²)` (`dvd_two`) and
`32 E(τ)³ u v = (v² + 250 u v + 3125 u²)³` (`dvd_three`) between the first coefficients, with
`u = (θ₂ θ₃ θ₄)²(5τ)`, `v = (θ₂ θ₃ θ₄)²(τ)` and `E = θ₂⁸ + θ₃⁸ + θ₄⁸`, and the algebra that is
needed to read off the zeros.
-/

set_option autoImplicit false
open PowerSeries BringSiegelFixedLine BringSchottkyRelation MathlibExt.BringSchottkyPolynomial

namespace MathlibExt.BringSchottkyCoefficients

variable {R : Type*} [CommRing R]

/-- `θ₂⁸ + θ₃⁸ + θ₄⁸`. -/
def oct3 (a b c : R) : R := a ^ 8 + b ^ 8 + c ^ 8

/-- The factorization of the relation, with `u`, `v` the squares of the products of the three theta
constants at `5τ` and `τ`. -/
def fac (u v : R) : R :=
  -512 * (u ^ 7 * v ^ 2 * ((v ^ 2 + 250 * (u * v) + 3125 * u ^ 2) * (v + 10 * u)))

/-- The numerator of the invariant of the curve of `τ`. -/
def quA (u v : R) : R := v ^ 2 + 250 * (u * v) + 3125 * u ^ 2

/-- The numerator of the invariant of the curve of `5τ`. -/
def quB (u v : R) : R := v ^ 2 + 10 * (u * v) + 5 * u ^ 2

/-- The list version of `oct3`. -/
def oct3L (n : ℕ) (a b c : List ℤ) : List ℤ := addL (addL (powT n a 8) (powT n b 8)) (powT n c 8)

variable {n : ℕ} {f g h f' g' h' : PowerSeries ℤ} {a b c a' b' c' l k : List ℤ}

theorem rep_oct3 (hf : RepN n f a) (hg : RepN n g b) (hh : RepN n h c) :
    RepN n (oct3 f g h) (oct3L n a b c) := ((hf.pow 8).add (hg.pow 8)).add (hh.pow 8)

/-- The list version of the squared product. -/
def sqL (n : ℕ) (a b c : List ℤ) : List ℤ := powT n (mulT n (mulT n a b) c) 2

theorem rep_sq (hf : RepN n f a) (hg : RepN n g b) (hh : RepN n h c) :
    RepN n ((f * g * h) ^ 2) (sqL n a b c) := ((hf.mul hg).mul hh).pow 2

/-- `x v² + y u v + z u²`. -/
def quL (n : ℕ) (y z : ℤ) (u v : List ℤ) : List ℤ :=
  addL (addL (powT n v 2) ((mulT n u v).map (y * ·))) ((powT n u 2).map (z * ·))

theorem rep_qu (hf : RepN n f a) (hg : RepN n g b) (y z : ℤ) :
    RepN n (g ^ 2 + C y * (f * g) + C z * f ^ 2) (quL n y z a b) :=
  ((hg.pow 2).add ((hf.mul hg).smul y)).add ((hf.pow 2).smul z)

theorem dvd_of_rep (hf : RepN n f l) (h0 : l.all (· == 0) = true) : X ^ n ∣ f := by
  have h := repN_iff.1 hf
  refine X_pow_dvd_iff.2 fun N hN => ?_
  rw [h N hN, List.getD_eq_getElem?_getD]
  rcases hg : l[N]? with - | x
  · rfl
  · have := List.all_eq_true.1 h0 x (List.mem_of_getElem? hg)
    simpa using this

/-- The list version of `core`. -/
def coreL (n : ℕ) (t : ℤ) (X Z y W W' : List ℤ) : List ℤ :=
  let S := mulT n X (powT n W 3)
  let T := mulT n Z (powT n W' 3)
  let V := mulT n (powT n W 2) (powT n y 4)
  addL (addL (addL (addL (powT n S 2) (powT n T 2)) (powT n V 2)) ((mulT n S T).map (-2 * ·)))
    ((addL (mulT n T V) (mulT n V S)).map (-(2 * t) * ·))

/-- The list version of `rel`. -/
def relL (n : ℕ) (s t : ℤ) (A B C a b c : List ℤ) : List ℤ :=
  let p := mulT n (powT n A 3) a
  let q := mulT n (powT n B 3) b
  let r := mulT n (powT n C 3) c
  let x := mulT n (mulT n (powT n B 2) A) a
  let y := mulT n (mulT n (powT n A 2) B) b
  let r2 := (powT n r 2).map (-1 * ·)
  coreL n t (addL (powT n (addL p q) 2) r2) (addL (powT n (addL p (q.map (-1 * ·))) 2) r2)
    (addL (addL p q) (r.map (-1 * ·))) (powT n (addL x (y.map (s * ·))) 2)
    (powT n (addL x (y.map (-s * ·))) 2)

theorem rep_core {X Z y W W' : PowerSeries ℤ} {lX lZ ly lW lW' : List ℤ} (t : ℤ)
    (h1 : RepN n X lX) (h2 : RepN n Z lZ) (h3 : RepN n y ly) (h4 : RepN n W lW)
    (h5 : RepN n W' lW') : RepN n (core (C t) X Z y W W') (coreL n t lX lZ ly lW lW') := by
  have hS := h1.mul (h4.pow 3)
  have hT := h2.mul (h5.pow 3)
  have hV := (h4.pow 2).mul (h3.pow 4)
  have h := ((((hS.pow 2).add (hT.pow 2)).add (hV.pow 2)).add ((hS.mul hT).smul (-2))).add
    (((hT.mul hV).add (hV.mul hS)).smul (-(2 * t)))
  refine Eq.mp (congrArg (RepN n · _) ?_) h
  simp only [core, map_neg, map_mul, map_ofNat]
  ring

theorem rep_rel {f1 f2 f3 g1 g2 g3 : PowerSeries ℤ} {l1 l2 l3 k1 k2 k3 : List ℤ} (s t : ℤ)
    (h1 : RepN n f1 l1) (h2 : RepN n f2 l2) (h3 : RepN n f3 l3) (h4 : RepN n g1 k1)
    (h5 : RepN n g2 k2) (h6 : RepN n g3 k3) :
    RepN n (rel (C s) (C t) f1 f2 f3 g1 g2 g3) (relL n s t l1 l2 l3 k1 k2 k3) := by
  have p := (h1.pow 3).mul h4
  have q := (h2.pow 3).mul h5
  have r := (h3.pow 3).mul h6
  have x := ((h2.pow 2).mul h1).mul h4
  have y := ((h1.pow 2).mul h2).mul h5
  have r2 := (r.pow 2).smul (-1)
  have h := rep_core t (((p.add q).pow 2).add r2) (((p.add (q.smul (-1))).pow 2).add r2)
    ((p.add q).add (r.smul (-1))) ((x.add (y.smul s)).pow 2) ((x.add (y.smul (-s))).pow 2)
  refine Eq.mp (congrArg (RepN n · _) ?_) h
  simp only [rel, map_neg, map_one]
  congr 1 <;> ring

/-- The list of `fac u v`. -/
def facL (n : ℕ) (u v : List ℤ) : List ℤ :=
  (mulT n (mulT n (powT n u 7) (powT n v 2))
    (mulT n (quL n 250 3125 u v) (addL v (u.map (10 * ·))))).map (-512 * ·)

theorem rep_fac (hf : RepN n f a) (hg : RepN n g b) : RepN n (fac f g) (facL n a b) := by
  have h := (((hf.pow 7).mul (hg.pow 2)).mul
    ((rep_qu hf hg 250 3125).mul (hg.add (hf.smul 10)))).smul (-512)
  refine Eq.mp (congrArg (RepN n · _) ?_) h
  simp only [fac, map_neg, map_ofNat]

/-- `(θ₂ θ₃ θ₄)²` at `5τ`. -/
noncomputable def sU : PowerSeries ℤ := (theta1 0 0 5 * theta1 0 1 5 * theta1 1 0 5) ^ 2
/-- `(θ₂ θ₃ θ₄)²` at `τ`. -/
noncomputable def sV : PowerSeries ℤ := (theta1 0 0 1 * theta1 0 1 1 * theta1 1 0 1) ^ 2

theorem rep_sU (hn : n ≤ 169) : RepN n sU (sqL n (thN n 0 0 5) (thN n 0 1 5) (thN n 1 0 5)) :=
  rep_sq (repN_theta1 hn _ _ (by norm_num)) (repN_theta1 hn _ _ (by norm_num))
    (repN_theta1 hn _ _ (by norm_num))

theorem rep_sV (hn : n ≤ 169) : RepN n sV (sqL n (thN n 0 0 1) (thN n 0 1 1) (thN n 1 0 1)) :=
  rep_sq (repN_theta1 hn _ _ (by norm_num)) (repN_theta1 hn _ _ (by norm_num))
    (repN_theta1 hn _ _ (by norm_num))

theorem dvd_two : X ^ 41 ∣ oct3 (theta1 0 0 1) (theta1 0 1 1) (theta1 1 0 1) * quB sU sV -
    oct3 (theta1 0 0 5) (theta1 0 1 5) (theta1 1 0 5) * quA sU sV := by
  have t := fun ε δ => repN_theta1 (n := 41) (by norm_num) ε δ (m := 1) (by norm_num)
  have T := fun ε δ => repN_theta1 (n := 41) (by norm_num) ε δ (m := 5) (by norm_num)
  have hu := rep_sU (n := 41) (by norm_num)
  have hv := rep_sV (n := 41) (by norm_num)
  have h := ((rep_oct3 (t 0 0) (t 0 1) (t 1 0)).mul (rep_qu hu hv 10 5)).sub
    ((rep_oct3 (T 0 0) (T 0 1) (T 1 0)).mul (rep_qu hu hv 250 3125))
  refine dvd_of_rep (Eq.mp (congrArg (RepN 41 · _) ?_) h) (by decide +kernel)
  simp only [quA, quB, map_ofNat]

theorem dvd_three : X ^ 73 ∣ 32 * oct3 (theta1 0 0 1) (theta1 0 1 1) (theta1 1 0 1) ^ 3 * sU * sV -
    quA sU sV ^ 3 := by
  have t := fun ε δ => repN_theta1 (n := 73) (by norm_num) ε δ (m := 1) (by norm_num)
  have hu := rep_sU (n := 73) (by norm_num)
  have hv := rep_sV (n := 73) (by norm_num)
  have h := ((((rep_oct3 (t 0 0) (t 0 1) (t 1 0)).pow 3).mul (hu.mul hv)).smul 32).sub
    ((rep_qu hu hv 250 3125).pow 3)
  refine dvd_of_rep (Eq.mp (congrArg (RepN 73 · _) ?_) h) (by decide +kernel)
  simp only [quA, map_ofNat]
  ring

theorem dvd_sU : X ^ 10 ∣ sU := dvd_of_rep (rep_sU (n := 10) (by norm_num))
  (by decide +kernel)

/-- The quadratic form of the period matrix. -/
def qf (e n : Fin 4 → ℤ) : ℤ := ∑ i, ∑ j, (2 * n i + e i) * polT i j * (2 * n j + e j)

theorem sum_sq_le (e n : Fin 4 → ℤ) : ∑ i, (2 * n i + e i) ^ 2 ≤ qf e n := by
  simp only [qf, Fin.sum_univ_four]
  generalize 2 * n 0 + e 0 = a
  generalize 2 * n 1 + e 1 = b
  generalize 2 * n 2 + e 2 = c
  generalize 2 * n 3 + e 3 = d
  simp [polT]
  nlinarith [sq_nonneg (a + b), sq_nonneg (a + c), sq_nonneg (a - d), sq_nonneg (b - c),
    sq_nonneg (b + d), sq_nonneg (c + d)]

variable {S : Type*} [CommRing S] (φ : R →+* S)

theorem map_oct3 (a b c : R) : φ (oct3 a b c) = oct3 (φ a) (φ b) (φ c) := by
  simp only [oct3, map_add, map_pow]

theorem map_quA (a b : R) : φ (quA a b) = quA (φ a) (φ b) := by
  simp only [quA, map_add, map_pow, map_mul, map_ofNat]

theorem map_quB (a b : R) : φ (quB a b) = quB (φ a) (φ b) := by
  simp only [quB, map_add, map_pow, map_mul, map_ofNat]

theorem map_fac (a b : R) : φ (fac a b) = fac (φ a) (φ b) := by
  simp only [fac, map_add, map_pow, map_mul, map_neg, map_ofNat]

theorem hom_rel (s t A B C a b c : R) : φ (rel s t A B C a b c) =
    rel (φ s) (φ t) (φ A) (φ B) (φ C) (φ a) (φ b) (φ c) := by
  simp only [rel, core, map_add, map_sub, map_pow, map_mul, map_ofNat]

/-- The two numerators have no common zero with `u ≠ 0`, if `2534400` is invertible. -/
theorem quA_quB {u v : R} (h1 : quA u v = 0) (h2 : quB u v = 0) : 2534400 * u ^ 4 = 0 := by
  simp only [quA, quB] at h1 h2
  linear_combination
    (-240 * u * v + 3120 * u ^ 2 - 2400 * u ^ 2) * (h1 - h2) + 240 ^ 2 * u ^ 2 * h2

/-- The two quintic cofactors have no common root. -/
theorem no_common_root {t : R}
    (h1 : 16 * t ^ 5 + 280 * t ^ 4 + 1540 * t ^ 3 + 1550 * t ^ 2 + 5825 * t + 160 = 0)
    (h2 : t ^ 5 + 750 * t ^ 4 + 187500 * t ^ 3 + 17968750 * t ^ 2 + 390625000 * t +
      2441406250 = 0) : (4860115109319190125838067604725713215911699409090 : R) = 0 := by
  linear_combination (
    ((-134634145287158954980834730998050077) * t ^ 4 +
      (-99428547010727480454555610125409848406) * t ^ 3 +
      (-24100751382402200961225289243170840277820) * t ^ 2 +
      (-2141812440904577333963089830172459381719030) * t ^ 1 +
      (-27874259498321218366125041723116310174071076)) * h1 +
    ((2154146324594543279693355695968801232) * t ^ 4 +
      (12944569406136734897506714709410672056) * t ^ 3 +
      (48488949101718581916455185376964075380) * t ^ 2 +
      (-252158667557257877081354713257675076330) * t ^ 1 +
      (1992529916247622254910114861630018283741)) * h2)

end MathlibExt.BringSchottkyCoefficients
