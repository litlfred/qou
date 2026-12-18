/*
 * qou-exact.js — exact rational arithmetic for simulator pages (BigInt).
 *
 *   const { Q } = QouExact;
 *   const q = Q.parse("4/3");            // also "1.2", "-5", 7, 7n
 *   const h2 = q.sub(q.inv()).pow(2);    // (q - 1/q)^2 = 49/144, exact
 *   h2.toString();                       // "49/144"  (what getData returns)
 *   h2.toNumber();                       // 0.3402...  (only for drawing)
 *
 * A page computes every algebraic value with Q and turns it into a JS number
 * only when it writes an SVG coordinate. getData returns the "p/q" strings, so
 * a Python mirror (sympy Rational) can compare them character for character.
 * Loaded as a classic script: window.QouExact (also globalThis in Node).
 */
(function (root) {
  const abs = (a) => (a < 0n ? -a : a);
  const gcd = (a, b) => { a = abs(a); b = abs(b); while (b) [a, b] = [b, a % b]; return a; };

  class Q {
    constructor(p, q = 1n) {
      p = BigInt(p); q = BigInt(q);
      if (q === 0n) throw new RangeError("QouExact: zero denominator");
      if (q < 0n) { p = -p; q = -q; }
      const g = gcd(p, q) || 1n;
      this.p = p / g; this.q = q / g;
      Object.freeze(this);
    }
    static of(x) { return x instanceof Q ? x : Q.parse(x); }
    /** "a/b", "-a", "1.25", a JS integer or a BigInt. Never a float with a fraction part. */
    static parse(s) {
      if (s instanceof Q) return s;
      if (typeof s === "bigint") return new Q(s);
      if (typeof s === "number") {
        if (!Number.isInteger(s)) throw new TypeError(`QouExact: ${s} is not exact; pass "p/q"`);
        return new Q(BigInt(s));
      }
      const t = String(s).trim();
      let m = /^([+-]?\d+)\s*\/\s*(\d+)$/.exec(t);
      if (m) return new Q(BigInt(m[1]), BigInt(m[2]));
      m = /^([+-]?)(\d*)\.?(\d*)$/.exec(t);
      if (m && (m[2] || m[3])) {
        const digits = BigInt((m[2] || "0") + (m[3] || ""));
        return new Q(m[1] === "-" ? -digits : digits, 10n ** BigInt(m[3].length));
      }
      throw new TypeError(`QouExact: cannot read "${s}" as a rational`);
    }
    add(b) { b = Q.of(b); return new Q(this.p * b.q + b.p * this.q, this.q * b.q); }
    sub(b) { b = Q.of(b); return new Q(this.p * b.q - b.p * this.q, this.q * b.q); }
    mul(b) { b = Q.of(b); return new Q(this.p * b.p, this.q * b.q); }
    div(b) { b = Q.of(b); return new Q(this.p * b.q, this.q * b.p); }
    neg() { return new Q(-this.p, this.q); }
    inv() { return new Q(this.q, this.p); }
    pow(n) { let r = new Q(1n), b = this; if (n < 0) { b = b.inv(); n = -n; } for (let i = 0; i < n; i++) r = r.mul(b); return r; }
    cmp(b) { b = Q.of(b); const d = this.p * b.q - b.p * this.q; return d < 0n ? -1 : d > 0n ? 1 : 0; }
    eq(b) { return this.cmp(b) === 0; }
    isZero() { return this.p === 0n; }
    /** Display and drawing only. */
    toNumber() {
      const s = 10n ** 30n;
      return Number((this.p * s) / this.q) / 1e30;
    }
    toString() { return this.q === 1n ? `${this.p}` : `${this.p}/${this.q}`; }
    /** Unicode label, e.g. "4/3". */
    label() { return this.toString().replace("-", "−"); }
  }

  root.QouExact = { Q, gcd };
})(typeof window !== "undefined" ? window : globalThis);
