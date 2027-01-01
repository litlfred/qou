import QOU.MassTheory.LeptonBundleNahm

/-!
# Nahm datum of the ruled τ word `σ₀⁶σ₁⁻¹ ↦ R⁶L` (bean qou-sdx4, milestone qou-sdx0)

`LeptonBundleNahm` solves the Nahm (saddle) equations `1 − zᵢ = ∏ⱼ zⱼ^{Nᵢⱼ}` exactly for
`RL`, `R²L` and `R⁴L`. The owner's ruling (2026-11-29, `QOU.StandardModel.Particles.Words`)
puts the τ lepton at `σ₀⁶σ₁⁻¹`, i.e. the bundle `R⁶L` (seven tetrahedra), which had no
datum. Here it is, exactly over any `[CommRing F]` in which `2` is a unit (`u2 : Fˣ`, `(u2 : F) = 2`):

* `N` is the symmetric integral `7 × 7` form `−B⁻¹A` of the Floyd–Hatcher layering
  (edge rows 2–7 and the cusp row `−c₁ − c₂ − e₁ − e₂ − e₃`; rows from
  `computations/probes/nz_gluing_from_braid_monodromy_probe.py`, no SnapPy);
* the shapes lie in any commutative ring with `2` a unit and a root `s` of
  `3s⁴ − 13s³ + 25s² − 22s + 8 = 0` (polynomial discriminant `11668 = 2² · 2917`):
  `(t_A, t_B, t_C, t_B, t_A, s, s)` with `t_A, t_B, t_C` the cubic polynomials below;
* every Nahm equation holds with sign `+1`, checked by exact cleared-denominator polynomial
  division by the quartic (`linear_combination`), so `∑ [zᵢ]` is a Bloch class.

Which root is the complete structure (all `Im zᵢ > 0`) is proved in
`LeptonBundleNahmTauSelector`: the root `a/2 + i·√(b(a) − a²/4)` over the resolvent sextic.
The volume lives outside this file, as for the other words.
-/

namespace QOU.Archimedean.LeptonBundleNahm

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.NahmBlochBridge

set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
set_option maxHeartbeats 4000000

noncomputable section

variable {F : Type*} [CommRing F]

/-- The Nahm datum of the `R⁶L` bundle. -/
def tauNahm : Matrix (Fin 7) (Fin 7) ℤ :=
  !![1, -1, -2, -3, -4, -5, 3;
     -1, -2, -3, -3, -3, -3, 1;
     -2, -3, -3, -3, -2, -1, -1;
     -3, -3, -3, -2, -1, 1, -3;
     -4, -3, -2, -1, 1, 3, -5;
     -5, -3, -1, 1, 3, 6, -7;
     3, 1, -1, -3, -5, -7, 6]

theorem tauNahm_isSymm : tauNahm.IsSymm := by decide

private def mkU' (z zi : F) (h : z * zi = 1) : Fˣ := ⟨z, zi, h, by rw [mul_comm]; exact h⟩

private theorem mkU'_val (z zi : F) (h : z * zi = 1) : ((mkU' z zi h : Fˣ) : F) = z := rfl

private theorem mkU'_inv (z zi : F) (h : z * zi = 1) : (((mkU' z zi h)⁻¹ : Fˣ) : F) = zi := rfl

private theorem two_mul_inv_u2 (u2 : Fˣ) (hu2 : (u2 : F) = 2) :
    (2 : F) * ((u2⁻¹ : Fˣ) : F) = 1 := by
  rw [← hu2, Units.mul_inv]

private theorem pow_two_mul_inv_u2 (u2 : Fˣ) (hu2 : (u2 : F) = 2) (n : ℕ) :
    (2 : F) ^ n * ((u2⁻¹ : Fˣ) : F) ^ n = 1 := by
  rw [← mul_pow, two_mul_inv_u2 u2 hu2, one_pow]

private theorem cancel_pow_two (u2 : Fˣ) (hu2 : (u2 : F) = 2) (n : ℕ) {a b : F}
    (h : (2 : F) ^ n * a = (2 : F) ^ n * b) : a = b := by
  have hn := pow_two_mul_inv_u2 u2 hu2 n
  linear_combination ((u2⁻¹ : Fˣ) : F) ^ n * h + (b - a) * hn

/-- The shape `tA` of `R⁶L`, over any commutative ring with `u2 : Fˣ` (`(u2 : F) = 2`). -/
def tauA (u2 : Fˣ) (s : F) : F :=
  (3 * s ^ 3 - 10 * s ^ 2 + 12 * s - 3) * ((u2⁻¹ : Fˣ) : F)

/-- The shape `tB` of `R⁶L`, over any commutative ring with `u2 : Fˣ` (`(u2 : F) = 2`). -/
def tauB (u2 : Fˣ) (s : F) : F :=
  (3 * s ^ 3 - 7 * s ^ 2 + 7 * s + 2) * ((u2⁻¹ : Fˣ) : F) ^ 2

/-- The shape `tC` of `R⁶L`, over any commutative ring with `u2 : Fˣ` (`(u2 : F) = 2`). -/
def tauC (u2 : Fˣ) (s : F) : F :=
  (-9 * s ^ 3 + 33 * s ^ 2 - 37 * s + 20) * ((u2⁻¹ : Fˣ) : F) ^ 2

/-- Explicit inverse polynomial of `tauA`. -/
def tauAInv (s : F) : F := s ^ 2 - 2 * s + 2

/-- Explicit inverse polynomial of `tauB`. -/
def tauBInv (u2 : Fˣ) (s : F) : F :=
  (9 * s ^ 3 - 33 * s ^ 2 + 37 * s - 12) * ((u2⁻¹ : Fˣ) : F) ^ 2

/-- Explicit inverse polynomial of `tauC`. -/
def tauCInv (u2 : Fˣ) (s : F) : F :=
  (3 * s ^ 3 - 7 * s ^ 2 + 5 * s + 6) * ((u2⁻¹ : Fˣ) : F) ^ 3

/-- Explicit inverse polynomial of `s`. -/
def tauSInv (u2 : Fˣ) (s : F) : F :=
  (-3 * s ^ 3 + 13 * s ^ 2 - 25 * s + 22) * ((u2⁻¹ : Fˣ) : F) ^ 3

private theorem two_mul_tauA (u2 : Fˣ) (hu2 : (u2 : F) = 2) (s : F) :
    2 * tauA u2 s = 3 * s ^ 3 - 10 * s ^ 2 + 12 * s - 3 := by
  have h2 := two_mul_inv_u2 u2 hu2
  unfold tauA; linear_combination (3 * s ^ 3 - 10 * s ^ 2 + 12 * s - 3) * h2

private theorem four_mul_tauB (u2 : Fˣ) (hu2 : (u2 : F) = 2) (s : F) :
    4 * tauB u2 s = 3 * s ^ 3 - 7 * s ^ 2 + 7 * s + 2 := by
  have h4 := pow_two_mul_inv_u2 u2 hu2 2
  unfold tauB; linear_combination (3 * s ^ 3 - 7 * s ^ 2 + 7 * s + 2) * h4

private theorem four_mul_tauC (u2 : Fˣ) (hu2 : (u2 : F) = 2) (s : F) :
    4 * tauC u2 s = -9 * s ^ 3 + 33 * s ^ 2 - 37 * s + 20 := by
  have h4 := pow_two_mul_inv_u2 u2 hu2 2
  unfold tauC; linear_combination (-9 * s ^ 3 + 33 * s ^ 2 - 37 * s + 20) * h4

private theorem four_mul_tauBInv (u2 : Fˣ) (hu2 : (u2 : F) = 2) (s : F) :
    4 * tauBInv u2 s = 9 * s ^ 3 - 33 * s ^ 2 + 37 * s - 12 := by
  have h4 := pow_two_mul_inv_u2 u2 hu2 2
  unfold tauBInv; linear_combination (9 * s ^ 3 - 33 * s ^ 2 + 37 * s - 12) * h4

private theorem eight_mul_tauCInv (u2 : Fˣ) (hu2 : (u2 : F) = 2) (s : F) :
    8 * tauCInv u2 s = 3 * s ^ 3 - 7 * s ^ 2 + 5 * s + 6 := by
  have h8 := pow_two_mul_inv_u2 u2 hu2 3
  unfold tauCInv; linear_combination (3 * s ^ 3 - 7 * s ^ 2 + 5 * s + 6) * h8

private theorem eight_mul_tauSInv (u2 : Fˣ) (hu2 : (u2 : F) = 2) (s : F) :
    8 * tauSInv u2 s = -3 * s ^ 3 + 13 * s ^ 2 - 25 * s + 22 := by
  have h8 := pow_two_mul_inv_u2 u2 hu2 3
  unfold tauSInv; linear_combination (-3 * s ^ 3 + 13 * s ^ 2 - 25 * s + 22) * h8

theorem tauA_mul_inv (u2 : Fˣ) (hu2 : (u2 : F) = 2) {s : F}
    (hs : 3 * s ^ 4 - 13 * s ^ 3 + 25 * s ^ 2 - 22 * s + 8 = 0) :
    tauA u2 s * tauAInv s = 1 := by
  apply cancel_pow_two u2 hu2 1
  rw [pow_one, ← mul_assoc, two_mul_tauA u2 hu2]
  unfold tauAInv
  linear_combination (s - 1) * hs

theorem tauB_mul_inv (u2 : Fˣ) (hu2 : (u2 : F) = 2) {s : F}
    (hs : 3 * s ^ 4 - 13 * s ^ 3 + 25 * s ^ 2 - 22 * s + 8 = 0) :
    tauB u2 s * tauBInv u2 s = 1 := by
  apply cancel_pow_two u2 hu2 4
  rw [show (2 : F) ^ 4 * (tauB u2 s * tauBInv u2 s) = (4 * tauB u2 s) * (4 * tauBInv u2 s) by ring,
    four_mul_tauB u2 hu2, four_mul_tauBInv u2 hu2]
  linear_combination (9 * s ^ 2 - 15 * s - 5) * hs

theorem tauC_mul_inv (u2 : Fˣ) (hu2 : (u2 : F) = 2) {s : F}
    (hs : 3 * s ^ 4 - 13 * s ^ 3 + 25 * s ^ 2 - 22 * s + 8 = 0) :
    tauC u2 s * tauCInv u2 s = 1 := by
  apply cancel_pow_two u2 hu2 5
  rw [show (2 : F) ^ 5 * (tauC u2 s * tauCInv u2 s) = (4 * tauC u2 s) * (8 * tauCInv u2 s) by ring,
    four_mul_tauC u2 hu2, eight_mul_tauCInv u2 hu2]
  linear_combination (-9 * s ^ 2 + 15 * s + 11) * hs

theorem tauS_mul_inv (u2 : Fˣ) (hu2 : (u2 : F) = 2) {s : F}
    (hs : 3 * s ^ 4 - 13 * s ^ 3 + 25 * s ^ 2 - 22 * s + 8 = 0) :
    s * tauSInv u2 s = 1 := by
  apply cancel_pow_two u2 hu2 3
  rw [show (2 : F) ^ 3 * (s * tauSInv u2 s) = s * (8 * tauSInv u2 s) by ring,
    eight_mul_tauSInv u2 hu2]
  linear_combination (-1 : F) * hs

/-- The `R⁶L` solution over any commutative ring with `2` a unit and a root `s` of the quartic. -/
def tauSolution (u2 : Fˣ) (hu2 : (u2 : F) = 2) {s : F}
    (hs : 3 * s ^ 4 - 13 * s ^ 3 + 25 * s ^ 2 - 22 * s + 8 = 0) :
    NahmSolution F (Fin 7) tauNahm where
  w := ![mkU' (tauA u2 s) (tauAInv s) (tauA_mul_inv u2 hu2 hs),
         mkU' (tauB u2 s) (tauBInv u2 s) (tauB_mul_inv u2 hu2 hs),
         mkU' (tauC u2 s) (tauCInv u2 s) (tauC_mul_inv u2 hu2 hs),
         mkU' (tauB u2 s) (tauBInv u2 s) (tauB_mul_inv u2 hu2 hs),
         mkU' (tauA u2 s) (tauAInv s) (tauA_mul_inv u2 hu2 hs),
         mkU' s (tauSInv u2 s) (tauS_mul_inv u2 hu2 hs),
         mkU' s (tauSInv u2 s) (tauS_mul_inv u2 hu2 hs)]
  nahm i := by
    have hA := two_mul_tauA u2 hu2 s
    have hB := four_mul_tauB u2 hu2 s
    have hC := four_mul_tauC u2 hu2 s
    have hBi := four_mul_tauBInv u2 hu2 s
    have hCi := eight_mul_tauCInv u2 hu2 s
    have hSi := eight_mul_tauSInv u2 hu2 s
    fin_cases i
    · simp [Fin.prod_univ_seven, tauNahm, mkU', zpow_neg, zpow_one, zpow_ofNat, ← inv_pow,
        Units.val_pow_eq_pow_val]
      apply cancel_pow_two u2 hu2 30
      have hL : (2 : F) ^ 30 * (1 - tauA u2 s) = (2 : F) ^ 30 - (2 : F) ^ 29 * (2 * tauA u2 s) := by ring
      have hR : (2 : F) ^ 30 * (tauA u2 s * tauBInv u2 s * (tauCInv u2 s) ^ 2 * (tauBInv u2 s) ^ 3 *
          (tauAInv s) ^ 4 * (tauSInv u2 s) ^ 5 * s ^ 3) =
        (2 * tauA u2 s) * (4 * tauBInv u2 s) ^ 4 * (8 * tauCInv u2 s) ^ 2 *
          (tauAInv s) ^ 4 * (8 * tauSInv u2 s) ^ 5 * s ^ 3 := by ring
      rw [hL, hR, hA, hBi, hCi, hSi]
      unfold tauAInv
      linear_combination ((14348907 : F) * s ^ 43 + (-688747536 : F) * s ^ 42 + (16266877569 : F) * s ^ 41 + (-251787711303 : F) * s ^ 40 + (2870193266775 : F) * s ^ 39 + (-25670442097359 : F) * s ^ 38 + (187396789744044 : F) * s ^ 37 + (-1146893455413009 : F) * s ^ 36 + (5998141132859511 : F) * s ^ 35 + (-27187977400876206 : F) * s ^ 34 + (107952919399687851 : F) * s ^ 33 + (-378547762861751859 : F) * s ^ 32 + (1179572646168065637 : F) * s ^ 31 + (-3281395793583806865 : F) * s ^ 30 + (8176430275429212432 : F) * s ^ 29 + (-18288257647177278163 : F) * s ^ 28 + (36756400533496644037 : F) * s ^ 27 + (-66374213562539564886 : F) * s ^ 26 + (107541196193736265381 : F) * s ^ 25 + (-155880385365091347617 : F) * s ^ 24 + (201130303068664429925 : F) * s ^ 23 + (-229142948109681017703 : F) * s ^ 22 + (227435733415627929462 : F) * s ^ 21 + (-192045819768150851615 : F) * s ^ 20 + (131364909876365853772 : F) * s ^ 19 + (-63521828624655449412 : F) * s ^ 18 + (7983289878107345248 : F) * s ^ 17 + (23569024566027777640 : F) * s ^ 16 + (-31264180511733510320 : F) * s ^ 15 + (23998264579475234032 : F) * s ^ 14 + (-12507594379387183840 : F) * s ^ 13 + (3766278754801002000 : F) * s ^ 12 + (390331090028735424 : F) * s ^ 11 + (-1306548706982905024 : F) * s ^ 10 + (924033523278204672 : F) * s ^ 9 + (-418140133067540736 : F) * s ^ 8 + (135177749516674048 : F) * s ^ 7 + (-31421139938702336 : F) * s ^ 6 + (5030278821900288 : F) * s ^ 5 + (-498557937434624 : F) * s ^ 4 + (23082821025792 : F) * s ^ 3 + (-54525952 : F) * s ^ 2 + (117440512 : F) * s + (335544320 : F)) * hs
    · simp [Fin.prod_univ_seven, tauNahm, mkU', zpow_neg, zpow_one, zpow_ofNat, ← inv_pow,
        Units.val_pow_eq_pow_val]
      apply cancel_pow_two u2 hu2 28
      have hL : (2 : F) ^ 28 * (1 - tauB u2 s) = (2 : F) ^ 28 - (2 : F) ^ 26 * (4 * tauB u2 s) := by ring
      have hR : (2 : F) ^ 28 * (tauAInv s * (tauBInv u2 s) ^ 2 * (tauCInv u2 s) ^ 3 * (tauBInv u2 s) ^ 3 *
          (tauAInv s) ^ 3 * (tauSInv u2 s) ^ 3 * s) =
        (tauAInv s) ^ 4 * (4 * tauBInv u2 s) ^ 5 * (8 * tauCInv u2 s) ^ 3 *
          (8 * tauSInv u2 s) ^ 3 * s := by ring
      rw [hL, hR, hB, hBi, hCi, hSi]
      unfold tauAInv
      linear_combination ((14348907 : F) * s ^ 38 + (-602654094 : F) * s ^ 37 + (12392672679 : F) * s ^ 36 + (-166129519482 : F) * s ^ 35 + (1630801641681 : F) * s ^ 34 + (-12483147674898 : F) * s ^ 33 + (77470682300226 : F) * s ^ 32 + (-400113730615572 : F) * s ^ 31 + (1751562864266175 : F) * s ^ 30 + (-6585555694015278 : F) * s ^ 29 + (21469380404507433 : F) * s ^ 28 + (-61097759016315318 : F) * s ^ 27 + (152448393769178571 : F) * s ^ 26 + (-334285868645439534 : F) * s ^ 25 + (644325260474042514 : F) * s ^ 24 + (-1089285433240479148 : F) * s ^ 23 + (1606685060153457757 : F) * s ^ 22 + (-2047033745179660986 : F) * s ^ 21 + (2211690401302594631 : F) * s ^ 20 + (-1953370291236400530 : F) * s ^ 19 + (1288627268615398895 : F) * s ^ 18 + (-432792033992602622 : F) * s ^ 17 + (-296856584956112496 : F) * s ^ 16 + (660899141683909040 : F) * s ^ 15 + (-629935902149215464 : F) * s ^ 14 + (368419405988001840 : F) * s ^ 13 + (-94680562514361232 : F) * s ^ 12 + (-59401622174183648 : F) * s ^ 11 + (87908331278735728 : F) * s ^ 10 + (-54432135306837856 : F) * s ^ 9 + (17691508677948544 : F) * s ^ 8 + (314719690022144 : F) * s ^ 7 + (-3768607259324672 : F) * s ^ 6 + (2245432970234368 : F) * s ^ 5 + (-757832072916992 : F) * s ^ 4 + (160688040968192 : F) * s ^ 3 + (-20117438595072 : F) * s ^ 2 + (1144598691840 : F) * s + (16777216 : F)) * hs
    · simp [Fin.prod_univ_seven, tauNahm, mkU', zpow_neg, zpow_one, zpow_ofNat, ← inv_pow,
        Units.val_pow_eq_pow_val]
      apply cancel_pow_two u2 hu2 27
      have hL : (2 : F) ^ 27 * (1 - tauC u2 s) = (2 : F) ^ 27 - (2 : F) ^ 25 * (4 * tauC u2 s) := by ring
      have hR : (2 : F) ^ 27 * ((tauAInv s) ^ 2 * (tauBInv u2 s) ^ 3 * (tauCInv u2 s) ^ 3 * (tauBInv u2 s) ^ 3 *
          (tauAInv s) ^ 2 * tauSInv u2 s * tauSInv u2 s) =
        (tauAInv s) ^ 4 * (4 * tauBInv u2 s) ^ 6 * (8 * tauCInv u2 s) ^ 3 *
          (8 * tauSInv u2 s) ^ 2 := by ring
      rw [hL, hR, hC, hBi, hCi, hSi]
      unfold tauAInv
      linear_combination ((-43046721 : F) * s ^ 37 + (1779264468 : F) * s ^ 36 + (-35915314221 : F) * s ^ 35 + (471422179224 : F) * s ^ 34 + (-4519911550851 : F) * s ^ 33 + (33708581996004 : F) * s ^ 32 + (-203310862095798 : F) * s ^ 31 + (1017936121284936 : F) * s ^ 30 + (-4308833990968461 : F) * s ^ 29 + (15623116035493068 : F) * s ^ 28 + (-48980333128138803 : F) * s ^ 27 + (133645706730301752 : F) * s ^ 26 + (-318681422092576881 : F) * s ^ 25 + (665350325456502564 : F) * s ^ 24 + (-1215776451968561430 : F) * s ^ 23 + (1938139020626188944 : F) * s ^ 22 + (-2676708057401410231 : F) * s ^ 21 + (3160537547361961812 : F) * s ^ 20 + (-3110783874232978301 : F) * s ^ 19 + (2415126281897796288 : F) * s ^ 18 + (-1252583418744257197 : F) * s ^ 17 + (45275679124589644 : F) * s ^ 16 + (768622402740058032 : F) * s ^ 15 + (-988054350821151664 : F) * s ^ 14 + (735027447313806040 : F) * s ^ 13 + (-317599413568188160 : F) * s ^ 12 + (2236420888086256 : F) * s ^ 11 + (119689946966878912 : F) * s ^ 10 + (-104781046167388112 : F) * s ^ 9 + (49118801807386432 : F) * s ^ 8 + (-9887451892849792 : F) * s ^ 7 + (-3937881538104832 : F) * s ^ 6 + (4379749142295296 : F) * s ^ 5 + (-2019875008498688 : F) * s ^ 4 + (583128014364672 : F) * s ^ 3 + (-108979085279232 : F) * s ^ 2 + (12188661776384 : F) * s + (-624400531456 : F)) * hs
    · simp [Fin.prod_univ_seven, tauNahm, mkU', zpow_neg, zpow_one, zpow_ofNat, ← inv_pow,
        Units.val_pow_eq_pow_val]
      apply cancel_pow_two u2 hu2 28
      have hL : (2 : F) ^ 28 * (1 - tauB u2 s) = (2 : F) ^ 28 - (2 : F) ^ 26 * (4 * tauB u2 s) := by ring
      have hR : (2 : F) ^ 28 * ((tauAInv s) ^ 3 * (tauBInv u2 s) ^ 3 * (tauCInv u2 s) ^ 3 * (tauBInv u2 s) ^ 2 *
          tauAInv s * s * (tauSInv u2 s) ^ 3) =
        (tauAInv s) ^ 4 * (4 * tauBInv u2 s) ^ 5 * (8 * tauCInv u2 s) ^ 3 *
          (8 * tauSInv u2 s) ^ 3 * s := by ring
      rw [hL, hR, hB, hBi, hCi, hSi]
      unfold tauAInv
      linear_combination ((14348907 : F) * s ^ 38 + (-602654094 : F) * s ^ 37 + (12392672679 : F) * s ^ 36 + (-166129519482 : F) * s ^ 35 + (1630801641681 : F) * s ^ 34 + (-12483147674898 : F) * s ^ 33 + (77470682300226 : F) * s ^ 32 + (-400113730615572 : F) * s ^ 31 + (1751562864266175 : F) * s ^ 30 + (-6585555694015278 : F) * s ^ 29 + (21469380404507433 : F) * s ^ 28 + (-61097759016315318 : F) * s ^ 27 + (152448393769178571 : F) * s ^ 26 + (-334285868645439534 : F) * s ^ 25 + (644325260474042514 : F) * s ^ 24 + (-1089285433240479148 : F) * s ^ 23 + (1606685060153457757 : F) * s ^ 22 + (-2047033745179660986 : F) * s ^ 21 + (2211690401302594631 : F) * s ^ 20 + (-1953370291236400530 : F) * s ^ 19 + (1288627268615398895 : F) * s ^ 18 + (-432792033992602622 : F) * s ^ 17 + (-296856584956112496 : F) * s ^ 16 + (660899141683909040 : F) * s ^ 15 + (-629935902149215464 : F) * s ^ 14 + (368419405988001840 : F) * s ^ 13 + (-94680562514361232 : F) * s ^ 12 + (-59401622174183648 : F) * s ^ 11 + (87908331278735728 : F) * s ^ 10 + (-54432135306837856 : F) * s ^ 9 + (17691508677948544 : F) * s ^ 8 + (314719690022144 : F) * s ^ 7 + (-3768607259324672 : F) * s ^ 6 + (2245432970234368 : F) * s ^ 5 + (-757832072916992 : F) * s ^ 4 + (160688040968192 : F) * s ^ 3 + (-20117438595072 : F) * s ^ 2 + (1144598691840 : F) * s + (16777216 : F)) * hs
    · simp [Fin.prod_univ_seven, tauNahm, mkU', zpow_neg, zpow_one, zpow_ofNat, ← inv_pow,
        Units.val_pow_eq_pow_val]
      apply cancel_pow_two u2 hu2 30
      have hL : (2 : F) ^ 30 * (1 - tauA u2 s) = (2 : F) ^ 30 - (2 : F) ^ 29 * (2 * tauA u2 s) := by ring
      have hR : (2 : F) ^ 30 * ((tauAInv s) ^ 4 * (tauBInv u2 s) ^ 3 * (tauCInv u2 s) ^ 2 * tauBInv u2 s *
          tauA u2 s * s ^ 3 * (tauSInv u2 s) ^ 5) =
        (2 * tauA u2 s) * (4 * tauBInv u2 s) ^ 4 * (8 * tauCInv u2 s) ^ 2 *
          (tauAInv s) ^ 4 * (8 * tauSInv u2 s) ^ 5 * s ^ 3 := by ring
      rw [hL, hR, hA, hBi, hCi, hSi]
      unfold tauAInv
      linear_combination ((14348907 : F) * s ^ 43 + (-688747536 : F) * s ^ 42 + (16266877569 : F) * s ^ 41 + (-251787711303 : F) * s ^ 40 + (2870193266775 : F) * s ^ 39 + (-25670442097359 : F) * s ^ 38 + (187396789744044 : F) * s ^ 37 + (-1146893455413009 : F) * s ^ 36 + (5998141132859511 : F) * s ^ 35 + (-27187977400876206 : F) * s ^ 34 + (107952919399687851 : F) * s ^ 33 + (-378547762861751859 : F) * s ^ 32 + (1179572646168065637 : F) * s ^ 31 + (-3281395793583806865 : F) * s ^ 30 + (8176430275429212432 : F) * s ^ 29 + (-18288257647177278163 : F) * s ^ 28 + (36756400533496644037 : F) * s ^ 27 + (-66374213562539564886 : F) * s ^ 26 + (107541196193736265381 : F) * s ^ 25 + (-155880385365091347617 : F) * s ^ 24 + (201130303068664429925 : F) * s ^ 23 + (-229142948109681017703 : F) * s ^ 22 + (227435733415627929462 : F) * s ^ 21 + (-192045819768150851615 : F) * s ^ 20 + (131364909876365853772 : F) * s ^ 19 + (-63521828624655449412 : F) * s ^ 18 + (7983289878107345248 : F) * s ^ 17 + (23569024566027777640 : F) * s ^ 16 + (-31264180511733510320 : F) * s ^ 15 + (23998264579475234032 : F) * s ^ 14 + (-12507594379387183840 : F) * s ^ 13 + (3766278754801002000 : F) * s ^ 12 + (390331090028735424 : F) * s ^ 11 + (-1306548706982905024 : F) * s ^ 10 + (924033523278204672 : F) * s ^ 9 + (-418140133067540736 : F) * s ^ 8 + (135177749516674048 : F) * s ^ 7 + (-31421139938702336 : F) * s ^ 6 + (5030278821900288 : F) * s ^ 5 + (-498557937434624 : F) * s ^ 4 + (23082821025792 : F) * s ^ 3 + (-54525952 : F) * s ^ 2 + (117440512 : F) * s + (335544320 : F)) * hs
    · simp [Fin.prod_univ_seven, tauNahm, mkU', zpow_neg, zpow_one, zpow_ofNat, ← inv_pow,
        Units.val_pow_eq_pow_val]
      apply cancel_pow_two u2 hu2 35
      have hL : (2 : F) ^ 35 * (1 - s) = (2 : F) ^ 35 * (1 - s) := rfl
      have hR : (2 : F) ^ 35 * ((tauAInv s) ^ 5 * (tauBInv u2 s) ^ 3 * tauCInv u2 s * tauB u2 s *
          (tauA u2 s) ^ 3 * s ^ 6 * (tauSInv u2 s) ^ 7) =
        (tauAInv s) ^ 5 * (4 * tauBInv u2 s) ^ 3 * (8 * tauCInv u2 s) * (4 * tauB u2 s) *
          (2 * tauA u2 s) ^ 3 * s ^ 6 * (8 * tauSInv u2 s) ^ 7 := by ring
      rw [hR, hA, hB, hBi, hCi, hSi]
      unfold tauAInv
      linear_combination ((129140163 : F) * s ^ 57 + (-7963643385 : F) * s ^ 56 + (242926995510 : F) * s ^ 55 + (-4884291415296 : F) * s ^ 54 + (72767881509687 : F) * s ^ 53 + (-856259969657877 : F) * s ^ 52 + (8283294647528751 : F) * s ^ 51 + (-67706368560794583 : F) * s ^ 50 + (476968526463757212 : F) * s ^ 49 + (-2939403167014134582 : F) * s ^ 48 + (16030739671565237091 : F) * s ^ 47 + (-78080308566992986149 : F) * s ^ 46 + (342146514717734565033 : F) * s ^ 45 + (-1356924602208998707497 : F) * s ^ 44 + (4894292856308367411000 : F) * s ^ 43 + (-16119432114599515655610 : F) * s ^ 42 + (48635412390012615123372 : F) * s ^ 41 + (-134786561839494664843144 : F) * s ^ 40 + (343831242067438347958231 : F) * s ^ 39 + (-808636271196632382818729 : F) * s ^ 38 + (1755426449991752598711069 : F) * s ^ 37 + (-3520175784609154728178525 : F) * s ^ 36 + (6523059732318363756509392 : F) * s ^ 35 + (-11169045905039861427589114 : F) * s ^ 34 + (17661997469728456817230053 : F) * s ^ 33 + (-25768690758339024448936499 : F) * s ^ 32 + (34633605788961913166325429 : F) * s ^ 31 + (-42783773438282626129491053 : F) * s ^ 30 + (48425023597356492275316654 : F) * s ^ 29 + (-49999450288069446358114856 : F) * s ^ 28 + (46801780414061985842108653 : F) * s ^ 27 + (-39352213021693928452739543 : F) * s ^ 26 + (29293848037505855115002968 : F) * s ^ 25 + (-18817808553881771473811794 : F) * s ^ 24 + (9882938414169337199035648 : F) * s ^ 23 + (-3610534054302023796483320 : F) * s ^ 22 + (115669718139247838693248 : F) * s ^ 21 + (1228302419064844652533680 : F) * s ^ 20 + (-1319602939650691941351920 : F) * s ^ 19 + (926020540145552960051472 : F) * s ^ 18 + (-503409744997268544425088 : F) * s ^ 17 + (220035668858935325754592 : F) * s ^ 16 + (-76931192652944365942656 : F) * s ^ 15 + (20612568678078760516352 : F) * s ^ 14 + (-3687984443556065961472 : F) * s ^ 13 + (155227893779946928128 : F) * s ^ 12 + (160720154733711386624 : F) * s ^ 11 + (-64604976446944714752 : F) * s ^ 10 + (13908106208976461824 : F) * s ^ 9 + (-1881972866774818816 : F) * s ^ 8 + (151501369265225728 : F) * s ^ 7 + (-5586098177835008 : F) * s ^ 6 + (-8980004864 : F) * s ^ 5 + (-2634022912 : F) * s ^ 4 + (3422552064 : F) * s ^ 3 + (7247757312 : F) * s ^ 2 + (7516192768 : F) * s + (4294967296 : F)) * hs
    · simp [Fin.prod_univ_seven, tauNahm, mkU', zpow_neg, zpow_one, zpow_ofNat, ← inv_pow,
        Units.val_pow_eq_pow_val]
      apply cancel_pow_two u2 hu2 35
      have hR : (2 : F) ^ 35 * ((tauA u2 s) ^ 3 * tauB u2 s * tauCInv u2 s * (tauBInv u2 s) ^ 3 *
          (tauAInv s) ^ 5 * (tauSInv u2 s) ^ 7 * s ^ 6) =
        (tauAInv s) ^ 5 * (4 * tauBInv u2 s) ^ 3 * (8 * tauCInv u2 s) * (4 * tauB u2 s) *
          (2 * tauA u2 s) ^ 3 * s ^ 6 * (8 * tauSInv u2 s) ^ 7 := by ring
      rw [hR, hA, hB, hBi, hCi, hSi]
      unfold tauAInv
      linear_combination ((129140163 : F) * s ^ 57 + (-7963643385 : F) * s ^ 56 + (242926995510 : F) * s ^ 55 + (-4884291415296 : F) * s ^ 54 + (72767881509687 : F) * s ^ 53 + (-856259969657877 : F) * s ^ 52 + (8283294647528751 : F) * s ^ 51 + (-67706368560794583 : F) * s ^ 50 + (476968526463757212 : F) * s ^ 49 + (-2939403167014134582 : F) * s ^ 48 + (16030739671565237091 : F) * s ^ 47 + (-78080308566992986149 : F) * s ^ 46 + (342146514717734565033 : F) * s ^ 45 + (-1356924602208998707497 : F) * s ^ 44 + (4894292856308367411000 : F) * s ^ 43 + (-16119432114599515655610 : F) * s ^ 42 + (48635412390012615123372 : F) * s ^ 41 + (-134786561839494664843144 : F) * s ^ 40 + (343831242067438347958231 : F) * s ^ 39 + (-808636271196632382818729 : F) * s ^ 38 + (1755426449991752598711069 : F) * s ^ 37 + (-3520175784609154728178525 : F) * s ^ 36 + (6523059732318363756509392 : F) * s ^ 35 + (-11169045905039861427589114 : F) * s ^ 34 + (17661997469728456817230053 : F) * s ^ 33 + (-25768690758339024448936499 : F) * s ^ 32 + (34633605788961913166325429 : F) * s ^ 31 + (-42783773438282626129491053 : F) * s ^ 30 + (48425023597356492275316654 : F) * s ^ 29 + (-49999450288069446358114856 : F) * s ^ 28 + (46801780414061985842108653 : F) * s ^ 27 + (-39352213021693928452739543 : F) * s ^ 26 + (29293848037505855115002968 : F) * s ^ 25 + (-18817808553881771473811794 : F) * s ^ 24 + (9882938414169337199035648 : F) * s ^ 23 + (-3610534054302023796483320 : F) * s ^ 22 + (115669718139247838693248 : F) * s ^ 21 + (1228302419064844652533680 : F) * s ^ 20 + (-1319602939650691941351920 : F) * s ^ 19 + (926020540145552960051472 : F) * s ^ 18 + (-503409744997268544425088 : F) * s ^ 17 + (220035668858935325754592 : F) * s ^ 16 + (-76931192652944365942656 : F) * s ^ 15 + (20612568678078760516352 : F) * s ^ 14 + (-3687984443556065961472 : F) * s ^ 13 + (155227893779946928128 : F) * s ^ 12 + (160720154733711386624 : F) * s ^ 11 + (-64604976446944714752 : F) * s ^ 10 + (13908106208976461824 : F) * s ^ 9 + (-1881972866774818816 : F) * s ^ 8 + (151501369265225728 : F) * s ^ 7 + (-5586098177835008 : F) * s ^ 6 + (-8980004864 : F) * s ^ 5 + (-2634022912 : F) * s ^ 4 + (3422552064 : F) * s ^ 3 + (7247757312 : F) * s ^ 2 + (7516192768 : F) * s + (4294967296 : F)) * hs

/-- **The `τ` class is a Bloch class**, over any nontrivial commutative ring with `DecidableEq`
and `2` a unit. -/
theorem tauClass_mem_blochGroup [Nontrivial F] [DecidableEq F] (u2 : Fˣ) (hu2 : (u2 : F) = 2)
    {s : F} (hs : 3 * s ^ 4 - 13 * s ^ 3 + 25 * s ^ 2 - 22 * s + 8 = 0) :
    nahmClass (tauSolution u2 hu2 hs) ∈ BlochGroup F :=
  nahmClass_mem_blochGroup tauNahm_isSymm _

end

end QOU.Archimedean.LeptonBundleNahm
