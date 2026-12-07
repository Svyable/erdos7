# Erdős Problem #7: odd distinct covering systems

**Status: open. This repository does not contain a proof resolving Problem #7.** It contains exploratory Lean files, some with unproved axioms or `sorry`, and an independent checked finite-period arithmetic reduction.

The question is whether finitely many residue classes cover all integers when the moduli are **pairwise distinct, odd, and greater than one**. See the [problem statement](https://www.erdosproblems.com/7) and its [Formal Conjectures translation](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/ErdosProblems/7.lean). Pairwise distinct is weaker than requiring that no modulus divide another. The divisibility-antichain variant is not the official formulation and is already ruled out for moduli greater than one by [Balister et al., Theorem 1.2](https://arxiv.org/abs/1811.03547).

## Scope warning for the old Lean development

- `Erdos7/Defs.lean` uses divisibility incomparability and **allows modulus 1**. The singleton `0 mod 1` passes the written fields and covers every integer. Thus the negation in `Erdos7/Statement.lean` is false *as encoded*, not a disproof of the mathematical conjecture.
- `Erdos7/Computational/BoundsImport.lean` declares computational estimates as axioms; it does not verify them. In particular the modulus-1 singleton falsifies the claimed density bound ≤0.95 and the no-small-antichain axiom. The general antichain-size lemma in `Erdos7/Glue/AntichainBounds.lean` is also false: all integers strictly between M/2 and M inclusive are an antichain, of size M−⌊M/2⌋.
- Do not use `Erdos7.Main` as a verified result. The old source is retained for audit; no Lean build success is asserted here. A replacement needs the correct statement and independent proofs, not a renaming of the old theorem.

## Exact finite-period screen

[Prime-power CRT capacity](docs/PERIOD-CAPACITY.md) gives an elementary necessary condition for a possible odd distinct cover; unlike the old probabilistic heuristic, it uses independence only across coprime prime-power periods. With Node.js:

    node scripts/period-capacity.mjs 45045

This exact arithmetic replay excludes every odd period below 45,045 by this condition. At 45,045 the test no longer excludes, which is **not a covering system or a general proof**. Related established and more specialized results are cited in the note.
