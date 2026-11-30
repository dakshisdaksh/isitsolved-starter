# e + π: verified partial results

e + π is not known to be irrational. This folder does **not** claim to settle it. It holds checkable partial results, each labelled PROVED, COMPUTED or CONJECTURED in [REPORT.md](REPORT.md):

- **10⁷ digits** of e + π (COMPUTED): a rigorous MPFR enclosure (rounded down and up) and an independent mpmath run agree on every digit.
- **Rational bound** (PROVED, given MPFR's correct rounding): if e + π = p/q then q > 10^5,000,038, from 9,701,593 certified continued-fraction terms.
- **Algebraic bounds** (PROVED by exact LLL lattice certificates): no integer polynomial of degree ≤ 8 with coefficient norm ≤ 10^11,137 vanishes at e + π (Bailey 1988: 10⁹); also degree ≤ 16/32/64/100 with norms 10^601 / 10^601 / 10^300 / 10^198.
- **A failed proof attempt** (Stage 3): type-II Hermite–Padé forms for (eᶻ, arctan z) grow like 10^(cN²) instead of tending to 0, with a precise statement of why this route can't certify irrationality.
- **Lean** (kernel-checked, standard axioms only): `lean/EPlusPiDenominator.lean` proves that e + π = p/q with q > 0 forces q ≥ 37,445. It was compiled with Lean v4.33.1 and Mathlib v4.33.1, the versions pinned in `../../lean`.

Rerun everything with the commands in REPORT.md, section "Reproduction".
