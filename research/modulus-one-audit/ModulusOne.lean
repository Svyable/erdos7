import Mathlib.Algebra.Ring.Parity
import Mathlib.Data.Int.ModEq

/-! The four definitions required by the literal local nonexistence statement, transcribed
from Erdos7/Defs.lean at 65267d00 with explicit current congruence syntax. This module does not import
the admitted proof path. It is not the official Erdős #7 statement. -/

/-- A residue class modulo m with representative a. -/
structure ResidueClass where
  modulus : ℕ
  representative : ℕ
  rep_valid : representative < modulus

/-- A finite collection of residue classes (may or may not cover ℤ). -/
structure ResidueClassCollection where
  classes : List ResidueClass

/-- A covering system is a collection that actually covers all integers. -/
def IsCoveringSystem (S : ResidueClassCollection) : Prop :=
  ∀ n : ℤ, ∃ r ∈ S.classes, n ≡ (r.representative : ℤ) [ZMOD (r.modulus : ℤ)]

/-- An incongruent collection has no modulus dividing another. -/
def ResidueClassCollection.IsIncongruent (S : ResidueClassCollection) : Prop :=
  ∀ r₁ ∈ S.classes, ∀ r₂ ∈ S.classes, r₁ ≠ r₂ → ¬(r₁.modulus ∣ r₂.modulus ∨ r₂.modulus ∣ r₁.modulus)

/-- A covering system with all odd moduli. -/
structure OddCoveringSystem where
  collection : ResidueClassCollection
  is_covering : IsCoveringSystem collection
  all_odd : ∀ r ∈ collection.classes, Odd r.modulus
  incongruent : collection.IsIncongruent

namespace Erdos7SpecAudit

/-- The literal local structure permits the singleton residue class zero modulo one. -/
theorem literal_nonexistence_false : ¬ (¬ ∃ _S : OddCoveringSystem, True) := by
  let r : ResidueClass := ⟨1, 0, by decide⟩
  let C : ResidueClassCollection := ⟨[r]⟩
  have hc : IsCoveringSystem C := by
    intro n
    refine ⟨r, by simp [C], ?_⟩
    change n ≡ 0 [ZMOD 1]
    exact Int.modEq_one
  have ho : ∀ s ∈ C.classes, Odd s.modulus := by
    intro s hs
    have he : s = r := by simpa [C] using hs
    subst s
    exact ⟨0, by decide⟩
  have hi : C.IsIncongruent := by
    intro a ha b hb hne
    have ea : a = r := by simpa [C] using ha
    have eb : b = r := by simpa [C] using hb
    exact False.elim (hne (ea.trans eb.symm))
  intro h
  exact h ⟨⟨C, hc, ho, hi⟩, trivial⟩

#print axioms literal_nonexistence_false

end Erdos7SpecAudit
