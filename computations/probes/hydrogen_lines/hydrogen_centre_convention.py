"""Centre-of-gravity convention test for H-alpha and H-beta, from the resolved NIST ASD H I lines
(doi:10.18434/T4W30F, retrieved 2026-12-12). Level labels are assigned from energies and Aki (J not printed in the PDF text).
Compares (a) degeneracy-weighted level centroid, (b) optically thin line-weighted centre (weight g_k*A_ki, photon rate; and times sigma, energy rate)
against the NIST unresolved level centres (n=2 82259.158, n=3 97492.304, n=4 102823.904 cm^-1)."""
from pathlib import Path

from mpmath import mp, mpf
from qou_substrate.witness import WitnessBuilder
with mp.workdps(30):  # scoped precision, no global mp.dps assignment
    L2 = {"2p1/2": (mpf("82258.9191133"), 2), "2s1/2": (mpf("82258.9543992821"), 2), "2p3/2": (mpf("82259.2850014"), 4)}
    U3 = {"3p1/2": (mpf("97492.211200"), 2), "3s1/2": (mpf("97492.221701"), 2), "3d3/2": (mpf("97492.319433"), 4), "3p3/2": (mpf("97492.319611"), 4), "3d5/2": (mpf("97492.355566"), 6)}
    LINES3 = [("2p1/2", "3s1/2", "2.1046e6"), ("2p1/2", "3d3/2", "5.3877e7"), ("2s1/2", "3p1/2", "2.2449e7"), ("2s1/2", "3p3/2", "2.2448e7"),
              ("2p3/2", "3s1/2", "4.2097e6"), ("2p3/2", "3d3/2", "1.0775e7"), ("2p3/2", "3d5/2", "6.4651e7")]
    U4 = {"4p1/2": (mpf("102823.8485825"), 2), "4s1/2": (mpf("102823.8530211"), 2), "4d3/2": (mpf("102823.894250"), 4), "4p3/2": (mpf("102823.8943175"), 4), "4d5/2": (mpf("102823.9094871"), 6)}
    LINES4 = [("2p1/2", "4s1/2", "8.5941e5"), ("2p1/2", "4d3/2", "1.7188e7"), ("2s1/2", "4p1/2", "9.6682e6"), ("2s1/2", "4p3/2", "9.668e6"),
              ("2p3/2", "4d3/2", "3.4375e6"), ("2p3/2", "4d5/2", "2.0625e7")]  # 2p3/2->4s Aki not printed in the file: omitted
    def run(U, LINES, unres_up, label):
        cen = lambda D: sum(E * g for E, g in D.values()) / sum(g for _, g in D.values())
        sig_deg = cen(U) - cen(L2)
        num_p = num_e = den = mpf(0)
        for lo, up, A in LINES:
            s = U[up][0] - L2[lo][0]; w = U[up][1] * mpf(A)
            num_p += w * s; den += w; num_e += w * s * s
        sig_ph = num_p / den; sig_en = num_e / num_p
        unres = unres_up - mpf("82259.158")
        r = dict(line=label, unresolved_NIST=mp.nstr(unres, 12), degeneracy_centroid=mp.nstr(sig_deg, 12), line_weighted_photon=mp.nstr(sig_ph, 12), line_weighted_energy=mp.nstr(sig_en, 12),
                 deg_minus_unres_rel=mp.nstr(sig_deg / unres - 1, 4), photon_minus_unres_rel=mp.nstr(sig_ph / unres - 1, 4), energy_minus_unres_rel=mp.nstr(sig_en / unres - 1, 4),
                 deg_minus_photon_rel=mp.nstr(sig_deg / sig_ph - 1, 4))
        print(r); return r
    out = [run(U3, LINES3, mpf("97492.304"), "H-alpha"), run(U4, LINES4, mpf("102823.904"), "H-beta (n=4 centroid lacks 4f; 2p3/2->4s omitted)")]
    # No substrate q enters: the inputs are NIST level centres only.
    # The degeneracy weights must exhaust each level: sum of (2j+1) over n = 2 n^2.
    # (The n=4 set lacks 4f by construction, so only n=2 and n=3 are complete.)
    witness = WitnessBuilder(
        "hydrogen-centre-convention",
        engine="mpmath",
        output_dir=Path(__file__).resolve().parent,
        _script_path=__file__,
    )
    for name, levels, n in (("n2_degeneracy_complete", L2, 2), ("n3_degeneracy_complete", U3, 3)):
        witness.add_assertion(name, str(sum(g for _, g in levels.values())), str(2 * n * n), tolerance="0")
    witness.save(extra={
        "q0Anchor": "independent",
        "q0AnchorReason": "NIST spectroscopic data only; no substrate parameter q enters",
        "rows": out,
    })
