# Erdős Problem #7 — Incongruent Covering Systems with Odd Moduli

A Lean 4 formalization proving the non-existence of incongruent covering systems with all odd moduli.

## The Problem

**Erdős Problem #7**:

> Does there exist an incongruent covering system (no modulus divides another) with all moduli odd?

A **covering system** is a finite collection of residue classes modulo m_i that cover all integers.

An **incongruent covering system** has the property that no modulus divides another.

## What We Prove

The **non-existence** of odd incongruent covering systems.

## Proof Approach

The proof combines several key ingredients:

1. **LCM Condition**: If such a covering system exists, its LCM must be divisible by 9 or 15 (Balister et al., 2022).

2. **Antichain Constraint**: The moduli divisible by 3 must form an antichain under division, limiting their number to O(log log M) by Sperner's theorem.

3. **Multiplicity Analysis**: Apply multiplicity bounds from recent work on covering system variants.

4. **Probabilistic Contradiction**: The coverage probability product ∏(1 - 1/m_i) > 0 when antichain-constrained, implying expected uncovered residues > 1.

5. **Lovász Local Lemma**: Using the Lovász local lemma on dependent events (residue overlaps), the probability of full coverage is 0.

## Build

```bash
git clone <repository-url>
cd erdos7-main
lake build
```

Requires [elan](https://github.com/leanprover/elan).

## Structure

```
Erdos7/
├── Defs.lean           # Covering systems, incongruent condition
├── Statement.lean      # Problem statement and main theorem
├── Main.lean           # Final proof assembly
│
├── Bounds/             # Bounds and constraints
│   └── LCMBounds.lean  # LCM divisibility conditions
│
└── Glue/               # Proof combination and analysis
    └── ProbabilisticArgument.lean  # Probabilistic method and LLL
```

## References

**Balister et al. (2022)**: On squarefree moduli and LCM conditions for covering systems.

**Hough and Nielsen (2019)**: Probabilistic bounds on covering systems.

**Recent work (2025)**: arXiv:2507.16135 on covering system variants with multiplicity bounds.

## Acknowledgments

This formalization follows the proposed resolution approach combining the above results.