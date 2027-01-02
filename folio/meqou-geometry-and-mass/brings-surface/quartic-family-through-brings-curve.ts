import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quartic-family-through-brings-curve",
  title: "A family of curves through Bring's curve, from quartic polynomials",
  lean: { ref: "qou:QOU.MassTheory.BringS4LegendreFamily.bring_jE" },
  proofs: ["prf:quartic-family-through-brings-curve"],
  uses: ["meqou-foundations:def:brings-surface", "thm:klein-and-bring-elliptic-quotient-j-invariants", "prop:bring-quotient-genus"],
  cites: ["braden-disney-hogg-2022", "riera-rodriguez-1992"],
  tags: ["bring", "elliptic-curve", "family-of-curves", "j-invariant"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "KG backfill (bean qou-1j0b, group 3). Lean: bring_jE and bring_jB are (c), stated with cleared denominators at (10, 40); jE_num_eq, jE_den_eq, jB_num_eq, jB_den_eq are the formulas in (b) over every commutative ring for the two cubics; bring_quartic_factor and bring_quartic_depressed are the algebra in (a); no_isogeny_at_cusps is the last step of (d), with the rule for Tate curves as a hypothesis; a5_no_one_dim_signature and s5_no_one_dim_signature are (e) for exactly four points, or one point on genus 1. Not in Lean: that the cubics are the quotients, the genus of the family, the splitting of the Jacobian. Lean also counts the components of the limit curves (s4_cusps_b1_genus), with the theorem on admissible covers as a hypothesis." },
  ],
});
