import { remark } from "../../schema/builders";

export default remark({
  label: "rem:rh-spectral-dual-dictionary",
  title: "A spectral dual for each open gap: periods against Frobenius, zeros against primes",
  interprets: "conj:classical-riemann-hypothesis",
  uses: [
    "conj:classical-riemann-hypothesis",
    "rem:rh-mertens-convolution-form",
  ],
  lean: {
    ref: "qou:QOU.Transcendental.Zeta.GammaGaussSpectralDual.gammaTate_of_gaussTate",
    validation: "leanok",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-04", body: "Owner request (thread \"Restate RH inside QOU in Lean\", 2026-12-04 4:26 PM ET): \"can we use spectral dual formulation to help reformulate open gaps and then attack? ... they all should have a spectral dual\". Rohrlich–Lang attacked in dual form: shared Beta-system algebra proved on both sides (MathlibExt.BetaSystem, MathlibExt.GaussSumSpectralDual, QOU.Transcendental.Zeta.GammaGaussSpectralDual); reflection instance of Deligne/Koblitz–Ogus proved; Stickelberger, Deligne, Hasse–Davenport, Weil's Kloosterman bound cited classes; Rohrlich balanced form and Linnik–Selberg named conjectures, no instance. Cross-wired with QOU.BringsSurface.BringSelbergZetaFormal (Selberg zeta of Bring's surface as divided-power q-Pochhammer geodesic product, systole trace 27 + 45 phi), QOU.BringsSurface.QRHExplicitFormulaAndReebPeriodicity (balanced [2m]_q -> 2m trivial-zero weights and cyclotomic-6 Reeb periodicity falsification, bean qou-qspc), and QOU.Transcendental.MathlibExt.HadamardZeroFree (exists_polynomial_of_zeroFree)." },
    { kind: "status", date: "2026-12-23", body: "Koblitz–Ogus criterion proved in Lean, replacing the cited class DeligneKoblitzOgus: gammaTateType_of_isBalanced (QOU.Transcendental.Zeta.GammaGaussSpectralDual.GammaTateTypeOfIsBalanced), from the odd-distribution theorem OddDistribution.sum_smul_eq_zero (MathlibExt.OddDistribution, Yamamoto/Kubert) and L(1, chi) ≠ 0. The cited class StickelbergerTateType is removed as well: it asked for balance over every finite field, which is false when p is not 1 mod N (exists_gaussTateType_not_isBalanced, N = 5, q = 16). The correct criterion is proved for every finite field (gaussTateType_iff, from Stickelberger.gauss_monomial_iff in MathlibExt.Stickelberger), and gammaTate_of_gaussTate is unconditional for p = 1 mod N." },
  ],
  cites: ["weil1952-jacobi", "stickelberger1890", "koblitz-ogus1979", "deligne-milne-ogus-shih1982", "das2000", "kubert1979", "yamamoto1966", "hasse-davenport1934", "weil1948-kloosterman", "estermann1961", "kuznetsov1980", "selberg1965"],
  tags: ["riemann-hypothesis", "spectral-duality", "gamma-function", "gauss-sums", "rohrlich-lang", "selberg", "speculative"],
});
