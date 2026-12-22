import QOU.PreTranscription.T2FureyDivisionAlgebras

/-!
# `QOU.PreTranscription.T2FureyHiggsTriality` — the `ℂ ⊗ ℍ` Yukawa identity of 2210.10126 §3.3

Ring-first.  `ℂ ⊗ ℍ` is modelled as pairs `A = a₀ + i a₁` with `a₀, a₁ ∈ ℍ` (records of
`T2FureyDivisionAlgebras`); `i` is central, complex conjugation `A* = a₀ − i a₁`.

* `yukawa_split` (eqs. (26)–(27), corrected): for `h ∈ ℍ` (`h* = h`),
  `4 · Re(ψ_L h ψ̃) = (ψ_L + ψ_L*) h (ψ̃ + ψ̃*) + i(ψ_L − ψ_L*) h i(ψ̃* − ψ̃)`, where `ψ̃ = ψ_R*` and
  `Re X = ½(X + X*)`.  As printed, (26) omits the factor `4` (`four_terms`: the four-term sum is
  `4 ψ_L h ψ̃`), and (27) equals the four-term sum only after taking the `*`-real part
  (`cross_terms_imag`: the two dropped cross terms are `*`-imaginary).
* `real_parts`: `ψ + ψ*` and `i(ψ − ψ*)` are `*`-real (they lie in `ℍ`), which is the paper's
  statement that the four objects in (27) are quaternions ("pure" = `ℂ`-real, not `Re = 0`).
-/

namespace QOU.PreTranscription.T2FureyHiggsTriality

open QOU.PreTranscription.T2FureyDivisionAlgebras

variable {R : Type*} [CommRing R]

/-- `ℂ ⊗ ℍ` as `a₀ + i a₁`. -/
@[ext] structure CH (R : Type*) where
  re : Quat R
  im : Quat R

instance : Add (CH R) := ⟨fun x y => ⟨x.re + y.re, x.im + y.im⟩⟩
instance : Sub (CH R) := ⟨fun x y => ⟨x.re - y.re, x.im - y.im⟩⟩
instance : Neg (CH R) := ⟨fun x => ⟨⟨-x.re.x0, -x.re.x1, -x.re.x2, -x.re.x3⟩,
  ⟨-x.im.x0, -x.im.x1, -x.im.x2, -x.im.x3⟩⟩⟩
instance : Mul (CH R) := ⟨fun x y => ⟨x.re * y.re - x.im * y.im, x.re * y.im + x.im * y.re⟩⟩

theorem add_def (x y : CH R) : x + y = ⟨x.re + y.re, x.im + y.im⟩ := rfl
theorem sub_def (x y : CH R) : x - y = ⟨x.re - y.re, x.im - y.im⟩ := rfl
theorem neg_def (x : CH R) : -x = ⟨⟨-x.re.x0, -x.re.x1, -x.re.x2, -x.re.x3⟩,
  ⟨-x.im.x0, -x.im.x1, -x.im.x2, -x.im.x3⟩⟩ := rfl
theorem mul_def (x y : CH R) : x * y = ⟨x.re * y.re - x.im * y.im, x.re * y.im + x.im * y.re⟩ := rfl

/-- Complex conjugation `(a₀ + i a₁)* = a₀ − i a₁`. -/
def cc (x : CH R) : CH R := ⟨x.re, ⟨-x.im.x0, -x.im.x1, -x.im.x2, -x.im.x3⟩⟩
/-- Multiplication by `i`. -/
def mi (x : CH R) : CH R := ⟨⟨-x.im.x0, -x.im.x1, -x.im.x2, -x.im.x3⟩, x.re⟩
/-- A quaternion as a `ℂ`-real element. -/
def ofH (h : Quat R) : CH R := ⟨h, ⟨0, 0, 0, 0⟩⟩
/-- Scalar `4`. -/
def four (x : CH R) : CH R := x + x + x + x

theorem real_parts (x : CH R) : cc (x + cc x) = x + cc x ∧ cc (mi (x - cc x)) = mi (x - cc x) := by
  constructor <;> ext <;>
    simp only [cc, mi, add_def, sub_def, Quat.add_def, Quat.sub_def] <;> ring

set_option maxHeartbeats 4000000 in
/-- The four-term sum of (26) equals `4 ψ_L h ψ̃` (so (26) holds up to the factor `4`). -/
theorem four_terms (A B : CH R) (h : Quat R) :
    (A + cc A) * (ofH h * (cc B + B)) + (A + cc A) * (ofH h * (B - cc B)) +
      (A - cc A) * (ofH h * (cc B + B)) + (A - cc A) * (ofH h * (B - cc B)) =
      four (A * (ofH h * B)) := by
  ext <;> simp only [four, cc, ofH, add_def, sub_def, mul_def, Quat.add_def, Quat.sub_def,
    Quat.mul_def] <;> ring

set_option maxHeartbeats 4000000 in
/-- **Eq. (27), corrected**: `4 · Re(ψ_L h ψ̃) = (ψ_L + ψ_L*) h (ψ̃ + ψ̃*) + i(ψ_L − ψ_L*) h i(ψ̃* − ψ̃)`,
with `2 Re X = X + X*`. -/
theorem yukawa_split (A B : CH R) (h : Quat R) :
    four (A * (ofH h * B)) + four (cc (A * (ofH h * B))) =
      ((A + cc A) * (ofH h * (B + cc B)) + mi (A - cc A) * (ofH h * mi (cc B - B))) +
      ((A + cc A) * (ofH h * (B + cc B)) + mi (A - cc A) * (ofH h * mi (cc B - B))) := by
  ext <;> simp only [four, cc, mi, ofH, add_def, sub_def, mul_def, Quat.add_def, Quat.sub_def,
    Quat.mul_def] <;> ring

/-- The two cross terms dropped between (26) and (27) are `*`-imaginary. -/
theorem cross_terms_imag (A B : CH R) (h : Quat R) :
    cc ((A + cc A) * (ofH h * (B - cc B)) + (A - cc A) * (ofH h * (B + cc B))) =
      -((A + cc A) * (ofH h * (B - cc B)) + (A - cc A) * (ofH h * (B + cc B))) := by
  ext <;> simp only [cc, neg_def, ofH, add_def, sub_def, mul_def, Quat.add_def, Quat.sub_def,
    Quat.mul_def] <;> ring

end QOU.PreTranscription.T2FureyHiggsTriality
