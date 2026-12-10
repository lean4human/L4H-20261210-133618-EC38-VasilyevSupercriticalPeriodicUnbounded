import Mathlib

open scoped BigOperators Function

/-- The residues modulo 2^k, represented by 0 through 2^k - 1. -/
abbrev VasilyevQuestion79b.Residue (k : ℕ) := Fin (2 ^ k)

def VasilyevQuestion79b.residueOf (k x : ℕ) : VasilyevQuestion79b.Residue k :=
  ⟨x % (2 ^ k), Nat.mod_lt _ (pow_pos (by decide : 0 < (2 : ℕ)) k)⟩

/-- The up-down map of the positive integers whose residues lie in A. -/
noncomputable def VasilyevQuestion79b.step {k : ℕ}
    (A : Set (VasilyevQuestion79b.Residue k)) (x : ℕ) : ℕ := by
  classical
  exact if VasilyevQuestion79b.residueOf k x ∈ A then (3 * x + 1) / 2 else (x + 1) / 2

/-- The first successor uses the representative in [1, 2^k]. -/
noncomputable def VasilyevQuestion79b.firstSuccessor {k : ℕ}
    (A : Set (VasilyevQuestion79b.Residue k)) (r : VasilyevQuestion79b.Residue k) :
    VasilyevQuestion79b.Residue k :=
  VasilyevQuestion79b.residueOf k
    (VasilyevQuestion79b.step A (if r.val = 0 then 2 ^ k else r.val))

/-- The two outgoing edges from Definition 5.3. -/
def VasilyevQuestion79b.edge {k : ℕ} (A : Set (VasilyevQuestion79b.Residue k))
    (r s : VasilyevQuestion79b.Residue k) : Prop :=
  let g := VasilyevQuestion79b.firstSuccessor A r
  s = g ∨ s = VasilyevQuestion79b.residueOf k (g.val + 2 ^ k / 2)

/-- A closed class is nonempty, has no outgoing edge, and is strongly connected. -/
def VasilyevQuestion79b.closedClass {k : ℕ}
    (A C : Set (VasilyevQuestion79b.Residue k)) : Prop :=
  C.Nonempty ∧
    (∀ r ∈ C, ∀ s, VasilyevQuestion79b.edge A r s → s ∈ C) ∧
    (∀ r ∈ C, ∀ s ∈ C, Relation.ReflTransGen (VasilyevQuestion79b.edge A) r s)

/-- For k ≥ 1, the two distinct successors each receive probability one half. -/
noncomputable def VasilyevQuestion79b.transition {k : ℕ}
    (A : Set (VasilyevQuestion79b.Residue k)) (r s : VasilyevQuestion79b.Residue k) :
    ℝ := by
  classical
  exact if VasilyevQuestion79b.edge A r s then (1 : ℝ) / 2 else 0

/-- The stationary law on C, extended by zero to all residues. -/
def VasilyevQuestion79b.stationaryOn {k : ℕ}
    (A C : Set (VasilyevQuestion79b.Residue k)) (μ : VasilyevQuestion79b.Residue k → ℝ) :
    Prop :=
  (∀ r, 0 ≤ μ r) ∧
    (∀ r, r ∉ C → μ r = 0) ∧
    (∑ r, μ r) = 1 ∧
    (∀ s, μ s = ∑ r, μ r * VasilyevQuestion79b.transition A r s)

/-- The effective up-frequency is the stationary mass of C ∩ A. -/
noncomputable def VasilyevQuestion79b.upFrequency {k : ℕ}
    (A C : Set (VasilyevQuestion79b.Residue k)) (μ : VasilyevQuestion79b.Residue k → ℝ) :
    ℝ := by
  classical
  exact ∑ r, if r ∈ C ∧ r ∈ A then μ r else 0

/-- The proposition asked in Question 7.9(b) of arXiv:2611.20344v2. -/
def wishpool_target_prop : Prop :=
  ∀ (k : ℕ) (A : Set (VasilyevQuestion79b.Residue k)), 0 < k →
    (∃ (C : Set (VasilyevQuestion79b.Residue k)) (μ : VasilyevQuestion79b.Residue k → ℝ),
      VasilyevQuestion79b.closedClass A C ∧
        VasilyevQuestion79b.stationaryOn A C μ ∧
        Real.log 2 / Real.log 3 < VasilyevQuestion79b.upFrequency A C μ) →
    ∃ x : ℕ, 0 < x ∧
      ∀ B : ℕ, ∃ N : ℕ, ∀ n : ℕ, N ≤ n → B < (VasilyevQuestion79b.step A)^[n] x
