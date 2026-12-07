# Prime-power CRT capacity for an odd distinct cover

If M is a positive common multiple of the moduli, testing coverage modulo M is necessary and sufficient for coverage of all integers. Each modulus is a divisor d>1 of M and each can occur at most once. For an upper bound one may assume every such divisor is used: add arbitrary residue classes for unused divisors, which does not decrease coverage.

Let D_p=p^e be the exact prime powers in M. In Z/D_p, the union of classes with p-power moduli occupies at most B_p=Σ_{j=1}^e D_p/p^j residues by the union bound. For odd p, B_p<D_p. By CRT, the number of residues modulo M **outside the union of all single-prime classes** is at least Π_p(D_p−B_p). Other divisors, those supported on at least two primes, can fill at most Σ_d M/d of these missing residues. Hence the following is necessary for coverage:

    Π_(p^e||M) [p^e − Σ_(j=1..e) p^(e−j)]
      ≤ Σ_(d|M, d has at least two distinct prime factors) M/d.

This is valid for divisibility chains, unlike the old antichain-only model. It neither assumes dependencies among non-coprime classes vanish nor imports any computational assertion as an axiom. Ordinary density gives covered-residue upper bound Σ_(d>1)M/d; the CRT upper bound is at least as strong by the union bound on the product space. For M=105, the density bound is 87, while the CRT bound is 73. For M=1, no modulus greater than one divides M, so no cover exists.

Run `node scripts/period-capacity.mjs 45045`. The exact BigInt calculation shows zero survivors below 45,045. The latter is the first period not excluded by this particular inequality; it is not a witness. The script may screen larger bounded intervals up to 1,000,000 and checks the arithmetic at M=105. The progression conditions are not replaced by an independence assumption.

This is a simple finite screen and definition audit, not a strongest-known bound, novelty claim, or Lean proof. For primary prior progress see [Hough–Nielsen](https://doi.org/10.4171/JEMS/915), and [Balister, Bollobás, Morris, Sahasrabudhe, and Tiba](https://arxiv.org/abs/1811.03547), who prove much deeper restrictions including that 9 or 15 divides the least common multiple. The [live problem page](https://www.erdosproblems.com/7) distinguishes the open distinct problem from the divisibility-antichain variant.
