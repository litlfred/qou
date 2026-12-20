import Mathlib.LinearAlgebra.Pi
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Module.BigOperators
import Mathlib.Tactic.Linarith
import Mathlib.LinearAlgebra.BilinearMap

/-!
# The `S₅`-symmetric locus of Bring's curve in the Siegel space

Riera and Rodríguez give the action of the automorphism group `S₅` of Bring's curve on
`H₁(Bring, ℤ) ≅ ℤ⁸` by two integer matrices `A` (order 5) and `B` (order 2), together with the
intersection form `C`. This file works with them as endomorphisms of `Fin 8 → R` over any
commutative ring `R` and proves:

* `eq_of_commute`: every endomorphism commuting with `A` and `B` is a combination
  `Σ xₖ Mₖ` of four explicit integer operators `M₀, …, M₃` (`M₃ = 1`); the coefficients are
  unique (`coeff_unique`). The proof is an integer elimination certificate checked by the kernel.
* `u_sq_eq_neg_one_iff`: over an ordered commutative ring, `u(f) = Σ fₖ Mₖ` squares to `−1`
  exactly when `f₁ + f₂ + 2f₃ = 0` and `4f₀² − 12f₀f₁ − 8f₀f₂ + 4f₁f₂ − (f₁ + f₂)² = 4`, a
  two-sheeted hyperboloid of signature `(1, 2)`.
* `omega_u`, `omega_u_u`: each such `u(f)` preserves the intersection form.

So the `S₅`-invariant complex structures on `H₁(Bring, ℝ)` compatible with the intersection form
form a two-sheeted hyperboloid; positivity selects one sheet, a copy of the upper half-plane,
which is the classical statement that the `S₅`-symmetric period matrices form the line `τ C`.

## References

* R. Riera, R. E. Rodríguez, *The period matrix of Bring's curve*, Pacific J. Math. 154 (1992).
-/

set_option autoImplicit false

namespace BringSymmetricLocus

open Finset

/-! ## Integer tables and the operators they define -/

/-- The Riera–Rodríguez action of the order-5 automorphism `α` on `H₁(Bring, ℤ)` (p. 182). -/
def tA : Fin 8 → Fin 8 → ℤ :=
  ![![0, 0, 0, 0, 0, 0, -1, 0],
    ![0, 0, 0, 0, 0, 0, 0, -1],
    ![1, 0, 0, 0, 0, 0, -1, 0],
    ![0, 1, 0, 0, 0, 0, 0, -1],
    ![0, 0, 1, 0, 0, 0, -1, 0],
    ![0, 0, 0, 1, 0, 0, 0, -1],
    ![0, 0, 0, 0, 1, 0, -1, 0],
    ![0, 0, 0, 0, 0, 1, 0, -1]]

/-- The action of the order-2 automorphism `β` (p. 182). -/
def tB : Fin 8 → Fin 8 → ℤ :=
  ![![-1, 1, 0, -1, 1, 0, 0, 0],
    ![0, 0, 0, -1, 1, 0, 0, 0],
    ![0, 0, 0, -1, 0, 1, 0, 0],
    ![0, 0, 0, -1, 0, 0, 0, 0],
    ![0, 1, 0, -1, 0, 0, 0, 0],
    ![0, 0, 1, -1, 0, 0, 0, 0],
    ![0, 0, 1, -1, 0, 1, -1, 0],
    ![0, 0, 0, 0, 0, 0, 0, -1]]

/-- The intersection form `C` of the basis `α₁, …, α₈` (p. 181). -/
def tC : Fin 8 → Fin 8 → ℤ :=
  ![![0, 1, -1, 1, -1, 0, 1, -1],
    ![-1, 0, 1, -1, 1, 0, 0, 0],
    ![1, -1, 0, 1, -1, 1, -1, 0],
    ![-1, 1, -1, 0, 1, -1, 1, 0],
    ![1, -1, 1, -1, 0, 1, -1, 1],
    ![0, 0, -1, 1, -1, 0, 1, -1],
    ![-1, 0, 1, -1, 1, -1, 0, 1],
    ![1, 0, 0, 0, -1, 1, -1, 0]]


/-- Basis element `M0` of the commutant of the `S₅` action. -/
def tM0 : Fin 8 → Fin 8 → ℤ :=
  ![![0, 0, -1, 0, 1, -1, 0, 0],
    ![1, 0, -1, 1, 0, -1, 0, 0],
    ![0, 1, -1, 0, 0, -1, 1, -1],
    ![1, 0, 0, 1, -1, 0, 0, -1],
    ![0, 1, -1, 1, 0, -1, 0, -1],
    ![1, 0, 0, 1, 0, 0, -1, 0],
    ![1, 0, -1, 1, 0, 0, 0, -1],
    ![1, -1, 0, 1, 0, 0, 0, 0]]


/-- Basis element `M1` of the commutant of the `S₅` action. -/
def tM1 : Fin 8 → Fin 8 → ℤ :=
  ![![0, 1, 0, 0, 0, -1, 1, 1],
    ![-1, 1, -1, 0, 1, 0, 1, -1],
    ![-1, 0, 0, 1, 0, -1, 1, 0],
    ![-1, 1, -2, 1, 0, 0, 2, -1],
    ![0, 1, -1, 0, 0, 0, 1, 0],
    ![0, 0, -2, 1, -1, 1, 1, -1],
    ![0, 0, 0, 1, -1, -1, 1, 1],
    ![1, 0, -1, 0, -1, 1, 0, 0]]


/-- Basis element `M2` of the commutant of the `S₅` action. -/
def tM2 : Fin 8 → Fin 8 → ℤ :=
  ![![0, 1, 1, -1, 0, 0, 0, 1],
    ![-1, 1, 0, -1, 1, 0, 1, 0],
    ![-1, 0, 1, 0, 1, -1, 0, 1],
    ![-2, 1, -1, 0, 1, -1, 2, 0],
    ![-1, 1, 0, -1, 1, 0, 1, 0],
    ![-1, 1, -2, 0, 0, 0, 2, -1],
    ![-1, 1, 0, 0, 0, -1, 1, 1],
    ![0, 1, -1, 0, -1, 0, 1, 0]]


/-- Basis element `M3` of the commutant of the `S₅` action. -/
def tM3 : Fin 8 → Fin 8 → ℤ :=
  ![![1, 0, 0, 0, 0, 0, 0, 0],
    ![0, 1, 0, 0, 0, 0, 0, 0],
    ![0, 0, 1, 0, 0, 0, 0, 0],
    ![0, 0, 0, 1, 0, 0, 0, 0],
    ![0, 0, 0, 0, 1, 0, 0, 0],
    ![0, 0, 0, 0, 0, 1, 0, 0],
    ![0, 0, 0, 0, 0, 0, 1, 0],
    ![0, 0, 0, 0, 0, 0, 0, 1]]


variable {R : Type*} [CommRing R]

/-- The endomorphism of `R⁸` with integer table `M`: `(op M v)ᵢ = Σⱼ Mᵢⱼ vⱼ`. -/
def op (M : Fin 8 → Fin 8 → ℤ) : Module.End R (Fin 8 → R) where
  toFun v i := ∑ j, (M i j : R) * v j
  map_add' v w := by ext i; simp [mul_add, sum_add_distrib]
  map_smul' c v := by ext i; simp [mul_sum]; exact sum_congr rfl fun _ _ => by ring

/-- Table product. -/
def tmul (M N : Fin 8 → Fin 8 → ℤ) : Fin 8 → Fin 8 → ℤ := fun i j => ∑ k, M i k * N k j

theorem op_apply (M : Fin 8 → Fin 8 → ℤ) (v : Fin 8 → R) (i : Fin 8) :
    (op M : Module.End R _) v i = ∑ j, (M i j : R) * v j := rfl

theorem op_mul (M N : Fin 8 → Fin 8 → ℤ) : (op (tmul M N) : Module.End R _) = op M * op N := by
  refine LinearMap.ext fun v => funext fun i => ?_
  rw [Module.End.mul_apply, op_apply, op_apply]
  simp only [op_apply, tmul, Int.cast_sum, Int.cast_mul, sum_mul, mul_sum]
  rw [sum_comm]
  exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring

/-- The entry `Xᵢⱼ` of an endomorphism of `R⁸`. -/
def ent (X : Module.End R (Fin 8 → R)) (i j : Fin 8) : R := X (fun k => if j = k then 1 else 0) i

theorem apply_eq_sum (X : Module.End R (Fin 8 → R)) (v : Fin 8 → R) (i : Fin 8) :
    X v i = ∑ j, ent X i j * v j := by
  rw [LinearMap.pi_apply_eq_sum_univ X v]
  simp only [sum_apply, Pi.smul_apply, smul_eq_mul, ent]
  exact sum_congr rfl fun _ _ => by ring

theorem op_basis (M : Fin 8 → Fin 8 → ℤ) (j k : Fin 8) :
    (op M : Module.End R _) (fun l => if j = l then 1 else 0) k = M k j := by
  rw [op_apply]; simp

theorem ent_op (M : Fin 8 → Fin 8 → ℤ) (i j : Fin 8) :
    ent (op M : Module.End R _) i j = M i j := op_basis M j i

/-- A commutation relation, entrywise. -/
theorem comm_entry {X : Module.End R (Fin 8 → R)} {M : Fin 8 → Fin 8 → ℤ}
    (h : X * op M = op M * X) (i j : Fin 8) :
    ∑ k, ent X i k * (M k j : R) = ∑ k, (M i k : R) * ent X k j := by
  have := congrArg (fun Y : Module.End R (Fin 8 → R) => ent Y i j) h
  simp only [ent, Module.End.mul_apply] at this
  rw [apply_eq_sum, op_apply] at this
  simp only [op_basis] at this
  exact this

/-! ## The commutant, by an integer certificate -/

/-- The linear form `x ↦ Σ tₚq xₚq` of an integer table. -/
def evalF (t : Fin 8 → Fin 8 → ℤ) (x : Fin 8 → Fin 8 → R) : R := ∑ p, ∑ q, (t p q : R) * x p q

/-- The commutation equation `(xM − Mx)ₐᵦ` as an integer table of coefficients on `x`. -/
def cform (M : Fin 8 → Fin 8 → ℤ) (a b : Fin 8) : Fin 8 → Fin 8 → ℤ :=
  fun p q => (if p = a then M q b else 0) - (if q = b then M a p else 0)

theorem evalF_cform (M : Fin 8 → Fin 8 → ℤ) (a b : Fin 8) (x : Fin 8 → Fin 8 → R) :
    evalF (cform M a b) x = ∑ k, x a k * (M k b : R) - ∑ k, (M a k : R) * x k b := by
  simp only [evalF, cform, Int.cast_sub, sub_mul, sum_sub_distrib]
  congr 1
  · rw [sum_eq_single a (fun p _ hp => by simp [hp]) (by simp)]
    simp [mul_comm]
  · rw [sum_comm, sum_eq_single b (fun q _ hq => by simp [hq]) (by simp)]
    simp

/-- `n mod 8` in `Fin 8`. -/
def fin8 (n : ℕ) : Fin 8 := ⟨n % 8, Nat.mod_lt _ (by norm_num)⟩

/-- The equation coded by `n`: generator `α` if `n < 64`, else `β`;
entry `(n / 8 mod 8, n mod 8)`. -/
def cformCode (n : ℕ) : Fin 8 → Fin 8 → ℤ :=
  cform (if n < 64 then tA else tB) (fin8 (n / 8)) (fin8 n)

/-- A certificate: a list of `(coefficient, equation code)`. -/
def combo (l : List (ℤ × ℕ)) : Fin 8 → Fin 8 → ℤ :=
  fun p q => (l.map fun e => e.1 * cformCode e.2 p q).sum

theorem evalF_combo_eq_zero {x : Fin 8 → Fin 8 → R}
    (hx : ∀ n, evalF (cformCode n) x = 0) :
    ∀ l : List (ℤ × ℕ), evalF (combo l) x = 0 := by
  intro l
  induction l with
  | nil => simp [evalF, combo]
  | cons e l ih =>
    have h1 : evalF (combo (e :: l)) x =
        (e.1 : R) * evalF (cformCode e.2) x + evalF (combo l) x := by
      simp only [evalF, combo, List.map_cons, List.sum_cons, Int.cast_add, Int.cast_mul, add_mul,
        sum_add_distrib, mul_sum, mul_assoc]
    rw [h1, hx, ih, mul_zero, add_zero]

/-- The free coordinates `(7, 3), (7, 5), (7, 6), (7, 7)`. -/
def freeIdx : Fin 4 → Fin 8 := ![3, 5, 6, 7]

/-- `tM k`. -/
def tM : Fin 4 → Fin 8 → Fin 8 → ℤ := ![tM0, tM1, tM2, tM3]

/-- The target `xᵢⱼ − Σₖ (Mₖ)ᵢⱼ x₇,fₖ`. -/
def tgt (i j : Fin 8) : Fin 8 → Fin 8 → ℤ :=
  fun p q => (if p = i ∧ q = j then 1 else 0) -
    if p = 7 then ∑ k, (if q = freeIdx k then tM k i j else 0) else 0

/-- One certificate entry, a base-`4096` digit: coefficient `d / 128 − 8`,
equation code `d % 128`. -/
def digit (d : ℕ) : ℤ × ℕ := ((d / 128 : ℕ) - 8, d % 128)

/-- Decode a certificate from its base-`4096` digits (at most `64` entries). -/
def decode : ℕ → ℕ → List (ℤ × ℕ)
  | 0, _ => []
  | fuel + 1, n => if n = 0 then [] else digit (n % 4096) :: decode fuel (n / 4096)

/-- A number from its base-`10⁸⁰` digits, least significant first (keeps source lines short). -/
def jn (l : List ℕ) : ℕ := l.foldr (fun a acc => a + 10 ^ 80 * acc) 0

/-- The certificates, as base-`4096` numbers, one per entry `(i, j)`. -/
def certNat : Fin 8 → Fin 8 → ℕ :=
  ![![jn [27805346176023300801744751458522742338896978050205814904232804606042376417850497,
        136663433480787480949372264786703769272112036426018771],
      jn [1486883308756061340882611208696387888031114172956366377861],
      jn [88625084358572332128264235642041408132103657784198],
      jn [7697604396507270243201002866036037023074015270398077362017159],
      jn [1879296848676747639506239965943067337166355536323010897024],
      jn [19222761986797878846090828061837746481471484918606027416771945065792132408157056,
        6453883771671620329397057178496033101872414860],
      jn [6134566305586337550270554228504729820745496343834452870841472],
      jn [51615556943243516188788592916363836634833800426942622686719747329254882384815232,
        157562210377380763683477119128463921827947719678966407800080595647314756]],
    ![jn [12899614509960048441862426895993403811710758383313454143591775552229885543457536,
        61670162489384290073490784483447355426614613632423787557323731282609370325313286,
        119],
      jn [15139291337791692307007442971583050463797182208084437250082045035310173919908992,
        385050939682055058929851451792460924452],
      jn [76837329899405441058601338734919829673971184046211785920183586189631775988786048,
        117863166557222110796325023845547131],
      jn [77215107555054651578558532385378219302702349817289186921318466277910485564658560,
        7071426018779983002304563832],
      jn [59077858768309113042768628625108313700519703784690237144351724920134711124706560,
        333999478237646282817],
      jn [1163],
      jn [18707900327372900818111808120352944395416430327135032691549233858445444695737472,
        5603237029526181201410745833],
      jn [1165]],
    ![jn [44464795294973837602499834576629833122166092629011699571794198212887743118721920,
        421467641174254384053],
      jn [396980411305928389733553978152088705],
      jn [48070963711757283002632729511691603654055541849961457744415870066432266797060992,
        33364249913005317259821743257822314135818215990197],
      jn [21570075847082888517358530693722966651519390593],
      jn [7634387409852941687271207657956182548731045662812211526517888],
      jn [67164919219571672914284016236928084285886648297386175547052477089606569664455552,
        94600494242952505974389491664578272502079287379840936037629291137830996788061052,
        351382],
      jn [97910181041693487296181200246510655285548851023887481736448919734531871757313280,
        333999812107927351418],
      jn [363008625966162103286805929876699500484366941064557699]],
    ![jn [47975741324724431360554471511968579498408501465322291582361833193892425226527488,
        36839497941569610765288244706621085521667718487387332621654294449571771268746435,
        2006835240],
      jn [15139291337778209042664755930991059988041160103477597470166883036625822900819072,
        385050939682055058929851451792460924452],
      jn [24940422895546917619631973261870494108462082225213866475467377678980561255809664,
        2197011828209190595613055448149073940527887],
      jn [331358666285953929],
      jn [83318847274319064800505256649167178726650255712180423022093427683845956701791360,
        443961789906920193438943558542448758558063511601893254599],
      jn [73080545503852865775748650509186452286443576298334290991170522788282654365586304,
        28964560972922810377439493459034],
      jn [22874884839873539265765314361959556775958273825706868650172338531567915993417088,
        22994701635898074497617360469946423375422635444341],
      jn [4838539]],
    ![jn [76076951823167057280375439533192],
      jn [7356795547589768947123733887997852340559872907601072153986231176622765985240192,
        27592650534144839554838837144512752285962178976539987059485502381296001462902098,
        108],
      jn [63501505140055682599902367766222623185188751328824159142736566813379317330363136,
        421468476012803061488],
      jn [97157426737300828690764260750217],
      jn [85045376001943299397145223647871498941683994749399780020084842819013583082894465,
        1988714698829971616933067922755187447932057],
      jn [99097808523702453761090460149657993152675803471228890774269248359109654857913216,
        1816606756154224272617647885544646828366108930984463839664274],
      jn [84917476351717210221050979614203433271675252023389064305737154042922029887800576,
        1368059810895375048637446],
      jn [66471551620235]],
    ![jn [32144757249441596746992991757844378857120983545039162228914057242506388188963712,
        9399059231613579660785265886645470249859499921688835931497014254],
      jn [2532871894903085217600425619826507231573526351514641176784691567287611859408000,
        81537708070482231],
      jn [20814706026910400303097639733380291865872082697298342944986179032540192233767552,
        36859741996420483807768883673573813700209418023859],
      jn [1375696345880384345231],
      jn [44929997862783738352598142345329206382443629500442357236155654042084111084438400,
        102902914155961208],
      jn [1378072556671468090249],
      jn [24087473751097009868439135883808312237598448198625724938049030582178030229660928,
        1175528237685624156237152438568611914069863404529859288435736515886941040865388,
        305652],
      jn [17915532632254365877427750190748573872959316690849889467300775964554762831532928,
        7071426018779983002304563832]],
    ![jn [458812706573411847524741987485916107560893476908852352],
      jn [24945762833179358579964137042390808934629892724580759303346484353],
      jn [363008346158559609532578701989575442031265689917473664],
      jn [84110997890006999268042758720715540388366212252487829966203394080505471722595456,
        33365089447528016719707310592547013290942162453531],
      jn [1889919906050416289488913862636659054453303359506103165824],
      jn [72447236693946517935323924536283483909119037718140233956754428568275311570461568,
        511329484297708745157013641097474725345371577152922766283277013528763571155],
      jn [91827000676999735402995096921152671039479916049187805029535945623161734873748736,
        37810867196112567654285969473096150560234611392408898248845936018448235153100383,
        351743],
      jn [102177842957375354614787863245313201334640492570019639718192437818499]],
    ![jn [18350559936945920224813904738705912044771353037216739914328995670684192133883008,
        93242923485290076420713882513292816],
      jn [14364839502530773746472138584103761409702924715980000110630640369178251803235456,
        22950824480179253752818790185002],
      jn [24670087492368478142148355344876192058811830723573966281388191913872265565455104,
        421468142142521992887],
      jn [0],
      jn [80104066583338392517982693059474400217284702221641266556744592585106982977422208,
        7071434415407181339750116516],
      jn [0],
      jn [0],
      jn [0]]]

theorem certs_ok : ∀ i j : Fin 8, combo (decode 64 (certNat i j)) = tgt i j := by
  decide +kernel

theorem evalF_tgt (i j : Fin 8) (x : Fin 8 → Fin 8 → R) :
    evalF (tgt i j) x = x i j - ∑ k, (tM k i j : R) * x 7 (freeIdx k) := by
  simp only [evalF, tgt, Int.cast_sub, sub_mul, sum_sub_distrib]
  congr 1
  · rw [sum_eq_single i (fun p _ hp => by simp [hp]) (by simp)]
    rw [sum_eq_single j (fun q _ hq => by simp [hq]) (by simp)]
    simp
  · rw [sum_eq_single 7 (fun p _ hp => by simp [hp]) (by simp)]
    simp only [if_true, Int.cast_sum, sum_mul]
    rw [sum_comm]
    refine sum_congr rfl fun k _ => ?_
    rw [sum_eq_single (freeIdx k) (fun q _ hq => by simp [hq]) (by simp)]
    simp

/-- **The commutant of `S₅` on `H₁(Bring)`**: an endomorphism of `R⁸` commuting with the
Riera–Rodríguez generators `α`, `β` is `Σₖ fₖ Mₖ`, where `fₖ` is its entry at `(7, freeIdx k)`.
Over any commutative ring. -/
theorem eq_of_commute {X : Module.End R (Fin 8 → R)} (hA : X * op tA = op tA * X)
    (hB : X * op tB = op tB * X) :
    X = ∑ k, ent X 7 (freeIdx k) • op (tM k) := by
  have hx : ∀ n, evalF (cformCode n) (ent X) = 0 := by
    intro n
    rw [cformCode, evalF_cform]
    split_ifs
    · exact sub_eq_zero.2 (comm_entry hA _ _)
    · exact sub_eq_zero.2 (comm_entry hB _ _)
  have hent : ∀ i j, ent X i j = ∑ k, (tM k i j : R) * ent X 7 (freeIdx k) := fun i j => by
    have := evalF_combo_eq_zero hx (decode 64 (certNat i j))
    rw [certs_ok, evalF_tgt] at this
    exact sub_eq_zero.1 this
  refine LinearMap.ext fun v => funext fun i => ?_
  rw [apply_eq_sum, LinearMap.sum_apply, Finset.sum_apply]
  rw [sum_congr rfl fun j _ => by rw [hent i j]]
  simp only [LinearMap.smul_apply, Pi.smul_apply, op_apply, smul_eq_mul, sum_mul, mul_sum]
  rw [sum_comm]
  exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring
/-! ## The commutant is spanned by `M₀, …, M₃`, which commute with `S₅` -/

theorem tM_commute_tA : ∀ k, tmul (tM k) tA = tmul tA (tM k) := by decide +kernel

theorem tM_commute_tB : ∀ k, tmul (tM k) tB = tmul tB (tM k) := by decide +kernel

/-- `Mₖ` commutes with `α` and `β`. -/
theorem op_tM_commute (k : Fin 4) :
    (op (tM k) : Module.End R _) * op tA = op tA * op (tM k) ∧
      (op (tM k) : Module.End R _) * op tB = op tB * op (tM k) := by
  rw [← op_mul, ← op_mul, ← op_mul, ← op_mul, tM_commute_tA, tM_commute_tB]
  exact ⟨rfl, rfl⟩

/-- `M₃` is the identity. -/
theorem op_tM3 : (op (tM 3) : Module.End R (Fin 8 → R)) = 1 := by
  refine LinearMap.ext fun v => funext fun i => ?_
  rw [op_apply, Module.End.one_apply]
  have h : ∀ i j : Fin 8, tM 3 i j = if i = j then 1 else 0 := by decide
  simp [h]

/-- The free entries recover the coefficients: `(Mₖ)₇,f(l) = δₖₗ`. -/
theorem tM_free : ∀ k l, tM k 7 (freeIdx l) = if k = l then 1 else 0 := by decide

theorem ent_sum (g : Fin 4 → R) (l : Fin 4) :
    ent (∑ k, g k • (op (tM k) : Module.End R (Fin 8 → R))) 7 (freeIdx l) = g l := by
  simp only [ent, LinearMap.sum_apply, Finset.sum_apply, LinearMap.smul_apply, Pi.smul_apply,
    smul_eq_mul]
  have : ∀ k, (op (tM k) : Module.End R (Fin 8 → R)) (fun m => if freeIdx l = m then 1 else 0) 7 =
      ((tM k 7 (freeIdx l) : ℤ) : R) := fun k => op_basis _ _ _
  simp only [this, tM_free]
  simp

/-- The coefficients of a combination of `M₀, …, M₃` are unique. -/
theorem coeff_unique {g h : Fin 4 → R}
    (e : ∑ k, g k • (op (tM k) : Module.End R (Fin 8 → R)) = ∑ k, h k • op (tM k)) : g = h := by
  funext l
  rw [← ent_sum g l, e, ent_sum]

/-! ## The algebra: products of `M₀, …, M₃` -/

/-- Structure constants: `MₐMᵦ = Σ_c s(a, b, c) M_c`. -/
def sc : Fin 4 → Fin 4 → Fin 4 → ℤ :=
  ![![![0, 0, 0, -1], ![1, -1, 2, 1], ![0, -1, 1, 1], ![1, 0, 0, 0]],
    ![![0, 1, -2, 2], ![0, 1, 0, 0], ![0, 1, 1, -1], ![0, 1, 0, 0]],
    ![![1, 1, -1, 1], ![0, 0, 0, 0], ![0, 0, 1, 0], ![0, 0, 1, 0]],
    ![![1, 0, 0, 0], ![0, 1, 0, 0], ![0, 0, 1, 0], ![0, 0, 0, 1]]]

/-- The coefficient polynomials of `u(f)²`. -/
def qf (f : Fin 4 → R) : Fin 4 → R :=
  ![f 0 * (f 1 + f 2 + 2 * f 3), f 1 * (f 1 + f 2 + 2 * f 3), f 2 * (f 1 + f 2 + 2 * f 3),
    -f 0 ^ 2 + 3 * f 0 * f 1 + 2 * f 0 * f 2 - f 1 * f 2 + f 3 ^ 2]

theorem sum_sc (f : Fin 4 → R) (c : Fin 4) :
    ∑ a, ∑ b, f a * f b * (sc a b c : R) = qf f c := by
  fin_cases c <;> simp only [Fin.sum_univ_four]
  · show (f 0 * f 0 * ((0 : ℤ) : R) + f 0 * f 1 * ((1 : ℤ) : R) +
          f 0 * f 2 * ((0 : ℤ) : R) + f 0 * f 3 * ((1 : ℤ) : R)) +
        (f 1 * f 0 * ((0 : ℤ) : R) + f 1 * f 1 * ((0 : ℤ) : R) +
          f 1 * f 2 * ((0 : ℤ) : R) + f 1 * f 3 * ((0 : ℤ) : R)) +
        (f 2 * f 0 * ((1 : ℤ) : R) + f 2 * f 1 * ((0 : ℤ) : R) +
          f 2 * f 2 * ((0 : ℤ) : R) + f 2 * f 3 * ((0 : ℤ) : R)) +
        (f 3 * f 0 * ((1 : ℤ) : R) + f 3 * f 1 * ((0 : ℤ) : R) +
          f 3 * f 2 * ((0 : ℤ) : R) + f 3 * f 3 * ((0 : ℤ) : R)) =
        f 0 * (f 1 + f 2 + 2 * f 3)
    push_cast; ring
  · show (f 0 * f 0 * ((0 : ℤ) : R) + f 0 * f 1 * ((-1 : ℤ) : R) +
          f 0 * f 2 * ((-1 : ℤ) : R) + f 0 * f 3 * ((0 : ℤ) : R)) +
        (f 1 * f 0 * ((1 : ℤ) : R) + f 1 * f 1 * ((1 : ℤ) : R) +
          f 1 * f 2 * ((1 : ℤ) : R) + f 1 * f 3 * ((1 : ℤ) : R)) +
        (f 2 * f 0 * ((1 : ℤ) : R) + f 2 * f 1 * ((0 : ℤ) : R) +
          f 2 * f 2 * ((0 : ℤ) : R) + f 2 * f 3 * ((0 : ℤ) : R)) +
        (f 3 * f 0 * ((0 : ℤ) : R) + f 3 * f 1 * ((1 : ℤ) : R) +
          f 3 * f 2 * ((0 : ℤ) : R) + f 3 * f 3 * ((0 : ℤ) : R)) =
        f 1 * (f 1 + f 2 + 2 * f 3)
    push_cast; ring
  · show (f 0 * f 0 * ((0 : ℤ) : R) + f 0 * f 1 * ((2 : ℤ) : R) +
          f 0 * f 2 * ((1 : ℤ) : R) + f 0 * f 3 * ((0 : ℤ) : R)) +
        (f 1 * f 0 * ((-2 : ℤ) : R) + f 1 * f 1 * ((0 : ℤ) : R) +
          f 1 * f 2 * ((1 : ℤ) : R) + f 1 * f 3 * ((0 : ℤ) : R)) +
        (f 2 * f 0 * ((-1 : ℤ) : R) + f 2 * f 1 * ((0 : ℤ) : R) +
          f 2 * f 2 * ((1 : ℤ) : R) + f 2 * f 3 * ((1 : ℤ) : R)) +
        (f 3 * f 0 * ((0 : ℤ) : R) + f 3 * f 1 * ((0 : ℤ) : R) +
          f 3 * f 2 * ((1 : ℤ) : R) + f 3 * f 3 * ((0 : ℤ) : R)) =
        f 2 * (f 1 + f 2 + 2 * f 3)
    push_cast; ring
  · show (f 0 * f 0 * ((-1 : ℤ) : R) + f 0 * f 1 * ((1 : ℤ) : R) +
          f 0 * f 2 * ((1 : ℤ) : R) + f 0 * f 3 * ((0 : ℤ) : R)) +
        (f 1 * f 0 * ((2 : ℤ) : R) + f 1 * f 1 * ((0 : ℤ) : R) +
          f 1 * f 2 * ((-1 : ℤ) : R) + f 1 * f 3 * ((0 : ℤ) : R)) +
        (f 2 * f 0 * ((1 : ℤ) : R) + f 2 * f 1 * ((0 : ℤ) : R) +
          f 2 * f 2 * ((0 : ℤ) : R) + f 2 * f 3 * ((0 : ℤ) : R)) +
        (f 3 * f 0 * ((0 : ℤ) : R) + f 3 * f 1 * ((0 : ℤ) : R) +
          f 3 * f 2 * ((0 : ℤ) : R) + f 3 * f 3 * ((1 : ℤ) : R)) =
        -f 0 ^ 2 + 3 * f 0 * f 1 + 2 * f 0 * f 2 - f 1 * f 2 + f 3 ^ 2
    push_cast; ring

/-- The structure constants, checked on the integer tables. -/
theorem tmul_tM : ∀ a b, tmul (tM a) (tM b) = fun i j => ∑ c, sc a b c * tM c i j := by
  decide +kernel

theorem op_lincomb (g : Fin 4 → ℤ) :
    (op (fun i j => ∑ c, g c * tM c i j) : Module.End R (Fin 8 → R)) =
      ∑ c, (g c : R) • op (tM c) := by
  refine LinearMap.ext fun v => funext fun i => ?_
  simp only [op_apply, LinearMap.sum_apply, Finset.sum_apply, LinearMap.smul_apply,
    Pi.smul_apply, smul_eq_mul, Int.cast_sum, Int.cast_mul, sum_mul, mul_sum]
  rw [sum_comm]
  exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring

/-- The element `u(f) = Σ fₖ Mₖ` of the commutant. -/
def u (f : Fin 4 → R) : Module.End R (Fin 8 → R) := ∑ k, f k • op (tM k)

/-- `u(f)² = Σ_c Q_c(f) M_c`. -/
theorem u_mul_u (f : Fin 4 → R) :
    u f * u f = ∑ c, (∑ a, ∑ b, f a * f b * (sc a b c : R)) • op (tM c) := by
  have hab : ∀ a b, (op (tM a) : Module.End R (Fin 8 → R)) * op (tM b) =
      ∑ c, (sc a b c : R) • op (tM c) := fun a b => by
    rw [← op_mul, tmul_tM, op_lincomb]
  simp only [u, sum_mul, mul_sum, smul_mul_smul_comm, hab, smul_sum, smul_smul,
    Finset.sum_smul]
  conv_lhs => enter [2, b]; rw [sum_comm]
  conv_lhs => rw [sum_comm]
  exact sum_congr rfl fun _ _ => sum_comm

theorem u_mul_u' (f : Fin 4 → R) : u f * u f = ∑ c, qf f c • op (tM c) := by
  rw [u_mul_u]; exact sum_congr rfl fun c _ => by rw [sum_sc]

/-- **`S₅`-invariant complex structures form a hyperboloid.** Over an ordered commutative ring,
`u(f)² = −1` exactly when `f₁ + f₂ + 2f₃ = 0` (no scalar part) and
`4f₀² − 12f₀f₁ − 8f₀f₂ + 4f₁f₂ − (f₁ + f₂)² = 4`, a form of signature `(1, 2)`. With
`eq_of_commute`, these are all the complex structures on `H₁(Bring, R)` commuting with `S₅`. -/
theorem u_sq_eq_neg_one_iff [LinearOrder R] [IsStrictOrderedRing R] (f : Fin 4 → R) :
    u f * u f = -1 ↔ f 1 + f 2 + 2 * f 3 = 0 ∧
      4 * f 0 ^ 2 - 12 * f 0 * f 1 - 8 * f 0 * f 2 + 4 * f 1 * f 2 - (f 1 + f 2) ^ 2 = 4 := by
  have hneg : (-1 : Module.End R (Fin 8 → R)) =
      ∑ c, (![0, 0, 0, -1] : Fin 4 → R) c • op (tM c) := by
    rw [Fin.sum_univ_four, op_tM3]
    show _ = (0 : R) • _ + (0 : R) • _ + (0 : R) • _ + (-1 : R) • _
    rw [zero_smul, zero_smul, zero_smul, zero_add, zero_add, zero_add]
    exact (neg_one_smul R _).symm
  rw [u_mul_u', hneg]
  constructor
  · intro h
    have hc := congrFun (coeff_unique h)
    have h0 : f 0 * (f 1 + f 2 + 2 * f 3) = 0 := hc 0
    have h1 : f 1 * (f 1 + f 2 + 2 * f 3) = 0 := hc 1
    have h2 : f 2 * (f 1 + f 2 + 2 * f 3) = 0 := hc 2
    have h3 : -f 0 ^ 2 + 3 * f 0 * f 1 + 2 * f 0 * f 2 - f 1 * f 2 + f 3 ^ 2 = -1 := hc 3
    have hs : f 1 + f 2 + 2 * f 3 = 0 := by
      by_contra hs
      have e0 := (mul_eq_zero.1 h0).resolve_right hs
      have e1 := (mul_eq_zero.1 h1).resolve_right hs
      have e2 := (mul_eq_zero.1 h2).resolve_right hs
      rw [e0, e1, e2] at h3
      nlinarith [sq_nonneg (f 3)]
    refine ⟨hs, ?_⟩
    have h3' : 2 * f 3 = -(f 1 + f 2) := by linear_combination hs
    linear_combination (-4) * h3 + (2 * f 3 - (f 1 + f 2)) * h3'
  · rintro ⟨hs, hq⟩
    refine sum_congr rfl fun c _ => ?_
    congr 1
    have h3' : 2 * f 3 = -(f 1 + f 2) := by linear_combination hs
    fin_cases c
    · show f 0 * (f 1 + f 2 + 2 * f 3) = 0; rw [hs, mul_zero]
    · show f 1 * (f 1 + f 2 + 2 * f 3) = 0; rw [hs, mul_zero]
    · show f 2 * (f 1 + f 2 + 2 * f 3) = 0; rw [hs, mul_zero]
    · show -f 0 ^ 2 + 3 * f 0 * f 1 + 2 * f 0 * f 2 - f 1 * f 2 + f 3 ^ 2 = -1
      have h4 : (4 : R) * (-f 0 ^ 2 + 3 * f 0 * f 1 + 2 * f 0 * f 2 - f 1 * f 2 + f 3 ^ 2 + 1) =
          0 := by
        linear_combination (-1 : R) * hq + (2 * f 3 - (f 1 + f 2)) * h3'
      have h4' := (mul_eq_zero.1 h4).resolve_left four_ne_zero
      linear_combination h4'


/-! ## Compatibility with the intersection form -/

/-- The intersection form `ω(v, w) = Σ Cᵢⱼ vᵢ wⱼ` on `H₁(Bring, R)`. -/
def omega : (Fin 8 → R) →ₗ[R] (Fin 8 → R) →ₗ[R] R :=
  LinearMap.mk₂ R (fun v w => ∑ i, ∑ j, (tC i j : R) * v i * w j)
    (fun v v' w => by simp only [Pi.add_apply, mul_add, add_mul, sum_add_distrib])
    (fun c v w => by
      simp only [Pi.smul_apply, smul_eq_mul, mul_sum]
      exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring)
    (fun v w w' => by simp only [Pi.add_apply, mul_add, sum_add_distrib])
    (fun c v w => by
      simp only [Pi.smul_apply, smul_eq_mul, mul_sum]
      exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring)

theorem omega_apply (v w : Fin 8 → R) :
    omega v w = ∑ i, ∑ j, (tC i j : R) * v i * w j := rfl

/-- The table of `Mᵀ C + C M`. -/
def skewDefect (M : Fin 8 → Fin 8 → ℤ) : Fin 8 → Fin 8 → ℤ :=
  fun i j => ∑ k, M k i * tC k j + ∑ k, tC i k * M k j

/-- `Mₖᵀ C + C Mₖ = tₖ C` with `t = (0, 1, 1, 2)`. -/
theorem skewDefect_tM :
    ∀ k, skewDefect (tM k) = fun i j => (![0, 1, 1, 2] : Fin 4 → ℤ) k * tC i j := by
  decide +kernel

theorem omega_op (M : Fin 8 → Fin 8 → ℤ) (v w : Fin 8 → R) :
    omega (op M v) w + omega v (op M w) =
      ∑ i, ∑ j, (skewDefect M i j : R) * v i * w j := by
  simp only [omega_apply, op_apply, skewDefect, Int.cast_add, Int.cast_sum, Int.cast_mul,
    add_mul, sum_mul, mul_sum, sum_add_distrib]
  congr 1
  · conv_lhs => rw [sum_comm]; enter [2, j]; rw [sum_comm]
    conv_lhs => rw [sum_comm]
    exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring
  · refine sum_congr rfl fun i _ => ?_
    rw [sum_comm]
    refine sum_congr rfl fun j _ => sum_congr rfl fun k _ => by ring

theorem omega_op_tM (k : Fin 4) (v w : Fin 8 → R) :
    omega (op (tM k) v) w + omega v (op (tM k) w) =
      ((![0, 1, 1, 2] : Fin 4 → ℤ) k : R) * omega v w := by
  rw [omega_op, skewDefect_tM, omega_apply, mul_sum]
  refine sum_congr rfl fun i _ => ?_
  rw [mul_sum]
  refine sum_congr rfl fun j _ => ?_
  push_cast; ring

/-- **The commutant is `ω`-skew up to its scalar part**:
`ω(u v, w) + ω(v, u w) = (f₁ + f₂ + 2f₃) ω(v, w)`. -/
theorem omega_u (f : Fin 4 → R) (v w : Fin 8 → R) :
    omega (u f v) w + omega v (u f w) = (f 1 + f 2 + 2 * f 3) * omega v w := by
  simp only [u, LinearMap.sum_apply, LinearMap.smul_apply, map_sum, map_smul,
    smul_eq_mul]
  rw [← sum_add_distrib]
  simp only [← mul_add, omega_op_tM, Fin.sum_univ_four]
  show f 0 * (((0 : ℤ) : R) * _) + f 1 * (((1 : ℤ) : R) * _) + f 2 * (((1 : ℤ) : R) * _) +
    f 3 * (((2 : ℤ) : R) * _) = _
  push_cast; ring

/-- **Every `S₅`-invariant complex structure preserves the intersection form.** If `u(f)² = −1`
then `ω(u v, u w) = ω(v, w)`. -/
theorem omega_u_u [LinearOrder R] [IsStrictOrderedRing R] (f : Fin 4 → R)
    (h : u f * u f = -1) (v w : Fin 8 → R) : omega (u f v) (u f w) = omega v w := by
  have hs := ((u_sq_eq_neg_one_iff f).1 h).1
  have e := omega_u f v (u f w)
  rw [hs, zero_mul, ← Module.End.mul_apply, h] at e
  simp only [LinearMap.neg_apply, Module.End.one_apply, map_neg] at e
  linear_combination e

end BringSymmetricLocus
